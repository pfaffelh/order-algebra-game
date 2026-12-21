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
Image and preimage of a function `f : α → β`, and the properties *injective* and *surjective*. The preimage keeps all operations on sets; the image keeps unions, but intersections only up to `⊆`.
:::

:::de
Bild und Urbild einer Funktion `f : α → β`, und die Eigenschaften *injektiv* und *surjektiv*. Das Urbild verträgt sich mit allen Mengenoperationen; das Bild mit Vereinigungen, mit Durchschnitten aber nur bis auf `⊆`.
:::

```
x ∈ f ⁻¹' U          : f x ∈ U
y ∈ f '' s           : ∃ x ∈ s, f x = y
y ∈ Set.range f      : ∃ x, f x = y
Function.Injective f  : ∀ a b, f a = f b → a = b
Function.Surjective f : ∀ y, ∃ x, f x = y
```
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (U V : Set β) : f ⁻¹' (U ∩ V) = f ⁻¹' U ∩ f ⁻¹' V") (lemma := "Set.preimage_inter") (new := "Set.mem_preimage") (uses := "Set.mem_preimage, Set.mem_inter_iff, constructor, exact, ext, intro, rw")
:::en
*Preimage.* `f ⁻¹' U` is the set of all `x` with `f x ∈ U`: `Set.mem_preimage : x ∈ f ⁻¹' U ↔ f x ∈ U`.

Source: Lean course, sheet 2.3-b, exercise 7.
:::

:::de
*Urbild.* `f ⁻¹' U` ist die Menge aller `x` mit `f x ∈ U`: `Set.mem_preimage : x ∈ f ⁻¹' U ↔ f x ∈ U`.

Quelle: Lean-Kurs, Blatt 2.3-b, Aufgabe 7.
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
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (U V : Set β) : f ⁻¹' (U ∪ V) = f ⁻¹' U ∪ f ⁻¹' V") (lemma := "Set.preimage_union") (new := "") (uses := "Set.mem_preimage, Set.mem_union, Set.preimage_inter, Set.mem_inter_iff, constructor, exact, ext, intro, rw")
:::en
*Preimage of a union.*

Source: Lean course, sheet 2.3-b, exercise 6.
:::

:::de
*Urbild einer Vereinigung.*

Quelle: Lean-Kurs, Blatt 2.3-b, Aufgabe 6.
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
::::

::::leanonly (proof := "{α β : Type} {f : α → β} {U V : Set β} (h : U ⊆ V) : f ⁻¹' U ⊆ f ⁻¹' V") (lemma := "Set.preimage_mono") (new := "") (uses := "Set.mem_preimage, Set.preimage_inter, Set.preimage_union, Set.mem_union, Set.mem_inter_iff, exact, intro, rw")
:::en
*The preimage keeps `⊆`.*

Source: Lean course, sheet 2.3-b, exercise 11.
:::

:::de
*Das Urbild erhält `⊆`.*

Quelle: Lean-Kurs, Blatt 2.3-b, Aufgabe 11.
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
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (W : Set γ) : (g ∘ f) ⁻¹' W = f ⁻¹' (g ⁻¹' W)") (lemma := "Set.preimage_comp") (new := "Function.comp_apply") (uses := "Set.mem_preimage, Function.comp_apply, Set.preimage_union, Set.preimage_inter, Set.preimage_mono, Set.mem_union, constructor, exact, ext, intro, rw")
:::en
*Preimage of a composition.* `Function.comp_apply : (g ∘ f) x = g (f x)`.

Source: Lean course, sheet 2.3-b, exercise 4.
:::

:::de
*Urbild einer Verkettung.* `Function.comp_apply : (g ∘ f) x = g (f x)`.

Quelle: Lean-Kurs, Blatt 2.3-b, Aufgabe 4.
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
::::

::::leanonly (proof := "{α β : Type} {f : α → β} {s t : Set α} (h : s ⊆ t) : f '' s ⊆ f '' t") (lemma := "Set.image_mono") (new := "Set.mem_image") (uses := "Set.mem_image, Set.mem_preimage, Set.preimage_mono, Set.preimage_union, Set.preimage_inter, Set.preimage_comp, exact, intro, obtain, rw")
:::en
*Image.* `f '' s` is the set of all `f x` with `x ∈ s`: `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`. `obtain ⟨x, hx, rfl⟩ := hy` takes the `x` and puts `f x` for `y` everywhere.

Source: Lean course, sheet 2.3-b, exercise 10.
:::

:::de
*Bild.* `f '' s` ist die Menge aller `f x` mit `x ∈ s`: `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`. `obtain ⟨x, hx, rfl⟩ := hy` nimmt das `x` und setzt überall `f x` für `y` ein.

Quelle: Lean-Kurs, Blatt 2.3-b, Aufgabe 10.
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
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (s t : Set α) : f '' (s ∩ t) ⊆ f '' s ∩ f '' t") (lemma := "Set.image_inter_subset") (new := "") (uses := "Set.mem_inter_iff, Set.image_mono, Set.preimage_comp, Set.mem_image, Set.preimage_mono, constructor, exact, intro, obtain, rw")
:::en
*Image of an intersection.* Only `⊆`: two different points can have the same image.

Source: Lean course, sheet 2.3-b, exercise 9.
:::

:::de
*Bild eines Durchschnitts.* Nur `⊆`: Zwei verschiedene Punkte können dasselbe Bild haben.

Quelle: Lean-Kurs, Blatt 2.3-b, Aufgabe 9.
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
::::

::::leanonly (proof := "{α β γ : Type} (g : β → γ) (f : α → β) (s : Set α) : (g ∘ f) '' s = g '' (f '' s)") (lemma := "Set.image_comp") (new := "") (uses := "Set.image_inter_subset, Set.image_mono, Set.mem_image, Set.preimage_comp, constructor, exact, ext, intro, obtain")
:::en
*Image of a composition.*

Source: Lean course, sheet 2.3-b, exercise 5.
:::

:::de
*Bild einer Verkettung.*

Quelle: Lean-Kurs, Blatt 2.3-b, Aufgabe 5.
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
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (U : Set β) : f '' (f ⁻¹' U) = U ∩ Set.range f") (lemma := "Set.image_preimage_eq_inter_range") (new := "Set.mem_range") (uses := "Set.mem_image, Set.mem_inter_iff, Set.mem_range, Set.mem_preimage, Set.image_inter_subset, Set.image_mono, Set.preimage_comp, Set.image_comp, constructor, exact, ext, intro, obtain, rw")
:::en
*Image of the preimage.* `Set.range f` is the set of all values: `Set.mem_range : y ∈ Set.range f ↔ ∃ x, f x = y`.

Source: Lean course, sheet 2.3-b, exercise 1.
:::

:::de
*Bild des Urbilds.* `Set.range f` ist die Menge aller Werte: `Set.mem_range : y ∈ Set.range f ↔ ∃ x, f x = y`.

Quelle: Lean-Kurs, Blatt 2.3-b, Aufgabe 1.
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
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (hf : Function.Injective f) (hg : Function.Injective g) : Function.Injective (g ∘ f)") (lemma := "Function.Injective.comp") (new := "") (uses := "Set.image_preimage_eq_inter_range, Set.image_comp, Set.mem_range, Set.image_inter_subset, apply, exact, intro")
:::en
*Injective.* `Function.Injective f` means `∀ a b, f a = f b → a = b`; `intro a b h` takes `a`, `b` and the equation.

Source: Lean course, sheet 2.3-c, exercise 1.
:::

:::de
*Injektiv.* `Function.Injective f` heißt `∀ a b, f a = f b → a = b`; `intro a b h` nimmt `a`, `b` und die Gleichung.

Quelle: Lean-Kurs, Blatt 2.3-c, Aufgabe 1.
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
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (hg : Function.Surjective g) (hf : Function.Surjective f) : Function.Surjective (g ∘ f)") (lemma := "Function.Surjective.comp") (new := "") (uses := "Function.comp_apply, Function.Injective.comp, Set.image_preimage_eq_inter_range, Set.mem_range, Set.image_comp, exact, intro, obtain, rw, use")
:::en
*Surjective.* `Function.Surjective f` means `∀ y, ∃ x, f x = y`.

Source: Lean course, sheet 2.3-c, exercise 2.
:::

:::de
*Surjektiv.* `Function.Surjective f` heißt `∀ y, ∃ x, f x = y`.

Quelle: Lean-Kurs, Blatt 2.3-c, Aufgabe 2.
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
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (h : Function.Injective (g ∘ f)) : Function.Injective f") (lemma := "Function.Injective.of_comp") (new := "") (uses := "Function.comp_apply, Function.Surjective.comp, Function.Injective.comp, Set.mem_range, Set.image_preimage_eq_inter_range, apply, intro, rw")
:::en
*Back from the composition (1).* If `g ∘ f` is injective, so is `f`.

Source: Lean course, sheet 2.3-c, exercise 5.
:::

:::de
*Zurück aus der Verkettung (1).* Ist `g ∘ f` injektiv, dann auch `f`.

Quelle: Lean-Kurs, Blatt 2.3-c, Aufgabe 5.
:::

:::solution
```
intro a b hab
apply h
rw [Function.comp_apply, Function.comp_apply, hab]
```
:::
::::

::::leanonly (proof := "{α β γ : Type} {f : α → β} {g : β → γ} (h : Function.Surjective (g ∘ f)) : Function.Surjective g") (lemma := "Function.Surjective.of_comp") (new := "") (uses := "Function.Injective.of_comp, Function.Surjective.comp, Function.Injective.comp, Set.mem_range, exact, intro, obtain")
:::en
*Back from the composition (2).* If `g ∘ f` is surjective, so is `g`.

Source: Lean course, sheet 2.3-c, exercise 6.
:::

:::de
*Zurück aus der Verkettung (2).* Ist `g ∘ f` surjektiv, dann auch `g`.

Quelle: Lean-Kurs, Blatt 2.3-c, Aufgabe 6.
:::

:::solution
```
intro z
obtain ⟨x, hx⟩ := h z
exact ⟨f x, hx⟩
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} {k : β → α} (h : Function.LeftInverse k f) : Function.Injective f") (lemma := "Function.LeftInverse.injective") (new := "") (uses := "Function.Surjective.of_comp, Function.Injective.of_comp, Function.Surjective.comp, Function.Injective.comp, exact, intro, rw")
:::en
*A left inverse.* `Function.LeftInverse k f` means `∀ x, k (f x) = x`; so `h a : k (f a) = a`.

Source: Lean course, sheet 2.3-c, exercise 7.
:::

:::de
*Ein Linksinverses.* `Function.LeftInverse k f` heißt `∀ x, k (f x) = x`; also ist `h a : k (f a) = a`.

Quelle: Lean-Kurs, Blatt 2.3-c, Aufgabe 7.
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
::::

::::leanonly (proof := "{α β : Type} {f : α → β} {k : β → α} (h : Function.RightInverse k f) : Function.Surjective f") (lemma := "Function.RightInverse.surjective") (new := "") (uses := "Function.LeftInverse.injective, Function.Surjective.of_comp, Function.Injective.of_comp, Function.Surjective.comp, exact, intro, use")
:::en
*A right inverse.* `Function.RightInverse k f` means `∀ y, f (k y) = y`.

Source: Lean course, sheet 2.3-c, exercise 8.
:::

:::de
*Ein Rechtsinverses.* `Function.RightInverse k f` heißt `∀ y, f (k y) = y`.

Quelle: Lean-Kurs, Blatt 2.3-c, Aufgabe 8.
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

::::leanonly (proof := ": Function.Injective (fun n : ℕ ↦ n + 1) ∧ ¬ Function.Surjective (fun n : ℕ ↦ n + 1)") (new := "Nat.add_right_cancel, Nat.succ_ne_zero") (uses := "Nat.add_right_cancel, Nat.succ_ne_zero, Function.RightInverse.surjective, Function.LeftInverse.injective, Function.Surjective.of_comp, Function.Injective.of_comp, constructor, exact, intro, obtain")
:::en
*The successor.* Injective, but `0` is no value. `Nat.add_right_cancel : n + m = k + m → n = k`, `Nat.succ_ne_zero n : n + 1 ≠ 0`.

Source: Lean course, sheet 2.3-c, exercises 9 and 10.
:::

:::de
*Der Nachfolger.* Injektiv, aber `0` ist kein Wert. `Nat.add_right_cancel : n + m = k + m → n = k`, `Nat.succ_ne_zero n : n + 1 ≠ 0`.

Quelle: Lean-Kurs, Blatt 2.3-c, Aufgaben 9 and 10.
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
::::

::::leanonly (proof := "{α β : Type} {f : α → β} (U : Set β) (hf : Function.Surjective f) : f '' (f ⁻¹' U) = U") (lemma := "Set.image_preimage_eq") (new := "") (uses := "Function.RightInverse.surjective, Function.LeftInverse.injective, Nat.add_right_cancel, Nat.succ_ne_zero, constructor, exact, ext, intro, obtain")
:::en
*Surjective: image of the preimage.* Every `y` is a value, `hf y : ∃ x, f x = y`.

Source: Mathlib, `Set.image_preimage_eq`.
:::

:::de
*Surjektiv: Bild des Urbilds.* Jedes `y` ist ein Wert, `hf y : ∃ x, f x = y`.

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
::::

::::leanonly (proof := "{α β : Type} {f : α → β} (s : Set α) (hf : Function.Injective f) : f ⁻¹' (f '' s) = s") (lemma := "Set.preimage_image_eq") (new := "") (uses := "Set.image_preimage_eq, Function.RightInverse.surjective, Nat.add_right_cancel, Nat.succ_ne_zero, constructor, exact, ext, intro, obtain, rw")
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
::::
