'use strict';

const find = id => document.getElementById(id);
const zh = document.documentElement.lang.startsWith('zh');
const query = find('q');
const otherLanguage = find('switch');
const path = new URL(otherLanguage.href);

function languageLink() {
  path.search = location.search;
  path.hash = location.hash;
  otherLanguage.href = path.href;
}
languageLink();
window.addEventListener('hashchange', languageLink);

if (query) {
  const topic = find('topic');
  const hex = find('hexonly');
  const params = new URLSearchParams(location.search);
  const rows = Array.from(document.querySelectorAll('.row'));
  const count = find('count');
  const normal = s => s.toLowerCase().normalize('NFKD').replace(/[\u0300-\u036f]/g, '')
    .replace(/[‐‑‒–—−-]/g, ' ').replace(/\s+/g, ' ').trim();
  const records = rows.map(row => ({row, text:normal(row.dataset.text)}));
  const original = count.textContent;
  query.value = params.get('q') || '';
  if ([...topic.options].some(opt => opt.value === params.get('topic'))) {
    topic.value = params.get('topic');
  }
  hex.checked = params.get('hex') === '1';

  function filter(write = true) {
    const terms = normal(query.value).split(' ').filter(Boolean);
    let n = 0;
    for (const {row, text} of records) {
      const match = (!topic.value || topic.value === row.dataset.topic) &&
        (!hex.checked || row.dataset.hex === '1') && terms.every(t => text.includes(t));
      row.hidden = !match;
      if (match) n++;
    }
    count.textContent = n === records.length ? original :
      (zh ? '匹配 ' + n + ' 篇，共 ' + records.length + ' 篇' : n + ' of ' + records.length + ' papers');
    find('empty').hidden = n !== 0;
    if (write) {
      const u = new URL(location.href);
      for (const [key, val] of [['q', query.value.trim()], ['topic', topic.value], ['hex', hex.checked ? '1' : '']]) {
        if (val) u.searchParams.set(key, val);
        else u.searchParams.delete(key);
      }
      if (find(location.hash.slice(1))?.classList.contains('row')) u.hash = 'papers';
      history.replaceState(null, '', u);
      languageLink();
    }
  }
  query.addEventListener('input', () => filter());
  topic.addEventListener('change', () => filter());
  hex.addEventListener('change', () => filter());
  find('reset').addEventListener('click', () => {
    query.value = '';
    topic.value = '';
    hex.checked = false;
    filter();
    query.focus();
  });
  window.addEventListener('pageshow', () => filter(false));
  document.querySelector('.filters').hidden = false;
  filter(false);
}

for (const btn of document.querySelectorAll('[data-copy]')) {
  if (!navigator.clipboard) continue;
  const label = btn.querySelector('span');
  const idle = label.textContent;
  label.setAttribute('aria-live', 'polite');
  btn.hidden = false;
  btn.addEventListener('click', async () => {
    try {
      await navigator.clipboard.writeText(btn.dataset.copy);
      label.textContent = zh ? '链接已复制' : 'Link copied';
      setTimeout(() => { label.textContent = idle; }, 2400);
    } catch {
      window.prompt(zh ? '复制以下链接' : 'Copy this link', btn.dataset.copy);
    }
  });
}