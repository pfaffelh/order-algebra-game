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

::::leanonly (proof := "{α : Type} [PartialOrder α] {a b c d : α} (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d) : a ≤ d") (new := "le_trans") (uses := "le_trans, apply, exact")
:::en
*Three steps.* `le_trans` links two inequalities.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 1.
:::

:::de
*Drei Schritte.* `le_trans` verkettet zwei Ungleichungen.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 1.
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
::::

::::leanonly (proof := "{α : Type} {s t u : Set α} (h1 : s ⊆ t) (h2 : t ⊆ u) : s ⊆ u") (new := "") (uses := "le_trans, exact")
:::en
*Sets again.* On sets, `⊆` is the order `≤`: Lean reads `s ⊆ t` as `s ≤ t`. So `le_trans` proves what you proved in *Sets* with elements.

Source: Lean course, sheet 2.3-a, exercise 4; world *Sets*.
:::

:::de
*Wieder Mengen.* Auf Mengen ist `⊆` die Ordnung `≤`: Lean liest `s ⊆ t` als `s ≤ t`. Also beweist `le_trans`, was du in *Mengen* mit Elementen bewiesen hast.

Quelle: Lean-Kurs, Blatt 2.3-a, Aufgabe 4; Welt *Mengen*.
:::

:::solution
```
exact le_trans h1 h2
```
:::
::::

::::leanonly (proof := "{α : Type} [PartialOrder α] {a b c : α} (hab : a ≤ b) (hbc : b ≤ c) (hca : c ≤ a) : a = b") (new := "le_antisymm") (uses := "le_antisymm, le_trans, apply, exact")
:::en
*In a circle.* An equation from two inequalities: `le_antisymm`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 1.
:::

:::de
*Im Kreis.* Eine Gleichung aus zwei Ungleichungen: `le_antisymm`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 1.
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

::::leanonly (proof := "{α : Type} [PartialOrder α] {a b : α} (h : ∀ c, a ≤ c ↔ b ≤ c) : a = b") (lemma := "eq_of_forall_ge_iff") (new := "le_refl") (uses := "le_antisymm, le_refl, le_trans, apply, exact, rw")
:::en
*Same upper bounds, same element.* Choose `c` well. You will need this lemma for the Galois connections.

Source: Mathlib, `eq_of_forall_ge_iff`.
:::

:::de
*Gleiche obere Schranken, gleiches Element.* Wähle `c` geschickt. Dieses Lemma brauchst du bei den Galois-Verbindungen.

Quelle: Mathlib, `eq_of_forall_ge_iff`.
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
::::

::::leanonly (proof := "{α : Type} [PartialOrder α] : Monotone (id : α → α)") (lemma := "monotone_id") (new := "") (uses := "eq_of_forall_ge_iff, le_refl, le_antisymm, le_trans, exact, intro")
:::en
*The identity is monotone.*

Source: Lean course, sheet 2.4-a, exercise 6.
:::

:::de
*Die Identität ist monoton.*

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 6.
:::

:::solution
```
intro a b h
exact h
```
:::
::::

::::leanonly (proof := "{α β : Type} [PartialOrder α] [PartialOrder β] (c : β) : Monotone (fun _ : α ↦ c)") (lemma := "monotone_const") (new := "") (uses := "le_refl, le_antisymm, le_trans, monotone_id, eq_of_forall_ge_iff, exact, intro")
:::en
*A constant is monotone.*

Source: Lean course, sheet 2.4-a, exercise 9.
:::

:::de
*Eine Konstante ist monoton.*

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 9.
:::

:::solution
```
intro a b h
exact le_refl c
```
:::
::::

::::leanonly (proof := "{α β γ : Type} [PartialOrder α] [PartialOrder β] [PartialOrder γ] {g : β → γ} {f : α → β} (hg : Monotone g) (hf : Monotone f) : Monotone (g ∘ f)") (lemma := "Monotone.comp") (new := "") (uses := "monotone_const, monotone_id, le_refl, eq_of_forall_ge_iff, apply, exact, intro")
:::en
*Composition.* `(g ∘ f) a` is `g (f a)`.

Source: Lean course, sheet 2.4-a, exercise 8.
:::

:::de
*Verkettung.* `(g ∘ f) a` ist `g (f a)`.

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 8.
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

::::leanonly (proof := "{α β : Type} (f : α → β) : Monotone (Set.preimage f)") (new := "") (uses := "Set.preimage_mono, Monotone.comp, monotone_const, Set.preimage_image_eq, Set.image_preimage_eq, exact, intro")
:::en
*The preimage is monotone.* From *Functions*: `Set.preimage_mono : U ⊆ V → f ⁻¹' U ⊆ f ⁻¹' V`.

Source: world *Functions*.
:::

:::de
*Das Urbild ist monoton.* Aus *Funktionen*: `Set.preimage_mono : U ⊆ V → f ⁻¹' U ⊆ f ⁻¹' V`.

Quelle: Welt *Funktionen*.
:::

:::solution
```
intro U V h
exact Set.preimage_mono h
```
:::
::::

::::leanonly (proof := ": Monotone (fun n : ℕ ↦ 2 * n)") (new := "Nat.mul_le_mul_left") (uses := "Nat.mul_le_mul_left, Monotone.comp, monotone_const, monotone_id, le_refl, apply, exact, intro")
:::en
*An example in ℕ.* `Nat.mul_le_mul_left k : m ≤ n → k * m ≤ k * n`.

Source: Lean course, sheet 2.4-a, exercise 7.
:::

:::de
*Ein Beispiel in ℕ.* `Nat.mul_le_mul_left k : m ≤ n → k * m ≤ k * n`.

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 7.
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
*Complements.* A larger set has a smaller complement. On sets, `≤` is `⊆`. `Set.compl_subset_compl : sᶜ ⊆ tᶜ ↔ t ⊆ s`. Mathlib calls this lemma `compl_antitone (Set X)`.

Source: Lean course, sheet 2.4-a, exercise 10.
:::

:::de
*Komplemente.* Eine größere Menge hat ein kleineres Komplement. Auf Mengen ist `≤` dasselbe wie `⊆`. `Set.compl_subset_compl : sᶜ ⊆ tᶜ ↔ t ⊆ s`. Mathlib nennt dieses Lemma `compl_antitone (Set X)`.

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 10.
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
::::

::::leanonly (proof := "{α β γ : Type} [PartialOrder α] [PartialOrder β] [PartialOrder γ] {g : β → γ} {f : α → β} (hg : Antitone g) (hf : Antitone f) : Monotone (g ∘ f)") (lemma := "Antitone.comp") (new := "") (uses := "compl_antitone, Monotone.comp, Set.compl_subset_compl, Nat.mul_le_mul_left, apply, exact, intro")
:::en
*Twice around.* Two antitone functions in a row keep the order.

Source: Mathlib, `Antitone.comp`.
:::

:::de
*Zweimal umgedreht.* Zwei antitone Funktionen hintereinander erhalten die Ordnung.

Quelle: Mathlib, `Antitone.comp`.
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

::::leanonly (proof := "{X : Type} : Monotone (fun s : Set X ↦ sᶜᶜ)") (new := "") (uses := "Antitone.comp, compl_antitone, Nat.mul_le_mul_left, Monotone.comp, monotone_const, monotone_id, apply, exact")
:::en
*Boss: the double complement.* Without looking at elements: from the last two levels.

Source: Lean course, sheet 2.4-a, exercise 10.
:::

:::de
*Boss: das doppelte Komplement.* Ohne Elemente anzuschauen: aus den letzten beiden Leveln.

Quelle: Lean-Kurs, Blatt 2.4-a, Aufgabe 10.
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
::::
