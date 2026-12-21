# Plan of the game Orders and Algebra

The game was built on 20 December 2026 from a plan by Peter Pfaffelhuber (in German, summarised here),
after a review of that plan. This file records the plan and where the game differs from it.

## Purpose

The game replaces the sheets 2.4-a and 2.5-a of the Lean course (week 13, notes chapters 2.4 and 2.5,
test 4), and since 21 December 2026 with its first two worlds also 2.3-a, 2.3-b, 2.3-c (week 12). Every exercise of the two sheets comes back as a level. In week 14 the Filter Game follows;
its world *Order* (≤, ⊔, ⊤, ⊥ on filters) is then an application instead of new material.

Why a game instead of a sheet: both chapters are axiomatic. Few rules are given, everything else is
derived and goes into the inventory. On the sheets the exercises are unconnected one-liners; in the
game each level builds on earlier ones.

Not in the game (it stays in chapter 2.5): writing classes (`class`, `extends`, mixins such as
`IsOrderedRing`), `DFunLike`; quotient groups, Lagrange, Sylow, group actions; the Chinese remainder
theorem in general, Gaussian integers. The proofs there consist of Mathlib API, not of short steps.

## Technique

- The machinery of the Filter Game (Verso site, `game.js`, `server/bridge.py`, `Lean/Rules.lean`,
  `check-proofs.sh`, `tests/uses.py`, `tests/sigs.py`, the playthrough), Lean v4.36.0, the context
  through the journal as in the other games.
- Levels as `::::leanonly` with `:::en`/`:::de` and two to four `:::solution`s. Proved lemmas carry
  Mathlib's names and are in the inventory afterwards.
- The inventory: `game.js` refuses every line whose tactic or lemma is not in the inventory. So the
  worlds can work with Mathlib's classes (`PartialOrder`, `Lattice`, `CompleteLattice`, `Group`,
  `Ring`, `Field`, `Subgroup`, `Ideal`). Exception: world 5, which is about which axioms suffice; it
  works in a class of its own, `WeakGroup`, whose boss builds a Mathlib `Group` from it.
- Building structures as in the Filter Game's *Building*: first each field as a lemma, then a level
  whose statement is the structure (`: Group G`, `: Subgroup G`).
- No boards at first. Later perhaps Hasse diagrams (world 2) and Cayley tables (worlds 5 and 6).

## Worlds as built

Twelve worlds and an extra world, 143 levels. Each world ends with a boss.

0. **Sets** and **Functions** (added 21 December 2026, the course's plan *Ergänzung: Mengen und
   Funktionen* in `GAME-ORDERS-ALGEBRA.md`): they replace the sheets 2.3-a, 2.3-b, 2.3-c (chapter 2.3
   *Sets and types*; the course swapped its chapters 2.2 and 2.3 that day). Elementwise proofs:
   `Set.Subset.refl`, `Set.Subset.trans`, `∩`, `∪`, `\`, `ᶜ`, `ext`, `compl_compl`, De Morgan,
   distributivity, `⋃₀`; boss `⋃ n, [0, n] = [0, ∞)`. Then preimage and image, `Set.range`, injective and
   surjective, compositions, left and right inverses; boss `Set.preimage_image_eq`. The tactics `intro`,
   `exact`, `apply`, `rw`, `constructor`, `obtain`, `left`, `right`, `ext`, `exfalso`, `have`, `use` are
   introduced here now (before: in Orders, Lattices, Complete Lattices, Homomorphisms, Subgroups and The
   Greatest Fixed Point). Levels that meet the sets again: in Orders (`⊆` by `le_trans`, the preimage
   monotone), Lattices (`s ∩ t ⊆ s` by `inf_le_left`, absorption by `inf_sup_self`), Complete Lattices
   (`⋃₀` as `sSup`; the intro says why `Finset` is a lattice but not a complete one), Galois Connections
   (`l_u_le`, `le_u_l` for image and preimage, `image f` injective), Rings (the sum of the first odd
   numbers, by `Finset.sum_range_succ`, induction and `ring`). Deviation from that plan: Lattices has
   absorption for sets instead of the second distributive law (the boss there has no lemma to cite), and
   Functions ends with two levels, `Set.image_preimage_eq` and the boss `Set.preimage_image_eq`.

1. **Orders**: `le_trans`, `le_antisymm`, `eq_of_forall_ge_iff`, `monotone_id`, `monotone_const`,
   `Monotone.comp`, `2 * n` monotone, `compl_antitone`, `Antitone.comp`; boss: `fun s ↦ sᶜᶜ` monotone.
2. **Lattices**: `a ≤ a ⊔ b`, `sup_comm`, `inf_comm`, `sup_idem`, `sup_le_iff`, `sup_assoc`,
   `inf_sup_self`, `sup_inf_self`, `inf_le_inf_left`, half of distributivity; boss: distributive one way,
   so the other way too.
3. **Complete Lattices**: `⊥ ≤ a ∧ a ≤ ⊤`, `le_sSup`, `le_bot_iff`, `sSup_le_sSup`, `sSup_empty`,
   `OrderHom.lfp_le`, `OrderHom.le_lfp`, `OrderHom.lfp_le_fixed`, `lfp id = ⊥`, iterates; boss:
   Knaster–Tarski, `OrderHom.map_lfp`.
4. **Galois Connections**: `le_u_l`, `l_u_le`, `monotone_l`, `monotone_u`, `u ∘ l` idempotent;
   boss 1: `l_sup`; image and preimage (`Set.image_preimage`), `* k` and `/ k` on ℕ; boss 2: the image
   of a union from boss 1.
5. **Group Axioms** (`WeakGroup`): `inv_mul_cancel_left`, `mul_left_cancel`, `mul_eq_of_eq_inv_mul`,
   `mul_one`, `mul_inv_cancel`, the bad group; boss: `Group G`.
6. **Groups**: `mul_inv_cancel_left`, left and right inverse equal, `inv_eq_of_mul_eq_one_right`,
   `inv_one`, `inv_inv`, `mul_inv_rev`; boss: `g * g = 1` makes the group commutative; reward: `group`.
7. **Homomorphisms**: `map_one`, `map_inv`, `f (a * b⁻¹ * 1)`, `map_pow`, `MonoidHom.ext`,
   `MonoidHom.comp_id`; boss: `injective_iff_map_eq_one`.
8. **Subgroups**: `⊥` and `⊤`, `a * b⁻¹ ∈ H`, `inv_mem_iff`, `Subgroup.mul_mem_cancel_left`,
   `Subgroup.ext`, the kernel (two field lemmas, then the structure), `Subgroup.comap_mono`,
   `Subgroup.gc_map_comap`, the image of a supremum; boss: a union of two subgroups.
9. **Rings**: `add_zero`, `add_left_cancel`, `mul_zero`, `zero_mul`, `neg_eq_of_add_eq_zero_right`,
   `neg_neg`, `neg_mul`, `a + b - a = b`, reward `ring`, `map_zero`; boss: a Boolean ring is commutative.
10. **Fields and Ideals**: `a * a⁻¹ = 1`, the inverse is unique, `div_mul_cancel₀`, no zero divisors,
    the quotient map (two levels), `(3 : ZMod 7) * 5 = 1`; boss: `Ideal.eq_bot_or_top`.
11. **The Greatest Fixed Point** (extra): `OrderHom.le_gfp`, `OrderHom.gfp_le`, `OrderHom.map_gfp`,
    `gfp id = ⊤`, `OrderHom.lfp_le_gfp`; boss: a monotone map of `Set X` has a fixed point.

## Where the game differs from the plan

- *Orders*: a level `Antitone.comp` before the boss; the boss uses Mathlib's `compl_antitone (Set X)`.
- *Galois Connections*: the abstract levels first, then the examples (image and preimage, ℕ). A level
  `monotone_u` is new; the level `u ∘ l` idempotent needs it.
- *Groups*: the additive exercise (2.5-a, exercise 3) moved to *Rings*, where `add_comm`,
  `sub_eq_add_neg` are at hand. The reward `group` comes with a level of its own (Formalising
  Mathematics, Section 5, Sheet 1).
- *Homomorphisms*: `MonoidHom.id_apply` is given; `map_inv` uses `symm`.
- *Subgroups*: the kernel needs two levels for its fields (`ker_mul_mem`, `ker_inv_mem`, game lemmas).
  The conjugate subgroup (optional in the plan) is left out. The boss uses `exists_of_not_le` (a game
  rule: Mathlib's `IsConcreteLE.not_le_iff_exists`), `Or.inl` and `Or.inr`; there is no `push_neg`.
- *Rings*: `map_zero` is derived from `map_add` (2.5-a, exercises 10 and 11). The optional level
  2.5-a, exercise 22 (`f n = n` for `f : ℤ →+* R`) is left out: by hand it needs induction on ℤ.
- *Fields and Ideals*: `Submodule.ne_bot_iff` is given for the boss.
- *The Greatest Fixed Point*: a level `OrderHom.gfp_le` is new.
- Tactics: the players know the Natural Number Game, so no tactic needs an introduction of its own.
  `induction' n with n ih` (one line, as the game takes one tactic a line) stands for `induction`. The
  game's `simp` is not used.
- `game.js` checks Lean's dot after a hypothesis (`f.map_lfp`, `gc.le_u_l`, `hg.comp hf`) against the
  inventory, and the term of `obtain … := …`, so that no level lemma is one word after a dot.

## Coverage of the sheets

| Sheet | Exercise → world.level (S: Sets, F: Functions) |
|---|---|
| 2.3-a | 1→S.1 · 2→S.3, 2.4 · 3→S.4 · 4→S.2, 1.2 · 5→S.7 · 6→S.8 · 7→S.14 · 8→S.9 · 9→S.10 · 10→S.11 · 11→S.16 · 12→9.10 |
| 2.3-b | 1→F.8 · 4→F.4 · 5→F.7 · 6→F.2 · 7→F.1 · 8→4.12 · 9→F.6 · 10→F.5 · 11→F.3 · the worked examples→4.8, 4.9 · 2, 3, 12, 13: left out |
| 2.3-c | 1→F.9 · 2→F.10 · 5→F.11 · 6→F.12 · 7→F.13 · 8→F.14 · 9, 10→F.15 · 3, 4, 11–13: left out |
| 2.4-a | 1→2.2 · 2→2.3 · 3→2.1 · 4→2.8 · 5→2.5 · 6→1.5 · 7→1.9 · 8→1.7 · 9→1.6 · 10→1.10, 1.12 · 11, 12→3.1 · 13→3.2 · 14→3.6 · 15→3.13 · 16→3.8 · 17→3.10 · 18→11.3 · 19→11.1 · 20→11.5 · 21→3.11 · 22→11.4 · 23→11.6 · 24→3.12 · 25→4.7 · 26→4.12 · 27→4.11 · 28→4.5 |
| 2.5-a | 1→6.6 · 2→5.2 · 3→9.8 · 4→6.3 · 5→9.7 · 6→9.9 · 7→10.1 · 8→10.2 · 9→10.3 · 10, 11→9.11 · 12→7.4 · 13→7.5 · 14, 15→8.1 · 16, 17→8.2 · 18→8.5 · 19→10.5 · 20→10.6 · 21→10.7 · 22: left out |

## Open

- Scope: 110 levels in the week of test 4 (Sets and Functions, 33 levels, come a week earlier). Only a playthrough with a stopwatch will tell; if it is too
  long, *Fields and Ideals* and the extra world become voluntary.
- A short rest sheet for `class`/`extends` (chapter 2.5), perhaps on Lean Sheets (`/leancourse/`).
- Boards (Hasse diagrams, Cayley tables).
- When the game is used: the course plan (week 13), the heads of chapters 2.4 and 2.5 (a link to the
  game), the sheets 2.4-a and 2.5-a (delete or archive).
