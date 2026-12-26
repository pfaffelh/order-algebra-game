import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Homomorphisms" =>

%%%
htmlSplit := .never
number := false
file := "Homomorphisms"
%%%

::::hint (anchor := "intro")
:::en
A homomorphism `f : G →* H` respects the multiplication: `map_mul f a b : f (a * b) = f a * f b`. That is the only rule; that it also respects `1` and inverses, you prove. Two homomorphisms are equal when they agree everywhere (`MonoidHom.ext`, or the tactic `ext`).
:::

:::de
Ein Homomorphismus `f : G →* H` respektiert die Multiplikation: `map_mul f a b : f (a * b) = f a * f b`. Das ist die einzige Regel; dass er auch `1` und Inverse respektiert, beweist du. Zwei Homomorphismen sind gleich, wenn sie überall übereinstimmen (`MonoidHom.ext`, oder die Taktik `ext`).
:::

```
map_mul f a b : f (a * b) = f a * f b
MonoidHom.ext : (∀ x, φ x = ψ x) → φ = ψ
```
::::

::::leanonly (proof := "{G H : Type} [Group G] [Group H] (f : G →* H) : f 1 = 1") (lemma := "map_one") (new := "map_mul") (uses := "mul_left_cancel, map_mul, mul_one, one_mul, mul_inv_rev, inv_inv, inv_one, inv_eq_of_mul_eq_one_right, apply, exact, have, rw")
:::en
*`1` goes to `1`.* Cancel `f 1` in `f 1 * f 1 = f 1 * 1`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*`1` geht auf `1`.* Kürze `f 1` in `f 1 * f 1 = f 1 * 1`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::solution
```
apply mul_left_cancel (a := f 1)
rw [← map_mul, mul_one, mul_one]
```
:::
:::solution
```
apply mul_left_cancel (a := f 1)
rw [← map_mul, one_mul, mul_one]
```
:::
:::solution
```
have h : f 1 * f 1 = f 1 * 1
rw [← map_mul, mul_one, mul_one]
exact mul_left_cancel h
```
:::
::::

::::leanonly (proof := "{G H : Type} [Group G] [Group H] (f : G →* H) (a : G) : f a⁻¹ = (f a)⁻¹") (lemma := "map_inv") (new := "symm") (uses := "inv_eq_of_mul_eq_one_right, map_mul, mul_inv_cancel, map_one, mul_left_cancel, mul_inv_rev, inv_inv, inv_one, mul_one, apply, rw, symm")
:::en
*Inverses go to inverses.* `symm` turns the goal around.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*Inverse gehen auf Inverse.* `symm` dreht das Ziel um.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::solution
```
symm
apply inv_eq_of_mul_eq_one_right
rw [← map_mul, mul_inv_cancel, map_one]
```
:::
:::solution
```
symm
apply inv_eq_of_mul_eq_one_right
rw [← map_mul]
rw [mul_inv_cancel]
rw [map_one]
```
:::
:::solution
```
apply mul_left_cancel (a := f a)
rw [← map_mul, mul_inv_cancel, mul_inv_cancel, map_one]
```
:::
::::

::::leanonly (proof := "{G H : Type} [Group G] [Group H] (f : G →* H) (a b : G) : f (a * b⁻¹ * 1) = f a * (f b)⁻¹ * 1") (new := "") (uses := "map_mul, map_inv, map_one, mul_one, mul_inv_rev, inv_inv, inv_one, inv_eq_of_mul_eq_one_right, rw")
:::en
*Everything at once.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 3.
:::

:::de
*Alles auf einmal.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 3.
:::

:::solution
```
rw [map_mul, map_mul, map_inv, map_one]
```
:::
:::solution
```
rw [mul_one, mul_one, map_mul, map_inv]
```
:::
::::

::::leanonly (proof := "{G H : Type} [Group G] [Group H] (f : G →* H) (a : G) (n : ℕ) : f (a ^ n) = f a ^ n") (lemma := "map_pow") (new := "pow_zero, pow_succ") (uses := "pow_zero, map_one, pow_succ, map_mul, map_inv, Nat.add_right_cancel, Nat.succ_ne_zero, mul_inv_rev, exact, induction', rw")
:::en
*Powers.* By induction: `pow_zero a : a ^ 0 = 1`, `pow_succ a n : a ^ (n + 1) = a ^ n * a`.
:::

:::de
*Potenzen.* Per Induktion: `pow_zero a : a ^ 0 = 1`, `pow_succ a n : a ^ (n + 1) = a ^ n * a`.
:::

:::solution
```
induction' n with n ih
rw [pow_zero, pow_zero, map_one]
rw [pow_succ, pow_succ, map_mul, ih]
```
:::
:::solution
```
induction' n with n ih
rw [pow_zero, pow_zero]
exact map_one f
rw [pow_succ a n, map_mul, ih, pow_succ]
```
:::
::::

::::leanonly (proof := "{G H : Type} [Group G] [Group H] (φ ψ : G →* H) (h : ∀ g, φ g = ψ g) : φ = ψ") (new := "MonoidHom.ext") (uses := "MonoidHom.ext, map_inv, map_mul, map_one, map_pow, exact, ext")
:::en
*Equal everywhere, equal.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 3.
:::

:::de
*Überall gleich, also gleich.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 3.
:::

:::solution
```
exact MonoidHom.ext h
```
:::
:::solution
```
ext g
exact h g
```
:::
::::

::::leanonly (proof := "{G H : Type} [Group G] [Group H] (φ : G →* H) : φ.comp (MonoidHom.id G) = φ") (lemma := "MonoidHom.comp_id") (new := "MonoidHom.comp_apply, MonoidHom.id_apply") (uses := "MonoidHom.comp_apply, MonoidHom.id_apply, MonoidHom.ext, map_pow, map_inv, map_mul, map_one, apply, ext, intro, rfl, rw")
:::en
*Composing with the identity.* `MonoidHom.comp_apply : (ψ.comp φ) x = ψ (φ x)`, `MonoidHom.id_apply : (MonoidHom.id G) x = x`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*Verkettung mit der Identität.* `MonoidHom.comp_apply : (ψ.comp φ) x = ψ (φ x)`, `MonoidHom.id_apply : (MonoidHom.id G) x = x`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::solution
```
ext x
rw [MonoidHom.comp_apply, MonoidHom.id_apply]
```
:::
:::solution
```
apply MonoidHom.ext
intro x
rw [MonoidHom.comp_apply, MonoidHom.id_apply]
```
:::
:::solution
```
ext x
rfl
```
:::
::::

::::leanonly (proof := "{G H : Type} [Group G] [Group H] (f : G →* H) : Function.Injective f ↔ ∀ a, f a = 1 → a = 1") (lemma := "injective_iff_map_eq_one") (new := "") (uses := "map_one, map_mul, map_inv, mul_inv_cancel, inv_inv, inv_eq_of_mul_eq_one_right, mul_one, inv_mul_cancel, mul_assoc, one_mul, MonoidHom.comp_apply, MonoidHom.id_apply, MonoidHom.ext, map_pow, apply, constructor, exact, have, intro, rfl, rw")
:::en
*Boss: injective exactly when the kernel is trivial.* For the way back: `f (a * b⁻¹) = 1`.

Source: Mathlib, `injective_iff_map_eq_one`.
:::

:::de
*Boss: injektiv genau dann, wenn der Kern trivial ist.* Für die Rückrichtung: `f (a * b⁻¹) = 1`.

Quelle: Mathlib, `injective_iff_map_eq_one`.
:::

:::solution
```
constructor
intro hf a ha
apply hf
rw [ha, map_one]
intro h a b hab
have h2 : f (a * b⁻¹) = 1
rw [map_mul, map_inv, hab, mul_inv_cancel]
have h3 := h (a * b⁻¹) h2
rw [← inv_inv a, inv_eq_of_mul_eq_one_right h3, inv_inv]
```
:::
:::solution
```
constructor
intro hf a ha
apply hf
rw [ha, map_one]
intro h a b hab
have h3 := h (a * b⁻¹)
rw [map_mul, map_inv, hab, mul_inv_cancel] at h3
have h4 := h3 rfl
rw [← inv_inv a, inv_eq_of_mul_eq_one_right h4, inv_inv]
```
:::
:::solution
```
constructor
intro hf a ha
rw [← map_one f] at ha
exact hf ha
intro h a b hab
have h2 : f (a * b⁻¹) = 1
rw [map_mul, map_inv, hab, mul_inv_cancel]
have h3 := h (a * b⁻¹) h2
rw [← mul_one a, ← inv_mul_cancel b, ← mul_assoc, h3, one_mul]
```
:::
::::
