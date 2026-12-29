import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Galois Insertions" =>

%%%
htmlSplit := .never
number := false
file := "Insertions"
%%%

::::hint (anchor := "intro")
:::en
A Galois insertion is a Galois connection `l ⊣ u` in which `l (u b) = b` for every `b`: up and down again changes nothing. Then `u` embeds `β` into `α`, and `l` maps `α` onto `β`. In Mathlib it is a structure:
:::

:::de
Eine Galois-Insertion ist eine Galois-Verbindung `l ⊣ u`, in der `l (u b) = b` für jedes `b` gilt: Hinauf und wieder hinunter ändert nichts. Dann bettet `u` die Ordnung `β` in `α` ein, und `l` bildet `α` auf `β` ab. In Mathlib ist sie eine Struktur:
:::

```
structure GaloisInsertion (l : α → β) (u : β → α) where
  choice : ∀ x : α, u (l x) ≤ x → β
  gc : GaloisConnection l u
  le_l_u : ∀ x, x ≤ l (u x)
  choice_eq : ∀ a h, choice a h = l a
```

:::en
`choice` is there only for nicer definitions in Mathlib. You build an insertion with `GaloisConnection.toGaloisInsertion`, which fills it in. For `gi : GaloisInsertion l u`, the fields are `gi.gc` and `gi.le_l_u`.
:::

:::de
`choice` ist nur für schönere Definitionen in Mathlib da. Du baust eine Insertion mit `GaloisConnection.toGaloisInsertion`, das es ausfüllt. Für `gi : GaloisInsertion l u` sind die Felder `gi.gc` und `gi.le_l_u`.
:::
::::

::::leanonly (label := "gi_id") (proof := "{α : Type} [PartialOrder α] : GaloisInsertion (id : α → α) id") (new := "GaloisConnection.toGaloisInsertion") (uses := "GaloisConnection.toGaloisInsertion, gc_def, le_refl, Set.image_preimage, GaloisConnection.l_sup, GaloisConnection.monotone_u, GaloisConnection.monotone_l, apply, exact, intro, rfl, rw")
:::en
*The identity.*
:::

:::de
*Die Identität.*
:::

:::solution
```
apply GaloisConnection.toGaloisInsertion
rw [gc_def]
intro a b
rfl
intro b
exact le_refl b
```
:::
:::solution
```
apply GaloisConnection.toGaloisInsertion
rw [gc_def]
intro a b
rfl
intro b
rfl
```
:::
::::

::::leanonly (label := "gi_image_preimage") (proof := "{α β : Type} (f : α → β) (hf : Function.Surjective f) : GaloisInsertion (Set.image f) (Set.preimage f)") (new := "") (uses := "GaloisConnection.toGaloisInsertion, Set.image_preimage, Set.mem_preimage, Set.mem_image, GaloisConnection.l_sup, GaloisConnection.monotone_u, GaloisConnection.monotone_l, gc_def, apply, constructor, exact, intro, obtain, rfl, rw, use")
:::en
*Image and preimage of a surjective map.*
:::

:::de
*Bild und Urbild einer surjektiven Abbildung.*
:::

:::solution
```
apply GaloisConnection.toGaloisInsertion
exact Set.image_preimage
intro t y hy
obtain ⟨x, rfl⟩ := hf y
exact ⟨x, hy, rfl⟩
```
:::
:::solution
```
apply GaloisConnection.toGaloisInsertion
exact Set.image_preimage
intro t y hy
obtain ⟨x, hx⟩ := hf y
use x
constructor
rw [Set.mem_preimage, hx]
exact hy
exact hx
```
:::
::::

::::leanonly (proof := "{α β : Type} [Preorder α] [PartialOrder β] {l : α → β} {u : β → α} (gi : GaloisInsertion l u) (b : β) : l (u b) = b") (lemma := "GaloisInsertion.l_u_eq") (new := "GaloisInsertion.gc, GaloisInsertion.le_l_u") (uses := "GaloisInsertion.gc, GaloisConnection.l_u_le, GaloisInsertion.le_l_u, le_antisymm, GaloisConnection.le_u_l, GaloisConnection.toGaloisInsertion, Set.image_preimage, GaloisConnection.l_sup, GaloisConnection.monotone_u, apply, exact")
:::en
*Up and down, unchanged.* The fields: `gi.gc : GaloisConnection l u` and `gi.le_l_u : ∀ b, b ≤ l (u b)`.
:::

:::de
*Hinauf und hinunter, unverändert.* Die Felder: `gi.gc : GaloisConnection l u` und `gi.le_l_u : ∀ b, b ≤ l (u b)`.
:::

:::solution
```
apply le_antisymm
exact gi.gc.l_u_le b
exact gi.le_l_u b
```
:::
:::solution
```
exact le_antisymm (gi.gc.l_u_le b) (gi.le_l_u b)
```
:::
:::solution
```
apply le_antisymm
exact GaloisConnection.l_u_le (GaloisInsertion.gc gi) b
exact GaloisInsertion.le_l_u gi b
```
:::
::::

::::leanonly (proof := "{α β : Type} [Preorder α] [PartialOrder β] {l : α → β} {u : β → α} (gi : GaloisInsertion l u) : Function.Injective u") (lemma := "GaloisInsertion.u_injective") (new := "") (uses := "GaloisInsertion.l_u_eq, GaloisInsertion.gc, GaloisInsertion.le_l_u, GaloisConnection.toGaloisInsertion, Set.image_preimage, intro, rw")
:::en
*`u` is injective.*
:::

:::de
*`u` ist injektiv.*
:::

:::solution
```
intro a b h
rw [← gi.l_u_eq a, h, gi.l_u_eq b]
```
:::
:::solution
```
intro a b h
rw [← gi.l_u_eq a, ← gi.l_u_eq b, h]
```
:::
:::solution
```
intro a b h
rw [← GaloisInsertion.l_u_eq gi a, h, GaloisInsertion.l_u_eq gi b]
```
:::
::::

::::leanonly (proof := "{α β : Type} [Preorder α] [PartialOrder β] {l : α → β} {u : β → α} (gi : GaloisInsertion l u) : Function.Surjective l") (lemma := "GaloisInsertion.l_surjective") (new := "") (uses := "GaloisInsertion.l_u_eq, GaloisInsertion.u_injective, GaloisInsertion.gc, GaloisInsertion.le_l_u, GaloisConnection.toGaloisInsertion, exact, intro, use")
:::en
*`l` is surjective.*
:::

:::de
*`l` ist surjektiv.*
:::

:::solution
```
intro b
use u b
exact gi.l_u_eq b
```
:::
:::solution
```
intro b
exact ⟨u b, gi.l_u_eq b⟩
```
:::
::::

::::leanonly (proof := "{α β : Type} [Preorder α] [Preorder β] {l : α → β} {u : β → α} (gi : GaloisInsertion l u) {a b : β} : u a ≤ u b ↔ a ≤ b") (lemma := "GaloisInsertion.u_le_u_iff") (new := "") (uses := "GaloisInsertion.gc, GaloisInsertion.le_l_u, GaloisConnection.monotone_u, GaloisConnection.l_u_le, gc_def, le_trans, GaloisConnection.monotone_l, GaloisConnection.le_u_l, GaloisConnection.toGaloisInsertion, GaloisInsertion.l_surjective, GaloisInsertion.u_injective, Set.image_preimage, apply, constructor, exact, have, intro, rw")
:::en
*`u` keeps and reflects the order.*
:::

:::de
*`u` erhält und spiegelt die Ordnung.*
:::

:::solution
```
constructor
intro h
have gc := gi.gc
rw [gc_def] at gc
rw [← gc] at h
exact le_trans (gi.le_l_u a) h
intro h
exact gi.gc.monotone_u h
```
:::
:::solution
```
constructor
intro h
apply le_trans (gi.le_l_u a)
have gc := gi.gc
rw [gc_def] at gc
rw [gc]
exact h
intro h
apply gi.gc.monotone_u
exact h
```
:::
:::solution
```
constructor
intro h
apply le_trans (GaloisInsertion.le_l_u gi a)
apply le_trans (GaloisConnection.monotone_l gi.gc h)
exact GaloisConnection.l_u_le gi.gc b
intro h
exact GaloisConnection.monotone_u gi.gc h
```
:::
:::solution
```
constructor
intro h
have h2 := GaloisConnection.monotone_l gi.gc h
exact le_trans (gi.le_l_u a) (le_trans h2 (gi.gc.l_u_le b))
intro h
exact gi.gc.monotone_u h
```
:::
::::

::::leanonly (proof := "{α β : Type} [Lattice α] [Lattice β] {l : α → β} {u : β → α} (gi : GaloisInsertion l u) (a b : β) : l (u a ⊔ u b) = a ⊔ b") (lemma := "GaloisInsertion.l_sup_u") (new := "") (uses := "GaloisInsertion.gc, GaloisConnection.l_sup, GaloisInsertion.l_u_eq, GaloisConnection.toGaloisInsertion, Set.image_preimage, GaloisConnection.monotone_u, GaloisConnection.monotone_l, rw")
:::en
*The supremum above, from below.*
:::

:::de
*Das Supremum oben, von unten.*
:::

:::solution
```
rw [gi.gc.l_sup, gi.l_u_eq, gi.l_u_eq]
```
:::
:::solution
```
rw [gi.gc.l_sup]
rw [gi.l_u_eq a, gi.l_u_eq b]
```
:::
:::solution
```
rw [GaloisConnection.l_sup (GaloisInsertion.gc gi), GaloisInsertion.l_u_eq gi a, GaloisInsertion.l_u_eq gi b]
```
:::
::::

::::leanonly (proof := "{α β : Type} [CompleteLattice α] [CompleteLattice β] {l : α → β} {u : β → α} (gi : GaloisInsertion l u) (s : Set β) : l (sSup (u '' s)) = sSup s") (lemma := "GaloisInsertion.l_sSup_u_image") (new := "") (uses := "GaloisInsertion.gc, GaloisConnection.monotone_u, GaloisInsertion.l_u_eq, GaloisConnection.monotone_l, GaloisConnection.l_u_le, le_antisymm, gc_def, sSup_le, le_sSup, le_trans, Set.mem_image, GaloisConnection.le_u_l, Set.mem_preimage, GaloisConnection.toGaloisInsertion, Set.image_preimage, GaloisConnection.l_sup, GaloisInsertion.l_sup_u, apply, exact, have, intro, obtain, rfl, rw")
:::en
*Boss: suprema above, from below.*
:::

:::de
*Boss: Suprema oben, von unten.*
:::

:::solution
```
apply le_antisymm
have gc := gi.gc
rw [gc_def] at gc
rw [gc]
apply sSup_le
intro x hx
obtain ⟨b, hb, rfl⟩ := hx
exact gi.gc.monotone_u (le_sSup hb)
apply sSup_le
intro b hb
rw [← gi.l_u_eq b]
exact gi.gc.monotone_l (le_sSup ⟨b, hb, rfl⟩)
```
:::
:::solution
```
apply le_antisymm
apply le_trans _ (gi.gc.l_u_le (sSup s))
apply gi.gc.monotone_l
apply sSup_le
intro x hx
obtain ⟨b, hb, rfl⟩ := hx
apply gi.gc.monotone_u
exact le_sSup hb
apply sSup_le
intro b hb
rw [← gi.l_u_eq b]
apply gi.gc.monotone_l
apply le_sSup
exact ⟨b, hb, rfl⟩
```
:::
:::solution
```
apply le_antisymm
have h2 := gi.gc
rw [gc_def] at h2
rw [h2]
apply sSup_le
intro b hb
rw [← h2]
apply le_sSup
rw [Set.mem_image] at hb
obtain ⟨c, hc, rfl⟩ := hb
rw [GaloisInsertion.l_u_eq gi c]
exact hc
apply sSup_le
intro b hb
rw [← GaloisInsertion.l_u_eq gi b]
apply GaloisConnection.monotone_l gi.gc
apply le_sSup
exact ⟨b, hb, rfl⟩
```
:::
::::
