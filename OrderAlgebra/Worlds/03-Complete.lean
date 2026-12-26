import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Complete Lattices" =>

%%%
htmlSplit := .never
number := false
file := "Complete"
%%%

::::hint (anchor := "intro")
:::en
In a complete lattice every set `s` has a supremum `sSup s` and an infimum `sInf s`; in particular there is a least element `⊥` and a greatest `⊤`. `f : α →o α` is a monotone function (`OrderHom.monotone f`). Its least fixed point `lfp f` is the infimum of all `a` with `f a ≤ a`. The boss is the theorem of Knaster and Tarski: `lfp f` is indeed a fixed point. The sets of a type form a complete lattice (`sSup` is `⋃₀`); the finite sets (`Finset`) form a lattice with `⊥ = ∅`, but not a complete one: the union of infinitely many finite sets need not be finite.
:::

:::de
In einem vollständigen Verband hat jede Menge `s` ein Supremum `sSup s` und ein Infimum `sInf s`; insbesondere gibt es ein kleinstes Element `⊥` und ein größtes `⊤`. `f : α →o α` ist eine monotone Funktion (`OrderHom.monotone f`). Ihr kleinster Fixpunkt `lfp f` ist das Infimum aller `a` mit `f a ≤ a`. Der Boss ist der Satz von Knaster und Tarski: `lfp f` ist tatsächlich ein Fixpunkt. Die Mengen eines Typs bilden einen vollständigen Verband (`sSup` ist `⋃₀`); die endlichen Mengen (`Finset`) bilden einen Verband mit `⊥ = ∅`, aber keinen vollständigen: Die Vereinigung unendlich vieler endlicher Mengen muss nicht endlich sein.
:::

```
le_sSup : a ∈ s → a ≤ sSup s       sInf_le : a ∈ s → sInf s ≤ a
sSup_le : (∀ b ∈ s, b ≤ a) → sSup s ≤ a
le_sInf : (∀ b ∈ s, a ≤ b) → a ≤ sInf s
bot_le  : ⊥ ≤ a                    le_top  : a ≤ ⊤
lfp_def : lfp f = sInf {a | f a ≤ a}
OrderHom.monotone f : a ≤ b → f a ≤ f b
```
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (a : α) : ⊥ ≤ a ∧ a ≤ ⊤") (new := "bot_le, le_top") (uses := "bot_le, le_top, Antitone.comp, Nat.mul_le_mul_left, Monotone.comp, monotone_const, constructor, exact")
:::en
*Bottom and top.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 4.
:::

:::de
*Unten und oben.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 4.
:::

:::solution
```
constructor
exact bot_le
exact le_top
```
:::
:::solution
```
exact ⟨bot_le, le_top⟩
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (s : Set α) (a : α) (ha : a ∈ s) : a ≤ sSup s") (new := "le_sSup") (uses := "le_sSup, sup_inf_self, inf_sup_self, sup_assoc, sup_le_iff, apply, exact")
:::en
*Below the supremum.*
:::

:::de
*Unter dem Supremum.*
:::

:::solution
```
exact le_sSup ha
```
:::
:::solution
```
apply le_sSup
exact ha
```
:::
::::

::::leanonly (proof := "{α : Type} (S : Set (Set α)) (s : Set α) (h : s ∈ S) : s ⊆ ⋃₀ S") (new := "") (uses := "le_sSup, Set.subset_sUnion_of_mem, sup_inf_self, inf_sup_self, sup_assoc, sup_le_iff, exact, intro")
:::en
*Sets again.* The sets of `α` form a complete lattice: `sSup S` is the union `⋃₀ S`.

Source: world *Sets*.
:::

:::de
*Wieder Mengen.* Die Mengen von `α` bilden einen vollständigen Verband: `sSup S` ist die Vereinigung `⋃₀ S`.

Quelle: Welt *Mengen*.
:::

:::solution
```
exact le_sSup h
```
:::
:::solution
```
exact Set.subset_sUnion_of_mem h
```
:::
:::solution
```
intro x hx
exact ⟨s, h, hx⟩
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] {a : α} : a ≤ ⊥ ↔ a = ⊥") (lemma := "le_bot_iff") (new := "") (uses := "le_antisymm, bot_le, le_top, Antitone.comp, Nat.mul_le_mul_left, Monotone.comp, monotone_const, apply, constructor, exact, intro, rw")
:::en
*Below the bottom.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 4.
:::

:::de
*Unter dem Boden.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 4.
:::

:::solution
```
constructor
intro h
exact le_antisymm h bot_le
intro h
rw [h]
```
:::
:::solution
```
constructor
intro h
apply le_antisymm
exact h
exact bot_le
intro h
rw [h]
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] {S T : Set α} (h : S ⊆ T) : sSup S ≤ sSup T") (lemma := "sSup_le_sSup") (new := "sSup_le") (uses := "sSup_le, le_sSup, le_bot_iff, sup_inf_self, inf_sup_self, sup_assoc, apply, exact, intro")
:::en
*A larger set, a larger supremum.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 4.
:::

:::de
*Größere Menge, größeres Supremum.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 4.
:::

:::solution
```
apply sSup_le
intro b hb
exact le_sSup (h hb)
```
:::
:::solution
```
apply sSup_le
intro b hb
apply le_sSup
exact h hb
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] : sSup (∅ : Set α) = ⊥") (lemma := "sSup_empty") (new := "") (uses := "le_bot_iff, sSup_le, Set.notMem_empty, le_antisymm, bot_le, le_sSup, le_top, sup_inf_self, inf_sup_self, sup_assoc, sSup_le_sSup, apply, exact, exfalso, intro, rw")
:::en
*The empty set.* `Set.notMem_empty x : x ∉ ∅`.
:::

:::de
*Die leere Menge.* `Set.notMem_empty x : x ∉ ∅`.
:::

:::solution
```
rw [← le_bot_iff]
apply sSup_le
intro b hb
exfalso
exact Set.notMem_empty b hb
```
:::
:::solution
```
apply le_antisymm
apply sSup_le
intro b hb
exfalso
exact Set.notMem_empty b hb
exact bot_le
```
:::
::::

::::leanonly (proof := "{α : Type} : ⋃₀ (∅ : Set (Set α)) = ∅") (new := "") (uses := "sSup_empty, le_antisymm, sSup_le, Set.notMem_empty, bot_le, Set.mem_sUnion, le_sSup, le_top, sSup_le_sSup, le_bot_iff, sup_inf_self, inf_sup_self, apply, constructor, exact, exfalso, ext, intro, obtain, rw")
:::en
*The union of no sets.* `⊥` for sets is `∅`.

Source: world *Sets*.
:::

:::de
*Die Vereinigung keiner Menge.* `⊥` ist für Mengen `∅`.

Quelle: Welt *Mengen*.
:::

:::solution
```
exact sSup_empty
```
:::
:::solution
```
apply le_antisymm
apply sSup_le
intro s hs
exfalso
exact Set.notMem_empty s hs
exact bot_le
```
:::
:::solution
```
ext x
rw [Set.mem_sUnion]
constructor
intro h
obtain ⟨t, ht, hx⟩ := h
exfalso
exact Set.notMem_empty t ht
intro h
exfalso
exact Set.notMem_empty x h
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) (a : α) (h : f a ≤ a) : lfp f ≤ a") (lemma := "OrderHom.lfp_le") (new := "lfp_def, sInf_le") (uses := "lfp_def, sInf_le, sSup_empty, sSup_le_sSup, inf_le_inf_left, inf_le_left, apply, exact, rw")
:::en
*Below every point that `f` moves down.*
:::

:::de
*Unter jedem Punkt, den `f` nach unten schiebt.*
:::

:::solution
```
rw [lfp_def]
apply sInf_le
exact h
```
:::
:::solution
```
rw [lfp_def]
exact sInf_le h
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) (a : α) (h : ∀ b, f b ≤ b → a ≤ b) : a ≤ lfp f") (lemma := "OrderHom.le_lfp") (new := "le_sInf") (uses := "lfp_def, le_sInf, sInf_le, inf_le_inf_left, inf_le_left, OrderHom.lfp_le, sSup_empty, apply, exact, intro, rw")
:::en
*Above it.*
:::

:::de
*Darüber.*
:::

:::solution
```
rw [lfp_def]
apply le_sInf
intro b hb
exact h b hb
```
:::
:::solution
```
rw [lfp_def]
apply le_sInf
exact h
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) (a : α) (h : f a = a) : lfp f ≤ a") (lemma := "OrderHom.lfp_le_fixed") (new := "") (uses := "OrderHom.lfp_le, lfp_def, OrderHom.le_lfp, le_sInf, sInf_le, apply, rw")
:::en
*Below every fixed point.*
:::

:::de
*Unter jedem Fixpunkt.*
:::

:::solution
```
apply OrderHom.lfp_le
rw [h]
```
:::
:::solution
```
apply OrderHom.lfp_le f
rw [h]
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] : lfp (OrderHom.id : α →o α) = ⊥") (new := "") (uses := "le_bot_iff, OrderHom.lfp_le, le_refl, le_antisymm, bot_le, OrderHom.lfp_le_fixed, le_top, OrderHom.le_lfp, lfp_def, Antitone.comp, Nat.mul_le_mul_left, apply, exact, rfl, rw")
:::en
*The identity.* Every point is a fixed point of `OrderHom.id`, and `OrderHom.id a` is `a`.
:::

:::de
*Die Identität.* Jeder Punkt ist ein Fixpunkt von `OrderHom.id`, und `OrderHom.id a` ist `a`.
:::

:::solution
```
rw [← le_bot_iff]
apply OrderHom.lfp_le
exact le_refl ⊥
```
:::
:::solution
```
apply le_antisymm
apply OrderHom.lfp_le
exact bot_le
exact bot_le
```
:::
:::solution
```
rw [← le_bot_iff]
apply OrderHom.lfp_le_fixed
rfl
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) (a : α) (h : f a ≤ a) (n : ℕ) : f^[n] a ≤ a") (new := "induction', Function.iterate_succ_apply', OrderHom.monotone") (uses := "le_refl, Function.iterate_succ_apply', le_trans, OrderHom.monotone, le_bot_iff, le_top, Antitone.comp, Nat.mul_le_mul_left, apply, exact, induction', rw")
:::en
*Iterating.* `f^[n]` is `f` applied `n` times. `induction' n with n ih` gives the case `0` and the step; `Function.iterate_succ_apply' : f^[n + 1] x = f (f^[n] x)`.
:::

:::de
*Iterieren.* `f^[n]` ist `f`, `n`-mal angewandt. `induction' n with n ih` gibt den Fall `0` und den Schritt; `Function.iterate_succ_apply' : f^[n + 1] x = f (f^[n] x)`.
:::

:::solution
```
induction' n with n ih
exact le_refl a
rw [Function.iterate_succ_apply']
exact le_trans (OrderHom.monotone f ih) h
```
:::
:::solution
```
induction' n with n ih
exact le_refl a
rw [Function.iterate_succ_apply']
apply le_trans (OrderHom.monotone f ih)
exact h
```
:::
::::

::::leanonly (proof := "{α : Type} [CompleteLattice α] (f : α →o α) : f (lfp f) = lfp f") (lemma := "OrderHom.map_lfp") (new := "") (uses := "OrderHom.le_lfp, le_trans, OrderHom.monotone, OrderHom.lfp_le, le_antisymm, le_bot_iff, le_top, Antitone.comp, Nat.mul_le_mul_left, apply, exact, have, intro")
:::en
*Boss: Knaster–Tarski.* First `f (lfp f) ≤ lfp f`: `have h : f (lfp f) ≤ lfp f` makes it a goal of its own. Then the other inequality follows from it.
:::

:::de
*Boss: Knaster–Tarski.* Zuerst `f (lfp f) ≤ lfp f`: `have h : f (lfp f) ≤ lfp f` macht daraus ein eigenes Ziel. Die andere Ungleichung folgt dann daraus.
:::

:::solution
```
have h : f (lfp f) ≤ lfp f
apply OrderHom.le_lfp
intro b hb
exact le_trans (OrderHom.monotone f (OrderHom.lfp_le f hb)) hb
apply le_antisymm
exact h
apply OrderHom.lfp_le
exact OrderHom.monotone f h
```
:::
:::solution
```
apply le_antisymm
apply OrderHom.le_lfp
intro b hb
apply le_trans (OrderHom.monotone f (OrderHom.lfp_le f hb))
exact hb
apply OrderHom.lfp_le
apply OrderHom.monotone f
apply OrderHom.le_lfp
intro b hb
apply le_trans (OrderHom.monotone f (OrderHom.lfp_le f hb))
exact hb
```
:::
::::
