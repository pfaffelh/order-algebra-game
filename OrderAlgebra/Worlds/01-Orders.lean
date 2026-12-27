import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Orders" =>

%%%
htmlSplit := .never
number := false
file := "Orders"
%%%

::::hint (anchor := "intro")
:::en
A partial order `≤` on a type `α` has three axioms, given here as rules. Everything else about `≤` you derive yourself. A function is *monotone* when it keeps the order: `Monotone f` means `∀ a b, a ≤ b → f a ≤ f b`, and `intro a b h` takes the `a`, the `b` and `h : a ≤ b`. *Antitone* turns the order around.
:::

:::de
Eine Halbordnung `≤` auf einem Typ `α` hat drei Axiome, hier als Regeln gegeben. Alles Weitere über `≤` leitest du selbst her. Eine Funktion ist *monoton*, wenn sie die Ordnung erhält: `Monotone f` heißt `∀ a b, a ≤ b → f a ≤ f b`, und `intro a b h` nimmt das `a`, das `b` und `h : a ≤ b`. *Antiton* dreht die Ordnung um.
:::

```
le_refl     : a ≤ a
le_trans    : a ≤ b → b ≤ c → a ≤ c
le_antisymm : a ≤ b → b ≤ a → a = b
Monotone f  : ∀ a b, a ≤ b → f a ≤ f b
Antitone f  : ∀ a b, a ≤ b → f b ≤ f a
```
::::

::::leanonly (label := "le_trans_three_steps") (proof := "{α : Type} [PartialOrder α] {a b c d : α} (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d) : a ≤ d") (new := "le_trans") (uses := "le_trans, apply, exact")
:::en
*Three steps.* `le_trans` links two inequalities.
:::

:::de
*Drei Schritte.* `le_trans` verkettet zwei Ungleichungen.
:::

:::solution
```
exact le_trans hab (le_trans hbc hcd)
```
:::
:::solution
```
apply le_trans hab
apply le_trans hbc
exact hcd
```
:::
:::solution
```
exact le_trans (le_trans hab hbc) hcd
```
:::
::::

::::leanonly (label := "subset_trans_sets") (proof := "{α : Type} {s t u : Set α} (h1 : s ⊆ t) (h2 : t ⊆ u) : s ⊆ u") (new := "") (uses := "le_trans, Set.Subset.trans, exact, intro")
:::en
*Sets again.* On sets, `⊆` is the order `≤`: Lean reads `s ⊆ t` as `s ≤ t`.
:::

:::de
*Wieder Mengen.* Auf Mengen ist `⊆` die Ordnung `≤`: Lean liest `s ⊆ t` als `s ≤ t`.
:::

:::solution
```
exact le_trans h1 h2
```
:::
:::solution
```
exact Set.Subset.trans h1 h2
```
:::
:::solution
```
intro x hx
exact h2 (h1 hx)
```
:::
::::

::::leanonly (label := "eq_of_le_cycle") (proof := "{α : Type} [PartialOrder α] {a b c : α} (hab : a ≤ b) (hbc : b ≤ c) (hca : c ≤ a) : a = b") (new := "le_antisymm") (uses := "le_antisymm, le_trans, Set.Subset.trans, apply, exact")
:::en
*In a circle.* An equation from two inequalities: `le_antisymm`.
:::

:::de
*Im Kreis.* Eine Gleichung aus zwei Ungleichungen: `le_antisymm`.
:::

:::solution
```
apply le_antisymm
exact hab
exact le_trans hbc hca
```
:::
:::solution
```
exact le_antisymm hab (le_trans hbc hca)
```
:::
::::

::::leanonly (proof := "{α : Type} [PartialOrder α] {a b : α} (h : ∀ c, a ≤ c ↔ b ≤ c) : a = b") (lemma := "eq_of_forall_ge_iff") (new := "le_refl") (uses := "le_antisymm, le_refl, le_trans, Set.Subset.trans, apply, exact, have, rw")
:::en
*Same upper bounds, same element.* Choose `c` well. You will need this lemma for the Galois connections.
:::

:::de
*Gleiche obere Schranken, gleiches Element.* Wähle `c` geschickt. Dieses Lemma brauchst du bei den Galois-Verbindungen.
:::

:::solution
```
apply le_antisymm
rw [h b]
rw [← h a]
```
:::
:::solution
```
apply le_antisymm
exact (h b).mpr (le_refl b)
exact (h a).mp (le_refl a)
```
:::
:::solution
```
have h1 := (h b).mpr (le_refl b)
have h2 := (h a).mp (le_refl a)
exact le_antisymm h1 h2
```
:::
::::

::::leanonly (proof := "{α : Type} [PartialOrder α] : Monotone (id : α → α)") (lemma := "monotone_id") (new := "") (uses := "eq_of_forall_ge_iff, le_refl, le_antisymm, le_trans, exact, intro")
:::en
*The identity is monotone.*
:::

:::de
*Die Identität ist monoton.*
:::

:::solution
```
intro a b h
exact h
```
:::
::::

::::leanonly (proof := "{α β : Type} [PartialOrder α] [PartialOrder β] (c : β) : Monotone (fun _ : α ↦ c)") (lemma := "monotone_const") (new := "") (uses := "le_refl, le_antisymm, le_trans, monotone_id, eq_of_forall_ge_iff, exact, intro, rfl")
:::en
*A constant is monotone.*
:::

:::de
*Eine Konstante ist monoton.*
:::

:::solution
```
intro a b h
exact le_refl c
```
:::
:::solution
```
intro a b h
rfl
```
:::
::::

::::leanonly (proof := "{α β γ : Type} [PartialOrder α] [PartialOrder β] [PartialOrder γ] {g : β → γ} {f : α → β} (hg : Monotone g) (hf : Monotone f) : Monotone (g ∘ f)") (lemma := "Monotone.comp") (new := "") (uses := "monotone_const, monotone_id, le_refl, eq_of_forall_ge_iff, apply, exact, intro")
:::en
*Composition.* `(g ∘ f) a` is `g (f a)`.
:::

:::de
*Verkettung.* `(g ∘ f) a` ist `g (f a)`.
:::

:::solution
```
intro a b h
exact hg (hf h)
```
:::
:::solution
```
intro a b h
apply hg
apply hf
exact h
```
:::
::::

::::leanonly (label := "preimage_monotone") (proof := "{α β : Type} (f : α → β) : Monotone (Set.preimage f)") (new := "") (uses := "Set.preimage_mono, Monotone.comp, monotone_const, Set.preimage_image_eq, Set.image_preimage_eq, exact, intro")
:::en
*The preimage is monotone.* From *Functions*: `Set.preimage_mono : U ⊆ V → f ⁻¹' U ⊆ f ⁻¹' V`.
:::

:::de
*Das Urbild ist monoton.* Aus *Funktionen*: `Set.preimage_mono : U ⊆ V → f ⁻¹' U ⊆ f ⁻¹' V`.
:::

:::solution
```
intro U V h
exact Set.preimage_mono h
```
:::
:::solution
```
intro U V h x hx
exact h hx
```
:::
::::

::::leanonly (label := "monotone_two_mul") (proof := ": Monotone (fun n : ℕ ↦ 2 * n)") (new := "Nat.mul_le_mul_left") (uses := "Nat.mul_le_mul_left, Monotone.comp, monotone_const, monotone_id, le_refl, apply, exact, intro")
:::en
*An example in ℕ.* `Nat.mul_le_mul_left k : m ≤ n → k * m ≤ k * n`.
:::

:::de
*Ein Beispiel in ℕ.* `Nat.mul_le_mul_left k : m ≤ n → k * m ≤ k * n`.
:::

:::solution
```
intro a b h
exact Nat.mul_le_mul_left 2 h
```
:::
:::solution
```
intro a b h
apply Nat.mul_le_mul_left 2
exact h
```
:::
::::

::::leanonly (proof := "{X : Type} : Antitone (fun s : Set X ↦ sᶜ)") (lemma := "compl_antitone") (new := "Set.compl_subset_compl") (uses := "Set.compl_subset_compl, Monotone.comp, monotone_const, Nat.mul_le_mul_left, monotone_id, exact, intro, rw")
:::en
*Complements.* On sets, `≤` is `⊆`. `Set.compl_subset_compl : sᶜ ⊆ tᶜ ↔ t ⊆ s`. Mathlib calls this lemma `compl_antitone (Set X)`.
:::

:::de
*Komplemente.* Auf Mengen ist `≤` dasselbe wie `⊆`. `Set.compl_subset_compl : sᶜ ⊆ tᶜ ↔ t ⊆ s`. Mathlib nennt dieses Lemma `compl_antitone (Set X)`.
:::

:::solution
```
intro s t h
rw [Set.compl_subset_compl]
exact h
```
:::
:::solution
```
intro s t h
exact Set.compl_subset_compl.mpr h
```
:::
:::solution
```
intro s t h x hx hxs
exact hx (h hxs)
```
:::
::::

::::leanonly (proof := "{α β γ : Type} [PartialOrder α] [PartialOrder β] [PartialOrder γ] {g : β → γ} {f : α → β} (hg : Antitone g) (hf : Antitone f) : Monotone (g ∘ f)") (lemma := "Antitone.comp") (new := "") (uses := "compl_antitone, Monotone.comp, Set.compl_subset_compl, Nat.mul_le_mul_left, apply, exact, intro")
:::en
*Twice around.*
:::

:::de
*Zweimal umgedreht.*
:::

:::solution
```
intro a b h
exact hg (hf h)
```
:::
:::solution
```
intro a b h
apply hg
apply hf
exact h
```
:::
::::

::::leanonly (label := "monotone_compl_compl") (proof := "{X : Type} : Monotone (fun s : Set X ↦ sᶜᶜ)") (new := "") (uses := "Antitone.comp, compl_antitone, compl_compl, Nat.mul_le_mul_left, Monotone.comp, monotone_const, monotone_id, apply, exact, intro, rw")
:::en
*The double complement.*
:::

:::de
*Das doppelte Komplement.*
:::

:::solution
```
exact Antitone.comp (compl_antitone (Set X)) (compl_antitone (Set X))
```
:::
:::solution
```
apply Antitone.comp
exact compl_antitone (Set X)
exact compl_antitone (Set X)
```
:::
:::solution
```
intro s t h
rw [compl_compl, compl_compl]
exact h
```
:::
::::

::::leanonly (label := "closure_operator_le_iff") (proof := "{α : Type} [PartialOrder α] {f : α → α} (hf : Monotone f) (h1 : ∀ a, a ≤ f a) (h2 : ∀ a, f (f a) ≤ f a) (a b : α) : a ≤ f b ↔ f a ≤ f b") (new := "") (uses := "le_trans, Antitone.comp, Nat.mul_le_mul_left, Monotone.comp, monotone_const, apply, constructor, exact, have, intro")
:::en
*Boss: a closure operator.* A monotone `f` with `a ≤ f a` and `f (f a) ≤ f a` closes up: the closure of a set, the subgroup generated by a set. Such an `f` is called a closure operator.
:::

:::de
*Boss: ein Hüllenoperator.* Ein monotones `f` mit `a ≤ f a` und `f (f a) ≤ f a` schließt ab: die Hülle einer Menge, die von einer Menge erzeugte Untergruppe. Ein solches `f` heißt Hüllenoperator.
:::

:::solution
```
constructor
intro h
exact le_trans (hf h) (h2 b)
intro h
exact le_trans (h1 a) h
```
:::
:::solution
```
constructor
intro h
apply le_trans (hf h)
exact h2 b
intro h
apply le_trans (h1 a)
exact h
```
:::
:::solution
```
constructor
intro h
have h3 := hf h
exact le_trans h3 (h2 b)
intro h
exact le_trans (h1 a) h
```
:::
::::
