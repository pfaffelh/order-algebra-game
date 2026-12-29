"""All texts of the game on one page, to search in (the user, 2026-12-16): after the lexicon of the
rules (`::::lexicon`), the texts of each world: its intro, and per level its text and its tips, in EN
and DE. Written into OrderAlgebra/Lexicon.lean (everything after `::::lexicon` is generated); run after a
change of a text (tests/uses.py runs it at its end):

    python3 tests/tips_lexicon.py
"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WORLDS = ROOT / 'OrderAlgebra/Worlds'
LEXICON = ROOT / 'OrderAlgebra/Lexicon.lean'
MARK = '::::lexicon\n::::\n'
LEVEL = re.compile(r'^(:{4,5})(leanonly|circuit|quiz)\b')


def de_titles():
    js = (ROOT / 'OrderAlgebra/game.js').read_text()
    block = js[js.index('const DE_TITLES = {'):]
    block = block[:block.index('\n  }')]
    return {a: b.replace('\\u00AD', '') for a, b in re.findall(r"'([^']+)': '([^']+)'", block)}


def blocks(lines):
    """The parts of a level or a hint: ('en'|'de'|'code', text), skipping solutions."""
    out, i = [], 0
    while i < len(lines):
        l = lines[i]
        if l in (':::en', ':::de', ':::proofen', ':::proofde'):
            j = lines.index(':::', i + 1)
            out.append((l[-2:], '\n'.join(lines[i + 1:j]).strip()))
            i = j + 1
        elif l == ':::solution':
            i = lines.index(':::', i + 1) + 1
        elif l.startswith('```'):
            j = next(k for k in range(i + 1, len(lines)) if lines[k].startswith('```'))
            out.append(('code', '\n'.join(lines[i:j + 1])))
            i = j + 1
        else:
            i += 1
    return out


def split(body):
    """A level's lines: its own parts and its tips (anchor, parts); a tip `none` has no text."""
    own, tips, i = [], [], 0
    while i < len(body):
        m = re.match(r'^(:{4,5})hint \(anchor := "([^"]*)"\)', body[i])
        if m:
            j = body.index(m.group(1), i + 1)
            tips.append((m.group(2), blocks(body[i + 1:j])))
            i = j + 1
        else:
            own.append(body[i])
            i += 1
    return blocks(own), tips


def para(lang, text):
    return f':::{lang}\n{text}\n:::\n'


def world(f, de):
    s = f.read_text()
    raw = re.search(r'#doc \(Manual\) "(.*)" =>', s).group(1)
    title, shown = raw.replace('\\\\', ''), raw.replace('\\\\', '\\')   # (the markup keeps \[ for a bracket)
    lines = s.split('\n')
    starts = [k for k, l in enumerate(lines) if LEVEL.match(l)]
    out = [para('en', f'*World {shown}*'), para('de', f'*Welt {de.get(title, shown)}*')]
    head = lines[:starts[0]] if starts else lines
    _, intro = split(head)
    for anchor, parts in intro:
        if anchor == 'intro':
            out += [para(k, t) if k != 'code' else t + '\n' for k, t in parts]
    for n, a in enumerate(starts, 1):
        b = starts[n] if n < len(starts) else len(lines)
        fence = LEVEL.match(lines[a]).group(1)
        body = lines[a + 1:b]
        # (the level ends at its closing fence)
        if fence in body:
            body = body[:len(body) - body[::-1].index(fence) - 1]
        own, tips = split(body)
        texts = {'en': [t for k, t in own if k == 'en'], 'de': [t for k, t in own if k == 'de']}
        for lang, word in (('en', 'Level'), ('de', 'Level')):
            first = f'*{word} {n}.* ' + ' '.join(texts[lang][:1])
            out.append(para(lang, '\n\n'.join([first.strip()] + texts[lang][1:])))
        for anchor, parts in tips:
            if not parts or anchor == "solved":   # (the closing text of the game is no tip)
                continue
            out += [para(k, '- ' + t.replace('\n', '\n  ') if '```' not in t else t) if k != 'code' else t + '\n'
                    for k, t in parts]
    return out


def long_code_lines(limit=72):
    """Lines of the code boxes in the texts longer than `limit` characters (the user, 2026-12-16: the
    boxes must not run over); solutions are not shown, so they do not count."""
    for f in sorted(WORLDS.glob('*.lean')):
        lines, i, sol = f.read_text().split('\n'), 0, False
        while i < len(lines):
            if lines[i] == ':::solution':
                sol = True
            if lines[i].startswith('```'):
                j = next(k for k in range(i + 1, len(lines)) if lines[k].startswith('```'))
                if not sol:
                    for k in range(i + 1, j):
                        if len(lines[k]) > limit:
                            print(f'code box line too long ({len(lines[k])} > {limit}): {f.name}:{k + 1}')
                sol, i = False, j + 1
                continue
            i += 1


def main():
    long_code_lines()
    de = de_titles()
    s = LEXICON.read_text()
    assert s.count(MARK) == 1, 'the mark ::::lexicon of OrderAlgebra/Lexicon.lean'
    head = s[:s.index(MARK) + len(MARK)]
    out = [para('en', '*All texts of the game*, world by world: the intro of each world, the text of each level and '
                      'its tips. To search in (Ctrl+F).'),
           para('de', '*Alle Texte des Spiels*, Welt für Welt: die Einführung jeder Welt, der Text jedes Levels und '
                      'seine Tipps. Zum Durchsuchen (Strg+F).')]
    for f in sorted(WORLDS.glob('*.lean')):
        out += world(f, de)
    new = head + '\n' + '\n'.join(out)
    if new != s:
        LEXICON.write_text(new)
        print('Lexicon: the texts of the game written')


if __name__ == '__main__':
    main()
