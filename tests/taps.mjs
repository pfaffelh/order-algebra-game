// A level played by taps only, step by step, as a player without a keyboard: after each action
// what the input holds, the choice offered, the keys, the goal and an error.
//   node tests/taps.mjs <World-path> <level> <action>…
//   actions: chip:NAME (an item of the inventory), key:LABEL (a key under the input),
//            opt:LABEL (an option of the open choice), run (the button Run), type:TEXT (typed: a line
//            not to be tested)
//   BASE, BACKEND as in shot.mjs; W, H the window (below 700 a phone); SHOT=out.png a picture at the end; QUIET=1 prints only the state after the last action and after each run.
import { chromium } from 'playwright-core'
const [world, level, ...acts] = process.argv.slice(2)
const base = (process.env.BASE ?? 'http://127.0.0.1:8004/main/').replace(/\/?$/, '/')
const browser = await chromium.launch({ executablePath: '/usr/bin/google-chrome', headless: true })
const W = +(process.env.W ?? 1400), H = +(process.env.H ?? 1000)
const page = await (await browser.newContext({ viewport: { width: W, height: H }, hasTouch: W < 700, isMobile: W < 700 })).newPage()
page.on('pageerror', e => console.log('PAGEERROR', e.message))
// (HOVERS=1: at the end Lean's text of the goal and the tagged text of its hovers; where they differ, no hovers, hoverPre)
let lastCheck = null
page.on('response', async r => { if (/\/check$/.test(r.url())) { try { const j = await r.json(); if (j.steps) lastCheck = j } catch {} } })
await page.goto(base)
await page.evaluate(([b]) => { localStorage.clear(); localStorage.setItem('ag:lang', 'en'); localStorage.setItem('ag:backend', b) }, [process.env.BACKEND ?? 'http://127.0.0.1:8091'])
await page.goto(`${base}${world}/#level-${level}`)
await page.waitForTimeout(4000)
for (let k = 0; k < 12; k++) {
  const b = page.locator('.pg-tip-card button').last()
  if (!(await b.count())) break
  await b.click({ timeout: 3000 }).catch(() => {}); await page.waitForTimeout(500)
}
await page.locator('.pg-proof-foot textarea').first().waitFor({ state: 'attached', timeout: 60000 }).catch(async () => { await page.screenshot({ path: '/tmp/claude-1000/-home-pfaffelh-Code-lean-verso-game/6e812652-7953-46c1-b7bc-e1b75c39c61d/scratchpad/taps-fail.png' }); console.log('no input', page.url()) })
const idle = async () => { for (let i = 0; i < 240; i++) { if (!(await page.locator('.pg-proof-foot .pg-check[disabled]:visible').count())) return; await page.waitForTimeout(250) } }
await idle()
// (tips that came with the goal, closed too)
for (let k = 0; k < 12; k++) {
  const b = page.locator('.pg-tip-card button').last()
  if (!(await b.count())) break
  await b.click({ timeout: 3000 }).catch(() => {}); await page.waitForTimeout(500)
}
const state = async () => page.evaluate(() => {
  const q = s => [...document.querySelectorAll(s)]
  const vis = e => e.offsetParent !== null
  return {
    input: q('.pg-proof-foot textarea').find(vis)?.value,
    choice: q('.pg-chip-choice').filter(vis).map(b => b.textContent),
    keys: q('.pg-key').filter(vis).map(b => b.textContent).join(' '),
    goal: (q('.pg-goal').find(vis)?.innerText ?? q('.pg-goals').find(vis)?.innerText ?? '').slice(0, 600),
    error: q('[class*="pg-error"], .pg-proof-error, .pg-coutput').filter(vis).map(e => e.innerText).join(' | ').slice(0, 400),
    lines: q('.pg-step').length,
    note: q('.pg-offpath').find(vis)?.innerText,
    hovers: (q('.pg-goal').find(vis) ?? q('.pg-goals').find(vis))?.querySelectorAll('.pg-hv').length ?? 0,
  }
})
const show = (a, s) => console.log(`\n### ${a}\ninput: ${JSON.stringify(s.input)}\nchoice: ${JSON.stringify(s.choice)}\nkeys: ${s.keys}\n${s.error ? 'ERROR: ' + s.error + '\n' : ''}${s.note ? 'NOTE: ' + s.note + '\n' : ''}hovers in the goals: ${s.hovers}\ngoal:\n${s.goal}`)
for (const [i, a] of acts.entries()) {
  const [kind, ...r] = a.split(':'), arg = r.join(':')
  try {
    if (kind === 'chip') await page.locator('.pg-inventory button.pg-chip:visible').filter({ hasText: new RegExp(`^${arg.replace(/[.*+?^${}()|[\]\\']/g, '\\$&')}$`) }).first().click({ timeout: 5000 })
    else if (kind === 'key') await page.locator('.pg-key:visible').filter({ hasText: new RegExp(`^${arg.replace(/[.*+?^${}()|[\]\\']/g, '\\$&')}$`) }).first().click({ timeout: 5000 })
    else if (kind === 'opt') await page.locator('.pg-chip-choice:visible').filter({ hasText: new RegExp(`^${arg.replace(/[.*+?^${}()|[\]\\']/g, '\\$&')}$`) }).first().click({ timeout: 5000 })
    else if (kind === 'type') await idle(), await page.locator('.pg-proof-foot textarea:visible').first().evaluate((t, x) => { t.value = x; t.dispatchEvent(new Event('input', { bubbles: true })) }, arg)
    else if (kind === 'run') { await page.locator('.pg-proof-foot .pg-check:visible').first().click(); await page.waitForTimeout(500); await idle() }
  } catch (e) { await page.screenshot({ path: '/tmp/claude-1000/-home-pfaffelh-Code-lean-verso-game/6e812652-7953-46c1-b7bc-e1b75c39c61d/scratchpad/taps-fail.png' }); console.log(`\n### ${a}: NOT POSSIBLE (${e.message.split('\n').slice(0, 12).join(' / ')})`); show(a, await state()); break }
  await page.waitForTimeout(250)
  if (!process.env.QUIET || kind === 'run' || i === acts.length - 1) show(a, await state())
}
if (process.env.SHOT) await page.screenshot({ path: process.env.SHOT })
await browser.close()
if (process.env.HOVERS && lastCheck) {
  const st = lastCheck.steps[lastCheck.steps.length - 1], goal = st.hovers?.goals?.[0], segs = []
  const walk = c => { if (c == null) return; if (c.text !== undefined) segs.push(c.text); else if (c.append) c.append.forEach(walk); else if (c.tag) walk(c.tag[1]) }
  if (goal) {
    if (goal.case) segs.push(`case ${goal.case}\n`)
    for (const h of goal.hyps) { segs.push(`${h.names.join(' ')} : `); walk(h.type); if (h.value) { segs.push(' := '); walk(h.value) } segs.push('\n') }
    segs.push('⊢ '); walk(goal.type)
  }
  console.log('--- Lean text\n' + st.goals[0]?.goal?.text + '\n--- tagged text\n' + segs.join(''))
}
