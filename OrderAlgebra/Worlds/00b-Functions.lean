import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Functions" =>

%%%
htmlSplit := .never
number := false
file := "Functions"
%%%

::::hint (anchor := "intro")
:::en
Image and preimage of a function `f : α → β`, and the properties *injective* and *surjective*. In many levels you first choose what holds: tap the gap ▢ in the statement.
:::

:::de
Bild und Urbild einer Funktion `f : α → β`, und die Eigenschaften *injektiv* und *surjektiv*. In vielen Leveln wählst du zuerst, was gilt: Tippe auf die Lücke ▢ in der Aussage.
:::

```
x ∈ f ⁻¹' U          : f x ∈ U
y ∈ f '' s           : ∃ x ∈ s, f x = y
y ∈ Set.range f      : ∃ x, f x = y
Function.Injective f  : ∀ a b, f a = f b → a = b
Function.Surjective f : ∀ y, ∃ x, f x = y
```
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (U V : Set β) : f ⁻¹' (U ∩ V) = f ⁻¹' U ⟦∩ ‖ ∩, ∪⟧ f ⁻¹' V") (lemma := "Set.preimage_inter") (new := "Set.mem_preimage") (uses := "Set.mem_preimage, Set.mem_inter_iff, constructor, exact, ext, intro, rfl, rw")
:::en
*Preimage.* `f ⁻¹' U` is the set of all `x` with `f x ∈ U`: `Set.mem_preimage : x ∈ f ⁻¹' U ↔ f x ∈ U`.
:::

:::de
*Urbild.* `f ⁻¹' U` ist die Menge aller `x` mit `f x ∈ U`: `Set.mem_preimage : x ∈ f ⁻¹' U ↔ f x ∈ U`.
:::

:::solution
```
ext x
rw [Set.mem_preimage, Set.mem_inter_iff, Set.mem_inter_iff, Set.mem_preimage, Set.mem_preimage]
```
:::
:::solution
```
ext x
constructor
intro h
exact h
intro h
exact h
```
:::
:::solution
```
ext x
rfl
```
:::
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (U V : Set β) : f ⁻¹' (U ∪ V) = f ⁻¹' U ⟦∪ ‖ ∪, ∩⟧ f ⁻¹' V") (lemma := "Set.preimage_union") (new := "") (uses := "Set.mem_preimage, Set.mem_union, Set.preimage_inter, Set.mem_inter_iff, constructor, exact, ext, intro, rfl, rw")
:::en
*Preimage of a union.*
:::

:::de
*Urbild einer Vereinigung.*
:::

:::solution
```
ext x
rw [Set.mem_preimage, Set.mem_union, Set.mem_union, Set.mem_preimage, Set.mem_preimage]
```
:::
:::solution
```
ext x
constructor
intro h
exact h
intro h
exact h
```
:::
:::solution
```
ext x
rfl
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} {U V : Set β} (h : U ⊆ V) : f ⁻¹' U ⟦⊆ ‖ ⊆, =, ⊇⟧ f ⁻¹' V") (lemma := "Set.preimage_mono") (new := "") (uses := "Set.mem_preimage, Set.preimage_inter, Set.preimage_union, Set.mem_union, Set.mem_inter_iff, apply, exact, intro, rw")
:::en
*The preimage keeps `⊆`.*
:::

:::de
*Das Urbild erhält `⊆`.*
:::

:::solution
```
intro x hx
rw [Set.mem_preimage] at hx
rw [Set.mem_preimage]
exact h hx
```
:::
:::solution
```
intro x hx
exact h hx
```
:::
:::solution
```
intro x hx
apply h
exact hx
```
:::
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (W : Set γ) : (g ∘ f) ⁻¹' W = f ⁻¹' (g ⁻¹' W)") (lemma := "Set.preimage_comp") (new := "Function.comp_apply") (uses := "Set.mem_preimage, Function.comp_apply, Set.preimage_union, Set.preimage_inter, Set.preimage_mono, Set.mem_union, constructor, exact, ext, intro, rfl, rw")
:::en
*Preimage of a composition.* `Function.comp_apply : (g ∘ f) x = g (f x)`.
:::

:::de
*Urbild einer Verkettung.* `Function.comp_apply : (g ∘ f) x = g (f x)`.
:::

:::solution
```
ext x
rw [Set.mem_preimage, Set.mem_preimage, Set.mem_preimage, Function.comp_apply]
```
:::
:::solution
```
ext x
constructor
intro h
exact h
intro h
exact h
```
:::
:::solution
```
ext x
rfl
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} {s t : Set α} (h : s ⊆ t) : f '' s ⟦⊆ ‖ ⊆, =, ⊇⟧ f '' t") (lemma := "Set.image_mono") (new := "Set.mem_image") (uses := "Set.mem_image, Set.mem_preimage, Set.preimage_mono, Set.preimage_union, Set.preimage_inter, Set.preimage_comp, exact, intro, obtain, rfl, rw, use")
:::en
*Image.* `f '' s` is the set of all `f x` with `x ∈ s`: `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`. `obtain ⟨x, hx, rfl⟩ := hy` takes the `x` and puts `f x` for `y` everywhere.
:::

:::de
*Bild.* `f '' s` ist die Menge aller `f x` mit `x ∈ s`: `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`. `obtain ⟨x, hx, rfl⟩ := hy` nimmt das `x` und setzt überall `f x` für `y` ein.
:::

:::solution
```
intro y hy
rw [Set.mem_image] at hy
obtain ⟨x, hx, rfl⟩ := hy
rw [Set.mem_image]
exact ⟨x, h hx, rfl⟩
```
:::
:::solution
```
intro y hy
obtain ⟨x, hx, rfl⟩ := hy
exact ⟨x, h hx, rfl⟩
```
:::
:::solution
```
intro y hy
obtain ⟨x, hx, rfl⟩ := hy
use x
exact ⟨h hx, rfl⟩
```
:::
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (s t : Set α) : f '' (s ∩ t) ⟦⊆ ‖ ⊆, =, ⊇⟧ f '' s ∩ f '' t") (lemma := "Set.image_inter_subset") (new := "") (uses := "Set.mem_inter_iff, Set.subset_inter, Set.image_mono, Set.inter_subset_left, Set.mem_image, Set.preimage_comp, Set.preimage_mono, Set.preimage_union, apply, constructor, exact, intro, obtain, rfl, rw")
:::en
*Image of an intersection.* Only `⊆`: two different points can have the same image.
:::

:::de
*Bild eines Durchschnitts.* Nur `⊆`: Zwei verschiedene Punkte können dasselbe Bild haben.
:::

:::solution
```
intro y hy
obtain ⟨x, ⟨hs, ht⟩, rfl⟩ := hy
exact ⟨⟨x, hs, rfl⟩, ⟨x, ht, rfl⟩⟩
```
:::
:::solution
```
intro y hy
obtain ⟨x, hx, rfl⟩ := hy
rw [Set.mem_inter_iff] at hx
obtain ⟨hs, ht⟩ := hx
constructor
exact ⟨x, hs, rfl⟩
exact ⟨x, ht, rfl⟩
```
:::
:::solution
```
apply Set.subset_inter
exact Set.image_mono Set.inter_subset_left
apply Set.image_mono
intro x hx
exact hx.2
```
:::
::::

::::leanonly (proof := "{α β γ : Type} (g : β → γ) (f : α → β) (s : Set α) : (g ∘ f) '' s = g '' (f '' s)") (lemma := "Set.image_comp") (new := "") (uses := "Set.mem_image, Function.comp_apply, Set.mem_preimage, Set.image_mono, Set.preimage_comp, Set.preimage_mono, Set.preimage_union, constructor, exact, ext, intro, obtain, rfl, rw, use")
:::en
*Image of a composition.*
:::

:::de
*Bild einer Verkettung.*
:::

:::solution
```
ext z
constructor
intro h
obtain ⟨x, hx, rfl⟩ := h
exact ⟨f x, ⟨x, hx, rfl⟩, rfl⟩
intro h
obtain ⟨y, ⟨x, hx, rfl⟩, rfl⟩ := h
exact ⟨x, hx, rfl⟩
```
:::
:::solution
```
ext z
rw [Set.mem_image, Set.mem_image]
constructor
intro h
obtain ⟨x, hx, hz⟩ := h
rw [Function.comp_apply] at hz
exact ⟨f x, ⟨x, hx, rfl⟩, hz⟩
intro h
obtain ⟨y, ⟨x, hx, rfl⟩, hz⟩ := h
use x
rw [Function.comp_apply]
exact ⟨hx, hz⟩
```
:::
:::solution
```
ext x
constructor
intro h
obtain ⟨x', hx', h2⟩ := h
use f x'
constructor
use x'
exact h2
intro h
obtain ⟨y, ⟨x', hx', h⟩, h2⟩ := h
use x'
constructor
exact hx'
rw [← h2, ← h]
rfl
```
:::
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (U : Set β) : f '' (f ⁻¹' U) = U ⟦∩ ‖ ∩, ∪⟧ Set.range f") (lemma := "Set.image_preimage_eq_inter_range") (new := "Set.mem_range") (uses := "Set.mem_image, Set.mem_inter_iff, Set.mem_range, Set.mem_preimage, Set.image_mono, Set.preimage_comp, Set.preimage_mono, Set.preimage_union, constructor, exact, ext, intro, obtain, rfl, rw, use")
:::en
*Image of the preimage.* `Set.range f` is the set of all values: `Set.mem_range : y ∈ Set.range f ↔ ∃ x, f x = y`.
:::

:::de
*Bild des Urbilds.* `Set.range f` ist die Menge aller Werte: `Set.mem_range : y ∈ Set.range f ↔ ∃ x, f x = y`.
:::

:::solution
```
ext y
constructor
intro h
obtain ⟨x, hx, rfl⟩ := h
exact ⟨hx, ⟨x, rfl⟩⟩
intro h
obtain ⟨hy, ⟨x, rfl⟩⟩ := h
exact ⟨x, hy, rfl⟩
```
:::
:::solution
```
ext y
rw [Set.mem_image, Set.mem_inter_iff, Set.mem_range]
constructor
intro h
obtain ⟨x, hx, rfl⟩ := h
rw [Set.mem_preimage] at hx
exact ⟨hx, ⟨x, rfl⟩⟩
intro h
obtain ⟨hy, ⟨x, rfl⟩⟩ := h
exact ⟨x, hy, rfl⟩
```
:::
:::solution
```
ext y
constructor
intro h
obtain ⟨x, hx, rfl⟩ := h
constructor
exact hx
use x
intro h
obtain ⟨hy, x, hx⟩ := h
use x
rw [Set.mem_preimage, hx]
exact ⟨hy, rfl⟩
```
:::
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (U : Set β) : f '' (f ⁻¹' U) ⟦⊆ ‖ ⊆, =, ⊇⟧ U") (lemma := "Set.image_preimage_subset") (new := "") (uses := "Set.image_preimage_eq_inter_range, Set.inter_subset_left, Set.mem_image, Set.mem_preimage, Set.image_mono, Set.preimage_comp, Set.preimage_mono, Set.preimage_union, exact, intro, obtain, rfl, rw")
:::en
*Image of the preimage, for every `f`.*
:::

:::de
*Bild des Urbilds, für jedes `f`.*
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
:::solution
```
intro y hy
rw [Set.mem_image] at hy
obtain ⟨x, hx, h⟩ := hy
rw [← h]
exact hx
```
:::
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (s : Set α) : s ⟦⊆ ‖ ⊆, =, ⊇⟧ f ⁻¹' (f '' s)") (lemma := "Set.subset_preimage_image") (new := "") (uses := "Set.mem_preimage, Set.mem_image, Set.image_preimage_eq_inter_range, Set.image_mono, Set.preimage_comp, Set.preimage_mono, exact, intro, rfl, rw, use")
:::en
*Preimage of the image, for every `f`.*
:::

:::de
*Urbild des Bilds, für jedes `f`.*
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
rw [Set.mem_preimage]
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

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (hf : Function.Injective f) (hg : Function.Injective g) : Function.Injective (g ∘ f)") (lemma := "Function.Injective.comp") (new := "Function.injective_def") (uses := "Function.injective_def, Set.image_preimage_eq_inter_range, Set.mem_image, Set.image_mono, Set.preimage_comp, apply, exact, intro, rw")
:::en
*Injective.* `Function.Injective f` means `∀ a b, f a = f b → a = b`; `intro a b h` takes `a`, `b` and the equation. `rw [Function.injective_def] at hf` writes the definition out.
:::

:::de
*Injektiv.* `Function.Injective f` heißt `∀ a b, f a = f b → a = b`; `intro a b h` nimmt `a`, `b` und die Gleichung. `rw [Function.injective_def] at hf` schreibt die Definition aus.
:::

:::solution
```
intro a b h
exact hf (hg h)
```
:::
:::solution
```
intro a b h
apply hf
apply hg
exact h
```
:::
:::solution
```
rw [Function.injective_def] at hf hg ⊢
intro a b h
exact hf a b (hg (f a) (f b) h)
```
:::
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (hg : Function.Surjective g) (hf : Function.Surjective f) : Function.Surjective (g ∘ f)") (lemma := "Function.Surjective.comp") (new := "") (uses := "Function.comp_apply, Function.Injective.comp, Function.injective_def, Set.image_preimage_eq_inter_range, Set.mem_image, exact, intro, obtain, rfl, rw, use")
:::en
*Surjective.* `Function.Surjective f` means `∀ y, ∃ x, f x = y`.
:::

:::de
*Surjektiv.* `Function.Surjective f` heißt `∀ y, ∃ x, f x = y`.
:::

:::solution
```
intro z
obtain ⟨y, rfl⟩ := hg z
obtain ⟨x, rfl⟩ := hf y
exact ⟨x, rfl⟩
```
:::
:::solution
```
intro z
obtain ⟨y, hy⟩ := hg z
obtain ⟨x, hx⟩ := hf y
use x
rw [Function.comp_apply, hx, hy]
```
:::
:::solution
```
intro z
obtain ⟨y, hy⟩ := hg z
obtain ⟨x, hx⟩ := hf y
rw [← hx] at hy
exact ⟨x, hy⟩
```
:::
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (h : Function.Injective (g ∘ f)) : Function.Injective ⟦f ‖ f, g⟧") (lemma := "Function.Injective.of_comp") (new := "") (uses := "Function.comp_apply, Function.injective_def, Function.Surjective.comp, Function.Injective.comp, Set.image_preimage_eq_inter_range, Set.mem_image, apply, exact, have, intro, rw")
:::en
*Back from the composition (1).* If `g ∘ f` is injective, so is `f`.
:::

:::de
*Zurück aus der Verkettung (1).* Ist `g ∘ f` injektiv, dann auch `f`.
:::

:::solution
```
intro a b hab
apply h
rw [Function.comp_apply, Function.comp_apply, hab]
```
:::
:::solution
```
intro a b hab
have h2 : (g ∘ f) a = (g ∘ f) b
rw [Function.comp_apply, Function.comp_apply, hab]
exact h h2
```
:::
:::solution
```
rw [Function.injective_def] at h ⊢
intro a b hab
apply h a b
rw [Function.comp_apply, Function.comp_apply, hab]
```
:::
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (h : Function.Surjective (g ∘ f)) : Function.Surjective ⟦g ‖ g, f⟧") (lemma := "Function.Surjective.of_comp") (new := "") (uses := "Function.Injective.of_comp, Function.Surjective.comp, Function.injective_def, Function.Injective.comp, exact, intro, obtain, rfl, use")
:::en
*Back from the composition (2).* If `g ∘ f` is surjective, so is `g`.
:::

:::de
*Zurück aus der Verkettung (2).* Ist `g ∘ f` surjektiv, dann auch `g`.
:::

:::solution
```
intro z
obtain ⟨x, hx⟩ := h z
exact ⟨f x, hx⟩
```
:::
:::solution
```
intro z
obtain ⟨x, hx⟩ := h z
use f x
exact hx
```
:::
:::solution
```
intro z
obtain ⟨x, rfl⟩ := h z
exact ⟨f x, rfl⟩
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} {k : β → α} (h : Function.LeftInverse k f) : Function.⟦Injective ‖ Injective, Surjective⟧ f") (lemma := "Function.LeftInverse.injective") (new := "") (uses := "Function.Surjective.of_comp, Function.Injective.of_comp, Function.Surjective.comp, Function.injective_def, exact, have, intro, rw")
:::en
*A left inverse.* `Function.LeftInverse k f` means `∀ x, k (f x) = x`; so `h a : k (f a) = a`.
:::

:::de
*Ein Linksinverses.* `Function.LeftInverse k f` heißt `∀ x, k (f x) = x`; also ist `h a : k (f a) = a`.
:::

:::solution
```
intro a b hab
rw [← h a, ← h b, hab]
```
:::
:::solution
```
intro a b hab
rw [← h a, hab]
exact h b
```
:::
:::solution
```
intro a b hab
have h2 : k (f a) = k (f b)
rw [hab]
rw [h a, h b] at h2
exact h2
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} {k : β → α} (h : Function.RightInverse k f) : Function.⟦Surjective ‖ Surjective, Injective⟧ f") (lemma := "Function.RightInverse.surjective") (new := "") (uses := "Function.LeftInverse.injective, Function.Surjective.of_comp, Function.Injective.of_comp, Function.Surjective.comp, exact, intro, use")
:::en
*A right inverse.* `Function.RightInverse k f` means `∀ y, f (k y) = y`.
:::

:::de
*Ein Rechtsinverses.* `Function.RightInverse k f` heißt `∀ y, f (k y) = y`.
:::

:::solution
```
intro y
exact ⟨k y, h y⟩
```
:::
:::solution
```
intro y
use k y
exact h y
```
:::
::::

::::leanonly (proof := ": Function.Injective (fun n : ℕ ↦ n + 1) ∧ ¬ Function.Surjective (fun n : ℕ ↦ n + 1)") (new := "Nat.add_right_cancel, Nat.succ_ne_zero") (uses := "Nat.add_right_cancel, Nat.succ_ne_zero, Function.RightInverse.surjective, Function.LeftInverse.injective, Function.Surjective.of_comp, Function.Injective.of_comp, apply, constructor, exact, have, intro, obtain")
:::en
*The successor.* Injective, but `0` is no value. `Nat.add_right_cancel : n + m = k + m → n = k`, `Nat.succ_ne_zero n : n + 1 ≠ 0`.
:::

:::de
*Der Nachfolger.* Injektiv, aber `0` ist kein Wert. `Nat.add_right_cancel : n + m = k + m → n = k`, `Nat.succ_ne_zero n : n + 1 ≠ 0`.
:::

:::solution
```
constructor
intro a b h
exact Nat.add_right_cancel h
intro h
obtain ⟨n, hn⟩ := h 0
exact Nat.succ_ne_zero n hn
```
:::
:::solution
```
constructor
intro a b h
apply Nat.add_right_cancel
exact h
intro h
obtain ⟨n, hn⟩ := h 0
apply Nat.succ_ne_zero n
exact hn
```
:::
:::solution
```
constructor
intro a b h
exact Nat.add_right_cancel h
intro h
have h2 := h 0
obtain ⟨n, hn⟩ := h2
exact Nat.succ_ne_zero n hn
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} (U : Set β) (hf : Function.⟦Surjective ‖ Surjective, Injective⟧ f) : f '' (f ⁻¹' U) = U") (lemma := "Set.image_preimage_eq") (new := "") (uses := "Set.image_preimage_eq_inter_range, Set.Subset.antisymm_iff, Set.inter_subset_left, Set.mem_inter_iff, Set.mem_range, Set.subset_inter, Set.Subset.refl, Function.RightInverse.surjective, Function.LeftInverse.injective, Set.image_comp, Set.image_inter_subset, apply, constructor, exact, ext, intro, obtain, rfl, rw")
:::en
*Surjective: image of the preimage.*

Source: Mathlib, `Set.image_preimage_eq`.
:::

:::de
*Surjektiv: Bild des Urbilds.*

Quelle: Mathlib, `Set.image_preimage_eq`.
:::

:::solution
```
ext y
constructor
intro h
obtain ⟨x, hx, rfl⟩ := h
exact hx
intro hy
obtain ⟨x, rfl⟩ := hf y
exact ⟨x, hy, rfl⟩
```
:::
:::solution
```
rw [Set.image_preimage_eq_inter_range]
ext y
constructor
intro h
exact h.1
intro hy
exact ⟨hy, hf y⟩
```
:::
:::solution
```
ext y
constructor
intro h
obtain ⟨x, hx, rfl⟩ := h
exact hx
intro hy
obtain ⟨x, hx⟩ := hf y
rw [← hx] at hy
exact ⟨x, hy, hx⟩
```
:::
:::solution
```
rw [Set.image_preimage_eq_inter_range]
rw [Set.Subset.antisymm_iff]
constructor
exact Set.inter_subset_left
intro y hy
rw [Set.mem_inter_iff, Set.mem_range]
exact ⟨hy, hf y⟩
```
:::
:::solution
```
rw [Set.image_preimage_eq_inter_range]
rw [Set.Subset.antisymm_iff]
constructor
exact Set.inter_subset_left
apply Set.subset_inter
exact Set.Subset.refl U
intro y hy
rw [Set.mem_range]
exact hf y
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} (s : Set α) (hf : Function.⟦Injective ‖ Injective, Surjective⟧ f) : f ⁻¹' (f '' s) = s") (lemma := "Set.preimage_image_eq") (new := "") (uses := "Set.mem_preimage, Set.mem_image, Set.Subset.antisymm_iff, Set.image_preimage_eq_inter_range, Set.image_comp, Set.image_inter_subset, Set.image_preimage_eq, constructor, exact, ext, intro, obtain, rfl, rw, use")
:::en
*Boss: injective, preimage of the image.* For a function that is not injective this fails: `f '' s` also catches the other points with the same value.

Source: Mathlib, `Set.preimage_image_eq`.
:::

:::de
*Boss: injektiv, Urbild des Bilds.* Für eine nicht injektive Funktion stimmt das nicht: `f '' s` erfasst auch die anderen Punkte mit demselben Wert.

Quelle: Mathlib, `Set.preimage_image_eq`.
:::

:::solution
```
ext x
constructor
intro h
obtain ⟨y, hy, hfy⟩ := h
rw [← hf hfy]
exact hy
intro hx
exact ⟨x, hx, rfl⟩
```
:::
:::solution
```
ext x
rw [Set.mem_preimage, Set.mem_image]
constructor
intro h
obtain ⟨y, hy, hfy⟩ := h
rw [hf hfy] at hy
exact hy
intro hx
use x
```
:::
:::solution
```
rw [Set.Subset.antisymm_iff]
constructor
intro x h
obtain ⟨y, hy, hfy⟩ := h
rw [← hf hfy]
exact hy
intro x hx
exact ⟨x, hx, rfl⟩
```
:::
::::
