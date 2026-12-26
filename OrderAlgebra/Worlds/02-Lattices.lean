import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Lattices" =>

%%%
htmlSplit := .never
number := false
file := "Lattices"
%%%

::::hint (anchor := "intro")
:::en
In a lattice any two elements `a`, `b` have a least upper bound `a ⊔ b` (the supremum) and a greatest lower bound `a ⊓ b` (the infimum). These six rules say exactly that, and they are all you get. Examples: sets with `∪` and `∩`, numbers with `max` and `min`, the subgroups of a group.
:::

:::de
In einem Verband haben je zwei Elemente `a`, `b` eine kleinste obere Schranke `a ⊔ b` (das Supremum) und eine größte untere Schranke `a ⊓ b` (das Infimum). Diese sechs Regeln sagen genau das, und mehr bekommst du nicht. Beispiele: Mengen mit `∪` und `∩`, Zahlen mit `max` und `min`, die Untergruppen einer Gruppe.
:::

```
le_sup_left  : a ≤ a ⊔ b           inf_le_left  : a ⊓ b ≤ a
le_sup_right : b ≤ a ⊔ b           inf_le_right : a ⊓ b ≤ b
sup_le       : a ≤ c → b ≤ c → a ⊔ b ≤ c
le_inf       : a ≤ b → a ≤ c → a ≤ b ⊓ c
```
::::

::::leanonly (proof := "{α : Type} [Lattice α] (a b : α) : a ≤ a ⊔ b") (new := "le_sup_left") (uses := "le_sup_left, exact")
:::en
*Above `a`.*
:::

:::de
*Über `a`.*
:::

:::solution
```
exact le_sup_left
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] (a b : α) : a ⊔ b = b ⊔ a") (lemma := "sup_comm") (new := "le_sup_right, sup_le") (uses := "le_antisymm, sup_le, le_sup_right, le_sup_left, Antitone.comp, Nat.mul_le_mul_left, Monotone.comp, monotone_const, apply, exact")
:::en
*Commutative.* Two inequalities, each with `sup_le`.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5; *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 2.
:::

:::de
*Kommutativ.* Zwei Ungleichungen, jede mit `sup_le`.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5; *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 2.
:::

:::solution
```
apply le_antisymm
apply sup_le
exact le_sup_right
exact le_sup_left
apply sup_le
exact le_sup_right
exact le_sup_left
```
:::
:::solution
```
apply le_antisymm
exact sup_le le_sup_right le_sup_left
exact sup_le le_sup_right le_sup_left
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] (a b : α) : a ⊓ b = b ⊓ a") (lemma := "inf_comm") (new := "inf_le_left, inf_le_right, le_inf") (uses := "le_antisymm, le_inf, inf_le_right, inf_le_left, sup_le, le_sup_right, le_sup_left, Antitone.comp, Nat.mul_le_mul_left, apply, exact")
:::en
*And the infimum.* The same, upside down.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5.
:::

:::de
*Und das Infimum.* Dasselbe, auf den Kopf gestellt.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5.
:::

:::solution
```
apply le_antisymm
apply le_inf
exact inf_le_right
exact inf_le_left
apply le_inf
exact inf_le_right
exact inf_le_left
```
:::
:::solution
```
apply le_antisymm
exact le_inf inf_le_right inf_le_left
exact le_inf inf_le_right inf_le_left
```
:::
::::

::::leanonly (proof := "{α : Type} (s t : Set α) : s ∩ t ⊆ s") (new := "") (uses := "inf_le_left, Set.inter_subset_left, inf_le_right, le_inf, inf_comm, sup_comm, le_sup_right, exact, intro")
:::en
*Sets again.* On sets, `∩` is the infimum `⊓` and `∪` the supremum `⊔`.
:::

:::de
*Wieder Mengen.* Auf Mengen ist `∩` das Infimum `⊓` und `∪` das Supremum `⊔`.
:::

:::solution
```
exact inf_le_left
```
:::
:::solution
```
exact Set.inter_subset_left
```
:::
:::solution
```
intro x hx
exact hx.1
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] (a : α) : a ⊔ a = a") (lemma := "sup_idem") (new := "") (uses := "le_antisymm, sup_le, le_refl, le_sup_left, le_inf, le_sup_right, inf_le_left, inf_le_right, inf_comm, sup_comm, apply, exact")
:::en
*Idempotent.*
:::

:::de
*Idempotent.*
:::

:::solution
```
apply le_antisymm
apply sup_le
exact le_refl a
exact le_refl a
exact le_sup_left
```
:::
:::solution
```
apply le_antisymm
exact sup_le (le_refl a) (le_refl a)
exact le_sup_left
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] {a b c : α} : a ⊔ b ≤ c ↔ a ≤ c ∧ b ≤ c") (lemma := "sup_le_iff") (new := "") (uses := "le_trans, le_sup_left, le_sup_right, sup_le, le_inf, inf_le_left, inf_le_right, inf_comm, sup_comm, constructor, exact, intro, obtain")
:::en
*Below `c`.* The supremum is below `c` exactly when both are.

Source: Mathlib, `sup_le_iff`.
:::

:::de
*Unter `c`.* Das Supremum liegt genau dann unter `c`, wenn beide es tun.

Quelle: Mathlib, `sup_le_iff`.
:::

:::solution
```
constructor
intro h
constructor
exact le_trans le_sup_left h
exact le_trans le_sup_right h
intro h
obtain ⟨h1, h2⟩ := h
exact sup_le h1 h2
```
:::
:::solution
```
constructor
intro h
exact ⟨le_trans le_sup_left h, le_trans le_sup_right h⟩
intro h
exact sup_le h.1 h.2
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] (a b c : α) : a ⊔ b ⊔ c = a ⊔ (b ⊔ c)") (lemma := "sup_assoc") (new := "") (uses := "le_antisymm, sup_le_iff, le_sup_left, le_trans, le_sup_right, sup_le, eq_of_forall_ge_iff, le_inf, inf_le_left, inf_le_right, inf_comm, sup_comm, apply, constructor, exact, intro, rw")
:::en
*Associative.* `sup_le_iff` takes a supremum on the left apart.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5; *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 2.
:::

:::de
*Assoziativ.* `sup_le_iff` zerlegt ein Supremum auf der linken Seite.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5; *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 2.
:::

:::solution
```
apply le_antisymm
rw [sup_le_iff, sup_le_iff]
constructor
constructor
exact le_sup_left
exact le_trans le_sup_left le_sup_right
exact le_trans le_sup_right le_sup_right
rw [sup_le_iff, sup_le_iff]
constructor
exact le_trans le_sup_left le_sup_left
constructor
exact le_trans le_sup_right le_sup_left
exact le_sup_right
```
:::
:::solution
```
apply le_antisymm
apply sup_le
apply sup_le
exact le_sup_left
exact le_trans le_sup_left le_sup_right
exact le_trans le_sup_right le_sup_right
apply sup_le
exact le_trans le_sup_left le_sup_left
apply sup_le
exact le_trans le_sup_right le_sup_left
exact le_sup_right
```
:::
:::solution
```
apply eq_of_forall_ge_iff
intro d
rw [sup_le_iff, sup_le_iff, sup_le_iff, sup_le_iff]
constructor
intro h
exact ⟨h.1.1, h.1.2, h.2⟩
intro h
exact ⟨⟨h.1, h.2.1⟩, h.2.2⟩
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] {a b : α} : a ⊓ (a ⊔ b) = a") (lemma := "inf_sup_self") (new := "") (uses := "le_antisymm, inf_le_left, le_inf, le_refl, le_sup_left, inf_le_right, sup_le, le_sup_right, sup_le_iff, inf_comm, sup_comm, le_trans, apply, exact")
:::en
*Absorption.*

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5.
:::

:::de
*Absorption.*

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5.
:::

:::solution
```
apply le_antisymm
exact inf_le_left
exact le_inf (le_refl a) le_sup_left
```
:::
:::solution
```
apply le_antisymm
exact inf_le_left
apply le_inf
exact le_refl a
exact le_sup_left
```
:::
::::

::::leanonly (proof := "{α : Type} (s t : Set α) : s ∩ (s ∪ t) = s") (new := "") (uses := "inf_sup_self, Or.inl, le_antisymm, inf_le_left, le_inf, le_refl, le_sup_left, Or.inr, inf_le_right, sup_le, le_sup_right, sup_le_iff, inf_comm, sup_comm, le_trans, apply, constructor, exact, ext, intro")
:::en
*Absorption for sets.* In *Sets* this would take elements.

Source: world *Sets*.
:::

:::de
*Absorption für Mengen.* In *Mengen* bräuchte das Elemente.

Quelle: Welt *Mengen*.
:::

:::solution
```
exact inf_sup_self
```
:::
:::solution
```
ext x
constructor
intro h
exact h.1
intro h
exact ⟨h, Or.inl h⟩
```
:::
:::solution
```
apply le_antisymm
exact inf_le_left
exact le_inf (le_refl s) le_sup_left
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] {a b : α} : a ⊔ a ⊓ b = a") (lemma := "sup_inf_self") (new := "") (uses := "le_antisymm, sup_le, le_refl, inf_le_left, le_sup_left, le_inf, inf_le_right, le_sup_right, inf_sup_self, sup_le_iff, inf_comm, sup_comm, apply, exact")
:::en
*Absorption, the other way.* `a ⊔ a ⊓ b` is `a ⊔ (a ⊓ b)`.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5.
:::

:::de
*Absorption, andersherum.* `a ⊔ a ⊓ b` ist `a ⊔ (a ⊓ b)`.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5.
:::

:::solution
```
apply le_antisymm
exact sup_le (le_refl a) inf_le_left
exact le_sup_left
```
:::
:::solution
```
apply le_antisymm
apply sup_le
exact le_refl a
exact inf_le_left
exact le_sup_left
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] {a b c : α} (h : b ≤ c) : a ⊓ b ≤ a ⊓ c") (lemma := "inf_le_inf_left") (new := "") (uses := "le_inf, inf_le_left, le_trans, inf_le_right, sup_le, inf_sup_self, sup_le_iff, inf_comm, le_sup_right, apply, exact")
:::en
*Monotone.* Mathlib writes it `inf_le_inf_left a h`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 2.
:::

:::de
*Monoton.* Mathlib schreibt es `inf_le_inf_left a h`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 2.
:::

:::solution
```
apply le_inf
exact inf_le_left
exact le_trans inf_le_right h
```
:::
:::solution
```
exact le_inf inf_le_left (le_trans inf_le_right h)
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] (a b c : α) : a ⊓ b ⊔ a ⊓ c ≤ a ⊓ (b ⊔ c)") (new := "") (uses := "sup_le, inf_le_inf_left, le_sup_left, le_sup_right, le_inf, inf_le_left, le_trans, inf_le_right, inf_sup_self, sup_le_iff, inf_comm, sup_inf_self, apply, exact")
:::en
*Half of distributivity.* This half holds in every lattice.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 2.
:::

:::de
*Die Hälfte der Distributivität.* Diese Hälfte gilt in jedem Verband.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 2.
:::

:::solution
```
apply sup_le
exact inf_le_inf_left a le_sup_left
exact inf_le_inf_left a le_sup_right
```
:::
:::solution
```
exact sup_le (inf_le_inf_left a le_sup_left) (inf_le_inf_left a le_sup_right)
```
:::
:::solution
```
apply sup_le
apply le_inf
exact inf_le_left
exact le_trans inf_le_right le_sup_left
apply le_inf
exact inf_le_left
exact le_trans inf_le_right le_sup_right
```
:::
::::

::::leanonly (proof := "{α : Type} [Lattice α] (a b c : α) (h : ∀ x y z : α, x ⊓ (y ⊔ z) = x ⊓ y ⊔ x ⊓ z) : a ⊔ b ⊓ c = (a ⊔ b) ⊓ (a ⊔ c)") (new := "") (uses := "inf_comm, inf_sup_self, sup_assoc, sup_inf_self, inf_le_inf_left, sup_le_iff, inf_le_left, inf_le_right, rw")
:::en
*Boss: distributive both ways.* If `⊓` distributes over `⊔`, then also `⊔` over `⊓`. Not every lattice is distributive: in the lattice of subspaces of ℝ², three lines through 0 are a counterexample. Rewrite the right side with `h`, then absorb.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5; *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 3.
:::

:::de
*Boss: distributiv in beide Richtungen.* Verteilt sich `⊓` über `⊔`, dann auch `⊔` über `⊓`. Nicht jeder Verband ist distributiv: Im Verband der Unterräume von ℝ² sind drei Geraden durch 0 ein Gegenbeispiel. Schreib die rechte Seite mit `h` um, dann absorbiere.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5; *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 3.
:::

:::solution
```
rw [h (a ⊔ b) a c, inf_comm (a ⊔ b) a, inf_sup_self, inf_comm (a ⊔ b) c, h c a b, ← sup_assoc, inf_comm c a, sup_inf_self, inf_comm c b]
```
:::
:::solution
```
rw [h (a ⊔ b) a c]
rw [inf_comm (a ⊔ b) a, inf_sup_self]
rw [inf_comm (a ⊔ b) c, h c a b]
rw [← sup_assoc, inf_comm c a, sup_inf_self]
rw [inf_comm c b]
```
:::
::::
