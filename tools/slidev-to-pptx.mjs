// Build a NATIVE, fully editable .pptx (real text boxes, no images) from a Slidev slides.md.
//
// Usage: node tools/slidev-to-pptx.mjs <slides.md> <out.pptx>
//
// Scope: understands the simple "scripture"-style deck shape only: per slide an optional `ref:`
// frontmatter key, one `# heading` (or `## heading`), and `- bullets`. Each bullet is revealed one click at a time (`every="N"` reveals N per click), so a
// slide with N bullets becomes N pptx slides (heading + first k bullets), mirroring `v-clicks`.
// A slide with a heading but no bullets becomes a single pptx slide. Everything else (code, images,
// Vue components, other layouts) is ignored; extend this script if a deck needs more.
// Layouts: `title` (centered heading + rule + `subtitle:`) and `question` (small centered `ref:`, large centered heading).
//
// Theme: optional `pptx:` block in the deck's headmatter (first frontmatter), e.g.
//   pptx: { font: Georgia, bg: 121214, accent: C9A96A, heading: F5F1E8, body: CFCAC0 }
// Colors are hex without '#'. Defaults are the dark/gold look used by the Come, Follow Me decks.
import fs from 'node:fs'
import path from 'node:path'
import PptxGenJS from 'pptxgenjs'

const [src, out] = process.argv.slice(2)
if (!src || !out) {
  console.error('usage: node tools/slidev-to-pptx.mjs <slides.md> <out.pptx>')
  process.exit(2)
}

// Split into slides. parts: ['', headmatter, body1, fm2, body2, ...]; slide 1's keys live in headmatter.
const text = fs.readFileSync(src, 'utf8').replace(/\r\n/g, '\n')
const parts = text.split(/^---\s*$/m).map(s => s.trim())
const headmatter = parts[1] ?? ''

const key = (fm, name) => (fm.match(new RegExp(`^${name}:\\s*(.+)$`, 'm')) || [])[1]?.trim().replace(/^["']|["']$/g, '')
const theme = { font: 'Georgia', bg: '121214', accent: 'C9A96A', heading: 'F5F1E8', body: 'CFCAC0' }
const block = headmatter.match(/^pptx:\s*\{(.*)\}\s*$/m)
if (block) {
  for (const pair of block[1].split(',')) {
    const [k, v] = pair.split(':').map(s => s.trim())
    if (k in theme && v) theme[k] = v
  }
}

const slides = []
let fm = headmatter
for (let i = 2; i < parts.length; i += 2) {
  const body = parts[i]
  const heading = (body.match(/^#{1,2}\s+(.+)$/m) || [])[1]
  const bullets = [...body.matchAll(/^-\s+(.+)$/gm)].map(m => m[1])
  if (heading) slides.push({ ref: key(fm, 'ref'), heading, bullets, every: /<v-clicks/.test(body) ? +(body.match(/<v-clicks[^>]*every="(\d+)"/) || [])[1] || 1 : Infinity, title: key(fm, 'layout') === 'title', question: key(fm, 'layout') === 'question', subtitle: key(fm, 'subtitle') })
  fm = parts[i + 1] || ''
}
if (!slides.length) {
  console.error(`no slides with a "# heading" found in ${src}`)
  process.exit(1)
}

// Inline markdown (*em* or _em_) -> text runs
const EM = /(\*[^*]+\*|(?<![\w])_[^_]+_(?![\w]))/
const runs = (s, base) => s.split(EM).filter(Boolean).map(t =>
  (t.startsWith('*') || (t.startsWith('_') && t.endsWith('_') && t.length > 2)) ? { text: t.slice(1, -1), options: { ...base, italic: true, color: theme.accent } }
                    : { text: t, options: base })

const pptx = new PptxGenJS()
pptx.defineLayout({ name: 'W', width: 13.333, height: 7.5 })
pptx.layout = 'W'
pptx.title = key(headmatter, 'title') ?? path.basename(src)

for (const s of slides) {
  if (s.title) { // `layout: title` slide: centered heading, rule, and `subtitle:` from frontmatter
    const sl = pptx.addSlide()
    sl.background = { color: theme.bg }
    sl.addText(s.heading, { x: 0.9, y: 2.0, w: 11.5, h: 1.6, align: 'center', valign: 'middle', fontFace: theme.font, fontSize: 66, color: theme.heading, margin: 0 })
    sl.addShape(pptx.ShapeType.line, { x: 5.67, y: 3.9, w: 2, h: 0, line: { color: theme.accent, width: 2 } })
    if (s.subtitle) sl.addText(s.subtitle, { x: 0.9, y: 4.25, w: 11.5, h: 0.8, align: 'center', valign: 'top', fontFace: theme.font, fontSize: 28, italic: true, color: theme.accent, margin: 0 })
    continue
  }
  if (s.question) { // `layout: question` slide: small centered ref, large centered heading
    const sl = pptx.addSlide()
    sl.background = { color: theme.bg }
    if (s.ref) sl.addText(s.ref.toUpperCase(), { x: 0.9, y: 1.3, w: 11.5, h: 0.4, align: 'center', fontFace: theme.font, fontSize: 13, color: theme.accent, charSpacing: 3, margin: 0 })
    sl.addText(runs(s.heading, { fontFace: theme.font, fontSize: 44, color: theme.heading }), { x: 1.2, y: 1.9, w: 10.9, h: 3.8, align: 'center', valign: 'middle', margin: 0 })
    continue
  }
  // Reveal steps: `<v-clicks every="N">` shows N bullets per click (default 1).
  const steps = []
  for (let k = Math.min(s.every, s.bullets.length); k < s.bullets.length; k += s.every) steps.push(k) // no <v-clicks>: every = Infinity, all bullets at once
  steps.push(s.bullets.length)
  for (const k of steps) {
    const sl = pptx.addSlide()
    sl.background = { color: theme.bg }
    if (s.ref) {
      sl.addText(s.ref.toUpperCase(), { x: 0.9, y: 0.55, w: 11.5, h: 0.4, fontFace: theme.font, fontSize: 13, color: theme.accent, charSpacing: 3, margin: 0 })
    }
    // Size the heading box to its text so bullets sit just below it. 36pt Georgia fits ~44 chars on the 11.5in box
    // with a safe margin (PowerPoint measures a little wider than other renderers, so a heading that nearly fills
    // the line wraps its last word). Longer headings drop to 32pt rather than wrap.
    const headText = s.heading.replace(/[*_]/g, '')
    const headSize = headText.length > 44 ? 32 : 36
    const headLines = Math.max(1, Math.ceil(headText.length / (46 * 36 / headSize)))
    const headH = headLines * 0.65
    const bodyY = 1.1 + headH + 0.45
    sl.addText(runs(s.heading, { fontFace: theme.font, fontSize: headSize, color: theme.heading }),
      { x: 0.9, y: 1.1, w: 11.5, h: headH, valign: 'top', margin: 0 })
    if (k > 0) {
      // Bar height tracks the bullets showing so far (~62 chars/line at 26pt; 0.43in/line, 0.28in between bullets).
      const lines = s.bullets.slice(0, k).reduce((n, b) => n + Math.max(1, Math.ceil(b.replace(/[*_]/g, '').length / 62)), 0)
      const barH = Math.min(7.1 - bodyY, lines * 0.43 + (k - 1) * 0.28)
      sl.addShape(pptx.ShapeType.line, { x: 0.9, y: bodyY, w: 0, h: barH, line: { color: theme.accent, width: 2 } })
      const flat = s.bullets.slice(0, k).flatMap(b => {
        const rs = runs(b, { fontFace: theme.font, fontSize: 26, color: theme.body })
        return rs.map((r, j) => ({ text: r.text, options: { ...r.options, breakLine: j === rs.length - 1, paraSpaceAfter: 20 } }))
      })
      sl.addText(flat, { x: 1.2, y: bodyY, w: 11.2, h: 7.1 - bodyY, valign: 'top', margin: 0 })
    }
  }
}
fs.mkdirSync(path.dirname(out), { recursive: true })
await pptx.writeFile({ fileName: out })
console.log('wrote', out)
