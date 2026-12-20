#!/usr/bin/env python3
"""The full Lean statements of the inventory's theorems, for the inventory's popup (hover, long press).

Reads the names from OrderAlgebra/game.js (INVENTORY, kind rule or lemma), asks Lean `#check name` for each
in the rules' context (Lean/Rules.lean, base `import Mathlib`; for the names Lean does not know there, the world Group Axioms' Lean/WeakGroup.lean), and
writes them into game.js between `// LEAN_SIGS begin` and `// LEAN_SIGS end`. A name Lean does not
know (a rule of another branch) is left out; its popup shows the short form `sig`.
Usage: python3 tests/sigs.py [journal]   (default ~/Code/lean/journal)
"""
import json, re, subprocess, sys, tempfile
from pathlib import Path

FILTER = re.compile(r'Finset\.filter (\w+) (\w+|\{[^{}]*\}|\((?:[^()]|\([^()]*\))*\))')
def filter_notation(t):
    """Finset.filter p s as the goals show it: {x ∈ s | p x}, over all points {x | p x} (innermost first;
    the bound name a, or x, y if the statement has an a)."""
    while True:
        def rep(m):
            s = m.group(2)
            if s.startswith('(') and s.endswith(')'): s = s[1:-1]
            x = next(v for v in ('a', 'x', 'y', 'z') if not re.search(r'(?<![\w.])' + v + r'(?![\w])', m.group(0)))
            return '{' + x + ' | ' + m.group(1) + ' ' + x + '}' if s in ('univ', 'Finset.univ') else '{' + x + ' ∈ ' + s + ' | ' + m.group(1) + ' ' + x + '}'
        t2 = FILTER.sub(rep, t, count=1)
        if t2 == t: return t
        t = t2

here = Path(__file__).resolve().parent.parent
journal = Path(sys.argv[1] if len(sys.argv) > 1 else Path.home() / 'Code/lean/journal')
js = (here / 'OrderAlgebra/game.js').read_text()
names = list(dict.fromkeys(re.findall(r"\{ name: '([^']+)', kind: '(?:rule|lemma)'", js) + re.findall(r'\{ name: "([^"]+)", kind: \'(?:rule|lemma)\'', js)))
names = [n for n in names if not re.match(r'^([a-z]|\(.*\))\.\d', n)]  # (p.2: the proof of a variable, no theorem)
def run(head, tail, names):
    """`#check` each name after `head` (a context), and its statement as one line."""
    lines = ['import Mathlib'] + head.splitlines()
    first = len(lines) + 1
    lines += ['set_option pp.universes false', 'set_option pp.mvars false', 'set_option pp.coercions.types true'] + [f'#check {n}' for n in names] + [tail]
    with tempfile.NamedTemporaryFile('w', suffix='.lean', delete=False) as f:
        f.write('\n'.join(lines))
    out = subprocess.run(['lake', 'env', 'lean', '--json', f.name], cwd=journal, capture_output=True, text=True).stdout
    sigs = {}
    for l in out.splitlines():
        try: m = json.loads(l)
        except ValueError: continue
        i = m['pos']['line'] - first - 3  # (after the three set_option lines)
        if m['severity'] == 'information' and 0 <= i < len(names):
            t = re.sub(r'\s+', ' ', m['data']).strip()
            t = re.sub(r'^(OrderAlgebra|WeakGroup)\.', '', re.sub(r'^(\S+?)\.\{[^}]*\}', r'\1', t))
            sigs[names[i]] = 'theorem ' + names[i] + ' ' + t.split(' ', 1)[1]  # (named as the player writes it)
    return sigs


rules = (here / 'Lean/Rules.lean').read_text()
head, sep, tail = rules.rpartition('end OrderAlgebra')
sigs = run(head, sep + tail, names)
# (the names of the world Group Axioms that Mathlib does not have: in its own context, which ends in its namespace)
rest = [n for n in names if n not in sigs]
if rest: sigs.update(run((here / 'Lean/WeakGroup.lean').read_text(), '', rest))
missing = [n for n in names if n not in sigs]
if missing: print('not known to Lean here:', ', '.join(missing), file=sys.stderr)
block = '// LEAN_SIGS begin (written by tests/sigs.py)\n  const LEAN_SIGS = ' + json.dumps(sigs, ensure_ascii=False, indent=0).replace('\n', '\n    ') + '\n  // LEAN_SIGS end'
js2, n = re.subn(r'// LEAN_SIGS begin.*?// LEAN_SIGS end', lambda _: block, js, flags=re.S)
if not n: sys.exit('no LEAN_SIGS markers in game.js')
(here / 'OrderAlgebra/game.js').write_text(js2)
print(f'{len(sigs)} statements')
