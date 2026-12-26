"""The levels of the game, read from their sources (`OrderAlgebra/Worlds/*.lean`), for the tests: for
each world (its module, as in `data-world` of its levels) its levels in order, each with its kind,
the edition it is for (`main`, `show`, or none: both), the moves that solve its board (`play`), its
statement (`proof`), its solution (`:::solution`, line by line) and the file of its rules.

    python3 -I tests/levels.py          (JSON on stdout)
"""
import json, re, sys
from pathlib import Path

here = Path(__file__).resolve().parent.parent
HEAD = re.compile(r'^(::::+)(circuit|leanonly|quiz) ')
# the rules the proofs of a kind of level are checked in, when the level names none
CONTEXT = {'circuit': ('context', 'Lean/WorldBool.lean'), 'leanonly': ('context', 'Lean/Rules.lean'),
           'quiz': ('context', 'Lean/WorldBool.lean')}


def attr(line, k):
    m = re.search(r'\(' + k + r' := "((?:[^"\\]|\\.)*)"\)', line)
    return re.sub(r'\\(.)', r'\1', m.group(1)) if m else None


def levels_of(path):
    lines, out, edition = path.read_text().split('\n'), [], None
    i = 0
    while i < len(lines):
        l = lines[i]
        if l.startswith(':::::only'):
            edition = attr(l, 'edition')
        elif l == ':::::':
            edition = None
        elif HEAD.match(l):
            fence, kind = HEAD.match(l).groups()
            end = next(j for j in range(i + 1, len(lines)) if lines[j] == fence)
            body = lines[i + 1:end]
            # (a level may have several solutions, one `:::solution` each: the first is the one played)
            solutions = []
            for j, b in enumerate(body):
                if b == ':::solution':
                    k = j + 2                               # after the opening ```
                    solutions.append(body[k:body.index('```', k)])
            solution = solutions[0] if solutions else []
            key, default = CONTEXT[kind]
            out.append({'kind': kind, 'edition': edition, 'play': attr(l, 'play') or '', 'start': attr(l, 'start') or '',
                        # (gaps ⟦…⟧: Lean gets the statement filled as meant; the filling, for the playthrough)
                        # (⟦!x ‖ x, !x, false⟧: what is meant, before ‖; in parentheses only with a blank: ⟦⊆ ‖ ⊆, =, ⊇⟧ is a
                        # relation, (⊆) would not parse)
                        'proof': re.sub(r'⟦([^⟧‖]*)(‖[^⟧]*)?⟧', lambda m: ('(' + m.group(1).strip() + ')') if ' ' in m.group(1).strip() else m.group(1).strip(), attr(l, 'proof')) if attr(l, 'proof') else None,
                        'gaps': [g.strip() for g in re.findall(r'⟦([^⟧‖]*)(?:‖[^⟧]*)?⟧', attr(l, 'proof') or '')],
                        'lemma': attr(l, 'lemma'), 'board': attr(l, 'board') or '', 'solution': solution, 'solutions': solutions,
                        'new': [x.strip() for x in (attr(l, 'new') or '').split(',') if x.strip()],
                        # (a choice: the statements, the tactic, the numbers of those it proves)
                        'tactic': attr(l, 'tactic'), 'statements': [s.strip() for s in (attr(l, 'statements') or '').split(';;') if s.strip()],
                        'answer': [int(n) for n in re.findall(r'\d+', attr(l, 'answer') or '')],
                        'context': attr(l, key) or default})
            i = end
        i += 1
    return out


def worlds():
    return {'OrderAlgebra.Worlds.' + p.stem: levels_of(p) for p in sorted((here / 'OrderAlgebra' / 'Worlds').glob('*.lean'))}


if __name__ == '__main__':
    json.dump(worlds(), sys.stdout, ensure_ascii=False, indent=1)
