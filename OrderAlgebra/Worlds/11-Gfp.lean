import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "The Greatest Fixed Point" =>

%%%
htmlSplit := .never
number := false
file := "Gfp"
%%%

::::hint (anchor := "intro")
:::en
An extra world, for those who want more: everything from *Complete Lattices* upside down. The greatest fixed point `gfp f` is the supremum of all `a` with `a ≤ f a`.
:::

:::de
Eine Extra-Welt, für alle, die mehr wollen: alles aus *Vollständige Verbände*, auf den Kopf gestellt. Der größte Fixpunkt `gfp f` ist das Supremum aller `a` mit `a ≤ f a`.
:::

```
gfp_def : gfp f = sSup {a | a ≤ f a}
```
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) (a : α) (h : a ≤ f a) : a ≤ gfp f") (lemma := "OrderHom.le_gfp") (new := "gfp_def") (uses := "gfp_def, le_sSup, sSup_le, sSup_empty, sSup_le_sSup, sup_inf_self, inf_sup_self, apply, exact, rw")
:::en
*Above every point that `f` moves up.*
:::

:::de
*Über jedem Punkt, den `f` nach oben schiebt.*
:::

:::solution
```
rw [gfp_def]
apply le_sSup
exact h
```
:::
:::solution
```
rw [gfp_def]
exact le_sSup h
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) (a : α) (h : ∀ b, b ≤ f b → b ≤ a) : gfp f ≤ a") (lemma := "OrderHom.gfp_le") (new := "") (uses := "gfp_def, sSup_le, le_sSup, sSup_empty, sSup_le_sSup, sup_inf_self, inf_sup_self, apply, exact, intro, rw")
:::en
*Below it.*

Source: Mathlib, `OrderHom.gfp_le`.
:::

:::de
*Darunter.*

Quelle: Mathlib, `OrderHom.gfp_le`.
:::

:::solution
```
rw [gfp_def]
apply sSup_le
intro b hb
exact h b hb
```
:::
:::solution
```
rw [gfp_def]
apply sSup_le
exact h
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) : f (gfp f) = gfp f") (lemma := "OrderHom.map_gfp") (new := "") (uses := "OrderHom.gfp_le, le_trans, OrderHom.monotone, OrderHom.le_gfp, le_antisymm, gfp_def, Nat.le_div_iff_mul_le, le_bot_iff, le_top, apply, exact, have, intro")
:::en
*Knaster–Tarski, upside down.*
:::

:::de
*Knaster–Tarski, auf den Kopf gestellt.*
:::

:::solution
```
have h : gfp f ≤ f (gfp f)
apply OrderHom.gfp_le
intro b hb
exact le_trans hb (OrderHom.monotone f (OrderHom.le_gfp f hb))
apply le_antisymm
apply OrderHom.le_gfp
exact OrderHom.monotone f h
exact h
```
:::
:::solution
```
apply le_antisymm
apply OrderHom.le_gfp
apply OrderHom.monotone f
apply OrderHom.gfp_le
intro b hb
apply le_trans hb
exact OrderHom.monotone f (OrderHom.le_gfp f hb)
apply OrderHom.gfp_le
intro b hb
apply le_trans hb
exact OrderHom.monotone f (OrderHom.le_gfp f hb)
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] : gfp (OrderHom.id : α →o α) = ⊤") (new := "top_le_iff") (uses := "top_le_iff, OrderHom.le_gfp, le_refl, le_antisymm, le_top, bot_le, OrderHom.gfp_le, gfp_def, Nat.le_div_iff_mul_le, OrderHom.monotone, apply, exact, rw")
:::en
*The identity.* `top_le_iff : ⊤ ≤ a ↔ a = ⊤`.
:::

:::de
*Die Identität.* `top_le_iff : ⊤ ≤ a ↔ a = ⊤`.
:::

:::solution
```
rw [← top_le_iff]
apply OrderHom.le_gfp
exact le_refl ⊤
```
:::
:::solution
```
apply le_antisymm
exact le_top
apply OrderHom.le_gfp
exact le_top
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) : lfp f ≤ gfp f") (lemma := "OrderHom.lfp_le_gfp") (new := "") (uses := "OrderHom.lfp_le_fixed, OrderHom.map_gfp, OrderHom.lfp_le, OrderHom.gfp_le, gfp_def, OrderHom.le_gfp, OrderHom.map_lfp, apply, exact, rw")
:::en
*Least below greatest.*
:::

:::de
*Der kleinste unter dem größten.*
:::

:::solution
```
exact OrderHom.lfp_le_fixed f (OrderHom.map_gfp f)
```
:::
:::solution
```
apply OrderHom.lfp_le_fixed
exact OrderHom.map_gfp f
```
:::
:::solution
```
apply OrderHom.lfp_le
rw [OrderHom.map_gfp]
```
:::
::::

::::leanonly (proof := "{X : Type} (f : Set X →o Set X) : ∃ A : Set X, f A = A") (new := "") (uses := "OrderHom.map_lfp, OrderHom.map_gfp, OrderHom.gfp_le, gfp_def, OrderHom.le_gfp, OrderHom.lfp_le_fixed, exact, use")
:::en
*Boss: a fixed point.* Every monotone map of the subsets of `X` has a fixed point.
:::

:::de
*Boss: ein Fixpunkt.* Jede monotone Abbildung der Teilmengen von `X` hat einen Fixpunkt.
:::

:::solution
```
use lfp f
exact OrderHom.map_lfp f
```
:::
:::solution
```
use gfp f
exact OrderHom.map_gfp f
```
:::
:::solution
```
exact ⟨lfp f, OrderHom.map_lfp f⟩
```
:::
::::
