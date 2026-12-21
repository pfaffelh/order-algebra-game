import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Sets" =>

%%%
htmlSplit := .never
number := false
file := "Sets"
%%%

::::hint (anchor := "intro")
:::en
A set `s : Set α` is a predicate on `α`: `x ∈ s` is a proposition. The operations on sets are the logical connectives, one element at a time. Here you prove the rules elementwise; in the worlds *Orders* and *Lattices* they come back as `≤`, `⊓` and `⊔`.
:::

:::de
Eine Menge `s : Set α` ist ein Prädikat auf `α`: `x ∈ s` ist eine Aussage. Die Operationen auf Mengen sind die logischen Junktoren, Element für Element. Hier beweist du die Regeln elementweise; in den Welten *Ordnungen* und *Verbände* kommen sie als `≤`, `⊓` und `⊔` wieder.
:::

```
s ⊆ t      : ∀ x, x ∈ s → x ∈ t
x ∈ s ∩ t  : x ∈ s ∧ x ∈ t
x ∈ s ∪ t  : x ∈ s ∨ x ∈ t
x ∈ sᶜ     : x ∉ s
x ∈ s \ t  : x ∈ s ∧ x ∉ t
x ∈ ⋃₀ S   : ∃ t ∈ S, x ∈ t
```
::::

::::leanonly (proof := "{α : Type} (s : Set α) : s ⊆ s") (lemma := "Set.Subset.refl") (new := "intro, exact") (uses := "exact, intro")
:::en
*Subset.* `s ⊆ t` means: every `x ∈ s` lies in `t`. `intro x hx` gives you an `x` and `hx : x ∈ s`; then the goal is `x ∈ s`, and `exact hx` closes it.

Source: Lean course, sheet 2.3-a, exercise 1.
:::

:::de
*Teilmenge.* `s ⊆ t` heißt: Jedes `x ∈ s` liegt in `t`. `intro x hx` gibt dir ein `x` und `hx : x ∈ s`; dann ist das Ziel `x ∈ s`, und `exact hx` schließt es.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 1.
:::

:::solution
```
intro x hx
exact hx
```
:::
::::

::::leanonly (proof := "{α : Type} {s t u : Set α} (h1 : s ⊆ t) (h2 : t ⊆ u) : s ⊆ u") (lemma := "Set.Subset.trans") (new := "apply") (uses := "Set.Subset.refl, apply, exact, intro")
:::en
*Transitive.* `h1 : s ⊆ t` is a function: from `hx : x ∈ s` it makes `h1 hx : x ∈ t`.

Source: Lean course, sheet 2.3-a, exercise 4.
:::

:::de
*Transitiv.* `h1 : s ⊆ t` ist eine Funktion: Aus `hx : x ∈ s` macht sie `h1 hx : x ∈ t`.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 4.
:::

:::solution
```
intro x hx
exact h2 (h1 hx)
```
:::
:::solution
```
intro x hx
apply h2
apply h1
exact hx
```
:::
::::

::::leanonly (proof := "{α : Type} {s t : Set α} : s ∩ t ⊆ s") (lemma := "Set.inter_subset_left") (new := "rw, Set.mem_inter_iff") (uses := "Set.mem_inter_iff, Set.Subset.trans, Set.Subset.refl, exact, intro, rw")
:::en
*Intersection.* `Set.mem_inter_iff : x ∈ s ∩ t ↔ x ∈ s ∧ x ∈ t`. `rw [Set.mem_inter_iff] at hx` turns `hx` into an `∧`, and `hx.1` is its left part.

Source: Lean course, sheet 2.3-a, exercise 2.
:::

:::de
*Durchschnitt.* `Set.mem_inter_iff : x ∈ s ∩ t ↔ x ∈ s ∧ x ∈ t`. `rw [Set.mem_inter_iff] at hx` macht aus `hx` ein `∧`, und `hx.1` ist sein linker Teil.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 2.
:::

:::solution
```
intro x hx
rw [Set.mem_inter_iff] at hx
exact hx.1
```
:::
:::solution
```
intro x hx
exact hx.1
```
:::
::::

::::leanonly (proof := "{α : Type} {s t : Set α} : s ⊆ s ∪ t") (lemma := "Set.subset_union_left") (new := "left, right, Set.mem_union") (uses := "Set.mem_union, Set.inter_subset_left, Set.Subset.trans, Set.mem_inter_iff, Set.Subset.refl, exact, intro, left, rw")
:::en
*Union.* `Set.mem_union : x ∈ s ∪ t ↔ x ∈ s ∨ x ∈ t`. For a goal `A ∨ B`, `left` leaves `A`.

Source: Lean course, sheet 2.3-a, exercise 3.
:::

:::de
*Vereinigung.* `Set.mem_union : x ∈ s ∪ t ↔ x ∈ s ∨ x ∈ t`. Bei einem Ziel `A ∨ B` lässt `left` das Ziel `A`.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 3.
:::

:::solution
```
intro x hx
rw [Set.mem_union]
left
exact hx
```
:::
::::

::::leanonly (proof := "{α : Type} {s t u : Set α} (h1 : u ⊆ s) (h2 : u ⊆ t) : u ⊆ s ∩ t") (lemma := "Set.subset_inter") (new := "constructor") (uses := "Set.mem_inter_iff, Set.subset_union_left, Set.inter_subset_left, Set.mem_union, Set.Subset.trans, constructor, exact, intro, rw")
:::en
*Into the intersection.* For a goal `A ∧ B`, `constructor` makes two goals; `⟨a, b⟩` does both at once.

Source: Lean course, notes chapter 2.3.
:::

:::de
*In den Durchschnitt.* Bei einem Ziel `A ∧ B` macht `constructor` zwei Ziele; `⟨a, b⟩` erledigt beide auf einmal.

Quelle: Lean-Kurs, Skript Kapitel 2.3.
:::

:::solution
```
intro x hx
rw [Set.mem_inter_iff]
constructor
exact h1 hx
exact h2 hx
```
:::
:::solution
```
intro x hx
exact ⟨h1 hx, h2 hx⟩
```
:::
::::

::::leanonly (proof := "{α : Type} {s t u : Set α} (h1 : s ⊆ u) (h2 : t ⊆ u) : s ∪ t ⊆ u") (lemma := "Set.union_subset") (new := "obtain") (uses := "Set.mem_union, Set.subset_inter, Set.subset_union_left, Set.mem_inter_iff, Set.inter_subset_left, exact, intro, obtain, rw")
:::en
*Out of the union.* An assumption `h : A ∨ B` gives two cases: `obtain h | h := h`.

Source: Lean course, notes chapter 2.3.
:::

:::de
*Aus der Vereinigung.* Eine Annahme `h : A ∨ B` gibt zwei Fälle: `obtain h | h := h`.

Quelle: Lean-Kurs, Skript Kapitel 2.3.
:::

:::solution
```
intro x hx
rw [Set.mem_union] at hx
obtain h | h := hx
exact h1 h
exact h2 h
```
:::
:::solution
```
intro x hx
obtain h | h := hx
exact h1 h
exact h2 h
```
:::
::::

::::leanonly (proof := "{α : Type} {s t : Set α} : s \\ t ⊆ s") (lemma := "Set.sdiff_subset") (new := "Set.mem_sdiff") (uses := "Set.mem_sdiff, Set.union_subset, Set.subset_inter, Set.mem_union, Set.subset_union_left, exact, intro, rw")
:::en
*Difference.* `Set.mem_sdiff x : x ∈ s \ t ↔ x ∈ s ∧ x ∉ t`.

Source: Lean course, sheet 2.3-a, exercise 5.
:::

:::de
*Differenz.* `Set.mem_sdiff x : x ∈ s \ t ↔ x ∈ s ∧ x ∉ t`.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 5.
:::

:::solution
```
intro x hx
rw [Set.mem_sdiff] at hx
exact hx.1
```
:::
:::solution
```
intro x hx
exact hx.1
```
:::
::::

::::leanonly (proof := "{α : Type} {s t : Set α} : s \\ t ⊆ tᶜ") (new := "Set.mem_compl_iff") (uses := "Set.mem_sdiff, Set.mem_compl_iff, Set.sdiff_subset, Set.union_subset, Set.subset_inter, Set.mem_union, exact, intro, rw")
:::en
*Complement.* `Set.mem_compl_iff s x : x ∈ sᶜ ↔ x ∉ s`.

Source: Lean course, sheet 2.3-a, exercise 6.
:::

:::de
*Komplement.* `Set.mem_compl_iff s x : x ∈ sᶜ ↔ x ∉ s`.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 6.
:::

:::solution
```
intro x hx
rw [Set.mem_sdiff] at hx
rw [Set.mem_compl_iff]
exact hx.2
```
:::
:::solution
```
intro x hx
exact hx.2
```
:::
::::

::::leanonly (proof := "{α : Type} {s t : Set α} : s = t ↔ s ⊆ t ∧ t ⊆ s") (lemma := "Set.Subset.antisymm_iff") (new := "ext") (uses := "Set.Subset.refl, Set.sdiff_subset, Set.union_subset, Set.mem_compl_iff, Set.mem_sdiff, constructor, exact, ext, intro, obtain, rw")
:::en
*Equal sets.* Two sets are equal when they have the same elements: `ext x` leaves `x ∈ s ↔ x ∈ t`. For a goal `A ↔ B`, `constructor` gives the two directions.

Source: Lean course, sheet 2.3-a, exercise 8.
:::

:::de
*Gleiche Mengen.* Zwei Mengen sind gleich, wenn sie dieselben Elemente haben: `ext x` lässt `x ∈ s ↔ x ∈ t`. Bei einem Ziel `A ↔ B` gibt `constructor` die beiden Richtungen.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 8.
:::

:::solution
```
constructor
intro h
rw [h]
exact ⟨Set.Subset.refl t, Set.Subset.refl t⟩
intro h
obtain ⟨h1, h2⟩ := h
ext x
constructor
intro hx
exact h1 hx
intro hx
exact h2 hx
```
:::
::::

::::leanonly (proof := "{α : Type} (s : Set α) : sᶜᶜ = s") (lemma := "compl_compl") (new := "not_not") (uses := "Set.mem_compl_iff, not_not, Set.Subset.antisymm_iff, Set.sdiff_subset, Set.mem_sdiff, Set.union_subset, ext, rw")
:::en
*Twice the complement.* `not_not : ¬¬a ↔ a`. Mathlib's `compl_compl` holds in every Boolean algebra; you prove it for sets.

Source: Lean course, sheet 2.3-a, exercise 9.
:::

:::de
*Zweimal das Komplement.* `not_not : ¬¬a ↔ a`. Mathlibs `compl_compl` gilt in jeder booleschen Algebra; du beweist es für Mengen.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 9.
:::

:::solution
```
ext x
rw [Set.mem_compl_iff, Set.mem_compl_iff, not_not]
```
:::
::::

::::leanonly (proof := "{α : Type} (s : Set α) : s = ∅ ↔ s ⊆ ∅") (new := "exfalso, Set.notMem_empty") (uses := "Set.notMem_empty, compl_compl, Set.Subset.antisymm_iff, not_not, Set.mem_compl_iff, constructor, exact, exfalso, ext, intro, rw")
:::en
*Empty.* `Set.notMem_empty x : x ∉ ∅`. From `x ∈ ∅` anything follows: `exfalso` makes the goal `False`.

Source: Lean course, sheet 2.3-a, exercise 10.
:::

:::de
*Leer.* `Set.notMem_empty x : x ∉ ∅`. Aus `x ∈ ∅` folgt alles: `exfalso` macht das Ziel zu `False`.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 10.
:::

:::solution
```
constructor
intro h
rw [h]
intro h
ext x
constructor
intro hx
exact h hx
intro hx
exfalso
exact Set.notMem_empty x hx
```
:::
::::

::::leanonly (proof := "{α : Type} (s t : Set α) : (s ∪ t)ᶜ = sᶜ ∩ tᶜ") (lemma := "Set.compl_union") (new := "not_or") (uses := "Set.mem_compl_iff, Set.mem_inter_iff, Set.mem_union, not_or, compl_compl, Set.Subset.antisymm_iff, Set.notMem_empty, not_not, ext, rw")
:::en
*De Morgan.* `not_or : ¬(a ∨ b) ↔ ¬a ∧ ¬b`.

Source: Lean course, notes chapter 2.3.
:::

:::de
*De Morgan.* `not_or : ¬(a ∨ b) ↔ ¬a ∧ ¬b`.

Quelle: Lean-Kurs, Skript Kapitel 2.3.
:::

:::solution
```
ext x
rw [Set.mem_compl_iff, Set.mem_inter_iff, Set.mem_compl_iff, Set.mem_compl_iff, Set.mem_union, not_or]
```
:::
::::

::::leanonly (proof := "{α : Type} (s t u : Set α) : s ∩ (t ∪ u) = s ∩ t ∪ s ∩ u") (lemma := "Set.inter_union_distrib_left") (new := "Or.inl, Or.inr") (uses := "Or.inl, Or.inr, Set.mem_inter_iff, Set.mem_union, Set.compl_union, compl_compl, not_or, Set.notMem_empty, constructor, exact, ext, intro, left, obtain, right, rw")
:::en
*Distributive.* `obtain ⟨hs, ht | hu⟩ := h` takes an `∧` with an `∨` inside apart. `Or.inl : a → a ∨ b`, `Or.inr : b → a ∨ b`.

Source: Lean course, notes chapter 2.3.
:::

:::de
*Distributiv.* `obtain ⟨hs, ht | hu⟩ := h` nimmt ein `∧` mit einem `∨` darin auseinander. `Or.inl : a → a ∨ b`, `Or.inr : b → a ∨ b`.

Quelle: Lean-Kurs, Skript Kapitel 2.3.
:::

:::solution
```
ext x
constructor
intro h
obtain ⟨hs, ht | hu⟩ := h
left
exact ⟨hs, ht⟩
right
exact ⟨hs, hu⟩
intro h
obtain ⟨hs, ht⟩ | ⟨hs, hu⟩ := h
exact ⟨hs, Or.inl ht⟩
exact ⟨hs, Or.inr hu⟩
```
:::
:::solution
```
ext x
rw [Set.mem_inter_iff, Set.mem_union, Set.mem_union, Set.mem_inter_iff, Set.mem_inter_iff]
constructor
intro h
obtain ⟨hs, ht | hu⟩ := h
left
exact ⟨hs, ht⟩
right
exact ⟨hs, hu⟩
intro h
obtain ⟨hs, ht⟩ | ⟨hs, hu⟩ := h
constructor
exact hs
left
exact ht
constructor
exact hs
right
exact hu
```
:::
::::

::::leanonly (proof := "{α : Type} (s : Set α) : (∀ x, x ∈ s) ↔ ¬∃ x, x ∈ sᶜ") (new := "have, not_exists") (uses := "Set.mem_compl_iff, not_exists, not_not, Set.inter_union_distrib_left, Set.compl_union, Or.inl, Or.inr, constructor, exact, have, intro, obtain, rw")
:::en
*Everything, or no exception.* `not_exists : (¬∃ x, p x) ↔ ∀ x, ¬p x`. `have hx := h x` keeps `h x` as an assumption.

Source: Lean course, sheet 2.3-a, exercise 7.
:::

:::de
*Alles, oder keine Ausnahme.* `not_exists : (¬∃ x, p x) ↔ ∀ x, ¬p x`. `have hx := h x` behält `h x` als Annahme.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 7.
:::

:::solution
```
constructor
intro h hex
obtain ⟨x, hx⟩ := hex
rw [Set.mem_compl_iff] at hx
exact hx (h x)
intro h x
rw [not_exists] at h
have hx := h x
rw [Set.mem_compl_iff, not_not] at hx
exact hx
```
:::
::::

::::leanonly (proof := "{α : Type} {S : Set (Set α)} {s : Set α} (h : s ∈ S) : s ⊆ ⋃₀ S") (lemma := "Set.subset_sUnion_of_mem") (new := "Set.mem_sUnion") (uses := "Set.mem_sUnion, Set.inter_union_distrib_left, Set.compl_union, not_exists, Or.inl, exact, intro, rw")
:::en
*The union of a family.* `⋃₀ S` is the union of all sets in `S`: `Set.mem_sUnion : x ∈ ⋃₀ S ↔ ∃ t ∈ S, x ∈ t`.

Source: Lean course, notes chapter 2.3.
:::

:::de
*Die Vereinigung einer Familie.* `⋃₀ S` ist die Vereinigung aller Mengen in `S`: `Set.mem_sUnion : x ∈ ⋃₀ S ↔ ∃ t ∈ S, x ∈ t`.

Quelle: Lean-Kurs, Skript Kapitel 2.3.
:::

:::solution
```
intro x hx
rw [Set.mem_sUnion]
exact ⟨s, h, hx⟩
```
:::
:::solution
```
intro x hx
exact ⟨s, h, hx⟩
```
:::
::::

::::leanonly (proof := ": (⋃ n : ℕ, Set.Icc (0 : ℝ) n) = Set.Ici 0") (new := "use, Set.mem_iUnion, Set.mem_Icc, Set.mem_Ici, exists_nat_ge") (uses := "Set.mem_iUnion, Set.mem_Ici, Set.mem_Icc, exists_nat_ge, Set.subset_sUnion_of_mem, Set.inter_union_distrib_left, Set.mem_sUnion, not_exists, constructor, exact, ext, intro, obtain, rw, use")
:::en
*Boss: a union of intervals.* `Set.mem_iUnion : x ∈ ⋃ i, s i ↔ ∃ i, x ∈ s i`. Every real number lies below a natural one: `exists_nat_ge x : ∃ n : ℕ, x ≤ n`. For a goal `∃ n, P n`, `use n` names the `n`.

Source: Lean course, sheet 2.3-a, exercise 11.
:::

:::de
*Boss: eine Vereinigung von Intervallen.* `Set.mem_iUnion : x ∈ ⋃ i, s i ↔ ∃ i, x ∈ s i`. Jede reelle Zahl liegt unter einer natürlichen: `exists_nat_ge x : ∃ n : ℕ, x ≤ n`. Bei einem Ziel `∃ n, P n` nennt `use n` das `n`.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 11.
:::

:::solution
```
ext x
rw [Set.mem_iUnion, Set.mem_Ici]
constructor
intro h
obtain ⟨n, hn⟩ := h
rw [Set.mem_Icc] at hn
exact hn.1
intro hx
obtain ⟨n, hn⟩ := exists_nat_ge x
use n
rw [Set.mem_Icc]
exact ⟨hx, hn⟩
```
:::
:::solution
```
ext x
rw [Set.mem_iUnion, Set.mem_Ici]
constructor
intro h
obtain ⟨n, hn⟩ := h
exact hn.1
intro hx
obtain ⟨n, hn⟩ := exists_nat_ge x
exact ⟨n, hx, hn⟩
```
:::
::::
