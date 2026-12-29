# Orders and Algebra

Online at https://lean.mathematik.uni-freiburg.de/ag/ (the branch `main`).

A Lean game about sets and functions, orders, lattices and the algebraic hierarchy. Both are axiomatic: a few rules are
given, everything else is derived. In this game the player derives it: each lemma proved goes into
the inventory, under the name it has in Mathlib, and later levels build on it. The game assumes the
tactics of the Natural Number Game.

The machinery (a static [Verso](https://github.com/leanprover/verso) site, `OrderAlgebra/game.js` for
the stage, `server/bridge.py` with a pool of [Lean REPLs](https://github.com/leanprover-community/repl))
is copied from the [Filter Game](https://github.com/pfaffelh/filter-game), which has it from the
[Probability Game](https://github.com/pfaffelh/probability-game); the README there explains it. The
Lean base is all of Mathlib (`import Mathlib`). The rules of the game are in `Lean/Rules.lean`. The
world *Group Axioms* has its own context, `Lean/WeakGroup.lean`, whose levels are proved in the
namespace `WeakGroup`.

## Worlds

| # | World | Levels | Boss |
|---|---|---|---|
| S | Sets | 19 | a union of intervals: `⋃ n, [0, n] = [0, ∞)` |
| F | Functions | 19 | the preimage of the image, with a property of f |
| 1 | Orders | 13 | a closure operator: a ≤ f b ↔ f a ≤ f b |
| 2 | Lattices | 13 | distributive one way, so the other way too |
| 3 | Complete Lattices | 13 | Knaster–Tarski: `f (lfp f) = lfp f` |
| 4 | Galois Connections | 12 | `l` keeps suprema; the image of a union |
| 4b | Galois Insertions | 8 | `l (sSup (u '' s)) = sSup s`: suprema above, from below |
| 5 | Group Axioms | 7 | a weak group is a group |
| 6 | Groups | 8 | `g * g = 1` for all `g` makes a group commutative (then the tactic `group`) |
| 7 | Homomorphisms | 7 | injective exactly when the kernel is trivial |
| 8 | Subgroups | 17 | a union of two subgroups closed under `*`: one contains the other |
| 9 | Rings | 14 | a Boolean ring is commutative (`ring` on the way) |
| 10 | Fields and Ideals | 10 | a field has only the ideals `⊥` and `⊤` |
| 11 | The Chinese Remainder Theorem | 9 | coprime ideals: every pair of remainders comes from one element, unique up to I ⊓ J |

## Sources

The levels taken from these sources are listed on the front page, under *Sources* (an expandable). The list is
written by `tests/sources.py` from `OrderAlgebra/Sources.txt`, where each source is keyed by the label of its level
(its lemma name, or its `(label := "…")`; `tests/uses.py` runs it):

- *Formalising Mathematics 2025* by Bhavik Mehta and Kevin Buzzard, Imperial College London,
  https://github.com/b-mehta/formalising-mathematics-notes (folder `FormalisingMathematics2025`,
  Section 5 *Groups*, Section 6 *Orderings and Lattices*, Section 7 *Subgroups and Homomorphisms*;
  version 643fa2b of 27 March 2025). The files carry the header "Released under Apache 2.0 license".
  From there: the weak group and the bad group (Section 5, Sheet 2), computing in groups and the boss of
  *Groups* (Section 5, Sheet 1), homomorphisms (Section 5, Sheet 3; Section 7, Sheet 2), lattices and
  complete lattices (Section 6, Sheets 1 to 4), subgroups (Section 7, Sheet 1).
- *Mathematics in Lean* by Jeremy Avigad and Patrick Massot,
  https://github.com/leanprover-community/mathematics_in_lean (Apache 2.0; version cff0128 of
  28 October 2026). From there: the ring axioms and their first consequences (Section 2.2), lattices,
  absorption and distributivity (Section 2.5), subgroups and preimages (Section 9.1).
- Mathlib itself, where a level proves a lemma under its Mathlib name that is in none of the above
  (`eq_of_forall_ge_iff`, `sup_le_iff`, `injective_iff_map_eq_one`, `Ideal.eq_bot_or_top`, …).

## Working on it

```bash
lake build && lake exe orderalgebra        # the site in _out/html-multi
KEEPGOING=1 ./check-proofs.sh              # every :::solution in Lean (in ~/Code/lean/journal)
python3 tests/uses.py                       # the inventory of each level, from its solutions
python3 tests/sigs.py                       # the full statements of the inventory
cd tests && BASE=… BACKEND=… node playthrough.mjs
```

On the server: `~/lean/order-algebra-game/deploy/ag.sh` (see there).

## License

Copyright 2026 Peter Pfaffelhuber. Licensed under the Apache License, Version 2.0 (see `LICENSE`). The
exercises taken from *Formalising Mathematics* and *Mathematics in Lean* are under the Apache License,
Version 2.0, too, and keep their authors' copyright.
