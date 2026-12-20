import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Fields and Ideals" =>

%%%
htmlSplit := .never
number := false
file := "Fields"
%%%

::::hint (anchor := "intro")
:::en
In a field every `a ≠ 0` has an inverse: `mul_inv_cancel₀ : a ≠ 0 → a * a⁻¹ = 1`, and the multiplication is commutative. An ideal `I : Ideal R` of a commutative ring is closed under addition and under multiplication by any element; `R ⧸ I` is the quotient ring, `Ideal.Quotient.mk I` the map onto it.
:::

:::de
In einem Körper hat jedes `a ≠ 0` ein Inverses: `mul_inv_cancel₀ : a ≠ 0 → a * a⁻¹ = 1`, und die Multiplikation ist kommutativ. Ein Ideal `I : Ideal R` eines kommutativen Rings ist abgeschlossen unter Addition und unter Multiplikation mit beliebigen Elementen; `R ⧸ I` ist der Quotientenring, `Ideal.Quotient.mk I` die Abbildung darauf.
:::

```
mul_inv_cancel₀ : a ≠ 0 → a * a⁻¹ = 1
mul_comm        : a * b = b * a
div_eq_mul_inv  : a / b = a * b⁻¹
```
::::

::::leanonly (proof := "{K : Type} [Field K] (a : K) (ha : a ≠ 0) : a * a⁻¹ = 1") (new := "mul_inv_cancel₀") (uses := "mul_inv_cancel₀, injective_iff_map_eq_one, mul_inv_rev, inv_inv, inv_one, apply, exact")
:::en
*An inverse.*

Source: Lean course, sheet 2.5-a, exercise 7.
:::

:::de
*Ein Inverses.*

Quelle: Lean-Kurs, Blatt 2.5-a, Aufgabe 7.
:::

:::solution
```
exact mul_inv_cancel₀ ha
```
:::
:::solution
```
apply mul_inv_cancel₀
exact ha
```
:::
::::

::::leanonly (proof := "{K : Type} [Field K] (a b : K) (ha : a ≠ 0) (h : a * b = 1) : b = a⁻¹") (new := "mul_comm") (uses := "one_mul, mul_inv_cancel₀, mul_comm, mul_assoc, mul_one, injective_iff_map_eq_one, mul_inv_rev, inv_inv, inv_one, rw")
:::en
*Unique.* `b` is `1 * b`.

Source: Lean course, sheet 2.5-a, exercise 8.
:::

:::de
*Eindeutig.* `b` ist `1 * b`.

Quelle: Lean-Kurs, Blatt 2.5-a, Aufgabe 8.
:::

:::solution
```
rw [← one_mul b, ← mul_inv_cancel₀ ha, mul_comm a a⁻¹, mul_assoc, h, mul_one]
```
:::
:::solution
```
rw [← one_mul b]
rw [← mul_inv_cancel₀ ha]
rw [mul_comm a a⁻¹, mul_assoc, h, mul_one]
```
:::
::::

::::leanonly (proof := "{K : Type} [Field K] (a b : K) (hb : b ≠ 0) : a / b * b = a") (lemma := "div_mul_cancel₀") (new := "div_eq_mul_inv") (uses := "div_eq_mul_inv, mul_assoc, mul_comm, mul_inv_cancel₀, mul_one, injective_iff_map_eq_one, mul_inv_rev, inv_inv, inv_one, rw")
:::en
*Dividing and multiplying.*

Source: Lean course, sheet 2.5-a, exercise 9.
:::

:::de
*Dividieren und multiplizieren.*

Quelle: Lean-Kurs, Blatt 2.5-a, Aufgabe 9.
:::

:::solution
```
rw [div_eq_mul_inv, mul_assoc, mul_comm b⁻¹ b, mul_inv_cancel₀ hb, mul_one]
```
:::
::::

::::leanonly (proof := "{K : Type} [Field K] (a b : K) (h : a * b = 0) : a = 0 ∨ b = 0") (new := "") (uses := "one_mul, mul_inv_cancel₀, mul_comm, mul_assoc, mul_zero, zero_mul, div_eq_mul_inv, injective_iff_map_eq_one, mul_inv_rev, inv_inv, by_cases, exact, left, right, rw")
:::en
*No zero divisors.* Two cases: `by_cases ha : a = 0`.

Source: Lean course, notes chapter 2.5.
:::

:::de
*Keine Nullteiler.* Zwei Fälle: `by_cases ha : a = 0`.

Quelle: Lean-Kurs, Skript Kapitel 2.5.
:::

:::solution
```
by_cases ha : a = 0
left
exact ha
right
rw [← one_mul b, ← mul_inv_cancel₀ ha, mul_comm a a⁻¹, mul_assoc, h, mul_zero]
```
:::
::::

::::leanonly (proof := "{R : Type} [CommRing R] (I : Ideal R) (r : R) (hr : r ∈ I) : Ideal.Quotient.mk I r = 0") (new := "Ideal.Quotient.eq_zero_iff_mem") (uses := "Ideal.Quotient.eq_zero_iff_mem, div_mul_cancel₀, Subgroup.mem_map, Subgroup.mem_comap, Subgroup.comap_mono, exact, rw")
:::en
*In the ideal, zero in the quotient.* `Ideal.Quotient.eq_zero_iff_mem : Ideal.Quotient.mk I a = 0 ↔ a ∈ I`.

Source: Lean course, sheet 2.5-a, exercise 19.
:::

:::de
*Im Ideal, null im Quotienten.* `Ideal.Quotient.eq_zero_iff_mem : Ideal.Quotient.mk I a = 0 ↔ a ∈ I`.

Quelle: Lean-Kurs, Blatt 2.5-a, Aufgabe 19.
:::

:::solution
```
rw [Ideal.Quotient.eq_zero_iff_mem]
exact hr
```
:::
:::solution
```
exact Ideal.Quotient.eq_zero_iff_mem.mpr hr
```
:::
::::

::::leanonly (proof := "{R : Type} [CommRing R] (I : Ideal R) (a b : R) : Ideal.Quotient.mk I (a * b) = Ideal.Quotient.mk I a * Ideal.Quotient.mk I b") (new := "") (uses := "map_mul, div_mul_cancel₀, map_add, map_zero, MonoidHom.comp_apply, exact, rw")
:::en
*The quotient map is a homomorphism.*

Source: Lean course, sheet 2.5-a, exercise 20.
:::

:::de
*Die Quotientenabbildung ist ein Homomorphismus.*

Quelle: Lean-Kurs, Blatt 2.5-a, Aufgabe 20.
:::

:::solution
```
rw [map_mul]
```
:::
:::solution
```
exact map_mul _ a b
```
:::
::::

::::leanonly (proof := ": (3 : ZMod 7) * 5 = 1") (new := "decide") (uses := "div_mul_cancel₀, map_add, map_zero, MonoidHom.comp_apply, decide")
:::en
*Computing in `ZMod 7`.* `decide` computes it.

Source: Lean course, sheet 2.5-a, exercise 21.
:::

:::de
*Rechnen in `ZMod 7`.* `decide` rechnet es aus.

Quelle: Lean-Kurs, Blatt 2.5-a, Aufgabe 21.
:::

:::solution
```
decide
```
:::
::::

::::leanonly (proof := "{K : Type} [Field K] (I : Ideal K) : I = ⊥ ∨ I = ⊤") (lemma := "Ideal.eq_bot_or_top") (new := "Submodule.ne_bot_iff, Ideal.eq_top_iff_one, Ideal.mul_mem_left") (uses := "Submodule.ne_bot_iff, Ideal.eq_top_iff_one, mul_inv_cancel₀, mul_comm, Ideal.mul_mem_left, div_mul_cancel₀, Ideal.Quotient.eq_zero_iff_mem, div_eq_mul_inv, Subgroup.mem_map, by_cases, exact, left, obtain, right, rw")
:::en
*Boss: a field has only two ideals.* An ideal with an element `x ≠ 0` contains `x⁻¹ * x = 1`. `Submodule.ne_bot_iff I : I ≠ ⊥ ↔ ∃ x ∈ I, x ≠ 0`, `Ideal.eq_top_iff_one I : I = ⊤ ↔ 1 ∈ I`, `Ideal.mul_mem_left I a : b ∈ I → a * b ∈ I`.

Source: Mathlib, `Ideal.eq_bot_or_top`.
:::

:::de
*Boss: Ein Körper hat nur zwei Ideale.* Ein Ideal mit einem Element `x ≠ 0` enthält `x⁻¹ * x = 1`. `Submodule.ne_bot_iff I : I ≠ ⊥ ↔ ∃ x ∈ I, x ≠ 0`, `Ideal.eq_top_iff_one I : I = ⊤ ↔ 1 ∈ I`, `Ideal.mul_mem_left I a : b ∈ I → a * b ∈ I`.

Quelle: Mathlib, `Ideal.eq_bot_or_top`.
:::

:::solution
```
by_cases h : I = ⊥
left
exact h
right
obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff I).mp h
rw [Ideal.eq_top_iff_one, ← mul_inv_cancel₀ hx0, mul_comm]
exact Ideal.mul_mem_left I x⁻¹ hx
```
:::
::::
