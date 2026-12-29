(function () {
  'use strict';
  const tools = document.querySelector('#paper-tools');
  if (tools) {
    const query = tools.querySelector('input');
    const selects = Array.from(tools.querySelectorAll('select'));
    const rows = Array.from(document.querySelectorAll('[data-paper]'), el => ({
      el, topics: el.dataset.topics.split('|'), year: [el.dataset.year], venue: [el.dataset.venue],
      text: el.textContent.toLowerCase().replace(/\s+/g, ' ')
    }));
    for (const select of selects) {
      const field = select.dataset.field;
      const values = Array.from(new Set(rows.flatMap(row => row[field]))).filter(Boolean).sort();
      if (field === 'year') values.reverse();
      for (const value of values) select.add(new Option(value, value));
    }
    function filter() {
      const terms = query.value.toLowerCase().trim().split(/\s+/);
      let count = 0;
      for (const row of rows) {
        const show = terms.every(term => row.text.includes(term)) &&
          selects.every(s => !s.value || row[s.dataset.field].includes(s.value));
        row.el.hidden = !show;
        if (show) count++;
      }
      tools.querySelector('[role=status]').textContent = document.documentElement.lang === 'zh-CN' ? (count + ' / ' + rows.length + ' 篇') : count ?
        count + ' of ' + rows.length + ' publications' : 'No matches. Try a different term or reset the filters.';
    }
    query.addEventListener('input', filter);
    selects.forEach(s => s.addEventListener('change', filter));
    tools.querySelector('button').addEventListener('click', () => {
      query.value = '';
      selects.forEach(s => { s.value = ''; });
      filter();
      query.focus();
    });
    filter();
    tools.hidden = false;
  }
  for (const button of document.querySelectorAll('.copy-bib')) {
    button.hidden = false;
    button.addEventListener('click', async () => {
      const code = button.parentNode.querySelector('code');
      const status = button.parentNode.querySelector('[role=status]');
      try {
        await navigator.clipboard.writeText(code.textContent.trim());
        status.textContent = 'Copied';
      } catch (_) {
        const range = document.createRange();
        range.selectNodeContents(code);
        const selection = window.getSelection();
        selection.removeAllRanges();
        selection.addRange(range);
        status.textContent = 'Text selected. Press Ctrl+C or ⌘C to copy.';
      }
    });
  }
})();
