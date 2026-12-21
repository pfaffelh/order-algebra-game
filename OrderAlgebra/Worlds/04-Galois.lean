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

Source: Lean course, notes chapter 2.4.
:::

:::de
*Hin und zurück.* `rw [gc_def] at gc` macht `gc` zu einer Äquivalenz für jedes `a` und `b`.

Quelle: Lean-Kurs, Skript Kapitel 2.4.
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

Source: Lean course, notes chapter 2.4.
:::

:::de
*Zurück und hin.*

Quelle: Lean-Kurs, Skript Kapitel 2.4.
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

Source: Lean course, notes chapter 2.4.
:::

:::de
*`l` ist monoton.* Halte `GaloisConnection.le_u_l gc b` fest, bevor du `gc` umschreibst.

Quelle: Lean-Kurs, Skript Kapitel 2.4.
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

Source: Lean course, notes chapter 2.4.
:::

:::de
*Und auch `u`.*

Quelle: Lean-Kurs, Skript Kapitel 2.4.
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

::::leanonly (proof := "{α β : Type} [PartialOrder α] [Preorder β] {l : α → β} {u : β → α} (gc : GaloisConnection l u) (a : α) : u (l (u (l a))) = u (l a)") (new := "") (uses := "le_antisymm, GaloisConnection.monotone_u, GaloisConnection.l_u_le, GaloisConnection.le_u_l, GaloisConnection.monotone_l, gc_def, OrderHom.monotone, le_bot_iff, le_top, apply, exact")
:::en
*Twice is once.* `u ∘ l` is idempotent.

Source: Lean course, sheet 2.4-a, exercise 28.
:::

:::de
*Zweimal ist einmal.* `u ∘ l` ist idempotent.

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 28.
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

::::leanonly (proof := "{α β : Type} [Lattice α] [Lattice β] {l : α → β} {u : β → α} (gc : GaloisConnection l u) (a b : α) : l (a ⊔ b) = l a ⊔ l b") (lemma := "GaloisConnection.l_sup") (new := "") (uses := "eq_of_forall_ge_iff, gc_def, sup_le_iff, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, GaloisConnection.le_u_l, apply, intro, rw")
:::en
*Boss 1: `l` keeps suprema.* Both sides have the same upper bounds: `eq_of_forall_ge_iff` from *Orders* and `sup_le_iff` from *Lattices*.

Source: Lean course, notes chapter 2.4.
:::

:::de
*Boss 1: `l` erhält Suprema.* Beide Seiten haben dieselben oberen Schranken: `eq_of_forall_ge_iff` aus *Ordnungen* und `sup_le_iff` aus *Verbände*.

Quelle: Lean-Kurs, Skript Kapitel 2.4.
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
::::

::::leanonly (proof := "{α β : Type} (f : α → β) : GaloisConnection (Set.image f) (Set.preimage f)") (lemma := "Set.image_preimage") (new := "") (uses := "gc_def, Set.mem_preimage, Set.mem_image, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, GaloisConnection.le_u_l, apply, constructor, exact, intro, obtain, rw")
:::en
*Image and preimage.* `f '' s ⊆ t` exactly when `s ⊆ f ⁻¹' t`; on sets `≤` is `⊆`. `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`, `Set.mem_preimage : x ∈ f ⁻¹' t ↔ f x ∈ t`.

Source: Lean course, sheet 2.4-a, exercise 25.
:::

:::de
*Bild und Urbild.* `f '' s ⊆ t` genau dann, wenn `s ⊆ f ⁻¹' t`; auf Mengen ist `≤` dasselbe wie `⊆`. `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`, `Set.mem_preimage : x ∈ f ⁻¹' t ↔ f x ∈ t`.

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 25.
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
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (U : Set β) : f '' (f ⁻¹' U) ⊆ U") (new := "") (uses := "GaloisConnection.l_u_le, Set.image_preimage, GaloisConnection.le_u_l, GaloisConnection.monotone_u, GaloisConnection.monotone_l, gc_def, Set.mem_image, exact")
:::en
*The Galois connection at work (1).* What you proved by hand in *Functions* follows from `GaloisConnection.l_u_le`.

Source: Lean course, sheet 2.3-b (an example worked out there).
:::

:::de
*Die Galois-Verbindung bei der Arbeit (1).* Was du in *Funktionen* von Hand bewiesen hast, folgt aus `GaloisConnection.l_u_le`.

Quelle: Lean-Kurs, Blatt 2.3-b (dort ein vorgerechnetes Beispiel).
:::

:::solution
```
exact GaloisConnection.l_u_le Set.image_preimage U
```
:::
::::

::::leanonly (proof := "{α β : Type} (f : α → β) (s : Set α) : s ⊆ f ⁻¹' (f '' s)") (new := "") (uses := "GaloisConnection.le_u_l, Set.image_preimage, GaloisConnection.l_u_le, GaloisConnection.monotone_u, GaloisConnection.monotone_l, gc_def, Set.mem_image, exact")
:::en
*The Galois connection at work (2).*

Source: Lean course, sheet 2.3-b (an example worked out there).
:::

:::de
*Die Galois-Verbindung bei der Arbeit (2).*

Quelle: Lean-Kurs, Blatt 2.3-b (dort ein vorgerechnetes Beispiel).
:::

:::solution
```
exact GaloisConnection.le_u_l Set.image_preimage s
```
:::
::::

::::leanonly (proof := "{α β : Type} {f : α → β} (hf : Function.Injective f) : Function.Injective (Set.image f)") (new := "") (uses := "Function.LeftInverse.injective, Set.preimage_image_eq, Set.image_preimage, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, apply, exact, intro")
:::en
*An injective image.* From *Functions*: the preimage undoes the image, `Set.preimage_image_eq s hf`, and a left inverse makes a function injective, `Function.LeftInverse.injective`.

Source: Mathlib, `Set.image_injective`.
:::

:::de
*Ein injektives Bild.* Aus *Funktionen*: Das Urbild macht das Bild rückgängig, `Set.preimage_image_eq s hf`, und ein Linksinverses macht eine Funktion injektiv, `Function.LeftInverse.injective`.

Quelle: Mathlib, `Set.image_injective`.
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
::::

::::leanonly (proof := "(k : ℕ) (hk : 0 < k) : GaloisConnection (fun n : ℕ ↦ n * k) (fun n : ℕ ↦ n / k)") (new := "Nat.le_div_iff_mul_le") (uses := "gc_def, Nat.le_div_iff_mul_le, Set.image_preimage, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, intro, rw")
:::en
*Multiplying and dividing in ℕ.* `Nat.le_div_iff_mul_le : 0 < k → (x ≤ y / k ↔ x * k ≤ y)`.

Source: Lean course, sheet 2.4-a, exercise 27.
:::

:::de
*Multiplizieren und Dividieren in ℕ.* `Nat.le_div_iff_mul_le : 0 < k → (x ≤ y / k ↔ x * k ≤ y)`.

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 27.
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

::::leanonly (proof := "{α β : Type} (f : α → β) (s t : Set α) : f '' (s ∪ t) = f '' s ∪ f '' t") (new := "") (uses := "GaloisConnection.l_sup, Set.image_preimage, GaloisConnection.monotone_u, GaloisConnection.monotone_l, GaloisConnection.l_u_le, gc_def, apply, exact")
:::en
*Boss 2: the image of a union, without elements.* On sets `⊔` is `∪`: Boss 1 for the Galois connection of image and preimage.

Source: Lean course, sheet 2.4-a, exercise 26.
:::

:::de
*Boss 2: das Bild einer Vereinigung, ohne Elemente.* Auf Mengen ist `⊔` dasselbe wie `∪`: Boss 1 für die Galois-Verbindung von Bild und Urbild.

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 26.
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
