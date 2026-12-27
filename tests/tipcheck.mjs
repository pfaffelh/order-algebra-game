// Where the tips lie, level by level (the user, 2026-12-27: "Da ist der Tipp verrutscht … bitte durchgehend checken"):
// every step of every tip that comes by itself; reports a tip over the statement, over the input line, or one
// that belongs to a button (the button lit) but lies far from it.
//   BASE=https://lean.mathematik.uni-freiburg.de/ag/ W=1290 H=620 node tipcheck.mjs Sets Functions …
//   (SHOT=dir: a screenshot of each step; LEVELS=1-3: only these levels)
import { chromium } from 'playwright-core'
const BASE = process.env.BASE ?? 'https://lean.mathematik.uni-freiburg.de/ag/'
const W = +(process.env.W ?? 1290), H = +(process.env.H ?? 620), SHOT = process.env.SHOT
const [lo, hi] = (process.env.LEVELS ?? '1-999').split('-').map(Number)
const b = await chromium.launch({ executablePath: '/usr/bin/google-chrome' })
let bad = 0, steps = 0
const meet = (a, c) => a && c && a.left < c.right && c.left < a.right && a.top < c.bottom && c.top < a.bottom
const gap = (a, c) => Math.max(0, a.left - c.right, c.left - a.right, a.top - c.bottom, c.top - a.bottom)
for (const world of process.argv.slice(2)) {
  const ctx = await b.newContext({ viewport: { width: W, height: H }, locale: 'en-US' })
  const p = await ctx.newPage()
  // (a page error stops a level silently: reported too, the playtest of 2026-12-27 found one this check had missed)
  let at = ''; p.on('pageerror', e => { bad++; console.log(`${world} ${at}: page error: ${e.message}`) })
  await p.goto(BASE + world + '/', { waitUntil: 'networkidle' })
  const n = await p.evaluate(() => document.querySelectorAll('.pg-level').length)
  for (let k = 1; k <= n; k++) {
    if (k < lo || k > hi) continue
    at = String(k)
    if (k > 1) { await p.goto(BASE + world + '/#level-' + k, { waitUntil: 'networkidle' }); await p.reload({ waitUntil: 'networkidle' }) }
    await p.waitForTimeout(900)
    for (let s = 0; s < 12; s++) {
      const r = await p.evaluate(() => {
        const card = document.querySelector('.pg-tip-card'); if (!card) return null
        const R = e => { if (!e || !(e.offsetParent || e.getClientRects().length)) return null; const r = e.getBoundingClientRect(); return r.width ? { left: r.left, right: r.right, top: r.top, bottom: r.bottom } : null }
        const lvl = [...document.querySelectorAll('.pg-level')].find(l => !l.hidden)
        const spot = document.querySelector('.pg-tip-spot')
        return { full: card.classList.contains('pg-tip-full'), count: card.querySelector('.pg-tip-count')?.textContent ?? '', head: card.querySelector('.pg-tip-head')?.textContent ?? '',
          card: R(card), stmt: R(lvl?.querySelector('.pg-proof-statement')), input: R(lvl?.querySelector('.pg-proof-foot')), spot: spot && !spot.hidden ? R(spot) : null }
      })
      if (!r) break
      steps++
      const issues = []
      if (!r.full) {
        if (meet(r.card, r.stmt)) issues.push('over the statement')
        if (meet(r.card, r.input)) issues.push('over the input line')
        if (r.spot && meet(r.card, r.spot)) issues.push('over its button')
        if (r.spot && gap(r.card, r.spot) > 40) issues.push(`far from its button (${Math.round(gap(r.card, r.spot))} px)`)
      }
      if (issues.length) { bad++; console.log(`${world} ${k} ${r.count || '1'} ${r.head}: ${issues.join(', ')}`) }
      if (SHOT) await p.screenshot({ path: `${SHOT}/${world}-${k}-${s}.png` })
      const ok = await p.$('.pg-tip-ok'); if (!ok) break
      await ok.click(); await p.waitForTimeout(300)
    }
  }
  await ctx.close()
}
console.log(`${steps} tip steps, ${bad} misplaced`)
await b.close()
