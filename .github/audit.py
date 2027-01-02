"""Run after Jekyll build: python3 .github/audit.py _site [--external]."""
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urljoin, urlsplit, unquote
from xml.etree import ElementTree
from collections import defaultdict
import sys, json, re, subprocess, concurrent.futures

root = Path(sys.argv[1]).resolve()
origin = 'https://junweis.github.io'
errors = set()
external = defaultdict(set)
xml = {urlsplit(e.text).path for e in ElementTree.parse(root/'sitemap.xml').findall('.//{*}loc')}
expected = {'/talkmap/map.html'}
for folder in ('pages','patents','teaching','publications','talks'):
    for f in Path('_'+folder).glob('*'):
        if f.suffix not in ('.md','.html'): continue
        m = re.search(r'^permalink:\s*([^\s]+)',f.read_text(),re.M)
        if m: expected.add(m[1].strip('"\''))
expected.discard('/404.html')
for p in expected-xml: errors.add('Missing in sitemap.xml: '+p)

class Page(HTMLParser):
    def __init__(self, file):
        super().__init__()
        self.ids, self.links, self.directory = set(), [], set()
        self.inside = False
        self.feed(file.read_text())
    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if a.get('id') == 'site-directory': self.inside = True
        if a.get('id'): self.ids.add(a['id'])
        if tag == 'a' and a.get('name'): self.ids.add(a['name'])
        for k in ['href','src','poster']:
            if a.get(k):
                self.links.append(a[k])
                if self.inside: self.directory.add(a[k])
    def handle_endtag(self, tag):
        if tag == 'div': self.inside = False

def resolve(path):
    f = (root/unquote(path).lstrip('/')).resolve()
    if root not in f.parents and f != root: return None
    if f.is_dir(): f = f/'index.html'
    if not f.is_file(): f = Path(str(f)+'.html')
    return f if f.is_file() else None

pages = {}
for p in sorted(xml|expected):
    f = resolve(p)
    if not f: errors.add('Missing output: '+p)
    elif p in expected or p.endswith('.html') or p.endswith('/'): pages[p] = Page(f)
if '/sitemap/' in pages:
    for p in (expected|set(pages))-{'/sitemap/'}-pages['/sitemap/'].directory:
        errors.add('Missing in HTML sitemap: '+p)
for p,page in pages.items():
    for link in page.links:
        u = urlsplit(urljoin(origin+p,link))
        if u.scheme not in ('http','https'): continue
        if u.hostname != 'junweis.github.io':
            external[u._replace(fragment='').geturl()].add(p)
            continue
        if not resolve(u.path): errors.add(p+' -> '+link)
        elif u.fragment and u.path in pages and unquote(u.fragment) not in pages[u.path].ids:
            errors.add('Anchor '+p+' -> '+link)

def resources(page):
    result = []
    for link in page.links:
        path = urlsplit(urljoin(origin,link)).path
        if re.match(r'^/(publications|patents|teaching|talks)/[^/]',path) or path.startswith(('/images/research-', '/files/')):
            result.append(path)
    return result
for en,zh in json.loads(Path('_data/languages.json').read_text()).items():
    if en.startswith('/zh/') or en not in pages or zh not in pages: continue
    for a,b in [(en,zh),(zh,en)]:
        if b not in [urlsplit(l).path for l in pages[a].links]: errors.add('Missing switch '+a+' -> '+b)
    x,y = resources(pages[en]),resources(pages[zh])
    if x != y:
        i = next((j for j in range(min(len(x),len(y))) if x[j]!=y[j]),min(len(x),len(y)))
        errors.add(f'Bilingual resources/order {en} item {i+1}: {x[i:i+1]} vs {y[i:i+1]}')
print(len(pages),'pages,',len(external),'external URLs')
if '--external' in sys.argv:
    def probe(url):
        cmd = ['curl','-sL','--proto','=https,http','--max-time','18','--connect-timeout','6','--retry','1','-o','/dev/null','-w','%{http_code}',url]
        r = subprocess.run(cmd,capture_output=True,text=True)
        return url,r.stdout if not r.returncode else 'network'
    with concurrent.futures.ThreadPoolExecutor(6) as pool:
        for url,status in pool.map(probe,sorted(external)):
            msg = f'{status} {url} from {min(external[url])}'
            if status in ('404','410'): errors.add(msg)
            elif not status.startswith('2'): print('Review:',msg)
for msg in sorted(errors): print('ERROR:',msg)
sys.exit(bool(errors))
