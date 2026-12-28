import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Group Axioms" =>

%%%
htmlSplit := .never
number := false
file := "GroupAxioms"
%%%

::::hint (anchor := "intro")
:::en
How few axioms make a group? A *weak group* has an associative multiplication, a left neutral element `1` and a left inverse `a⁻¹` for every `a`. That is all. In this world you prove that `1` is also neutral on the right and `a⁻¹` an inverse on the right, so a weak group is a group. The lemmas carry the names they have in Mathlib, where they hold in every group.
:::

:::de
Wie wenige Axiome ergeben eine Gruppe? Eine *schwache Gruppe* hat eine assoziative Multiplikation, ein linksneutrales Element `1` und zu jedem `a` ein Linksinverses `a⁻¹`. Mehr nicht. In dieser Welt beweist du, dass `1` auch von rechts neutral ist und `a⁻¹` auch von rechts invers, eine schwache Gruppe also eine Gruppe ist. Die Lemmas tragen die Namen, die sie in Mathlib haben, wo sie in jeder Gruppe gelten.
:::

```
mul_assoc      : a * b * c = a * (b * c)
one_mul        : 1 * a = a
inv_mul_cancel : a⁻¹ * a = 1
```
::::

::::leanonly (proof := "{G : Type} [WeakGroup G] (a b : G) : a⁻¹ * (a * b) = b") (lemma := "inv_mul_cancel_left") (new := "mul_assoc, one_mul, inv_mul_cancel") (context := "Lean/WeakGroup.lean") (uses := "mul_assoc, inv_mul_cancel, one_mul, compl_antitone, rw")
:::en
*Cancel on the left.*
:::

:::de
*Links kürzen.*
:::

:::solution
```
rw [← mul_assoc, inv_mul_cancel, one_mul]
```
:::
:::solution
```
rw [← mul_assoc]
rw [inv_mul_cancel]
rw [one_mul]
```
:::
::::

::::leanonly (proof := "{G : Type} [WeakGroup G] {a b c : G} (h : a * b = a * c) : b = c") (lemma := "mul_left_cancel") (new := "") (context := "Lean/WeakGroup.lean") (uses := "inv_mul_cancel_left, mul_assoc, one_mul, inv_mul_cancel, compl_antitone, exact, have, rw")
:::en
*Left cancellation.* `b` is `a⁻¹ * (a * b)`.
:::

:::de
*Linkskürzung.* `b` ist `a⁻¹ * (a * b)`.
:::

:::solution
```
rw [← inv_mul_cancel_left a b, h, inv_mul_cancel_left]
```
:::
:::solution
```
have h2 : a⁻¹ * (a * b) = a⁻¹ * (a * c)
rw [h]
rw [inv_mul_cancel_left, inv_mul_cancel_left] at h2
exact h2
```
:::
::::

::::leanonly (proof := "{G : Type} [WeakGroup G] {a b c : G} (h : b = a⁻¹ * c) : a * b = c") (lemma := "mul_eq_of_eq_inv_mul") (new := "") (context := "Lean/WeakGroup.lean") (uses := "mul_left_cancel, inv_mul_cancel_left, mul_assoc, one_mul, inv_mul_cancel, compl_antitone, apply, exact, rw")
:::en
*Solving for `b`.* `apply mul_left_cancel (a := a⁻¹)` cancels `a⁻¹` on both sides.
:::

:::de
*Nach `b` auflösen.* `apply mul_left_cancel (a := a⁻¹)` kürzt `a⁻¹` auf beiden Seiten.
:::

:::solution
```
apply mul_left_cancel (a := a⁻¹)
rw [inv_mul_cancel_left]
exact h
```
:::
:::solution
```
apply mul_left_cancel (a := a⁻¹)
rw [inv_mul_cancel_left, h]
```
:::
::::

::::leanonly (proof := "{G : Type} [WeakGroup G] (a : G) : a * 1 = a") (lemma := "mul_one") (new := "") (context := "Lean/WeakGroup.lean") (uses := "mul_eq_of_eq_inv_mul, inv_mul_cancel, mul_left_cancel, inv_mul_cancel_left, mul_assoc, one_mul, compl_antitone, apply, rw")
:::en
*Neutral on the right.*
:::

:::de
*Rechtsneutral.*
:::

:::solution
```
apply mul_eq_of_eq_inv_mul
rw [inv_mul_cancel]
```
:::
:::solution
```
apply mul_left_cancel (a := a⁻¹)
rw [inv_mul_cancel_left, inv_mul_cancel]
```
:::
::::

::::leanonly (proof := "{G : Type} [WeakGroup G] (a : G) : a * a⁻¹ = 1") (lemma := "mul_inv_cancel") (new := "") (context := "Lean/WeakGroup.lean") (uses := "mul_eq_of_eq_inv_mul, mul_one, mul_left_cancel, inv_mul_cancel_left, mul_assoc, one_mul, inv_mul_cancel, compl_antitone, apply, rw")
:::en
*Inverse on the right.*
:::

:::de
*Rechtsinvers.*
:::

:::solution
```
apply mul_eq_of_eq_inv_mul
rw [mul_one]
```
:::
:::solution
```
apply mul_left_cancel (a := a⁻¹)
rw [inv_mul_cancel_left, mul_one]
```
:::
::::

::::leanonly (label := "bad_group") (proof := ": ¬ ∀ a : BadGroup, 1 * a = a") (new := "bad_mul, bad_exists") (context := "Lean/WeakGroup.lean") (uses := "bad_exists, bad_mul, mul_one, mul_eq_of_eq_inv_mul, mul_left_cancel, mul_assoc, apply, have, intro, obtain, rw")
:::en
*A bad group.* What if `1` is only neutral on the right? In `BadGroup` the elements are `true` (that is `1`) and `false`; `a * b` is `a`, and every `a⁻¹` is `1`. Then `a * b * c = a * (b * c)`, `a * 1 = a` and `a⁻¹ * a = 1` hold, but `1` is not neutral on the left. `bad_mul : a * b = a`, `bad_exists : ∃ a, a ≠ 1`.

```
def BadGroup := Bool
instance : One BadGroup :=
  ⟨(true : Bool)⟩
instance : Mul BadGroup :=
  ⟨fun a _ => a⟩
instance : Inv BadGroup :=
  ⟨fun _ => (true : Bool)⟩
```
:::

:::de
*Eine schlechte Gruppe.* Was, wenn `1` nur von rechts neutral ist? In `BadGroup` sind die Elemente `true` (das ist `1`) und `false`; `a * b` ist `a`, und jedes `a⁻¹` ist `1`. Dann gelten `a * b * c = a * (b * c)`, `a * 1 = a` und `a⁻¹ * a = 1`, aber `1` ist nicht von links neutral. `bad_mul : a * b = a`, `bad_exists : ∃ a, a ≠ 1`.

```
def BadGroup := Bool
instance : One BadGroup :=
  ⟨(true : Bool)⟩
instance : Mul BadGroup :=
  ⟨fun a _ => a⟩
instance : Inv BadGroup :=
  ⟨fun _ => (true : Bool)⟩
```
:::

:::solution
```
intro h
obtain ⟨a, ha⟩ := bad_exists
apply ha
rw [← h a, bad_mul]
```
:::
:::solution
```
intro h
obtain ⟨a, ha⟩ := bad_exists
have h2 := h a
rw [bad_mul] at h2
apply ha
rw [← h2]
```
:::
::::

:::::leanonly (label := "weak_group_monoid") (proof := "{G : Type} [WeakGroup G] : Monoid G") (new := "") (context := "Lean/WeakGroup.lean") (uses := "mul_assoc, one_mul, mul_one, bad_mul, mul_eq_of_eq_inv_mul, mul_left_cancel, mul_inv_cancel, constructor, exact")
::::hint (anchor := "item:constructor")
:::en
`constructor` on a goal `Monoid G`: one goal per field, `mul_assoc`, `one_mul`, `mul_one`, each to prove on its own.
:::

:::de
`constructor` bei einem Ziel `Monoid G`: ein Ziel pro Feld, `mul_assoc`, `one_mul`, `mul_one`, jedes einzeln zu beweisen.
:::
::::

:::en
*A monoid.* A monoid is associative with `1` neutral on both sides. A structure such as `Monoid G` is built field by field, each field with its proof: `{ mul_assoc := …, one_mul := …, mul_one := … }`. The order of the fields does not matter; `*` and `1` Lean takes from the weak group itself. Or `constructor`: one goal per field.
:::

:::de
*Ein Monoid.* Ein Monoid ist assoziativ, und `1` ist von beiden Seiten neutral. Eine Struktur wie `Monoid G` baut man Feld für Feld, jedes Feld mit seinem Beweis: `{ mul_assoc := …, one_mul := …, mul_one := … }`. Die Reihenfolge der Felder ist egal; `*` und `1` nimmt Lean von der schwachen Gruppe selbst. Oder `constructor`: ein Ziel pro Feld.
:::

:::solution
```
exact { mul_assoc := mul_assoc, one_mul := one_mul, mul_one := mul_one }
```
:::
:::solution
```
exact { one_mul := one_mul, mul_one := mul_one, mul_assoc := mul_assoc }
```
:::
:::solution
```
constructor
exact mul_assoc
exact one_mul
exact mul_one
```
:::
:::solution
```
exact { mul_assoc := fun a b c ↦ mul_assoc a b c, one_mul := fun a ↦ one_mul a, mul_one := fun a ↦ mul_one a }
```
:::
:::::

::::leanonly (label := "weak_group_is_group") (proof := "{G : Type} [WeakGroup G] : Group G") (new := "") (context := "Lean/WeakGroup.lean") (uses := "mul_assoc, one_mul, mul_one, inv_mul_cancel, bad_mul, mul_inv_cancel, mul_eq_of_eq_inv_mul, mul_left_cancel, constructor, exact")
:::en
*Boss: a group.* A weak group with all axioms of Mathlib's groups.
:::

:::de
*Boss: eine Gruppe.* Eine schwache Gruppe mit allen Axiomen von Mathlibs Gruppen.
:::

:::solution
```
exact { mul_assoc := mul_assoc, one_mul := one_mul, mul_one := mul_one, inv_mul_cancel := inv_mul_cancel }
```
:::
:::solution
```
exact { inv_mul_cancel := inv_mul_cancel, mul_one := mul_one, one_mul := one_mul, mul_assoc := mul_assoc }
```
:::
:::solution
```
constructor
exact mul_assoc
exact one_mul
exact mul_one
exact inv_mul_cancel
```
:::
:::solution
```
exact { mul_assoc := fun a b c ↦ mul_assoc a b c, one_mul := fun a ↦ one_mul a, mul_one := fun a ↦ mul_one a, inv_mul_cancel := fun a ↦ inv_mul_cancel a }
```
:::
::::
