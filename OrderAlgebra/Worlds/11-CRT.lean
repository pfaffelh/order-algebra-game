import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "The Chinese Remainder Theorem" =>

%%%
htmlSplit := .never
number := false
file := "CRT"
%%%

::::hint (anchor := "intro")
:::en
The end of the game: a theorem that needs both halves. Two ideals `I` and `J` of a commutative ring are *coprime* when `I ⊔ J = ⊤`, in the lattice of ideals. Then every pair of remainders, one modulo `I` and one modulo `J`, comes from one element of the ring, and that element is unique up to `I ⊓ J`. For `ℤ`, with `I = (m)` and `J = (n)`, this is the remainder theorem for numbers.
:::

:::de
Das Ende des Spiels: ein Satz, der beide Hälften braucht. Zwei Ideale `I` und `J` eines kommutativen Rings heißen *teilerfremd*, wenn `I ⊔ J = ⊤`, im Verband der Ideale. Dann kommt jedes Paar von Resten, einer modulo `I` und einer modulo `J`, von einem Element des Rings, und dieses ist eindeutig bis auf `I ⊓ J`. Für `ℤ`, mit `I = (m)` und `J = (n)`, ist das der Restsatz für Zahlen.
:::

```
Submodule.mem_sup : x ∈ I ⊔ J ↔ ∃ y ∈ I, ∃ z ∈ J, y + z = x
Submodule.mem_inf : x ∈ I ⊓ J ↔ x ∈ I ∧ x ∈ J
```
::::

::::leanonly (label := "sunzi_riddle") (proof := ": ∃ z : ℤ, z % 3 = 2 ∧ z % 5 = 3 ∧ z % 7 = 2") (new := "") (uses := "decide, exact, rfl, use")
:::en
*Sunzi's riddle.* From the *Sunzi Suanjing*, a Chinese book of arithmetic of the 3rd to 5th century, which gave the theorem its name.
:::

:::de
*Das Rätsel des Sunzi.* Aus dem *Sunzi Suanjing*, einem chinesischen Rechenbuch aus dem 3. bis 5. Jahrhundert, nach dem der Satz heißt.
:::

:::solution
```
use 23
decide
```
:::
:::solution
```
exact ⟨23, rfl, rfl, rfl⟩
```
:::
:::solution
```
use 128
decide
```
:::
::::

::::leanonly (label := "coprime_ideals_sum_one") (proof := "{R : Type} [CommRing R] (I J : Ideal R) (h : I ⊔ J = ⊤) : ∃ a ∈ I, ∃ b ∈ J, a + b = 1") (new := "Submodule.mem_sup") (uses := "Ideal.eq_top_iff_one, Submodule.mem_sup, div_eq_mul_inv, div_mul_cancel₀, mul_comm, inv_mul_cancel₀, exact, have, rw")
:::en
*Coprime ideals.*
:::

:::de
*Teilerfremde Ideale.*
:::

:::solution
```
rw [Ideal.eq_top_iff_one, Submodule.mem_sup] at h
exact h
```
:::
:::solution
```
have h1 := (Ideal.eq_top_iff_one (I ⊔ J)).mp h
rw [Submodule.mem_sup] at h1
exact h1
```
:::
:::solution
```
rw [← Submodule.mem_sup, ← Ideal.eq_top_iff_one]
exact h
```
:::
::::

::::leanonly (proof := "{R : Type} [CommRing R] (I : Ideal R) (x y : R) : Ideal.Quotient.mk I x = Ideal.Quotient.mk I y ↔ ⟦x - y ‖ x - y, x + y⟧ ∈ I") (lemma := "Ideal.Quotient.eq") (new := "sub_eq_zero, map_sub") (uses := "sub_eq_zero, map_sub, Ideal.Quotient.eq_zero_iff_mem, Ideal.mul_mem_left, Ideal.eq_top_of_unit_mem, add_self_eq_zero_of_mul_self, add_right_cancel, rw")
:::en
*Equal modulo `I`.*
:::

:::de
*Gleich modulo `I`.*
:::

:::solution
```
rw [← sub_eq_zero, ← map_sub, Ideal.Quotient.eq_zero_iff_mem]
```
:::
:::solution
```
rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, sub_eq_zero]
```
:::
::::

::::leanonly (label := "zero_modulo_both") (proof := "{R : Type} [CommRing R] (I J : Ideal R) (z : R) : Ideal.Quotient.mk I z = 0 ∧ Ideal.Quotient.mk J z = 0 ↔ z ∈ I ⟦⊓ ‖ ⊓, ⊔⟧ J") (new := "Submodule.mem_inf") (uses := "Ideal.Quotient.eq_zero_iff_mem, Submodule.mem_inf, Ideal.mul_mem_left, Ideal.eq_top_of_unit_mem, Ideal.Quotient.eq, Subgroup.sup_eq_closure, rw")
:::en
*Zero modulo both.*
:::

:::de
*Null modulo beiden.*
:::

:::solution
```
rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.Quotient.eq_zero_iff_mem, Submodule.mem_inf]
```
:::
:::solution
```
rw [Submodule.mem_inf, ← Ideal.Quotient.eq_zero_iff_mem, ← Ideal.Quotient.eq_zero_iff_mem]
```
:::
:::solution
```
rw [Submodule.mem_inf]
rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.Quotient.eq_zero_iff_mem]
```
:::
::::

::::leanonly (label := "half_of_the_solution") (proof := "{R : Type} [CommRing R] (I : Ideal R) (a b x y : R) (ha : a ∈ I) (hab : a + b = 1) : Ideal.Quotient.mk I (x * b + y * a) = Ideal.Quotient.mk I x") (new := "sub_self, eq_sub_of_add_eq', eq_sub_of_add_eq, Ideal.add_mem, Ideal.neg_mem_iff, Ideal.mul_mem_right") (uses := "Ideal.Quotient.eq, sub_self, mul_zero, add_zero, Ideal.mul_mem_left, eq_sub_of_add_eq', Ideal.add_mem, Ideal.neg_mem_iff, Ideal.mul_mem_right, zero_mul, zero_add, eq_sub_of_add_eq, Ideal.eq_top_of_unit_mem, Ideal.Quotient.eq_zero_iff_mem, Subgroup.sup_eq_closure, sub_eq_zero, apply, exact, have, ring, rw")
:::en
*Half of the solution.* `have e : A = B` takes the equation as a goal of its own first.
:::

:::de
*Die halbe Lösung.* `have e : A = B` nimmt die Gleichung zuerst als eigenes Ziel.
:::

:::solution
```
rw [Ideal.Quotient.eq]
have e : x * b + y * a - x = (y - x) * a + x * (a + b - 1)
ring
rw [e, hab, sub_self, mul_zero, add_zero]
exact Ideal.mul_mem_left I (y - x) ha
```
:::
:::solution
```
have hb : b = 1 - a
rw [← hab]
ring
rw [hb, Ideal.Quotient.eq]
have e : x * (1 - a) + y * a - x = (y - x) * a
ring
rw [e]
exact Ideal.mul_mem_left I (y - x) ha
```
:::
:::solution
```
have hb := eq_sub_of_add_eq' hab
rw [hb, Ideal.Quotient.eq]
have e : x * (1 - a) + y * a - x = (y - x) * a
ring
rw [e]
exact Ideal.mul_mem_left I (y - x) ha
```
:::
:::solution
```
rw [Ideal.Quotient.eq]
have h2 := eq_sub_of_add_eq' hab
rw [h2]
have e : x * (1 - a) + y * a - x = -(x * a) + a * y
ring
rw [e]
apply Ideal.add_mem I
rw [Ideal.neg_mem_iff]
exact Ideal.mul_mem_left I x ha
exact Ideal.mul_mem_right y I ha
```
:::
::::

::::leanonly (proof := "{R : Type} [CommRing R] (I J : Ideal R) (h : I ⊔ J = ⊤) (x y : R) : ∃ z, Ideal.Quotient.mk I z = Ideal.Quotient.mk I x ∧ Ideal.Quotient.mk J z = Ideal.Quotient.mk J y") (lemma := "chinese_remainder_exists") (new := "") (uses := "Ideal.eq_top_iff_one, Submodule.mem_sup, Ideal.Quotient.eq, sub_self, mul_zero, add_zero, Ideal.mul_mem_left, eq_sub_of_add_eq', Ideal.add_mem, Ideal.neg_mem_iff, Ideal.mul_mem_right, eq_sub_of_add_eq, zero_mul, zero_add, sub_eq_zero, Ideal.eq_top_of_unit_mem, Ideal.Quotient.eq_zero_iff_mem, Subgroup.sup_eq_closure, apply, constructor, exact, have, obtain, ring, rw, simp_rw, use")
:::en
*Existence.*
:::

:::de
*Die Existenz.*
:::

:::solution
```
rw [Ideal.eq_top_iff_one, Submodule.mem_sup] at h
obtain ⟨a, ha, b, hb, hab⟩ := h
use x * b + y * a
constructor
rw [Ideal.Quotient.eq]
have e : x * b + y * a - x = (y - x) * a + x * (a + b - 1)
ring
rw [e, hab, sub_self, mul_zero, add_zero]
exact Ideal.mul_mem_left I (y - x) ha
rw [Ideal.Quotient.eq]
have e : x * b + y * a - y = (x - y) * b + y * (a + b - 1)
ring
rw [e, hab, sub_self, mul_zero, add_zero]
exact Ideal.mul_mem_left J (x - y) hb
```
:::
:::solution
```
rw [Ideal.eq_top_iff_one, Submodule.mem_sup] at h
obtain ⟨a, ha, b, hb, hab⟩ := h
have hb' : b = 1 - a
rw [← hab]
ring
use x * b + y * a
constructor
rw [hb', Ideal.Quotient.eq]
have e : x * (1 - a) + y * a - x = (y - x) * a
ring
rw [e]
exact Ideal.mul_mem_left I (y - x) ha
rw [Ideal.Quotient.eq]
have e : x * b + y * a - y = (x - y) * b + y * (a + b - 1)
ring
rw [e, hab, sub_self, mul_zero, add_zero]
exact Ideal.mul_mem_left J (x - y) hb
```
:::
:::solution
```
rw [Ideal.eq_top_iff_one, Submodule.mem_sup] at h
obtain ⟨a, ha, b, hb, hab⟩ := h
simp_rw [Ideal.Quotient.eq]
use x * b + y * a
constructor
have h3 := eq_sub_of_add_eq' hab
rw [h3]
have e : x * (1 - a) + y * a - x = -(x * a) + a * y
ring
rw [e]
apply Ideal.add_mem I
rw [Ideal.neg_mem_iff]
exact Ideal.mul_mem_left I x ha
exact Ideal.mul_mem_right y I ha
have h4 := eq_sub_of_add_eq hab
rw [h4]
have e : x * b + y * (1 - b) - y = b * x + -(b * y)
ring
rw [e]
apply Ideal.add_mem J
exact Ideal.mul_mem_right x J hb
rw [Ideal.neg_mem_iff]
exact Ideal.mul_mem_right y J hb
```
:::
::::

::::leanonly (label := "coprime_three_five") (proof := ": Ideal.span {(3 : ℤ)} ⊔ Ideal.span {5} = ⊤") (new := "Ideal.mem_span_singleton") (uses := "Ideal.eq_top_iff_one, Submodule.mem_sup, Ideal.mem_span_singleton, chinese_remainder_exists, Ideal.Quotient.eq, div_eq_mul_inv, div_mul_cancel₀, constructor, exact, rfl, rw, use")
:::en
*(3) and (5) are coprime.* `Ideal.span {y}` is the ideal of the multiples of `y`.
:::

:::de
*(3) und (5) sind teilerfremd.* `Ideal.span {y}` ist das Ideal der Vielfachen von `y`.
:::

:::solution
```
rw [Ideal.eq_top_iff_one, Submodule.mem_sup]
use 3 * 2
constructor
rw [Ideal.mem_span_singleton]
exact ⟨2, rfl⟩
use - 5
constructor
rw [Ideal.mem_span_singleton]
exact ⟨- 1, rfl⟩
rfl
```
:::
:::solution
```
rw [Ideal.eq_top_iff_one, Submodule.mem_sup]
exact ⟨6, Ideal.mem_span_singleton.mpr ⟨2, rfl⟩, -5, Ideal.mem_span_singleton.mpr ⟨-1, rfl⟩, rfl⟩
```
:::
::::

::::leanonly (proof := "{R : Type} [CommRing R] (I J : Ideal R) {z z' : R} (h1 : Ideal.Quotient.mk I z = Ideal.Quotient.mk I z') (h2 : Ideal.Quotient.mk J z = Ideal.Quotient.mk J z') : z - z' ∈ I ⊓ J") (lemma := "chinese_remainder_unique") (new := "") (uses := "Submodule.mem_inf, Ideal.Quotient.eq, chinese_remainder_exists, le_sInf, sInf_le, inf_le_inf_left, constructor, exact, rw")
:::en
*Uniqueness.*
:::

:::de
*Die Eindeutigkeit.*
:::

:::solution
```
rw [Submodule.mem_inf, ← Ideal.Quotient.eq, ← Ideal.Quotient.eq]
exact ⟨h1, h2⟩
```
:::
:::solution
```
rw [Submodule.mem_inf]
constructor
rw [← Ideal.Quotient.eq]
exact h1
rw [← Ideal.Quotient.eq]
exact h2
```
:::
::::

:::::leanonly (label := "chinese_remainder_theorem") (proof := "{R : Type} [CommRing R] (I J : Ideal R) (h : I ⊔ J = ⊤) (x y : R) : ∃ z, (Ideal.Quotient.mk I z = Ideal.Quotient.mk I x ∧ Ideal.Quotient.mk J z = Ideal.Quotient.mk J y) ∧ ∀ z', Ideal.Quotient.mk I z' = Ideal.Quotient.mk I x → Ideal.Quotient.mk J z' = Ideal.Quotient.mk J y → z' - z ∈ I ⊓ J") (new := "") (uses := "chinese_remainder_exists, chinese_remainder_unique, Submodule.mem_inf, Ideal.Quotient.eq, le_sInf, sInf_le, inf_le_inf_left, inf_le_left, apply, constructor, exact, have, intro, obtain, rfl, rw, use")
::::hint (anchor := "solved")
:::en
*Congratulations!* You have reached the end of the game. You started with sets and functions, then came orders, lattices, complete lattices and Galois connections, which kept coming back: in Galois insertions, and in subgroups and the subgroups they generate. From the group axioms you went on to homomorphisms, subgroups, rings, fields and ideals, up to the Chinese Remainder Theorem: for coprime ideals `I` and `J`, every pair of remainders comes from one element, unique modulo `I ⊓ J`. Every step was checked by Lean.

Thank you for playing!
:::

:::de
*Glückwunsch!* Du bist am Ende des Spiels angekommen. Du hast mit Mengen und Abbildungen begonnen, dann kamen Ordnungen, Verbände, vollständige Verbände und Galois-Verbindungen, die immer wieder auftauchten: in Galois-Insertionen und bei Untergruppen und den Untergruppen, die sie erzeugen. Von den Gruppenaxiomen ging es weiter zu Homomorphismen, Untergruppen, Ringen, Körpern und Idealen, bis zum Chinesischen Restsatz: Für teilerfremde Ideale `I` und `J` kommt jedes Paar von Resten von einem Element, eindeutig modulo `I ⊓ J`. Jeden Schritt hat Lean geprüft.

Danke fürs Spielen!
:::
::::
:::en
*Boss: the Chinese Remainder Theorem.*
:::

:::de
*Boss: der Chinesische Restsatz.*
:::

:::solution
```
obtain ⟨z, h1, h2⟩ := chinese_remainder_exists I J h x y
use z
constructor
exact ⟨h1, h2⟩
intro z' h3 h4
apply chinese_remainder_unique I J
rw [h3, h1]
rw [h4, h2]
```
:::
:::solution
```
obtain ⟨z, h1, h2⟩ := chinese_remainder_exists I J h x y
use z
constructor
constructor
exact h1
exact h2
intro z' h3 h4
have e1 : Ideal.Quotient.mk I z' = Ideal.Quotient.mk I z
rw [h3, h1]
have e2 : Ideal.Quotient.mk J z' = Ideal.Quotient.mk J z
rw [h4, h2]
exact chinese_remainder_unique I J e1 e2
```
:::
:::solution
```
obtain ⟨z, h1, h2⟩ := chinese_remainder_exists I J h x y
use z
constructor
exact ⟨h1, h2⟩
intro z' h3 h4
rw [Submodule.mem_inf, ← Ideal.Quotient.eq, ← Ideal.Quotient.eq, h3, h4, h1, h2]
exact ⟨rfl, rfl⟩
```
:::
:::::
