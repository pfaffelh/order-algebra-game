// A screenshot of a level as a new player sees it (fresh storage, its tips open).
//   node tests/shot.mjs <World-path> <level> <out.png> [width height]
//   BASE=http://127.0.0.1:8004/hyper/ BACKEND=http://127.0.0.1:8091
import { chromium } from 'playwright-core'
const [world, level, out, w = '1400', h = '850'] = process.argv.slice(2)
const base = (process.env.BASE ?? 'http://127.0.0.1:8004/main/').replace(/\/?$/, '/')
const browser = await chromium.launch({ executablePath: '/usr/bin/google-chrome', headless: true })
const page = await (await browser.newContext({ viewport: { width: +w, height: +h } })).newPage()
page.on('pageerror', e => console.log('PAGEERROR', e.message))
await page.goto(base)
await page.evaluate(([b, l]) => { localStorage.clear(); localStorage.setItem('ag:lang', l); if (b) localStorage.setItem('ag:backend', b) }, [process.env.BACKEND ?? 'http://127.0.0.1:8091', process.env.LANG_GAME ?? 'en'])
await page.goto(`${base}${world}/#level-${level}`)
await page.waitForTimeout(4000)
// (the text of the world first: closed with its button, so that the level's own tips come)
for (let k = 0; k < (+process.env.CLOSE || 0); k++) {
  const b = page.locator('.pg-tip-card button:has-text("Got it"), .pg-tip-card button:has-text("Verstanden")').first()
  if (await b.count()) { await b.click(); await page.waitForTimeout(800) }
}
await page.screenshot({ path: out })
const info = await page.evaluate(() => [...document.querySelectorAll('.pg-tip-card')].map(c => { const r = c.getBoundingClientRect(); return { top: Math.round(r.top), h: Math.round(r.height), body: c.querySelector('.pg-tip-body')?.clientHeight, text: c.textContent.slice(0, 80) } }))
console.log(JSON.stringify(info))
await browser.close()
