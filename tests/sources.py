"""The list of sources on the front page, level by level, from OrderAlgebra/Sources.txt, where each source is
keyed by the label of its level: its lemma name, or its `(label := "…")` (the user, 2026-12-27: the sources stay
out of the tips; the references must stay right when levels come). Also checks that the labels are unique.
   python3 tests/sources.py   (rewrites the list after "Level by level:" / "Level für Level:" in OrderAlgebra.lean;
                               tests/uses.py calls it)
A source in Sources.txt: "label: FM 5.1" (Formalising Mathematics, Section 5, Sheet 1), "MIL 2.2" (Mathematics in Lean), "Mathlib `name`",
"classic" (a classic of algebra); several with ", "."""
import re, os, glob

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
FRONT = os.path.join(ROOT, 'OrderAlgebra.lean')
LEVEL = re.compile(r'^:{3,}(leanonly|circuit|quiz)\b')
WORD = {'en': {'classic': 'a classic of algebra'}, 'de': {'classic': 'ein Klassiker der Algebra'}}

front = open(FRONT).read()
DE = dict(re.findall(r"'([^']+)': '([^']+)'", re.search(r"const DE_TITLES = \{(.*?)\n  \}",
          open(os.path.join(ROOT, 'OrderAlgebra/game.js')).read(), re.S).group(1)))
# (the worlds in the order of the front page's includes)
mods = re.findall(r'\{include 1 OrderAlgebra\.Worlds\.«([^»]+)»\}', front)

SRC = {}
for l in open(os.path.join(ROOT, 'OrderAlgebra/Sources.txt')):
    if l.strip() and not l.startswith('#'):
        k, v = l.split(':', 1); SRC[k.strip()] = v.strip()
seen = set()
worlds = []
for m in mods:
    text = open(os.path.join(ROOT, 'OrderAlgebra/Worlds', m + '.lean')).read()
    title = re.search(r'#doc \(Manual\) "([^"]+)"', text).group(1)
    n, lv, cur, lang = 0, [], None, None
    for l in text.split('\n'):
        if LEVEL.match(l):
            n += 1
            lab = re.search(r'\(label := "([^"]+)"\)', l) or re.search(r'\(lemma := "([^",]+)', l)
            assert lab, f'{m}, level {n}: no label and no lemma name'
            lab = lab.group(1).strip()
            assert lab not in seen, f'the label {lab} twice'
            seen.add(lab)
            cur = {'n': n, 'src': SRC[lab], 'en': '', 'de': ''} if lab in SRC else None
            if cur: lv.append(cur)
            lang = None; continue
        if l in (':::en', ':::de'): lang = l[3:]; continue
        if cur and lang and not cur[lang]:
            t = re.match(r'^\*([^*]+)\*', l)
            if t: cur[lang] = t.group(1).rstrip('.')
    if lv: worlds.append((title, lv))
assert not set(SRC) - seen, f'Sources.txt names labels no level has: {sorted(set(SRC) - seen)}'

def block(lang):
    r = []
    for title, lv in worlds:
        r.append(f'- *{DE.get(title, title) if lang == "de" else title}*')
        for e in lv:
            src = ', '.join(WORD[lang].get(x.strip(), x.strip()) for x in e['src'].split(','))
            r.append(f'  - Level {e["n"]}, *{e[lang]}*: {src}')
    return '\n'.join(r)

new = front
for lang, head in [('en', 'Level by level:'), ('de', 'Level für Level:')]:
    pat = re.compile(re.escape(head) + r'\n\n.*?\n(?=:::\n)', re.S)
    assert len(pat.findall(new)) == 1, head
    new = pat.sub(lambda _: head + '\n\n' + block(lang) + '\n', new)
if new != front:
    open(FRONT, 'w').write(new)
    print('sources: the front page list rewritten')
