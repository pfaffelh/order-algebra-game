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

`x ∉ s` is by definition `¬ (x ∈ s)`, that is `x ∈ s → False`: Lean sees no difference. So `intro hx` takes `hx : x ∈ s` from a goal `x ∉ s` and leaves `False`, and `h : x ∉ s` applied to `hx : x ∈ s` gives `h hx : False`.
:::

:::de
Eine Menge `s : Set α` ist ein Prädikat auf `α`: `x ∈ s` ist eine Aussage. Die Operationen auf Mengen sind die logischen Junktoren, Element für Element. Hier beweist du die Regeln elementweise; in den Welten *Ordnungen* und *Verbände* kommen sie als `≤`, `⊓` und `⊔` wieder.

`x ∉ s` ist per Definition `¬ (x ∈ s)`, also `x ∈ s → False`: Lean sieht keinen Unterschied. Darum nimmt `intro hx` bei einem Ziel `x ∉ s` die Annahme `hx : x ∈ s` und lässt `False`, und `h : x ∉ s` angewandt auf `hx : x ∈ s` gibt `h hx : False`.
:::

```
s ⊆ t      : ∀ x, x ∈ s → x ∈ t
x ∈ s ∩ t  : x ∈ s ∧ x ∈ t
x ∈ s ∪ t  : x ∈ s ∨ x ∈ t
x ∉ s      : ¬ (x ∈ s)
x ∈ sᶜ     : x ∉ s
x ∈ s \ t  : x ∈ s ∧ x ∉ t
x ∈ ⋃₀ S   : ∃ t ∈ S, x ∈ t
```
::::

::::leanonly (proof := "{α : Type} (s : Set α) : s ⊆ s") (lemma := "Set.Subset.refl") (new := "intro, exact, rfl") (uses := "exact, intro")
:::en
*Subset.* `s ⊆ t` means: every `x ∈ s` lies in `t`.
:::

:::de
*Teilmenge.* `s ⊆ t` heißt: Jedes `x ∈ s` liegt in `t`.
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
:::

:::de
*Transitiv.* `h1 : s ⊆ t` ist eine Funktion: Aus `hx : x ∈ s` macht sie `h1 hx : x ∈ t`.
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
*Intersection.* `Set.mem_inter_iff : x ∈ s ∩ t ↔ x ∈ s ∧ x ∈ t`.
:::

:::de
*Durchschnitt.* `Set.mem_inter_iff : x ∈ s ∩ t ↔ x ∈ s ∧ x ∈ t`.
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
:::

:::de
*Vereinigung.* `Set.mem_union : x ∈ s ∪ t ↔ x ∈ s ∨ x ∈ t`. Bei einem Ziel `A ∨ B` lässt `left` das Ziel `A`.
:::

:::solution
```
intro x hx
rw [Set.mem_union]
left
exact hx
```
:::
:::solution
```
intro x hx
left
exact hx
```
:::
::::

::::leanonly (proof := "{α : Type} {s t u : Set α} (h1 : u ⊆ s) (h2 : u ⊆ t) : u ⊆ s ∩ t") (lemma := "Set.subset_inter") (new := "constructor") (uses := "Set.mem_inter_iff, Set.subset_union_left, Set.inter_subset_left, Set.mem_union, Set.Subset.trans, constructor, exact, intro, rw")
:::en
*Into the intersection.* For a goal `A ∧ B`, `constructor` makes two goals; `⟨a, b⟩` does both at once.
:::

:::de
*In den Durchschnitt.* Bei einem Ziel `A ∧ B` macht `constructor` zwei Ziele; `⟨a, b⟩` erledigt beide auf einmal.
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
:::solution
```
intro x hx
constructor
exact h1 hx
exact h2 hx
```
:::
::::

::::leanonly (proof := "{α : Type} {s t u : Set α} (h1 : s ⊆ u) (h2 : t ⊆ u) : s ∪ t ⊆ u") (lemma := "Set.union_subset") (new := "obtain") (uses := "Set.mem_union, Set.subset_inter, Set.subset_union_left, Set.mem_inter_iff, Set.inter_subset_left, apply, exact, intro, obtain, rw")
:::en
*Out of the union.* An assumption `h : A ∨ B` gives two cases: `obtain h | h := h`.
:::

:::de
*Aus der Vereinigung.* Eine Annahme `h : A ∨ B` gibt zwei Fälle: `obtain h | h := h`.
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
:::solution
```
intro x hx
obtain h | h := hx
apply h1
exact h
apply h2
exact h
```
:::
::::

::::leanonly (proof := "{α : Type} {s t : Set α} : s \\ t ⊆ s") (lemma := "Set.sdiff_subset") (new := "Set.mem_sdiff") (uses := "Set.mem_sdiff, Set.union_subset, Set.subset_inter, Set.mem_union, Set.subset_union_left, exact, intro, obtain, rw")
:::en
*Difference.* `Set.mem_sdiff x : x ∈ s \ t ↔ x ∈ s ∧ x ∉ t`.
:::

:::de
*Differenz.* `Set.mem_sdiff x : x ∈ s \ t ↔ x ∈ s ∧ x ∉ t`.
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
:::solution
```
intro x hx
obtain ⟨h1, h2⟩ := hx
exact h1
```
:::
::::

::::leanonly (label := "sdiff_subset_compl") (proof := "{α : Type} {s t : Set α} : s \\ t ⊆ tᶜ") (new := "Set.mem_compl_iff") (uses := "Set.mem_sdiff, Set.mem_compl_iff, Set.sdiff_subset, Set.union_subset, Set.subset_inter, Set.mem_union, exact, intro, obtain, rw")
:::en
*Complement.* `Set.mem_compl_iff s x : x ∈ sᶜ ↔ x ∉ s`.
:::

:::de
*Komplement.* `Set.mem_compl_iff s x : x ∈ sᶜ ↔ x ∉ s`.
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
:::solution
```
intro x hx
obtain ⟨h1, h2⟩ := hx
exact h2
```
:::
::::

::::leanonly (label := "by_definition") (proof := "{α : Type} {s t : Set α} (a : α) (h : ∀ x, x ∈ s → x ∈ t) (ha : a ∉ t) : s ⊆ t ∧ a ∈ tᶜ") (new := "") (uses := "Set.mem_compl_iff, Set.sdiff_subset, Set.union_subset, Set.mem_sdiff, Set.subset_inter, constructor, exact, intro, rw")
:::en
*By definition.* `s ⊆ t` is by definition `∀ x, x ∈ s → x ∈ t`, and `a ∈ tᶜ` is `a ∉ t`. Lean unfolds definitions itself: `exact h` closes a goal when `h` says the same after unfolding, without `rw`.
:::

:::de
*Per Definition.* `s ⊆ t` ist per Definition `∀ x, x ∈ s → x ∈ t`, und `a ∈ tᶜ` ist `a ∉ t`. Lean löst Definitionen selbst auf: `exact h` schließt ein Ziel, wenn `h` nach dem Auflösen dasselbe sagt, ohne `rw`.
:::

:::solution
```
exact ⟨h, ha⟩
```
:::
:::solution
```
constructor
exact h
exact ha
```
:::
:::solution
```
constructor
intro x hx
exact h x hx
rw [Set.mem_compl_iff]
exact ha
```
:::
::::

::::leanonly (proof := "{α : Type} {s t : Set α} : s = t ↔ s ⊆ t ∧ t ⊆ s") (lemma := "Set.Subset.antisymm_iff") (new := "ext") (uses := "Set.Subset.refl, Set.sdiff_subset, Set.union_subset, Set.mem_compl_iff, Set.mem_sdiff, constructor, exact, ext, intro, obtain, rw")
:::en
*Equal sets.* Two sets are equal when they have the same elements: `ext x` leaves `x ∈ s ↔ x ∈ t`. For a goal `A ↔ B`, `constructor` gives the two directions.
:::

:::de
*Gleiche Mengen.* Zwei Mengen sind gleich, wenn sie dieselben Elemente haben: `ext x` lässt `x ∈ s ↔ x ∈ t`. Bei einem Ziel `A ↔ B` gibt `constructor` die beiden Richtungen.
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
:::solution
```
constructor
intro h
constructor
rw [h]
rw [h]
intro h
ext x
constructor
intro hx
exact h.1 hx
intro hx
exact h.2 hx
```
:::
::::

::::leanonly (proof := "{α : Type} (s : Set α) : sᶜᶜ = s") (lemma := "compl_compl") (new := "not_not") (uses := "Set.mem_compl_iff, not_not, Set.Subset.antisymm_iff, Set.sdiff_subset, Set.mem_sdiff, Set.union_subset, exact, ext, rw")
:::en
*Twice the complement.* `not_not : ¬¬a ↔ a`. Mathlib's `compl_compl` holds in every Boolean algebra; you prove it for sets.
:::

:::de
*Zweimal das Komplement.* `not_not : ¬¬a ↔ a`. Mathlibs `compl_compl` gilt in jeder booleschen Algebra; du beweist es für Mengen.
:::

:::solution
```
ext x
rw [Set.mem_compl_iff, Set.mem_compl_iff, not_not]
```
:::
:::solution
```
ext x
rw [Set.mem_compl_iff, Set.mem_compl_iff]
exact not_not
```
:::
:::solution
```
ext x
exact not_not
```
:::
::::

::::leanonly (label := "eq_empty_iff_subset_empty") (proof := "{α : Type} (s : Set α) : s = ∅ ↔ s ⊆ ∅") (new := "exfalso, Set.notMem_empty") (uses := "Set.notMem_empty, Set.Subset.antisymm_iff, compl_compl, not_not, Set.mem_compl_iff, Set.mem_sdiff, constructor, exact, exfalso, ext, intro, rw")
:::en
*Empty.* `Set.notMem_empty x : x ∉ ∅`. From `x ∈ ∅` anything follows: `exfalso` makes the goal `False`.
:::

:::de
*Leer.* `Set.notMem_empty x : x ∉ ∅`. Aus `x ∈ ∅` folgt alles: `exfalso` macht das Ziel zu `False`.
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
:::solution
```
constructor
intro h
rw [h]
intro h
rw [Set.Subset.antisymm_iff]
constructor
exact h
intro x hx
exfalso
exact Set.notMem_empty x hx
```
:::
::::

::::leanonly (proof := "{α : Type} (s t : Set α) : (s ∪ t)ᶜ = sᶜ ∩ tᶜ") (lemma := "Set.compl_union") (new := "not_or") (uses := "Set.mem_compl_iff, Set.mem_inter_iff, Set.mem_union, not_or, compl_compl, Set.Subset.antisymm_iff, Set.notMem_empty, not_not, exact, ext, rw")
:::en
*De Morgan.* `not_or : ¬(a ∨ b) ↔ ¬a ∧ ¬b`.
:::

:::de
*De Morgan.* `not_or : ¬(a ∨ b) ↔ ¬a ∧ ¬b`.
:::

:::solution
```
ext x
rw [Set.mem_compl_iff, Set.mem_inter_iff, Set.mem_compl_iff, Set.mem_compl_iff, Set.mem_union, not_or]
```
:::
:::solution
```
ext x
rw [Set.mem_compl_iff, Set.mem_union]
exact not_or
```
:::
:::solution
```
ext x
exact not_or
```
:::
::::

::::leanonly (proof := "{α : Type} (s t u : Set α) : s ∩ (t ∪ u) = s ∩ t ∪ s ∩ u") (lemma := "Set.inter_union_distrib_left") (new := "Or.inl, Or.inr") (uses := "Or.inl, Or.inr, Set.mem_inter_iff, Set.mem_union, Set.compl_union, compl_compl, not_or, Set.notMem_empty, constructor, exact, ext, intro, left, obtain, right, rw")
:::en
*Distributive.* `obtain ⟨hs, ht | hu⟩ := h` takes an `∧` with an `∨` inside apart. `Or.inl : a → a ∨ b`, `Or.inr : b → a ∨ b`.
:::

:::de
*Distributiv.* `obtain ⟨hs, ht | hu⟩ := h` nimmt ein `∧` mit einem `∨` darin auseinander. `Or.inl : a → a ∨ b`, `Or.inr : b → a ∨ b`.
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
:::solution
```
ext x
constructor
intro h
obtain ⟨hs, ht | hu⟩ := h
exact Or.inl ⟨hs, ht⟩
exact Or.inr ⟨hs, hu⟩
intro h
obtain h | h := h
exact ⟨h.1, Or.inl h.2⟩
exact ⟨h.1, Or.inr h.2⟩
```
:::
::::

::::leanonly (label := "forall_mem_iff_not_exists_compl") (proof := "{α : Type} (s : Set α) : (∀ x, x ∈ s) ↔ ¬∃ x, x ∈ sᶜ") (new := "have, not_exists") (uses := "Set.mem_compl_iff, not_exists, not_not, compl_compl, Set.inter_union_distrib_left, Set.compl_union, Or.inl, Or.inr, constructor, exact, have, intro, obtain, rw")
:::en
*Everything, or no exception.* `not_exists : (¬∃ x, p x) ↔ ∀ x, ¬p x`. `have hx := h x` keeps `h x` as an assumption.
:::

:::de
*Alles, oder keine Ausnahme.* `not_exists : (¬∃ x, p x) ↔ ∀ x, ¬p x`. `have hx := h x` behält `h x` als Annahme.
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
:::solution
```
constructor
intro h hex
obtain ⟨x, hx⟩ := hex
rw [Set.mem_compl_iff] at hx
exact hx (h x)
intro h x
rw [not_exists] at h
rw [← compl_compl s, Set.mem_compl_iff]
exact h x
```
:::
:::solution
```
constructor
intro h
rw [not_exists]
intro x hx
exact hx (h x)
intro h x
rw [not_exists] at h
have hx := h x
rw [Set.mem_compl_iff, not_not] at hx
exact hx
```
:::
::::

::::leanonly (proof := "{α : Type} {S : Set (Set α)} {s : Set α} (h : s ∈ S) : s ⊆ ⋃₀ S") (lemma := "Set.subset_sUnion_of_mem") (new := "Set.mem_sUnion, use") (uses := "Set.mem_sUnion, Set.inter_union_distrib_left, Set.compl_union, not_exists, Or.inl, exact, intro, rw, use")
:::en
*The union of a family.* `⋃₀ S` is the union of all sets in `S`: `Set.mem_sUnion : x ∈ ⋃₀ S ↔ ∃ t ∈ S, x ∈ t`. For a goal `∃ t, P t`, `use t` names the `t`.
:::

:::de
*Die Vereinigung einer Familie.* `⋃₀ S` ist die Vereinigung aller Mengen in `S`: `Set.mem_sUnion : x ∈ ⋃₀ S ↔ ∃ t ∈ S, x ∈ t`. Bei einem Ziel `∃ t, P t` nennt `use t` das `t`.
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
:::solution
```
intro x hx
rw [Set.mem_sUnion]
use s
```
:::
::::

::::leanonly (proof := "{α ι : Type} (s : ι → Set α) (i : ι) : s i ⊆ ⋃ i, s i") (lemma := "Set.subset_iUnion") (new := "Set.mem_iUnion") (uses := "Set.mem_iUnion, Set.subset_sUnion_of_mem, Set.inter_union_distrib_left, Set.mem_sUnion, not_exists, exact, intro, rw, use")
:::en
*An indexed union.* `⋃ i, s i` is the union of the sets `s i`: `Set.mem_iUnion : x ∈ ⋃ i, s i ↔ ∃ i, x ∈ s i`.
:::

:::de
*Eine indizierte Vereinigung.* `⋃ i, s i` ist die Vereinigung der Mengen `s i`: `Set.mem_iUnion : x ∈ ⋃ i, s i ↔ ∃ i, x ∈ s i`.
:::

:::solution
```
intro x hx
rw [Set.mem_iUnion]
use i
```
:::
:::solution
```
intro x hx
rw [Set.mem_iUnion]
exact ⟨i, hx⟩
```
:::
:::solution
```
intro x hx
exact Set.mem_iUnion.mpr ⟨i, hx⟩
```
:::
::::

::::leanonly (label := "exists_nat_mem_Icc") (proof := "(x : ℝ) (hx : x ∈ Set.Ici 0) : ∃ n : ℕ, x ∈ Set.Icc (0 : ℝ) n") (new := "Set.mem_Icc, Set.mem_Ici, exists_nat_ge, simp_rw") (uses := "Set.mem_Ici, exists_nat_ge, Set.mem_Icc, Set.subset_iUnion, Set.subset_sUnion_of_mem, Set.mem_iUnion, Set.mem_sUnion, exact, obtain, rw, simp_rw, use")
:::en
*In some interval `[0, n]`.* `Set.mem_Icc : x ∈ Set.Icc a b ↔ a ≤ x ∧ x ≤ b`, `Set.mem_Ici : x ∈ Set.Ici a ↔ a ≤ x`. Every real number lies below a natural one: `exists_nat_ge x : ∃ n : ℕ, x ≤ n`. `simp_rw [h]` rewrites like `rw`, also under a bound name such as the `n` in `∃ n, …`.
:::

:::de
*In einem Intervall `[0, n]`.* `Set.mem_Icc : x ∈ Set.Icc a b ↔ a ≤ x ∧ x ≤ b`, `Set.mem_Ici : x ∈ Set.Ici a ↔ a ≤ x`. Jede reelle Zahl liegt unter einer natürlichen: `exists_nat_ge x : ∃ n : ℕ, x ≤ n`. `simp_rw [h]` schreibt um wie `rw`, auch unter einem gebundenen Namen wie dem `n` in `∃ n, …`.
:::

:::solution
```
rw [Set.mem_Ici] at hx
obtain ⟨n, hn⟩ := exists_nat_ge x
use n
rw [Set.mem_Icc]
exact ⟨hx, hn⟩
```
:::
:::solution
```
simp_rw [Set.mem_Icc]
rw [Set.mem_Ici] at hx
obtain ⟨n, hn⟩ := exists_nat_ge x
use n
```
:::
:::solution
```
obtain ⟨n, hn⟩ := exists_nat_ge x
exact ⟨n, hx, hn⟩
```
:::
::::

::::leanonly (label := "iUnion_Icc_eq_Ici") (proof := ": (⋃ n : ℕ, Set.Icc (0 : ℝ) n) = Set.Ici 0") (new := "") (uses := "Set.mem_iUnion, Set.mem_Ici, Set.mem_Icc, exists_nat_ge, Set.subset_iUnion, Set.subset_sUnion_of_mem, Set.mem_sUnion, constructor, exact, ext, intro, obtain, rw, simp_rw, use")
:::en
*Boss: a union of intervals.* Every real number lies below a natural one.
:::

:::de
*Boss: eine Vereinigung von Intervallen.* Jede reelle Zahl liegt unter einer natürlichen.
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
:::solution
```
ext x
simp_rw [Set.mem_iUnion, Set.mem_Icc, Set.mem_Ici]
constructor
intro h
obtain ⟨n, hn⟩ := h
exact hn.1
intro hx
obtain ⟨n, hn⟩ := exists_nat_ge x
use n
```
:::
::::
