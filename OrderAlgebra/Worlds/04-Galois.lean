import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Galois Connections" =>

%%%
htmlSplit := .never
number := false
file := "Galois"
%%%

::::hint (anchor := "intro")
:::en
Two monotone maps `l : α → β` and `u : β → α` form a Galois connection when `l a ≤ b` and `a ≤ u b` say the same. Examples: image and preimage of a map, multiplication and division by `k` in ℕ, and later the image and preimage of subgroups. Mathlib proves the consequences once, for all Galois connections. Here you do it yourself.
:::

:::de
Zwei monotone Abbildungen `l : α → β` und `u : β → α` bilden eine Galois-Verbindung, wenn `l a ≤ b` und `a ≤ u b` dasselbe sagen. Beispiele: Bild und Urbild einer Abbildung, Multiplikation und Division mit `k` in ℕ, und später Bild und Urbild von Untergruppen. Mathlib beweist die Folgerungen einmal für alle Galois-Verbindungen. Hier tust du es selbst.
:::

```
gc_def : GaloisConnection l u ↔ ∀ a b, l a ≤ b ↔ a ≤ u b
```
::::

::::leanonly (proof := "{α β : Type} [Preorder α] [Preorder β] {l : α → β} {u : β → α} (gc : GaloisConnection l u) (a : α) : a ≤ u (l a)") (lemma := "GaloisConnection.le_u_l") (new := "gc_def") (uses := "gc_def, le_refl, OrderHom.monotone, le_bot_iff, le_top, Antitone.comp, exact, rw")
:::en
*Up and back.* `rw [gc_def] at gc` makes `gc` an equivalence for every `a` and `b`.
:::

:::de
*Hin und zurück.* `rw [gc_def] at gc` macht `gc` zu einer Äquivalenz für jedes `a` und `b`.
:::

:::solution
```
rw [gc_def] at gc
rw [← gc]
```
:::
:::solution
```
rw [gc_def] at gc
exact (gc a (l a)).mp (le_refl (l a))
```
:::
::::

::::leanonly (proof := "{α β : Type} [Preorder α] [Preorder β] {l : α → β} {u : β → α} (gc : GaloisConnection l u) (b : β) : l (u b) ≤ b") (lemma := "GaloisConnection.l_u_le") (new := "") (uses := "gc_def, le_refl, OrderHom.monotone, le_bot_iff, le_top, Antitone.comp, exact, rw")
:::en
*Back and up.*
:::

:::de
*Zurück und hin.*
:::

:::solution
```
rw [gc_def] at gc
rw [gc]
```
:::
:::solution
```
rw [gc_def] at gc
exact (gc (u b) b).mpr (le_refl (u b))
```
:::
::::

::::leanonly (proof := "{α β : Type} [Preorder α] [Preorder β] {l : α → β} {u : β → α} (gc : GaloisConnection l u) : Monotone l") (lemma := "GaloisConnection.monotone_l") (new := "") (uses := "GaloisConnection.le_u_l, gc_def, le_trans, GaloisConnection.l_u_le, OrderHom.monotone, le_bot_iff, le_top, Antitone.comp, exact, have, intro, rw")
:::en
*`l` is monotone.* Keep `GaloisConnection.le_u_l gc b` before you rewrite `gc`.
:::

:::de
*`l` ist monoton.* Halte `GaloisConnection.le_u_l gc b` fest, bevor du `gc` umschreibst.
:::

:::solution
```
intro a b h
have h2 := GaloisConnection.le_u_l gc b
rw [gc_def] at gc
rw [gc]
exact le_trans h h2
```
:::
:::solution
```
intro a b h
have h2 := GaloisConnection.le_u_l gc b
rw [gc_def] at gc
exact (gc a (l b)).mpr (le_trans h h2)
```
:::
::::

::::leanonly (proof := "{α β : Type} [Preorder α] [Preorder β] {l : α → β} {u : β → α} (gc : GaloisConnection l u) : Monotone u") (lemma := "GaloisConnection.monotone_u") (new := "") (uses := "GaloisConnection.l_u_le, gc_def, le_trans, GaloisConnection.le_u_l, OrderHom.monotone, le_bot_iff, le_top, Antitone.comp, exact, have, intro, rw")
:::en
*And `u` too.*
:::

:::de
*Und auch `u`.*
:::

:::solution
```
intro a b h
have h2 := GaloisConnection.l_u_le gc a
rw [gc_def] at gc
rw [← gc]
exact le_trans h2 h
```
:::
:::solution
```
intro a b h
have h2 := GaloisConnection.l_u_le gc a
rw [gc_def] at gc
exact (gc (u a) b).mp (le_trans h2 h)
```
:::
::::

::::leanonly (label := "gc_u_l_u_l") (proof := "{α β : Type} [PartialOrder α] [Preorder β] {l : α → β} {u : β → α} (gc : GaloisConnection l u) (a : α) : u (l (u (l a))) = u (l a)") (new := "") (uses := "le_antisymm, GaloisConnection.monotone_u, GaloisConnection.l_u_le, GaloisConnection.le_u_l, GaloisConnection.monotone_l, gc_def, OrderHom.monotone, le_bot_iff, le_top, apply, exact")
:::en
*Twice is once.*
:::

:::de
*Zweimal ist einmal.*
:::

:::solution
```
apply le_antisymm
apply GaloisConnection.monotone_u gc
exact GaloisConnection.l_u_le gc (l a)
exact GaloisConnection.le_u_l gc (u (l a))
```
:::
:::solution
```
apply le_antisymm
exact GaloisConnection.monotone_u gc (GaloisConnection.l_u_le gc (l a))
exact GaloisConnection.le_u_l gc (u (l a))
```
:::
::::

::::leanonly (proof := "{α β : Type} [Lattice α] [Lattice β] {l : α → β} {u : β → α} (gc : GaloisConnection l u) (a b : α) : l (a ⊔ b) = l a ⊔ l b") (lemma := "GaloisConnection.l_sup") (new := "") (uses := "eq_of_forall_ge_iff, gc_def, sup_le_iff, le_antisymm, sup_le, le_sup_left, le_sup_right, GaloisConnection.monotone_l, le_inf, GaloisConnection.monotone_u, GaloisConnection.l_u_le, GaloisConnection.le_u_l, OrderHom.monotone, le_bot_iff, apply, exact, intro, rw")
:::en
*Boss 1: `l` keeps suprema.* Both sides have the same upper bounds: `eq_of_forall_ge_iff` from *Orders* and `sup_le_iff` from *Lattices*.
:::

:::de
*Boss 1: `l` erhält Suprema.* Beide Seiten haben dieselben oberen Schranken: `eq_of_forall_ge_iff` aus *Ordnungen* und `sup_le_iff` aus *Verbände*.
:::

:::solution
```
apply eq_of_forall_ge_iff
intro c
rw [gc_def] at gc
rw [sup_le_iff, gc, gc, gc, sup_le_iff]
```
:::
:::solution
```
apply eq_of_forall_ge_iff
intro c
rw [gc_def] at gc
rw [gc, sup_le_iff, sup_le_iff, gc, gc]
```
:::
:::solution
```
apply le_antisymm
rw [gc_def] at gc
rw [gc]
apply sup_le
rw [← gc]
exact le_sup_left
rw [← gc]
exact le_sup_right
apply sup_le
exact GaloisConnection.monotone_l gc le_sup_left
exact GaloisConnection.monotone_l gc le_sup_right
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} : GaloisConnection (Set.image f) (Set.preimage f)") (lemma := "Set.image_preimage") (new := "") (uses := "gc_def, Set.mem_preimage, Set.mem_image, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, GaloisConnection.le_u_l, apply, constructor, exact, intro, obtain, rfl, rw, use")
:::en
*Image and preimage, a Galois connection.* `f '' s ⊆ t` exactly when `s ⊆ f ⁻¹' t`; on sets `≤` is `⊆`. `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`, `Set.mem_preimage : x ∈ f ⁻¹' t ↔ f x ∈ t`.
:::

:::de
*Bild und Urbild, eine Galois-Verbindung.* `f '' s ⊆ t` genau dann, wenn `s ⊆ f ⁻¹' t`; auf Mengen ist `≤` dasselbe wie `⊆`. `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`, `Set.mem_preimage : x ∈ f ⁻¹' t ↔ f x ∈ t`.
:::

:::solution
```
rw [gc_def]
intro s t
constructor
intro h x hx
rw [Set.mem_preimage]
apply h
rw [Set.mem_image]
exact ⟨x, hx, rfl⟩
intro h y hy
rw [Set.mem_image] at hy
obtain ⟨x, hx, rfl⟩ := hy
exact h hx
```
:::
:::solution
```
rw [gc_def]
intro s t
constructor
intro h x hx
exact h ⟨x, hx, rfl⟩
intro h y hy
obtain ⟨x, hx, rfl⟩ := hy
exact h hx
```
:::
:::solution
```
rw [gc_def]
intro s t
constructor
intro h x hx
apply h
use x
intro h y hy
obtain ⟨x, hx, rfl⟩ := hy
apply h
exact hx
```
:::
::::

::::leanonly (label := "gc_image_preimage") (proof := "{α β : Type} (f : α → β) (U : Set β) : f '' (f ⁻¹' U) ⊆ U") (new := "") (uses := "GaloisConnection.l_u_le, Set.image_preimage, Set.image_preimage_eq_inter_range, Set.inter_subset_left, GaloisConnection.le_u_l, GaloisConnection.monotone_u, GaloisConnection.monotone_l, gc_def, Set.mem_image, exact, intro, obtain, rfl, rw")
:::en
*The Galois connection at work (1).*
:::

:::de
*Die Galois-Verbindung bei der Arbeit (1).*
:::

:::solution
```
exact GaloisConnection.l_u_le Set.image_preimage U
```
:::
:::solution
```
intro y hy
obtain ⟨x, hx, rfl⟩ := hy
exact hx
```
:::
:::solution
```
rw [Set.image_preimage_eq_inter_range]
exact Set.inter_subset_left
```
:::
::::

::::leanonly (label := "gc_preimage_image") (proof := "{α β : Type} (f : α → β) (s : Set α) : s ⊆ f ⁻¹' (f '' s)") (new := "") (uses := "GaloisConnection.le_u_l, Set.image_preimage, Set.mem_preimage, Set.mem_image, GaloisConnection.l_u_le, GaloisConnection.monotone_u, GaloisConnection.monotone_l, gc_def, Set.image_preimage_eq_inter_range, exact, intro, rfl, rw, use")
:::en
*The Galois connection at work (2).*
:::

:::de
*Die Galois-Verbindung bei der Arbeit (2).*
:::

:::solution
```
exact GaloisConnection.le_u_l Set.image_preimage s
```
:::
:::solution
```
intro x hx
exact ⟨x, hx, rfl⟩
```
:::
:::solution
```
intro x hx
rw [Set.mem_preimage, Set.mem_image]
use x
```
:::
::::

::::leanonly (label := "image_injective_of_injective") (proof := "{α β : Type} {f : α → β} (hf : Function.Injective f) : Function.Injective (Set.image f)") (new := "") (uses := "Function.LeftInverse.injective, Set.preimage_image_eq, Function.injective_def, le_antisymm, Set.image_preimage, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, apply, constructor, exact, ext, have, intro, obtain, rfl, rw")
:::en
*An injective image.*
:::

:::de
*Ein injektives Bild.*
:::

:::solution
```
exact Function.LeftInverse.injective (fun s ↦ Set.preimage_image_eq s hf)
```
:::
:::solution
```
apply Function.LeftInverse.injective
intro s
exact Set.preimage_image_eq s hf
```
:::
:::solution
```
rw [Function.injective_def]
intro s t h
rw [← Set.preimage_image_eq s hf, ← Set.preimage_image_eq t hf, h]
```
:::
:::solution
```
intro s t h
ext x
constructor
intro hx
have hy : f x ∈ f '' t
rw [← h]
exact ⟨x, hx, rfl⟩
obtain ⟨y, hy, e⟩ := hy
rw [← hf e]
exact hy
intro hx
have hy : f x ∈ f '' s
rw [h]
exact ⟨x, hx, rfl⟩
obtain ⟨y, hy, e⟩ := hy
rw [← hf e]
exact hy
```
:::
:::solution
```
intro s t h
apply le_antisymm
intro x hx
have hy : f x ∈ f '' t
rw [← h]
exact ⟨x, hx, rfl⟩
obtain ⟨y, hy, e⟩ := hy
rw [← hf e]
exact hy
intro x hx
have hy : f x ∈ f '' s
rw [h]
exact ⟨x, hx, rfl⟩
obtain ⟨y, hy, e⟩ := hy
rw [← hf e]
exact hy
```
:::
::::

::::leanonly (label := "gc_mul_div_nat") (proof := "(k : ℕ) (hk : 0 < k) : GaloisConnection (fun n : ℕ ↦ n * k) (fun n : ℕ ↦ n / k)") (new := "Nat.le_div_iff_mul_le") (uses := "gc_def, Nat.le_div_iff_mul_le, Set.image_preimage, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, intro, rw")
:::en
*Multiplying and dividing in ℕ.* `Nat.le_div_iff_mul_le : 0 < k → (x ≤ y / k ↔ x * k ≤ y)`.
:::

:::de
*Multiplizieren und Dividieren in ℕ.* `Nat.le_div_iff_mul_le : 0 < k → (x ≤ y / k ↔ x * k ≤ y)`.
:::

:::solution
```
rw [gc_def]
intro a b
rw [Nat.le_div_iff_mul_le hk]
```
:::
:::solution
```
intro a b
rw [Nat.le_div_iff_mul_le hk]
```
:::
::::

::::leanonly (label := "image_union_without_elements") (proof := "{α β : Type} (f : α → β) (s t : Set α) : f '' (s ∪ t) = f '' s ∪ f '' t") (new := "") (uses := "GaloisConnection.l_sup, Set.image_preimage, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, gc_def, apply, exact")
:::en
*Boss 2: the image of a union, without elements.* On sets `⊔` is `∪`.
:::

:::de
*Boss 2: das Bild einer Vereinigung, ohne Elemente.* Auf Mengen ist `⊔` dasselbe wie `∪`.
:::

:::solution
```
exact GaloisConnection.l_sup Set.image_preimage
```
:::
:::solution
```
apply GaloisConnection.l_sup
exact Set.image_preimage
```
:::
::::
