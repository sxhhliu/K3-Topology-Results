// Used only when new TeX expressions need to be added to the checked-in cache.
const katex = require('katex');
const items = JSON.parse(require('node:fs').readFileSync(0, 'utf8'));
const out = {};
for (const [id, body, displayMode] of items) {
  const raw = katex.renderToString(body, {
    output:'mathml', throwOnError:true, strict:'error', trust:false, displayMode,
    macros:{'\\R':'\\mathbb{R}', '\\Hyp':'\\mathbb{H}', '\\Z':'\\mathbb{Z}', '\\N':'\\mathbb{N}', '\\QP':'\\mathrm{QP}'}
  });
  out[id] = raw.match(/<math[\s\S]*<\/math>/)[0];
}
process.stdout.write(JSON.stringify(out));
