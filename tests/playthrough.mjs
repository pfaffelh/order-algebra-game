// Plays the worlds as a player does, with the mouse, on the stage: for each level the board (gates
// from the side, wires from port to port, maps into fields, as in its `play`), then Next, the Lean
// proof line by line (its `:::solution`, typed and sent with Enter), and Next again. A level in Lean
// only is the proof alone. Reports, per level, whether the board turned green and the proof was done.
//   node tests/playthrough.mjs [World-path …]        (default: all worlds of the front page)
//   BASE=http://127.0.0.1:8004/main/ BACKEND=http://127.0.0.1:8091 PHONE=1
import { chromium } from 'playwright-core'
import { execFileSync } from 'child_process'
const base = (process.env.BASE ?? 'http://127.0.0.1:8004/main/').replace(/\/?$/, '/')
const backend = process.env.BACKEND ?? 'http://127.0.0.1:8091'
const sources = JSON.parse(execFileSync('python3', ['-I', new URL('levels.py', import.meta.url).pathname], { encoding: 'utf8' }))
const phone = !!process.env.PHONE
const browser = await chromium.launch({ executablePath: '/usr/bin/google-chrome', headless: true })
const ctx = await browser.newContext(phone ? { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true } : { viewport: { width: 1300, height: 900 } })
const page = await ctx.newPage()
const errors = []
page.on('pageerror', e => errors.push(e.message))
let fails = 0
const fail = what => { fails++; console.log('  FAIL', what) }
await page.goto(base)
await page.evaluate(b => { localStorage.clear(); localStorage.setItem('ag:tips', 'off'); if (b) localStorage.setItem('ag:backend', b) }, backend)
await page.reload()
const edition = await page.evaluate(() => document.querySelector('meta[name="pg-edition"]')?.content)
const withProofs = edition !== 'show'
let paths = process.argv.slice(2)
if (!paths.length) paths = await page.evaluate(() => [...new Set([...document.querySelectorAll('a[href]')].map(a => /^([^/#?.]+)\/#/.exec(a.getAttribute('href'))?.[1]).filter(Boolean))].filter(p => p !== 'Lexicon'))
const L = '.pg-level:not([hidden]) '
const status = () => page.locator('.pg-status').first().innerText()
const ids = () => page.evaluate(() => [...document.querySelectorAll('.pg-level:not([hidden]) .pg-csvg .pg-cblock[data-id]')].map(g => g.dataset.id))
const idle = () => page.waitForFunction(() => !/thinking|denkt/.test(document.querySelector('.pg-status')?.textContent ?? ''), null, { timeout: 120000 }).catch(() => {})
// The monad's notations `>>=` and `<$>` must not show anywhere (statement, goals, texts, inventory): the
// game writes `do` and `P.map f`. Checked on the visible page after each step; each place reported once.
const seen = new Set()
async function notation(where) {
  const hits = await page.evaluate(() => [...document.body.innerText.matchAll(/.{0,60}(>>=|<\$>).{0,40}/g)].map(m => m[0]))
  for (const h of hits) if (!seen.has(h)) { seen.add(h); fail(`${where}: shows "${h}"`) }
}
const port = (id, kind, i = 0) => page.locator(`${L}.pg-cport:not(.pg-cport-hit)[data-block="${id}"][data-kind="${kind}"][data-i="${i}"]`)

async function tapPalette(kind) {
  let item = page.locator(`${L}.pg-palette .pg-gate-item[data-move="${kind}"]`)
  if (!(await item.count()) || !(await item.first().isVisible())) {
    // a phone: the gates behind ＋
    await page.locator('.pg-stage-add, .pg-add-button, button:has-text("Gate")').first().click().catch(() => {})
    item = page.locator(`.pg-popover .pg-gate-item[data-move="${kind}"], .pg-pop .pg-gate-item[data-move="${kind}"]`)
  }
  await item.first().click()
  await page.waitForTimeout(120)
}

async function playCircuit(play) {
  const names = {}
  for (const st of play.split(';').map(s => s.trim()).filter(Boolean)) {
    let m
    if ((m = /^(\w+)=(\w+)$/.exec(st))) {
      const before = await ids(); await tapPalette(m[2])
      const after = await ids(); names[m[1]] = after.find(x => !before.includes(x)) ?? m[1]
    } else if ((m = /^(\w+)\.(\w+)=([\w-]+)$/.exec(st))) {
      // (a map into a field of bind, or a coin into a field of a waiting coin)
      await tapPalette((/^(p|1-p|0|1)$/.test(m[3]) ? 'dist:' : 'map:') + m[3])
    } else if ((m = /^(\w+)>(\w+)(?:\.(\d+))?$/.exec(st))) {
      await port(names[m[1]] ?? m[1], 'out').click({ force: true })
      await port(names[m[2]] ?? m[2], 'in', Number(m[3] ?? 0)).click({ force: true })
      await page.waitForTimeout(60)
    }
  }
  await page.waitForTimeout(300)
}

async function prove(lines, where) {
  const input = page.locator(`${L}.pg-proof-input textarea`)
  await input.waitFor({ timeout: 30000 }).catch(() => {})
  await idle(); await notation(`${where} start`)
  for (const line of lines) {
    // (a phone: no keyboard until ⌨ is tapped)
    if (await input.evaluate(i => i.readOnly)) await page.locator(`${L}.pg-key[aria-label="Keyboard"], ${L}.pg-key[aria-label="Tastatur"]`).first().click()
    await input.click(); await input.fill(line); await input.press('Enter')
    await page.waitForTimeout(80); await idle()
    const err = await page.locator(`${L}.pg-proof-error`).isVisible() ? await page.locator(`${L}.pg-proof-error`).innerText() : ''
    if (err) return `line "${line}": ${err.slice(0, 300)}`
    await notation(`${where} after "${line}"`)
  }
  return (await page.locator(`${L}.pg-proof-done`).count()) ? '' : 'not done after the last line'
}

for (const path of paths) {
  await page.goto(base + path + '/'); await page.waitForTimeout(800)
  const world = await page.evaluate(() => document.querySelector('.pg-level')?.dataset.world)
  const levels = (sources[world] ?? []).filter(l => !l.edition || l.edition === (withProofs ? 'main' : 'show')).filter(l => withProofs || l.kind !== 'leanonly')
  const n = await page.locator('.pg-level').count()
  console.log(`${path}: ${n} levels (${levels.length} in the source)`)
  if (n !== levels.length) fail(`${path}: ${n} levels on the page, ${levels.length} in the source`)
  for (let i = 0; i < levels.length; i++) {
    const lv = levels[i], t0 = Date.now()
    const shown = await page.evaluate(() => [...document.querySelectorAll('.pg-level')].findIndex(r => !r.hidden))
    if (shown !== i) fail(`${path} level ${i + 1}: level ${shown + 1} is shown`)
    let board = 'none', green = false
    if (lv.kind === 'circuit') {
      await notation(`${path} level ${i + 1} board`)
      await playCircuit(lv.play)
      await notation(`${path} level ${i + 1} board played`)
      board = /goals accomplished|Board solved|Ziele erreicht|Spielfeld gelöst/.test(await status()) ? 'ok' : `NOT (${await status()})`
      green = await page.locator(`${L}.pg-level-done, .pg-level-done:not([hidden])`).count() > 0
      if (board !== 'ok' || !green) fail(`${path} level ${i + 1}: board ${board}, green ${green}`)
    } else if (lv.kind === 'quiz') {
      // (a choice: first one wrong pick, then the answer; Lean must say so)
      const items = page.locator(`${L}.pg-quiz-item`)
      const wrong = lv.statements.findIndex((_, k) => !lv.answer.includes(k + 1))
      if (wrong >= 0) {
        await items.nth(wrong).click(); await page.locator(`${L}.pg-quiz-check`).click()
        await page.waitForFunction(() => !document.querySelector('.pg-level:not([hidden]) .pg-quiz-check')?.disabled, null, { timeout: 120000 })
        if (await page.locator(`${L}.pg-level-done, .pg-level-done:not([hidden])`).count()) fail(`${path} level ${i + 1}: a wrong choice is taken`)
        await items.nth(wrong).click()
      }
      for (const n of lv.answer) await items.nth(n - 1).click()
      await page.locator(`${L}.pg-quiz-check`).click()
      await page.waitForFunction(() => document.querySelector('.pg-level:not([hidden]) .pg-quiz-say'), null, { timeout: 120000 }).catch(() => {})
      green = await page.locator(`${L}.pg-level-done, .pg-level-done:not([hidden])`).count() > 0
      const says = await page.locator(`${L}.pg-quiz-say`).count()
      board = green && says === lv.statements.length ? 'ok' : `NOT (${await status()})`
      if (board !== 'ok') fail(`${path} level ${i + 1}: choice ${board}`)
    } else if (lv.kind === 'leanonly' && lv.board) {
      // (a board to fill in: a tap on a field, then the value in its choice; first every field p (wrong:
      // red, not done), then each its answer)
      // (bind: each output connected with a card below, first each with the card of the next one)
      const outs = page.locator(`${L}.pg-fill-svg .pg-coutput[data-answer]`), n = await outs.count()
      if (n) {
        const answers = []; for (let k = 0; k < n; k++) answers.push(await outs.nth(k).getAttribute('data-answer'))
        const link = async (k, v) => { await outs.nth(k).click(); await page.locator(`${L}.pg-fill-card[data-value="${v}"]`).click() }
        for (let k = 0; k < n; k++) await link(k, answers[(k + 1) % n])
        if (!(await page.locator(`${L}.pg-quiz-warn`).count())) fail(`${path} level ${i + 1}: a wrong connection is not told`)
        for (let k = 0; k < n; k++) await link(k, answers[k])
      } else {
        const fields = page.locator(`${L}.pg-fill-field`), m = await fields.count()
        const fill = async (k, v) => { await fields.nth(k).click(); await page.locator(`${L}.pg-fill-pop .pg-chip-choice[data-value="${v}"]`).click() }
        for (let k = 0; k < m; k++) await fill(k, 'p')
        if (!(await page.locator(`${L}.pg-quiz-warn`).count())) fail(`${path} level ${i + 1}: a wrong filling is not told`)
        for (let k = 0; k < m; k++) await fill(k, await fields.nth(k).getAttribute('data-answer'))
      }
      green = await page.locator(`${L}.pg-level-done, .pg-level-done:not([hidden])`).count() > 0
      board = green ? 'ok' : `NOT (${await status()})`
      if (board !== 'ok') fail(`${path} level ${i + 1}: fill ${board}`)
    } else if (lv.kind !== 'leanonly') {
      fail(`${path} level ${i + 1}: kind ${lv.kind} not played by this script`)
    }
    let proof = 'none'
    if (withProofs && lv.proof) {
      if (lv.kind !== 'leanonly' || lv.board) { await page.locator('.pg-next-button').click(); await page.waitForTimeout(400) }
      const r = await prove([...(lv.gaps ?? []), ...lv.solution], `${path} level ${i + 1}`)  // (the gaps of the statement first)
      proof = r ? `NOT: ${r}` : 'ok'
      if (r) fail(`${path} level ${i + 1}: proof ${r}`)
      // (the other solutions of the level: Start over, then each; the inventory must allow them)
      for (const [n, sol] of (lv.solutions ?? []).slice(1).entries()) {
        await page.locator(".pg-restart").click(); await page.waitForTimeout(300); await idle()
        const r2 = await prove([...(lv.gaps ?? []), ...sol], `${path} level ${i + 1} solution ${n + 2}`)
        proof += r2 ? `, solution ${n + 2} NOT: ${r2}` : `, ${n + 2} ok`
        if (r2) fail(`${path} level ${i + 1}: solution ${n + 2} ${r2}`)
      }
    }
    console.log(`  ${i + 1} ${lv.kind}: board ${board}${green ? ' (green)' : ''}, proof ${proof} (${Date.now() - t0} ms)`)
    if (i < levels.length - 1) {
      // Next: to the next level (after a proof; or from a board without a proof)
      await page.locator('.pg-next-button').click(); await page.waitForTimeout(500)
    }
  }
}
if (errors.length) console.log('PAGE ERRORS:\n' + [...new Set(errors)].join('\n'))
console.log('failures:', fails)
await browser.close()
process.exit(fails || errors.length ? 1 : 0)
