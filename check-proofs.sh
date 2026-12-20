#!/bin/sh
# Checks the Lean side of the game against Mathlib and the journal's unbundled discrete measures:
# * Lean/Rules.lean and Lean/World*.lean: the contexts (the rules of the proofs and of the boards);
# * the solutions of the levels (`:::solution` in OrderAlgebra/Worlds/*.lean), as a player types them,
#   each in the rules of its level;
# each with `import $BASE` in front (default Mathlib), as the bridge loads them.
# Usage: ./check-proofs.sh [journal]   (default ~/Code/lean/journal); KEEPGOING=1: all files, not
# only up to the first that fails.
set -e
here=$(cd "$(dirname "$0")" && pwd)
project=${1:-$HOME/Code/lean/journal}
cd "$project"
tmp=$(mktemp -d)
export BASE=${BASE:-Mathlib}
failed=0
for f in "$here"/Lean/*.lean; do
  echo "checking the rules $(basename "$f")"
  { echo "import $BASE"; cat "$f"; } > "$tmp/$(basename "$f")"
  lake env lean "$tmp/$(basename "$f")"
done
# the solutions of the levels (`:::solution`, read by tests/levels.py), each world in the rules of
# its levels, as a player types them
python3 -I "$here/tests/levels.py" > "$tmp/levels.json"
python3 -I - "$tmp" "$here" <<'PY'
import json, os, re, sys
from pathlib import Path
tmp, here = Path(sys.argv[1]), Path(sys.argv[2])
files = {}
# the game's simp (see SIMP_ITEMS in OrderAlgebra/game.js): simp only with its rules, all of them but those
# new in the level (the game also leaves out those not yet in the inventory: the playthrough checks that)
js = (here / 'OrderAlgebra' / 'game.js').read_text()
simp_all = [n for k in ('SIMP_ITEMS', 'SIMP_ALWAYS') for n in re.findall(r"'([^']+)'", re.search(k + r' = \[(.*?)\]', js, re.S).group(1))]
simp_world = {w: re.findall(r"'([^']+)'", rs) for w, rs in re.findall(r"'([^']+)': \[([^\]]*)\]", re.search(r'SIMP_WORLD = \{(.*?)\}\n', js, re.S).group(1))}
def to_lean(line, new, world=''):
    rules = [n for n in simp_all if n not in new] + simp_world.get(world, [])
    # (and the game's push_cast, which closes a goal that became x = x)
    return '<;>'.join(re.sub(r'^(\s*)push_cast\s*$', r'\1push_cast [eq_self_iff_true] ', re.sub(r'^(\s*)simp(?:\s*\[(.*)\])?(\s+at\s.*?)?\s*$', lambda m: m.group(1) + 'simp only [' + ', '.join(rules + ([m.group(2)] if m.group(2) else []) + ['Nat.reduceAdd', 'Nat.reduceBEq']) + ']' + (m.group(3) or '') + ' ', p)) for p in line.split('<;>'))
NORM = {'01-Orders': 'try dsimp only'}
allw = json.loads((tmp / 'levels.json').read_text())
# (the lemmas a player proves in a level: before it, the game's simp does not have them)
order = [n.strip() for lv in allw.values() for l in lv for n in (l.get('lemma') or '').split(',') if n.strip()]
pos = 0
for world, levels in allw.items():
    for l in levels:
        mine = [n.strip() for n in (l.get('lemma') or '').split(',') if n.strip()]
        later = order[pos:]
        pos += len(mine)
        l['new'] = list(l['new']) + later
        if l['kind'] == 'quiz':
            # (a choice: the tactic proves the statements of the answer, and no other)
            key = (world.split('.')[-1], l['context'])
            for i, s in enumerate(l['statements']):
                # (the game's simp here with all its rules: the playthrough checks the level's inventory)
                t = to_lean(l['tactic'], l['new'], world)
                if i + 1 in l['answer']: files.setdefault(key, []).append(f"example {s} := by\n  {t}\n")
                else: files.setdefault(key, []).append(f"example {s} := by\n  fail_if_success ({t}; done)\n  exact quizNotProved\n")
        if l['proof']:
            key = (world.split('.')[-1], l['context'])
            # (every solution of the level, not only the first)
            # (the other solutions with a line after the goals are closed skipped: the game's simp has
            # only the rules of the inventory, simp here all of them, so it may close a goal earlier)
            # (the worlds the game normalises after each line, as NORM_WORLDS in game.js)
            norm = NORM.get(world.split('.')[-1])
            tl = lambda x: f"({to_lean(x, l['new'], world)}) <;> {norm}" if norm and x.strip() else to_lean(x, l['new'], world)
            for i, sol in enumerate(l.get('solutions') or [l['solution']]):
                body = '\n'.join('  ' + (tl(x) if i == 0 else f"first | done | ({tl(x)})") for x in sol) or '  sorry'
                files.setdefault(key, []).append(f"example {l['proof']} := by\n{body}\n")
for (world, context), exs in files.items():
    name = f"Solutions{world}-{Path(context).stem}.lean"
    (tmp / name).write_text('import ' + os.environ['BASE'] + '\n' + (here / context).read_text() + '\n' + "axiom quizNotProved {p : Prop} : p\n" + '\n'.join(exs))
PY
for f in "$tmp"/Solutions*.lean; do
  echo "checking the solutions $(basename "$f")"
  out=$(lake env lean "$f" 2>&1) || { echo "$out"; failed=1; [ -n "$KEEPGOING" ] && continue; exit 1; }
  if echo "$out" | grep -q "declaration uses 'sorry'"; then echo "$out"; echo "a level without a solution"; exit 1; fi
done
if [ -n "$KEEPTMP" ]; then echo "files in $tmp"; else rm -r "$tmp"; fi
[ "$failed" = 0 ] || { echo "some failed"; exit 1; }
echo "all checked"
