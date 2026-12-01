// Trace la courbe d'entraînement PPO du projet Star Trek.
// Usage : node scripts/generate-ppo-chart.mjs
import fs from 'node:fs'

// Valeurs relevées dans le journal du notebook (second entraînement, 150 000 étapes) :
// score moyen des 10 derniers épisodes, affiché tous les 10 épisodes.
const scores = [
  -90.51, -51.0, -10.21, 41.3, 70.13, 28.79, 31.77, 61.77, 6.47,
  11.02, -15.99, 43.43, 63.74, 69.06, 6.47, -5.97, -21.8,
]

const width = 720
const height = 440
const plot = { left: 64, right: 690, top: 56, bottom: 376 }
const [minY, maxY] = [-100, 220]

const x = (episode) => plot.left + ((episode - 10) / 160) * (plot.right - plot.left)
const y = (score) => plot.bottom - ((score - minY) / (maxY - minY)) * (plot.bottom - plot.top)
const n = (value) => Number(value.toFixed(1))

const points = scores.map((score, i) => [n(x((i + 1) * 10)), n(y(score))])

const gridY = [-100, 0, 100, 200]
  .map(
    (v) =>
      `<line x1="${plot.left}" x2="${plot.right}" y1="${n(y(v))}" y2="${n(y(v))}" stroke="${v === 0 ? '#c9b5bd' : '#eee3e7'}"/>` +
      `<text x="${plot.left - 10}" y="${n(y(v)) + 5}" text-anchor="end">${v}</text>`,
  )
  .join('\n  ')

const ticksX = [10, 50, 90, 130, 170]
  .map((v) => `<text x="${n(x(v))}" y="${plot.bottom + 24}" text-anchor="middle">${v}</text>`)
  .join('\n  ')

const [lastX, lastY] = points.at(-1)

const svg = `<?xml version="1.0" encoding="UTF-8"?>
<!-- Fichier généré par scripts/generate-ppo-chart.mjs : ne pas modifier à la main. -->
<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}" font-family="system-ui, sans-serif" font-size="15" fill="#6b5560">
  <rect width="${width}" height="${height}" fill="#ffffff"/>
  <text x="16" y="26" font-size="18" font-weight="700" fill="#2c1820">PPO : score moyen pendant l’entraînement</text>
  ${gridY}
  <line x1="${plot.left}" x2="${plot.right}" y1="${n(y(200))}" y2="${n(y(200))}" stroke="#6b5560" stroke-dasharray="6 5"/>
  <text x="${plot.right}" y="${n(y(200)) - 8}" text-anchor="end">Seuil de réussite : 200</text>
  ${ticksX}
  <text x="${(plot.left + plot.right) / 2}" y="${height - 14}" text-anchor="middle">Épisodes (moyenne des 10 derniers)</text>
  <polyline points="${points.map((p) => p.join(',')).join(' ')}" fill="none" stroke="#be185d" stroke-width="2.5" stroke-linejoin="round" stroke-linecap="round"/>
  <circle cx="${lastX}" cy="${lastY}" r="5" fill="#be185d" stroke="#ffffff" stroke-width="2"/>
  <text x="${lastX}" y="${lastY + 26}" text-anchor="end" font-weight="700" fill="#2c1820">-21,8</text>
</svg>
`

fs.writeFileSync(new URL('../public/projects/startrek-ppo.svg', import.meta.url), svg)
console.log(`courbe générée (${scores.length} points)`)
