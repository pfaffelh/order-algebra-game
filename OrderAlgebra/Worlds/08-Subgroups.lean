import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Subgroups" =>

%%%
htmlSplit := .never
number := false
file := "Subgroups"
%%%

::::hint (anchor := "intro")
:::en
A subgroup `H : Subgroup G` contains `1` and is closed under multiplication and inverses: `one_mem H`, `mul_mem`, `inv_mem`. The subgroups of `G` form a complete lattice: `H ≤ K` means `H ⊆ K` (so `intro x hx` works), `⊥` is `{1}`, `⊤` is all of `G`. Image and preimage under a homomorphism are a Galois connection, as for sets.
:::

:::de
Eine Untergruppe `H : Subgroup G` enthält `1` und ist abgeschlossen unter Multiplikation und Inversen: `one_mem H`, `mul_mem`, `inv_mem`. Die Untergruppen von `G` bilden einen vollständigen Verband: `H ≤ K` heißt `H ⊆ K` (also geht `intro x hx`), `⊥` ist `{1}`, `⊤` ist ganz `G`. Bild und Urbild unter einem Homomorphismus sind eine Galois-Verbindung, wie bei Mengen.
:::

```
one_mem H : 1 ∈ H
mul_mem   : a ∈ H → b ∈ H → a * b ∈ H
inv_mem   : a ∈ H → a⁻¹ ∈ H
```
::::

::::leanonly (label := "mem_bot_and_mem_top") (proof := "{G : Type} [Group G] (a : G) (ha : a ∈ (⊥ : Subgroup G)) : a = 1 ∧ a ∈ (⊤ : Subgroup G)") (new := "Subgroup.mem_bot, Subgroup.mem_top") (uses := "Subgroup.mem_bot, Subgroup.mem_top, Set.subset_sUnion_of_mem, constructor, exact, rw")
:::en
*The smallest and the largest subgroup.* `Subgroup.mem_bot : a ∈ ⊥ ↔ a = 1`, `Subgroup.mem_top a : a ∈ ⊤`.
:::

:::de
*Die kleinste und die größte Untergruppe.* `Subgroup.mem_bot : a ∈ ⊥ ↔ a = 1`, `Subgroup.mem_top a : a ∈ ⊤`.
:::

:::solution
```
constructor
rw [Subgroup.mem_bot] at ha
exact ha
exact Subgroup.mem_top a
```
:::
:::solution
```
exact ⟨Subgroup.mem_bot.mp ha, Subgroup.mem_top a⟩
```
:::
::::

::::leanonly (label := "mul_inv_mem_closed") (proof := "{G : Type} [Group G] (H : Subgroup G) {a b : G} (ha : a ∈ H) (hb : b ∈ H) : a * b⁻¹ ∈ H") (new := "mul_mem, inv_mem") (uses := "mul_mem, inv_mem, Subgroup.mem_bot, Subgroup.mem_top, Set.subset_sUnion_of_mem, apply, exact")
:::en
*Closed.*
:::

:::de
*Abgeschlossen.*
:::

:::solution
```
exact mul_mem ha (inv_mem hb)
```
:::
:::solution
```
apply mul_mem
exact ha
apply inv_mem
exact hb
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] (H : Subgroup G) {a : G} : a⁻¹ ∈ H ↔ a ∈ H") (lemma := "inv_mem_iff") (new := "") (uses := "inv_inv, inv_mem, mul_mem, Subgroup.mem_bot, Subgroup.mem_top, Set.subset_sUnion_of_mem, injective_iff_map_eq_one, constructor, exact, have, intro, rw")
:::en
*The inverse is in `H` exactly when the element is.*
:::

:::de
*Das Inverse liegt genau dann in `H`, wenn das Element es tut.*
:::

:::solution
```
constructor
intro h
rw [← inv_inv a]
exact inv_mem h
intro h
exact inv_mem h
```
:::
:::solution
```
constructor
intro h
have h2 := inv_mem h
rw [inv_inv] at h2
exact h2
intro h
exact inv_mem h
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] (H : Subgroup G) {a b : G} (ha : a ∈ H) : a * b ∈ H ↔ b ∈ H") (lemma := "Subgroup.mul_mem_cancel_left") (new := "") (uses := "mul_mem, inv_mem, inv_mul_cancel_left, mul_assoc, inv_mul_cancel, one_mul, Subgroup.mem_bot, Subgroup.mem_top, injective_iff_map_eq_one, inv_inv, constructor, exact, have, intro, rw")
:::en
*Cancelling in a subgroup.*
:::

:::de
*Kürzen in einer Untergruppe.*
:::

:::solution
```
constructor
intro h
have h2 := mul_mem (inv_mem ha) h
rw [inv_mul_cancel_left] at h2
exact h2
intro h
exact mul_mem ha h
```
:::
:::solution
```
constructor
intro h
rw [← inv_mul_cancel_left a b]
exact mul_mem (inv_mem ha) h
intro h
exact mul_mem ha h
```
:::
:::solution
```
constructor
intro h
have h2 := mul_mem (inv_mem ha) h
rw [← mul_assoc, inv_mul_cancel, one_mul] at h2
exact h2
intro h
exact mul_mem ha h
```
:::
::::

::::leanonly (label := "subgroup_ext_mem") (proof := "{G : Type} [Group G] (H K : Subgroup G) (h : ∀ a, a ∈ H ↔ a ∈ K) : H = K") (new := "Subgroup.ext") (uses := "Subgroup.ext, mul_mem, inv_mem, Subgroup.mem_bot, Subgroup.mem_top, exact, ext")
:::en
*The same elements, the same subgroup.*
:::

:::de
*Dieselben Elemente, dieselbe Untergruppe.*
:::

:::solution
```
exact Subgroup.ext h
```
:::
:::solution
```
ext a
exact h a
```
:::
::::

::::leanonly (proof := "{G N : Type} [Group G] [Group N] (f : G →* N) {a b : G} (ha : f a = 1) (hb : f b = 1) : f (a * b) = 1") (lemma := "ker_mul_mem") (new := "") (uses := "map_mul, one_mul, mul_one, Subgroup.mul_mem_cancel_left, inv_mem_iff, injective_iff_map_eq_one, MonoidHom.comp_apply, rw")
:::en
*The kernel, closed under multiplication.*
:::

:::de
*Der Kern, abgeschlossen unter Multiplikation.*
:::

:::solution
```
rw [map_mul, ha, hb, one_mul]
```
:::
:::solution
```
rw [map_mul, ha, hb, mul_one]
```
:::
::::

::::leanonly (proof := "{G N : Type} [Group G] [Group N] (f : G →* N) {a : G} (ha : f a = 1) : f a⁻¹ = 1") (lemma := "ker_inv_mem") (new := "") (uses := "map_inv, inv_one, mul_one, map_mul, inv_mul_cancel, map_one, injective_iff_map_eq_one, MonoidHom.comp_apply, one_mul, ker_mul_mem, exact, have, rw")
:::en
*The kernel, closed under inverses.*
:::

:::de
*Der Kern, abgeschlossen unter Inversen.*
:::

:::solution
```
rw [map_inv, ha, inv_one]
```
:::
:::solution
```
rw [map_inv, ha]
exact inv_one
```
:::
:::solution
```
have h := map_inv f a
rw [ha, inv_one] at h
exact h
```
:::
:::solution
```
rw [← mul_one (f a⁻¹)]
rw [← ha]
rw [← map_mul]
rw [inv_mul_cancel, map_one, ha]
```
:::
::::

::::leanonly (label := "build_the_kernel") (proof := "{G N : Type} [Group G] [Group N] (f : G →* N) : Subgroup G") (new := "") (uses := "ker_mul_mem, map_one, ker_inv_mem, MonoidHom.comp_apply, map_inv, map_mul, Subgroup.ext, constructor, exact")
:::en
*Build the kernel.* A subgroup is its set (`carrier`) with three proofs. `{a | f a = 1}` is the set of the `a` with `f a = 1`: `exact { carrier := {a | f a = 1}, mul_mem' := …, one_mem' := …, inv_mem' := … }`. Mathlib calls it `f.ker`.
:::

:::de
*Bau den Kern.* Eine Untergruppe ist ihre Menge (`carrier`) mit drei Beweisen. `{a | f a = 1}` ist die Menge der `a` mit `f a = 1`: `exact { carrier := {a | f a = 1}, mul_mem' := …, one_mem' := …, inv_mem' := … }`. Mathlib nennt ihn `f.ker`.
:::

:::solution
```
exact { carrier := {a | f a = 1}, mul_mem' := ker_mul_mem f, one_mem' := map_one f, inv_mem' := ker_inv_mem f }
```
:::
:::solution
```
constructor
exact {a | f a = 1}
exact ker_mul_mem f
exact map_one f
exact ker_inv_mem f
```
:::
::::

::::leanonly (proof := "{G N : Type} [Group G] [Group N] (f : G →* N) {S T : Subgroup N} (h : S ≤ T) : S.comap f ≤ T.comap f") (lemma := "Subgroup.comap_mono") (new := "Subgroup.mem_comap") (uses := "Subgroup.mem_comap, ker_inv_mem, ker_mul_mem, Subgroup.ext, Subgroup.mul_mem_cancel_left, apply, exact, intro, rw")
:::en
*The preimage is monotone.* For `f : G →* N` and a subgroup `S` of `N`, `S.comap f` is the preimage of `S`: the subgroup of `G` of all `x` with `f x ∈ S` (comap, the map against the direction of `f`). `Subgroup.mem_comap : x ∈ S.comap f ↔ f x ∈ S`.
:::

:::de
*Das Urbild ist monoton.* Für `f : G →* N` und eine Untergruppe `S` von `N` ist `S.comap f` das Urbild von `S`: die Untergruppe von `G` aus allen `x` mit `f x ∈ S` (comap, die Abbildung gegen die Richtung von `f`). `Subgroup.mem_comap : x ∈ S.comap f ↔ f x ∈ S`.
:::

:::solution
```
intro x hx
rw [Subgroup.mem_comap] at hx ⊢
exact h hx
```
:::
:::solution
```
intro x hx
rw [Subgroup.mem_comap] at hx
rw [Subgroup.mem_comap]
apply h
exact hx
```
:::
:::solution
```
intro x hx
exact h hx
```
:::
::::

::::leanonly (proof := "{G N : Type} [Group G] [Group N] (f : G →* N) : GaloisConnection (Subgroup.map f) (Subgroup.comap f)") (lemma := "Subgroup.gc_map_comap") (new := "Subgroup.mem_map") (uses := "gc_def, Subgroup.mem_comap, Subgroup.mem_map, ker_inv_mem, ker_mul_mem, Subgroup.ext, Subgroup.mul_mem_cancel_left, apply, constructor, exact, have, intro, obtain, rfl, rw, use")
:::en
*Image and preimage of subgroups.* `Subgroup.mem_map : y ∈ H.map f ↔ ∃ x ∈ H, f x = y`.
:::

:::de
*Bild und Urbild von Untergruppen.* `Subgroup.mem_map : y ∈ H.map f ↔ ∃ x ∈ H, f x = y`.
:::

:::solution
```
rw [gc_def]
intro H K
constructor
intro h x hx
rw [Subgroup.mem_comap]
apply h
rw [Subgroup.mem_map]
exact ⟨x, hx, rfl⟩
intro h y hy
rw [Subgroup.mem_map] at hy
obtain ⟨x, hx, rfl⟩ := hy
have h2 := h hx
rw [Subgroup.mem_comap] at h2
exact h2
```
:::
:::solution
```
rw [gc_def]
intro H K
constructor
intro h x hx
exact h (Subgroup.mem_map.mpr ⟨x, hx, rfl⟩)
intro h y hy
obtain ⟨x, hx, rfl⟩ := Subgroup.mem_map.mp hy
exact h hx
```
:::
:::solution
```
rw [gc_def]
intro H K
constructor
intro h x hx
apply h
use x
exact ⟨hx, rfl⟩
intro h y hy
obtain ⟨x, hx, rfl⟩ := hy
apply h
exact hx
```
:::
::::

::::leanonly (label := "map_sup_subgroups") (proof := "{G N : Type} [Group G] [Group N] (f : G →* N) (H K : Subgroup G) : (H ⊔ K).map f = H.map f ⊔ K.map f") (new := "") (uses := "GaloisConnection.l_sup, Subgroup.gc_map_comap, gc_def, Subgroup.comap_mono, GaloisInsertion.l_sSup_u_image, GaloisConnection.toGaloisInsertion, apply, exact")
:::en
*The image of a supremum.*
:::

:::de
*Das Bild eines Supremums.*
:::

:::solution
```
exact GaloisConnection.l_sup (Subgroup.gc_map_comap f)
```
:::
:::solution
```
apply GaloisConnection.l_sup
exact Subgroup.gc_map_comap f
```
:::
::::

::::leanonly (label := "gc_closure_coe") (proof := "{G : Type} [Group G] : GaloisConnection (Subgroup.closure : Set G → Subgroup G) (↑)") (new := "Subgroup.closure_le") (uses := "gc_def, Subgroup.closure_le, Subgroup.gc_map_comap, Subgroup.comap_mono, GaloisInsertion.l_sSup_u_image, GaloisConnection.toGaloisInsertion, exact, intro, rw")
:::en
*The generated subgroup.* `Subgroup.closure s` is the smallest subgroup that contains the set `s`. `Subgroup.closure_le H : closure s ≤ H ↔ s ⊆ H`.
:::

:::de
*Die erzeugte Untergruppe.* `Subgroup.closure s` ist die kleinste Untergruppe, die die Menge `s` enthält. `Subgroup.closure_le H : closure s ≤ H ↔ s ⊆ H`.
:::

:::solution
```
rw [gc_def]
intro s H
exact Subgroup.closure_le H
```
:::
:::solution
```
intro s H
exact Subgroup.closure_le H
```
:::
::::

::::leanonly (proof := "(G : Type) [Group G] : GaloisInsertion (Subgroup.closure : Set G → Subgroup G) (↑)") (lemma := "Subgroup.gi") (new := "Subgroup.subset_closure") (uses := "GaloisConnection.toGaloisInsertion, gc_def, Subgroup.closure_le, Subgroup.subset_closure, Subgroup.gc_map_comap, Subgroup.comap_mono, GaloisInsertion.l_sSup_u_image, Subgroup.mem_map, apply, exact, intro, rw")
:::en
*The generated subgroup, a Galois insertion.* `Subgroup.subset_closure : s ⊆ closure s`.
:::

:::de
*Die erzeugte Untergruppe, eine Galois-Insertion.* `Subgroup.subset_closure : s ⊆ closure s`.
:::

:::solution
```
apply GaloisConnection.toGaloisInsertion
rw [gc_def]
intro s H
exact Subgroup.closure_le H
intro H x hx
exact Subgroup.subset_closure hx
```
:::
:::solution
```
apply GaloisConnection.toGaloisInsertion
intro s H
exact Subgroup.closure_le H
intro H
exact Subgroup.subset_closure
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] (H : Subgroup G) : Subgroup.closure (H : Set G) = H") (lemma := "Subgroup.closure_eq") (new := "") (uses := "GaloisInsertion.l_u_eq, Subgroup.gi, le_antisymm, Subgroup.closure_le, Subgroup.subset_closure, Subgroup.mem_map, Subgroup.comap_mono, Subgroup.gc_map_comap, Subgroup.mem_comap, apply, exact, intro, rw")
:::en
*The subgroup generated by a subgroup.*
:::

:::de
*Die von einer Untergruppe erzeugte Untergruppe.*
:::

:::solution
```
exact GaloisInsertion.l_u_eq (Subgroup.gi G) H
```
:::
:::solution
```
apply GaloisInsertion.l_u_eq (Subgroup.gi G)
```
:::
:::solution
```
apply le_antisymm
rw [Subgroup.closure_le]
intro x hx
exact Subgroup.subset_closure hx
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] (H K : Subgroup G) : H ⊔ K = Subgroup.closure ((H : Set G) ∪ (K : Set G))") (lemma := "Subgroup.sup_eq_closure") (new := "") (uses := "GaloisInsertion.l_sup_u, Subgroup.gi, Subgroup.subset_closure, Subgroup.closure_le, Subgroup.mem_map, Subgroup.mem_comap, rw")
:::en
*The supremum of two subgroups.*
:::

:::de
*Das Supremum zweier Untergruppen.*
:::

:::solution
```
rw [← GaloisInsertion.l_sup_u (Subgroup.gi G) H K]
```
:::
:::solution
```
rw [← GaloisInsertion.l_sup_u (Subgroup.gi G)]
```
:::
::::

::::leanonly (label := "le_or_exists_not_mem") (proof := "{G : Type} [Group G] (H K : Subgroup G) : H ≤ K ∨ ∃ a ∈ H, a ∉ K") (new := "by_cases, exists_of_not_le") (uses := "exists_of_not_le, Or.inl, Or.inr, Subgroup.sup_eq_closure, Subgroup.closure_eq, Subgroup.subset_closure, Subgroup.gi, by_cases, exact, exfalso, intro, left, right")
:::en
*Inside, or an element outside.* `by_cases h : P` splits the proof in two cases: one with `h : P`, one with `h : ¬P`. `exists_of_not_le : ¬ H ≤ K → ∃ a ∈ H, a ∉ K`.
:::

:::de
*Enthalten, oder ein Element außerhalb.* `by_cases h : P` teilt den Beweis in zwei Fälle: einen mit `h : P`, einen mit `h : ¬P`. `exists_of_not_le : ¬ H ≤ K → ∃ a ∈ H, a ∉ K`.
:::

:::solution
```
by_cases hHK : H ≤ K
left
exact hHK
right
exact exists_of_not_le hHK
```
:::
:::solution
```
by_cases hHK : H ≤ K
exact Or.inl hHK
exact Or.inr (exists_of_not_le hHK)
```
:::
:::solution
```
by_cases h : ∃ a ∈ H, a ∉ K
right
exact h
left
intro a ha
by_cases haK : a ∈ K
exact haK
exfalso
exact h ⟨a, ha, haK⟩
```
:::
::::

::::leanonly (label := "union_of_two_subgroups") (proof := "{G : Type} [Group G] (H K : Subgroup G) (h : ∀ a b, (a ∈ H ∨ a ∈ K) → (b ∈ H ∨ b ∈ K) → (a * b ∈ H ∨ a * b ∈ K)) : H ≤ K ∨ K ≤ H") (new := "") (uses := "exists_of_not_le, Or.inl, Or.inr, mul_mem, inv_mem, inv_mul_cancel_left, mul_assoc, mul_inv_cancel, mul_one, Subgroup.mul_mem_cancel_left, Subgroup.sup_eq_closure, Subgroup.closure_eq, Subgroup.subset_closure, Subgroup.gi, apply, by_cases, exact, exfalso, have, intro, left, obtain, right, rw")
:::en
*Boss: a union of two subgroups.*
:::

:::de
*Boss: eine Vereinigung zweier Untergruppen.*
:::

:::solution
```
by_cases hHK : H ≤ K
left
exact hHK
right
obtain ⟨a, haH, haK⟩ := exists_of_not_le hHK
intro b hb
obtain hab | hab := h a b (Or.inl haH) (Or.inr hb)
have h2 := mul_mem (inv_mem haH) hab
rw [inv_mul_cancel_left] at h2
exact h2
exfalso
apply haK
have h3 := mul_mem hab (inv_mem hb)
rw [mul_assoc, mul_inv_cancel, mul_one] at h3
exact h3
```
:::
:::solution
```
by_cases hHK : H ≤ K
exact Or.inl hHK
right
obtain ⟨a, haH, haK⟩ := exists_of_not_le hHK
intro b hb
obtain hab | hab := h a b (Or.inl haH) (Or.inr hb)
rw [Subgroup.mul_mem_cancel_left H haH] at hab
exact hab
exfalso
apply haK
have h3 := mul_mem hab (inv_mem hb)
rw [mul_assoc, mul_inv_cancel, mul_one] at h3
exact h3
```
:::
:::solution
```
by_cases hKH : K ≤ H
right
exact hKH
left
obtain ⟨a, haK, haH⟩ := exists_of_not_le hKH
intro b hb
obtain hab | hab := h b a (Or.inl hb) (Or.inr haK)
exfalso
apply haH
have h3 := mul_mem (inv_mem hb) hab
rw [inv_mul_cancel_left] at h3
exact h3
have h2 := mul_mem hab (inv_mem haK)
rw [mul_assoc, mul_inv_cancel, mul_one] at h2
exact h2
```
:::
::::
