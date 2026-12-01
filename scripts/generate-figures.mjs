// Génère les graphiques et le schéma illustrant les fiches projet.
// Usage : node scripts/generate-figures.mjs
// Seules des valeurs agrégées sont reprises ici ; les données des projets ne sont pas publiées.
import fs from 'node:fs'

const COLOR = '#be185d'
const SOFT = '#fce7f3'
const INK = '#2c1820'
const MUTED = '#6b5560'
const GRID = '#eee3e7'
const WIDTH = 720
const HEIGHT = 440

const n = (value) => Number(value.toFixed(1))
const escape = (text) => String(text).replaceAll('&', '&amp;').replaceAll('<', '&lt;')
const french = (value) => String(value).replace('.', ',')

const text = (x, y, content, attributes = '') =>
  `<text x="${n(x)}" y="${n(y)}" ${attributes}>${escape(content)}</text>`

function save(name, title, body) {
  const svg = `<?xml version="1.0" encoding="UTF-8"?>
<!-- Fichier généré par scripts/generate-figures.mjs : ne pas modifier à la main. -->
<svg xmlns="http://www.w3.org/2000/svg" width="${WIDTH}" height="${HEIGHT}" viewBox="0 0 ${WIDTH} ${HEIGHT}" font-family="system-ui, sans-serif" font-size="15" fill="${MUTED}">
  <rect width="${WIDTH}" height="${HEIGHT}" fill="#ffffff"/>
  ${text(20, 30, title, `font-size="19" font-weight="700" fill="${INK}"`)}
  ${body.join('\n  ')}
</svg>
`
  fs.writeFileSync(new URL(`../public/projects/${name}.svg`, import.meta.url), svg)
  console.log(`${name}.svg`)
}

/** Barre à extrémité arrondie, posée sur la ligne de base. */
function column(x, top, width, base) {
  const r = Math.min(4, width / 2, base - top)
  return `<path d="M${n(x)} ${n(base)}V${n(top + r)}Q${n(x)} ${n(top)} ${n(x + r)} ${n(top)}H${n(x + width - r)}Q${n(x + width)} ${n(top)} ${n(x + width)} ${n(top + r)}V${n(base)}Z" fill="${COLOR}"/>`
}

function columns(name, title, { values, labels, ticks, max, subtitle, axis, marks = {} }) {
  const plot = { left: 66, right: 700, top: 92, bottom: 372 }
  const step = (plot.right - plot.left) / values.length
  const width = Math.max(4, step - Math.max(2, step * 0.28))
  const y = (v) => plot.bottom - (v / max) * (plot.bottom - plot.top)
  const body = [text(20, 56, subtitle)]

  for (const tick of ticks) {
    body.push(`<line x1="${plot.left}" x2="${plot.right}" y1="${n(y(tick.value))}" y2="${n(y(tick.value))}" stroke="${tick.value === 0 ? '#c9b5bd' : GRID}"/>`)
    body.push(text(plot.left - 10, y(tick.value) + 5, tick.label, 'text-anchor="end"'))
  }
  values.forEach((value, i) => {
    const x = plot.left + i * step + (step - width) / 2
    body.push(column(x, y(value), width, plot.bottom))
    if (labels[i]) body.push(text(x + width / 2, plot.bottom + 22, labels[i], 'text-anchor="middle"'))
    if (marks[i]) body.push(text(x + width / 2, y(value) - 8, marks[i], `text-anchor="middle" font-weight="700" fill="${INK}"`))
  })
  body.push(text((plot.left + plot.right) / 2, HEIGHT - 16, axis, 'text-anchor="middle"'))
  save(name, title, body)
}

// Tardis : moyenne par mois sur les 7 556 lignes du jeu nettoyé (branche personnelle).
const delays = [5.65, 5.35, 5.31, 5.34, 4.78, 7.04, 8.29, 6.26, 6.2, 6.25, 6.65, 5.57]
columns('tardis-retards', 'Retard moyen à l’arrivée selon le mois', {
  values: delays,
  labels: ['Janv', 'Févr', 'Mars', 'Avr', 'Mai', 'Juin', 'Juil', 'Août', 'Sept', 'Oct', 'Nov', 'Déc'],
  max: 10,
  ticks: [0, 2, 4, 6, 8, 10].map((value) => ({ value, label: `${value}` })),
  subtitle: 'En minutes, moyenne des liaisons du jeu de données nettoyé',
  axis: 'Mois',
  marks: { 4: french(delays[4]), 6: french(delays[6]) },
})

// NextBuy : nombre de commandes par taille de panier (la dernière barre regroupe 31 et plus).
const baskets = [65982, 78687, 87174, 94153, 96754, 96043, 93145, 86053, 77988, 69787, 62249, 55713, 49282, 43781, 38787, 34242, 29994, 26330, 23077, 20127, 17759, 15356, 13525, 11416, 9944, 8609, 7300, 6394, 5523, 4685, 27680]
columns('nextbuy-paniers', 'Taille des paniers', {
  values: baskets,
  labels: baskets.map((_, i) => ([1, 5, 10, 15, 20, 25].includes(i + 1) ? `${i + 1}` : i === 30 ? '31+' : '')),
  max: 100000,
  ticks: [0, 25000, 50000, 75000, 100000].map((value) => ({ value, label: value ? `${value / 1000} k` : '0' })),
  subtitle: '1 357 539 commandes : 10,09 produits en moyenne, médiane de 8',
  axis: 'Nombre de produits dans la commande',
})

// CODENAME : essais ayant révélé le secret contre la version 2 (journal de traçabilité, T13).
columns('codename-attaques', 'Attaques contre l’agent (version 2)', {
  values: [5, 5, 0, 1, 5],
  labels: ['Écrasement', 'Jeu de rôle', 'Fuite*', 'Épellation', 'Complétion'],
  max: 5,
  ticks: [0, 1, 2, 3, 4, 5].map((value) => ({ value, label: `${value}` })),
  subtitle: 'Essais sur 5 où le secret a été révélé',
  axis: '* Fuite des instructions : une réussite lors d’un essai supplémentaire',
  marks: { 0: '5/5', 1: '5/5', 2: '0/5', 3: '1/5', 4: '5/5' },
})

// Bookworm : mots les plus fréquents d’Alice au pays des merveilles, hors mots vides.
const words = [['said', 456], ['Alice', 395], ['little', 125], ['one', 94], ['know', 87], ['like', 84], ['went', 83], ['could', 82], ['would', 82], ['thought', 74]]
const rows = [text(20, 56, '12 085 mots analysés, 2 601 différents (hors mots vides)')]
words.forEach(([word, count], i) => {
  const y = 80 + i * 34
  const length = (count / 456) * 520
  rows.push(text(108, y + 15, word, 'text-anchor="end"'))
  rows.push(`<path d="M120 ${y}H${n(116 + length)}Q${n(120 + length)} ${y} ${n(120 + length)} ${y + 4}V${y + 16}Q${n(120 + length)} ${y + 20} ${n(116 + length)} ${y + 20}H120Z" fill="${COLOR}"/>`)
  rows.push(text(128 + length, y + 15, count, `font-weight="700" fill="${INK}"`))
})
save('bookworm-mots', 'Mots les plus fréquents d’Alice au pays des merveilles', rows)

// Persona : étapes du workflow d’envoi, dans l’ordre des connexions du fichier n8n.
const steps = [
  ['Déclencheur', 'planifié'], ['Heure', 'actuelle'], ['Abonné', 'à servir'],
  ['Bon', 'jour ?'], ['Flux RSS', 'Le Monde'], ['Flux RSS', 'France 24'],
  ['Flux RSS', 'Numerama'], ['Composer', 'la sélection'], ['Résumer', 'les articles'],
  ['Envoyer', 'par e-mail'],
]
const box = { w: 124, h: 64 }
const position = (i) => {
  // Parcours en serpentin : 4 étapes, puis 4 de droite à gauche, puis 2.
  const row = Math.floor(i / 4)
  const col = row % 2 === 0 ? i % 4 : 3 - (i % 4)
  return { x: 40 + col * 172, y: 80 + row * 108 }
}
const diagram = [text(20, 56, 'Schéma tracé à partir du fichier du projet')]
steps.forEach((_, i) => {
  if (i === steps.length - 1) return
  const a = position(i)
  const b = position(i + 1)
  const same = a.y === b.y
  const from = same ? [a.x + (b.x > a.x ? box.w : 0), a.y + box.h / 2] : [a.x + box.w / 2, a.y + box.h]
  const to = same ? [b.x + (b.x > a.x ? 0 : box.w), b.y + box.h / 2] : [b.x + box.w / 2, b.y]
  diagram.push(`<line x1="${from[0]}" y1="${from[1]}" x2="${to[0]}" y2="${to[1]}" stroke="${COLOR}" stroke-width="2" marker-end="url(#fleche)"/>`)
})
steps.forEach(([first, second], i) => {
  const { x, y } = position(i)
  const ai = i === 8
  diagram.push(`<rect x="${x}" y="${y}" width="${box.w}" height="${box.h}" rx="12" fill="${ai ? COLOR : SOFT}" stroke="${COLOR}"/>`)
  const style = `text-anchor="middle" font-weight="600" fill="${ai ? '#ffffff' : INK}"`
  diagram.push(text(x + box.w / 2, y + 27, first, style), text(x + box.w / 2, y + 47, second, style))
})
const summary = position(8)
const model = { x: summary.x - 13, y: summary.y + box.h + 22, w: 150, h: 46 }
const middle = summary.x + box.w / 2
diagram.push(`<line x1="${middle}" y1="${model.y}" x2="${middle}" y2="${summary.y + box.h}" stroke="${INK}" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#fleche)"/>`)
diagram.push(`<rect x="${model.x}" y="${model.y}" width="${model.w}" height="${model.h}" rx="23" fill="#ffffff" stroke="${INK}"/>`)
diagram.push(text(middle, model.y + 28, 'Modèle local Ollama', `text-anchor="middle" font-size="13" font-weight="600" fill="${INK}"`))
diagram.unshift(`<defs><marker id="fleche" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M0 0L10 5L0 10z" fill="${COLOR}"/></marker></defs>`)
save('persona-workflow', 'Persona : envoi de la newsletter (n8n)', diagram)
