# Run from the site root. No gems or network required.
require 'yaml'
require 'json'
def data(name)
  YAML.safe_load(File.read("_data/#{name}.yml"))
end
def records(name)
  JSON.parse(File.read("_data/#{name}.json"))
end
errors = []
check = ->(ok, msg) { errors << msg unless ok }
pages = {}
Dir['_pages/*.{md,html}', '_{publications,patents,talks,teaching}/*.{md,html}'].each do |file|
  body = File.read(file)
  url = body[/^permalink:\s*["']?([^"'\s]+)/,1]
  next unless url
  check.call(!pages.key?(url), "Duplicate permalink #{url}")
  pages[url] = body
end
pairs = records('languages')
nav = data('navigation')['main']
labels = data('zh')['nav']
nav.each { |n| check.call(!labels[n['title']].to_s.strip.empty?, "Missing Chinese nav label #{n['title']}") }
urls = ['/','/talkmap.html'] + nav.map { |n| n['url'] } + pairs.keys.reject { |u| u.start_with?('/zh/') }
urls.uniq.each do |en|
  zh = "/zh#{en}"
  check.call(pairs[en] == zh && pairs[zh] == en, "Missing language switch #{en} <-> #{zh}")
  check.call(pages.key?(en) && pages[zh].to_s.include?('lang: zh-CN'), "Missing bilingual page #{en} or #{zh}")
end
pairs.each { |k,v| check.call(pairs[v] == k && pages.key?(k), "Broken pair #{k}") }
summaries = records('summary_zh')
cards = records('share_cards')
pages.each do |url, body|
  if url.match?(%r{^/(publications|patents|talks|teaching)/[^/]+$})
    check.call(!summaries[url].to_s.strip.empty?, "Missing Chinese summary #{url}")
  end
  if url.start_with?('/patents/CN')
    check.call(body.match?(/^description: .+/), "Missing patent introduction #{url}")
    check.call(cards[url] == "patents-#{url.split('/').last}", "Missing dedicated card #{url}")
  end
  if pairs.key?(url) || summaries.key?(url) || url.start_with?('/patents/CN')
    key = cards[url.sub(%r{^/zh/}, '/')]
    check.call(key && File.size?("images/share/#{key}.jpg"), "Missing share image #{url}")
  end
end
summaries.each_key { |url| check.call(pages.key?(url), "Unknown summary path #{url}") }
{'news'=>%w[text zh date url], 'career'=>%w[place place_zh role role_zh url]}.each do |name, fields|
  data(name).each_with_index do |row,i|
    fields.each { |k| check.call(!row[k].to_s.strip.empty?, "#{name} row #{i+1} missing #{k}") }
    path = row['url'].to_s.split('#').first
    check.call(pages.key?(path), "Broken #{name} link #{path}") if path.to_s.start_with?('/')
  end
end
def expand(s)
  s.gsub(/{% include ([\w-]+\.html).*?%}/) { |tag| tag + File.read("_includes/#{$1}") }
end
{'/'=>['news.html','file="sliding.jpg"','file="solar.jpg"','file="pen.jpg"','file="ear.png"','file="tennis.png"','remote-figures.html','career'], '/cv/'=>['download-cv.html','review-years.html','site.teaching reversed','site.publications reversed','patent-list.html','site.talks reversed'],
 '/research/'=>['id="scene-generation"','file="sliding.jpg"','file="solar.jpg"','file="tennis.png"','file="pen.jpg"','file="ear.png"','id="industry"','remote-figures.html'],
 '/talks/'=>['talkmap.html','site.talks reversed'], '/talkmap.html'=>['/talkmap/map.html'],
 '/publications/'=>['id="paper-tools"','site.publications reversed'], '/patents/'=>['patent-tools.html','patent-list.html'],
 '/teaching/'=>['site.teaching reversed','assistant-courses.html']}.each do |path,marks|
  [path,"/zh#{path}"].each do |url|
    body = expand(pages[url].to_s)
    positions = marks.map { |m| body.index(m) || -1 }
    check.call(!positions.include?(-1) && positions == positions.sort, "Missing or reordered sections #{url}: #{marks.join(', ')}")
  end
end
%w[pen.jpg ear.png solar.jpg sliding.jpg tennis.png remote1.png remote2.png].each { |f| check.call(File.size?("images/research-#{f}"), "Missing research image #{f}") }
%w[ZH EN].each do |lang|
  f = "files/Junwei-Sun-CV-#{lang}.pdf"
  check.call(File.size?(f) && File.read('_includes/download-cv.html').include?(f), "Missing CV #{lang}")
end
cn = File.read('_includes/patents-cn.html')
entries = cn.scan(/<article data-patent="(CN\d+[AB])" data-kind="(\w+)"[^>]*>(.*?)<\/article>/m)
ids = pages.keys.grep(%r{^/patents/CN}).map { |u| u.split('/').last }
check.call(entries.map(&:first).sort == ids.sort, "Chinese patent list and detail pages differ")
entries.group_by { |e| e[1] }.each do |kind, rows|
  check.call(cn.match?(/data-group="cn-#{kind}">[^<]*\(#{rows.size}\)/), "Wrong #{kind} count")
end
entries.each do |id, kind, html|
  url = "/patents/#{id}/"
  body = pages[url].to_s
  title = body[/^title: "(.+)"$/,1]
  grant = id.end_with?('B')
  status = grant ? '授权公告' : '申请公布'
  check.call(kind == (grant ? 'grant' : 'application'), "Wrong status #{id}")
  check.call(html.include?(%Q{href="#{url}">#{title}</a>}), "Wrong link or title #{id}")
  stamp = /<strong>#{status}<\/strong>(?: \d{4}-\d{2}-\d{2})?/
  check.call(html[stamp] && html[stamp] == body[stamp], "Wrong date or status #{id}")
end
abort errors.join("\n") unless errors.empty?
puts "OK: #{pairs.size/2} page pairs, #{summaries.size} summaries, #{cards.size} share mappings."
