"""The picture of the game (its tile on the start page of the site): orders on the left, algebra on the
right. Left the Hasse diagram of the subsets of {1, 2, 3} (a complete lattice, ∅ = ⊥ at the bottom);
right the table of the Klein four-group (each element its own inverse: the boss of the world Groups).
Writes OrderAlgebra/img/ag-image.svg (1000 × 400, the shape of a tile):

    python3 tools/ag-image/make.py
"""
from pathlib import Path

W, H = 1000, 400
NAVY, ACCENT, LINE, PAPER = '#2b3a55', '#3f5378', '#c5ccd9', '#fcfbfc'
SERIF = 'font-family="Georgia, serif"'

parts = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}">',
         '<!-- a Hasse diagram and a group table (tools/ag-image/make.py) -->',
         f'<rect width="{W}" height="{H}" fill="{PAPER}"/>']

# the Hasse diagram: the subsets of {1, 2, 3}, by size from the bottom
CX, DX = 290, 120
rows = {0: 345, 1: 250, 2: 150, 3: 55}
sets = [(), (1,), (2,), (3,), (1, 2), (1, 3), (2, 3), (1, 2, 3)]
pos = {}
for s in sets:
    same = [t for t in sets if len(t) == len(s)]
    i = same.index(s)
    pos[s] = (CX + (i - (len(same) - 1) / 2) * DX * (1.45 if len(same) == 3 else 1), rows[len(s)])
for s in sets:
    for t in sets:
        if len(t) == len(s) + 1 and set(s) <= set(t):
            (x1, y1), (x2, y2) = pos[s], pos[t]
            parts.append(f'<line x1="{x1:.1f}" y1="{y1}" x2="{x2:.1f}" y2="{y2}" stroke="{ACCENT}" stroke-opacity="0.55" stroke-width="2.4"/>')
for s in sets:
    x, y = pos[s]
    label = '∅' if not s else '{' + ', '.join(map(str, s)) + '}'
    w = 30 + 15 * max(len(s) * 2 - 1, 1)
    parts.append(f'<rect x="{x - w / 2:.1f}" y="{y - 19}" width="{w}" height="38" rx="19" fill="white" stroke="{NAVY}" stroke-width="2"/>')
    parts.append(f'<text x="{x:.1f}" y="{y + 7}" text-anchor="middle" {SERIF} font-size="21" fill="{NAVY}">{label}</text>')
parts.append(f'<text x="{CX - 235}" y="{rows[3] + 8}" {SERIF} font-size="24" fill="{ACCENT}">⊤</text>')
parts.append(f'<text x="{CX - 235}" y="{rows[0] + 8}" {SERIF} font-size="24" fill="{ACCENT}">⊥</text>')

# the table of the Klein four-group {e, a, b, c}
names = ['e', 'a', 'b', 'c']
mul = lambda i, j: i ^ j
shade = ['0.06', '0.24', '0.62', '0.86']
TX, TY, C = 650, 38, 64
parts.append(f'<text x="{TX + C / 2}" y="{TY + C / 2 + 9}" text-anchor="middle" {SERIF} font-size="26" fill="{NAVY}">·</text>')
for k, n in enumerate(names):
    parts.append(f'<text x="{TX + (k + 1.5) * C}" y="{TY + C / 2 + 9}" text-anchor="middle" {SERIF} font-style="italic" font-size="24" fill="{NAVY}">{n}</text>')
    parts.append(f'<text x="{TX + C / 2}" y="{TY + (k + 1.5) * C + 9}" text-anchor="middle" {SERIF} font-style="italic" font-size="24" fill="{NAVY}">{n}</text>')
for i in range(4):
    for j in range(4):
        m = mul(i, j)
        x, y = TX + (j + 1) * C, TY + (i + 1) * C
        parts.append(f'<rect x="{x}" y="{y}" width="{C}" height="{C}" fill="{ACCENT}" fill-opacity="{shade[m]}" stroke="{LINE}" stroke-width="1.5"/>')
        fill = 'white' if m >= 2 else NAVY
        parts.append(f'<text x="{x + C / 2}" y="{y + C / 2 + 8}" text-anchor="middle" {SERIF} font-style="italic" font-size="23" fill="{fill}">{names[m]}</text>')
parts.append(f'<rect x="{TX + C}" y="{TY + C}" width="{4 * C}" height="{4 * C}" fill="none" stroke="{NAVY}" stroke-width="2"/>')
parts.append('</svg>')
out = Path(__file__).resolve().parents[2] / 'OrderAlgebra/img/ag-image.svg'
out.write_text('\n'.join(parts) + '\n')
print(out, out.stat().st_size, 'bytes')
