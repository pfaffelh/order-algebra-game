"""Writes `(uses := "…")` into every level that has a `:::solution`: the theorems (rules and lemmas of
the inventory in game.js) that the level shows, and the tactics of its solutions. The game shows only
these theorems in the level (and allows only them), and in a world only the tactics that its levels use
(all levels of the world together, quizzes too) and the ones always kept (rfl, exact, rw, cases, ring,
once earned). See INVENTORY.md.

The theorems shown (since 2026-12-07, the user: the inventory should also hold statements that sound
right, so that the player picks what is needed):
1. those that a solution of the level uses (all its `:::solution` blocks);
2. their natural partners (PAIRS: `Ber_true` with `Ber_false`, …), when earned;
3. up to EXTRA more from the inventory, when earned, in this order:
   a. shown in the level before (in this world) and of a family the solutions use (no big jumps);
   b. proved in the two levels before (in this world): what was just proved sounds right;
   c. of a family the solutions use (FAMILIES: `dirac_…`, `map_…`, the rules of `+`, …), the latest first;
   d. shown in the level before (in this world);
4. by hand: `+name` in `uses` (kept, like `-name`, which takes a theorem or tactic away).
A level whose `uses` was set by hand keeps it: mark it with `(uses := "!…")`.
    python3 tests/uses.py            (all worlds, in the order of OrderAlgebra.lean)"""
import re, pathlib
root = pathlib.Path(__file__).resolve().parent.parent
js = (root / 'OrderAlgebra/game.js').read_text()
tactics = set(re.findall(r"\{ name: '([^']+)', kind: 'tactic'", js)) | set(re.findall(r'\{ name: "([^"]+)", kind: \'tactic\'', js))
theorems = set(n.replace("\\'", "'") for n in re.findall(r"\{ name: '((?:[^'\\]|\\.)+)', kind: '(?:rule|lemma)'", js)) | set(re.findall(r'\{ name: "([^"]+)", kind: \'(?:rule|lemma)\'', js))
EXTRA = 4
# Not shown as extras in a world (the user, 2026-12-11: the theorems on iidSequence are no help in Hypergeometric)
sigs = dict(re.findall(r"\{ name: '([^']+)', kind: '(?:rule|lemma)', sig: '((?:[^'\\]|\\.)*)'", js))
_seq = {t for t, g in sigs.items() if 'iidSequence' in g}
NOT_EXTRA = {}
# Only where the statement speaks of it (the user, 2026-12-28: bad_mul is no use outside the bad group's levels)
# The type of a field, for Lean's dot after it: gi.gc.l_u_le
FIELD_TYPE = {'GaloisInsertion.gc': 'GaloisConnection'}
ONLY_WITH = {'bad_mul': 'BadGroup', 'bad_exists': 'BadGroup'}
# (and a theorem Nat.… only where the statement has ℕ: Nat.add_right_cancel in a ring misleads, as it holds there too, the user 2026-12-29)
# The natural partners of a theorem: shown with it (when earned)
PAIRS = [("eq_sub_of_add_eq'", 'eq_sub_of_add_eq'), ('le_sup_left', 'le_sup_right'), ('inf_le_left', 'inf_le_right'), ('sup_le', 'le_inf'), ('bot_le', 'le_top'),
         ('le_sSup', 'sSup_le'), ('sInf_le', 'le_sInf'), ('mul_mem', 'inv_mem'), ('Or.inl', 'Or.inr'),
         ('Subgroup.mem_bot', 'Subgroup.mem_top'), ('Set.mem_image', 'Set.mem_preimage'), ('Subgroup.mem_map', 'Subgroup.mem_comap'),
         ('GaloisConnection.le_u_l', 'GaloisConnection.l_u_le'), ('GaloisConnection.monotone_l', 'GaloisConnection.monotone_u'),
         ('pow_zero', 'pow_succ'), ('mul_add', 'add_mul'), ('mul_zero', 'zero_mul'), ('add_zero', 'zero_add')]
partners = {}
for a, b in PAIRS: partners.setdefault(a, []).append(b); partners.setdefault(b, []).append(a)
# The families: statements about the same thing (the first pattern that matches)
FAMILIES = [('lfp', r'lfp'), ('gfp', r'gfp'), ('galois', r'GaloisConnection|gc_|image'), ('subgroup', r'Subgroup|_mem|ker_'),
            ('hom', r'^map_|MonoidHom'), ('sup', r'sup|Sup'), ('inf', r'inf|Inf'), ('order', r'le_|Monotone|Antitone|monotone'),
            ('ring', r'add|neg|zero|sub_'), ('group', r'mul|inv|one')]
def family(t):
    for k, p in FAMILIES:
        m = re.search(p, t)
        if m: return k + ':' + m.group(1) if k == 'game' else k
    return None

def names(s): return [x.strip() for x in s.split(',') if x.strip()]
def attr(h, k):
    m = re.search(r'\(%s := "([^"]*)"\)' % k, h)
    return m.group(1) if m else None

# The levels, in the order of the game (OrderAlgebra.lean)
order = re.findall(r'\{include 1 OrderAlgebra\.Worlds\.«([^»]+)»\}', (root / 'OrderAlgebra.lean').read_text())
files = {w: root / f'OrderAlgebra/Worlds/{w}.lean' for w in order}
texts = {w: files[w].read_text().split('\n') for w in order}
levels = []
for w in order:
    lines = texts[w]; i = 0
    while i < len(lines):
        m = re.match(r'^(::::+)(circuit|leanonly|quiz) ', lines[i])
        if m:
            end = next(j for j in range(i + 1, len(lines)) if lines[j] == m.group(1))
            h = lines[i]; kind = m.group(2)
            if kind == 'circuit':
                group = 'bool' if not attr(h, 'coins') else ('chance.' + attr(h, 'route') if attr(h, 'route') else 'chance')
            else:
                group = attr(h, 'group') or ('chance' if kind == 'leanonly' else 'bool')
            body = lines[i + 1:end]; sol = []
            for j, b in enumerate(body):
                if b == ':::solution':
                    k = j + 2
                    while body[k] != '```': sol.append(body[k]); k += 1
            levels.append(dict(world=w, line=i, kind=kind, group=group, new=names(attr(h, 'new') or ''),
                               lemma=names(attr(h, 'lemma') or ''), sol='\n'.join(sol), has_sol=':::solution' in body,
                               old=names(attr(h, 'uses') or ''), hand=(attr(h, 'uses') or '').startswith('!'), proof=attr(h, 'proof') or ''))
            i = end
        i += 1

def in_group(lg, mg): return lg == mg or mg.startswith(lg + '.') or (lg == 'bool' and mg.startswith('chance'))

changed = {}
stats = []
prev_shown = {}  # world → what the level before showed
recent_lemmas = {}  # world → the lemmas of the levels before, latest last
for n, L in enumerate(levels):
    w = L['world']
    # what was earned before this level (with the place where it came: later is more recent), and what is new here
    earned = {}
    for k, l in enumerate(levels[:n]):
        if in_group(l['group'], L['group']):
            for x in l['new'] + l['lemma']: earned[x] = k
    for x in L['new']: earned[x] = n
    if L['kind'] != 'quiz' and L['has_sol'] and not L['hand']:
        text = L['sol']
        used = []
        # (Lean's dot after a hypothesis of the statement, gi.gc.l_u_le with gi : GaloisInsertion l u: the theorems
        # GaloisInsertion.gc and, by the type of that field, GaloisConnection.l_u_le; they were missed, 2026-12-29)
        btype = {n: m.group(2) for m in re.finditer(r"\(([^():]+?) : ([A-Z][\w.]*)", L['proof']) for n in m.group(1).split()}
        for t in re.findall(r"[A-Za-z_][\w'₀-₉]*(?:\.[A-Za-z_][\w'₀-₉]*)+", text):
            ps = t.split('.')
            if ps[0] not in btype: continue
            ty = btype[ps[0]]
            for q in ps[1:]:
                if f'{ty}.{q}' not in theorems: break
                if f'{ty}.{q}' not in used: used.append(f'{ty}.{q}')
                ty = FIELD_TYPE.get(f'{ty}.{q}')
                if not ty: break
        for t in re.findall(r"[A-Za-z_][\w.'₀-₉]*", text):
            # (a rule with a dot after it, le_bot_iff.mp h or foo.symm: the rule; it was missed, 2026-12-26)
            while t not in theorems and '.' in t: t = t.rsplit('.', 1)[0]
            if t in theorems and t not in used: used.append(t)
        shown = list(used)
        for t in used:
            for u in partners.get(t, []):
                if u in earned and u not in shown: shown.append(u)
        taken = [x[1:] for x in L['old'] if x.startswith('-') and x != '-']
        hand = [x[1:] for x in L['old'] if x.startswith('+')]
        fams = {family(t) for t in shown} - {None}
        cand = [t for t in earned if t in theorems and t not in shown and t not in taken and t not in hand and t not in NOT_EXTRA.get(w, set()) and ONLY_WITH.get(t, '') in L['proof'] and (not t.startswith('Nat.') or 'ℕ' in L['proof'])]
        before = prev_shown.get(w, set())
        lemmas2 = recent_lemmas.get(w, [])[-2:]
        lemmas2 = [x for l in lemmas2 for x in l]
        def rank(t):
            fam = family(t) in fams
            if t in before and fam: r = 0
            elif t in lemmas2: r = 1
            elif fam: r = 2
            elif t in before: r = 3
            else: return None
            return (r, -earned[t])
        extra = sorted((t for t in cand if rank(t) is not None), key=rank)[:EXTRA]
        shown += extra
        tacs = [t for t in sorted(tactics) if (t in text if t == '<;>' else re.search(r"(?<![\w.'])" + re.escape(t) + r"(?![\w.'])", text))]
        out = shown + tacs + ['-' + x for x in taken] + ['+' + x for x in hand]
        prev_shown[w] = set(shown) | set(hand)
        stats.append((w, n, len(used), len(shown) - len(used), extra))
        lines = texts[w]; h = lines[L['line']]
        new = re.sub(r' \(uses := "[^"]*"\)', '', h) + (f' (uses := "{", ".join(out)}")' if out else ' (uses := "-")')
        if new != h: lines[L['line']] = new; changed[w] = changed.get(w, 0) + 1
    if L['lemma']: recent_lemmas.setdefault(w, []).append(L['lemma'])
import sys
if '-v' in sys.argv:
    for w, n, u, e, x in stats: print(f'{w:22} {n:4} uses {u:2} +{e} {", ".join(x)}')
for w, c in changed.items():
    files[w].write_text('\n'.join(texts[w])); print(w, c)

import tips_lexicon; tips_lexicon.main()

# (the sources on the front page, level by level, by the labels of the levels)
import subprocess, sys; subprocess.run([sys.executable, str(pathlib.Path(__file__).with_name("sources.py"))], check=True)
