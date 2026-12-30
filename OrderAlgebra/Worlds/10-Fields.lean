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

::::leanonly (label := "field_mul_inv") (proof := "{K : Type} [Field K] (a : K) (ha : a ≠ 0) : a * a⁻¹ = 1") (new := "mul_inv_cancel₀") (uses := "mul_inv_cancel₀, injective_iff_map_eq_one, mul_inv_rev, inv_inv, inv_one, apply, exact")
:::en
*An inverse.*
:::

:::de
*Ein Inverses.*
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

::::leanonly (proof := "{K : Type} [Field K] {a : K} (h : a ≠ 0) : a⁻¹ * a = 1") (lemma := "inv_mul_cancel₀") (new := "mul_comm") (uses := "mul_comm, mul_inv_cancel₀, injective_iff_map_eq_one, mul_inv_rev, inv_inv, inv_one, apply, exact, rw")
:::en
*The inverse from the left.*
:::

:::de
*Das Inverse von links.*
:::

:::solution
```
rw [mul_comm]
exact mul_inv_cancel₀ h
```
:::
:::solution
```
rw [mul_comm, mul_inv_cancel₀ h]
```
:::
:::solution
```
rw [mul_comm]
apply mul_inv_cancel₀
exact h
```
:::
::::

::::leanonly (label := "field_inv_unique") (proof := "{K : Type} [Field K] (a b : K) (ha : a ≠ 0) (h : a * b = 1) : b = a⁻¹") (new := "") (uses := "one_mul, mul_inv_cancel₀, mul_comm, mul_assoc, mul_one, injective_iff_map_eq_one, mul_inv_rev, inv_inv, inv_one, rw, +inv_mul_cancel₀")
:::en
*Unique.*
:::

:::de
*Eindeutig.*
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
:::solution
```
rw [← one_mul a⁻¹, ← h, mul_comm a b, mul_assoc, mul_inv_cancel₀ ha, mul_one]
```
:::
::::

::::leanonly (proof := "{K : Type} [Field K] (a b : K) (hb : b ≠ 0) : a / b * b = a") (lemma := "div_mul_cancel₀") (new := "div_eq_mul_inv") (uses := "div_eq_mul_inv, mul_assoc, mul_comm, mul_inv_cancel₀, mul_one, one_mul, injective_iff_map_eq_one, mul_inv_rev, inv_inv, inv_one, rw, +inv_mul_cancel₀")
:::en
*Dividing and multiplying.*
:::

:::de
*Dividieren und multiplizieren.*
:::

:::solution
```
rw [div_eq_mul_inv, mul_assoc, mul_comm b⁻¹ b, mul_inv_cancel₀ hb, mul_one]
```
:::
:::solution
```
rw [div_eq_mul_inv, mul_comm a, mul_comm, ← mul_assoc, mul_inv_cancel₀ hb, one_mul]
```
:::
::::

::::leanonly (label := "field_no_zero_divisors") (proof := "{K : Type} [Field K] (a b : K) (h : a * b = 0) : a = 0 ∨ b = 0") (new := "") (uses := "one_mul, mul_inv_cancel₀, mul_comm, mul_assoc, mul_zero, mul_one, zero_mul, Or.inl, Or.inr, div_eq_mul_inv, injective_iff_map_eq_one, mul_inv_rev, inv_inv, by_cases, exact, have, left, right, rw, +inv_mul_cancel₀")
:::en
*No zero divisors.* Two cases: `by_cases ha : a = 0`.
:::

:::de
*Keine Nullteiler.* Zwei Fälle: `by_cases ha : a = 0`.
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
:::solution
```
by_cases hb : b = 0
right
exact hb
left
rw [← mul_one a, ← mul_inv_cancel₀ hb, ← mul_assoc, h, zero_mul]
```
:::
:::solution
```
by_cases ha : a = 0
exact Or.inl ha
have h2 : a⁻¹ * (a * b) = a⁻¹ * 0
rw [h]
rw [← mul_assoc, mul_comm a⁻¹ a, mul_inv_cancel₀ ha, one_mul, mul_zero] at h2
exact Or.inr h2
```
:::
::::

::::leanonly (label := "quotient_mk_of_mem") (proof := "{R : Type} [CommRing R] (I : Ideal R) (r : R) (hr : r ∈ I) : Ideal.Quotient.mk I r = 0") (new := "Ideal.Quotient.eq_zero_iff_mem") (uses := "Ideal.Quotient.eq_zero_iff_mem, div_mul_cancel₀, inv_mul_cancel₀, Subgroup.sup_eq_closure, Subgroup.closure_eq, exact, rw")
:::en
*In the ideal, zero in the quotient.*
:::

:::de
*Im Ideal, null im Quotienten.*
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

::::leanonly (label := "quotient_mk_mul") (proof := "{R : Type} [CommRing R] (I : Ideal R) (a b : R) : Ideal.Quotient.mk I (a * b) = Ideal.Quotient.mk I a * Ideal.Quotient.mk I b") (new := "") (uses := "map_mul, div_mul_cancel₀, inv_mul_cancel₀, map_add, map_zero, exact, rw")
:::en
*The quotient map is a homomorphism.*
:::

:::de
*Die Quotientenabbildung ist ein Homomorphismus.*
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

::::leanonly (label := "zmod7_three_times_five") (proof := ": (3 : ZMod 7) * 5 = 1") (new := "decide") (uses := "div_mul_cancel₀, inv_mul_cancel₀, map_add, map_zero, decide, rfl")
:::en
*Computing in `ZMod 7`.* `decide` computes it.
:::

:::de
*Rechnen in `ZMod 7`.* `decide` rechnet es aus.
:::

:::solution
```
decide
```
:::
:::solution
```
rfl
```
:::
::::

::::leanonly (proof := "{R : Type} [CommRing R] {I J : Ideal R} (hI : I ≠ ⊥) (hIJ : I ≤ J) : J ≠ ⊥") (lemma := "ne_bot_of_le_ne_bot") (new := "Submodule.ne_bot_iff") (uses := "Submodule.ne_bot_iff, le_bot_iff, div_mul_cancel₀, inv_mul_cancel₀, GaloisInsertion.u_le_u_iff, GaloisInsertion.le_l_u, apply, constructor, exact, intro, obtain, rw, use")
:::en
*Above a nonzero ideal.*
:::

:::de
*Über einem Ideal ungleich null.*
:::

:::solution
```
rw [Submodule.ne_bot_iff] at hI ⊢
obtain ⟨x, hx, hx0⟩ := hI
use x
constructor
exact hIJ hx
exact hx0
```
:::
:::solution
```
obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff I).mp hI
exact (Submodule.ne_bot_iff J).mpr ⟨x, hIJ hx, hx0⟩
```
:::
:::solution
```
intro hJ
apply hI
rw [hJ] at hIJ
exact le_bot_iff.mp hIJ
```
:::
::::

::::leanonly (proof := "{R : Type} [CommRing R] (I : Ideal R) (x y : R) (hx : x ∈ I) (h : y * x = 1) : I = ⊤") (lemma := "Ideal.eq_top_of_unit_mem") (new := "Ideal.eq_top_iff_one, Ideal.mul_mem_left") (uses := "Ideal.eq_top_iff_one, Ideal.mul_mem_left, div_mul_cancel₀, inv_mul_cancel₀, ne_bot_of_le_ne_bot, Ideal.Quotient.eq_zero_iff_mem, exact, have, rw")
:::en
*An ideal with a unit.*
:::

:::de
*Ein Ideal mit einer Einheit.*
:::

:::solution
```
rw [Ideal.eq_top_iff_one, ← h]
exact Ideal.mul_mem_left I y hx
```
:::
:::solution
```
rw [Ideal.eq_top_iff_one]
have h1 := Ideal.mul_mem_left I y hx
rw [h] at h1
exact h1
```
:::
::::

::::leanonly (proof := "{K : Type} [Field K] (I : Ideal K) : I = ⊥ ∨ I = ⊤") (lemma := "Ideal.eq_bot_or_top") (new := "") (uses := "Submodule.ne_bot_iff, Ideal.eq_top_iff_one, mul_inv_cancel₀, mul_comm, Ideal.mul_mem_left, Ideal.eq_top_of_unit_mem, Or.inl, inv_mul_cancel₀, Or.inr, Ideal.Quotient.eq_zero_iff_mem, div_mul_cancel₀, ne_bot_of_le_ne_bot, div_eq_mul_inv, apply, by_cases, exact, have, left, obtain, right, rw")
:::en
*Boss: a field has only two ideals.* An ideal with an element `x ≠ 0` contains `x⁻¹ * x = 1`.
:::

:::de
*Boss: Ein Körper hat nur zwei Ideale.* Ein Ideal mit einem Element `x ≠ 0` enthält `x⁻¹ * x = 1`.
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
:::solution
```
by_cases h : I = ⊥
left
exact h
right
obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff I).mp h
apply Ideal.eq_top_of_unit_mem I x x⁻¹ hx
rw [mul_comm]
exact mul_inv_cancel₀ hx0
```
:::
:::solution
```
by_cases h : I = ⊥
exact Or.inl h
right
obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff I).mp h
rw [Ideal.eq_top_iff_one]
have h1 := Ideal.mul_mem_left I x⁻¹ hx
rw [mul_comm, mul_inv_cancel₀ hx0] at h1
exact h1
```
:::
:::solution
```
by_cases h : I = ⊥
left
exact h
right
rw [Submodule.ne_bot_iff] at h
obtain ⟨x, hx, hx0⟩ := h
rw [Ideal.eq_top_iff_one, ← mul_inv_cancel₀ hx0, mul_comm]
exact Ideal.mul_mem_left I x⁻¹ hx
```
:::
:::solution
```
by_cases h : I = ⊥
left
exact h
right
rw [Submodule.ne_bot_iff] at h
obtain ⟨x, hx, hx0⟩ := h
rw [Ideal.eq_top_iff_one, ← inv_mul_cancel₀ hx0]
exact Ideal.mul_mem_left I x⁻¹ hx
```
:::
::::
