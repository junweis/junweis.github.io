(() => {
  const form = document.querySelector('#patent-tools');
  if (!form) return;
  const root = form.closest('.archive');
  const rows = Array.from(root.querySelectorAll('[data-patent]'));
  const china = root.querySelector('#china-patents');
  const groups = Array.from(root.querySelectorAll('[data-group]'));
  const search = form.querySelector('input');
  const [office, kind, topic] = form.querySelectorAll('select');
  const normalize = s => s.toLowerCase().replace(/[\s-]+/g, '');
  const entries = rows.map(row => ({
    row, text: normalize(row.textContent), office: row.dataset.patent.slice(0,2),
    topics: row.dataset.topics.split(' '), kind: row.dataset.kind
  }));
  function update() {
    const query = normalize(search.value);
    const counts = {};
    let total = 0;
    for (const item of entries) {
      const visible = (!office.value || item.office === office.value)
        && (!kind.value || item.kind === kind.value)
        && (!topic.value || item.topics.includes(topic.value))
        && item.text.includes(query);
      item.row.hidden = !visible;
      if (visible) {
        const key = (item.office === 'CN' ? 'cn-' : '') + item.kind;
        counts[key] = (counts[key] || 0) + 1;
        total++;
      }
    }
    for (const el of groups) {
      const n = counts[el.dataset.group] || 0;
      el.hidden = !n;
      el.textContent = el.textContent.replace(/\(\d+\)$/, '(' + n + ')');
    }
    china.hidden = !counts['cn-grant'] && !counts['cn-application'];
    form.querySelector('output').textContent = total
      ? total + ' / ' + entries.length + ' records · 记录'
      : 'No matches · 无匹配记录';
  }
  form.addEventListener('input', update);
  form.addEventListener('change', update);
  form.addEventListener('reset', () => setTimeout(update, 0));
  form.addEventListener('submit', e => e.preventDefault());
  update();
  form.hidden = false;
})();
