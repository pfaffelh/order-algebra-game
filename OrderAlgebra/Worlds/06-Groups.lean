import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Groups" =>

%%%
htmlSplit := .never
number := false
file := "Groups"
%%%

::::hint (anchor := "intro")
:::en
From now on Mathlib's groups, `[Group G]`. Your lemmas from *Group Axioms* hold there with the same names. With them you compute in a group: inverses of products, of `1`, of inverses.
:::

:::de
Ab jetzt Mathlibs Gruppen, `[Group G]`. Deine Lemmas aus *Gruppenaxiome* gelten dort mit denselben Namen. Mit ihnen rechnest du in einer Gruppe: Inverse von Produkten, von `1`, von Inversen.
:::

::::

::::leanonly (proof := "{G : Type} [Group G] (a b : G) : a * (a⁻¹ * b) = b") (lemma := "mul_inv_cancel_left") (new := "") (uses := "mul_assoc, mul_inv_cancel, one_mul, bad_mul, mul_one, mul_eq_of_eq_inv_mul, mul_left_cancel, rw")
:::en
*Cancel on the left, the other way.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Links kürzen, andersherum.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::solution
```
rw [← mul_assoc, mul_inv_cancel, one_mul]
```
:::
:::solution
```
rw [← mul_assoc]
rw [mul_inv_cancel]
rw [one_mul]
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] {a b c : G} (h1 : b * a = 1) (h2 : a * c = 1) : b = c") (new := "") (uses := "mul_one, mul_assoc, one_mul, bad_mul, mul_inv_cancel, mul_eq_of_eq_inv_mul, mul_left_cancel, rw")
:::en
*A left and a right inverse are equal.* `b` is `b * 1`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Ein Links- und ein Rechtsinverses sind gleich.* `b` ist `b * 1`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::solution
```
rw [← mul_one b, ← h2, ← mul_assoc, h1, one_mul]
```
:::
:::solution
```
rw [← mul_one b]
rw [← h2]
rw [← mul_assoc, h1, one_mul]
```
:::
:::solution
```
rw [← one_mul c, ← h1, mul_assoc, h2, mul_one]
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] {a b : G} (h : a * b = 1) : a⁻¹ = b") (lemma := "inv_eq_of_mul_eq_one_right") (new := "") (uses := "mul_one, inv_mul_cancel_left, mul_assoc, inv_mul_cancel, one_mul, bad_mul, mul_inv_cancel, mul_eq_of_eq_inv_mul, mul_left_cancel, rw")
:::en
*The inverse is unique.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Das Inverse ist eindeutig.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::solution
```
rw [← mul_one a⁻¹, ← h, inv_mul_cancel_left]
```
:::
:::solution
```
rw [← mul_one a⁻¹]
rw [← h]
rw [← mul_assoc, inv_mul_cancel, one_mul]
```
:::
:::solution
```
rw [← one_mul b, ← inv_mul_cancel a, mul_assoc, h, mul_one]
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] : (1 : G)⁻¹ = 1") (lemma := "inv_one") (new := "") (uses := "inv_eq_of_mul_eq_one_right, one_mul, mul_one, inv_mul_cancel, bad_mul, mul_inv_cancel, mul_eq_of_eq_inv_mul, mul_left_cancel, apply, rw")
:::en
*The inverse of `1`.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Das Inverse von `1`.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::solution
```
apply inv_eq_of_mul_eq_one_right
rw [one_mul]
```
:::
:::solution
```
apply inv_eq_of_mul_eq_one_right
rw [mul_one]
```
:::
:::solution
```
rw [← mul_one (1 : G)⁻¹, inv_mul_cancel]
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] (a : G) : a⁻¹⁻¹ = a") (lemma := "inv_inv") (new := "") (uses := "inv_eq_of_mul_eq_one_right, inv_mul_cancel, mul_one, mul_assoc, one_mul, bad_mul, mul_inv_cancel, mul_eq_of_eq_inv_mul, mul_left_cancel, apply, exact, rw")
:::en
*Twice inverted.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Zweimal invertiert.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::solution
```
apply inv_eq_of_mul_eq_one_right
rw [inv_mul_cancel]
```
:::
:::solution
```
apply inv_eq_of_mul_eq_one_right
exact inv_mul_cancel a
```
:::
:::solution
```
rw [← mul_one a⁻¹⁻¹, ← inv_mul_cancel a, ← mul_assoc, inv_mul_cancel, one_mul]
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] (a b : G) : (a * b)⁻¹ = b⁻¹ * a⁻¹") (lemma := "mul_inv_rev") (new := "") (uses := "inv_eq_of_mul_eq_one_right, mul_assoc, mul_inv_cancel_left, mul_inv_cancel, mul_one, bad_mul, mul_eq_of_eq_inv_mul, mul_left_cancel, one_mul, apply, rw")
:::en
*The inverse of a product.* The order turns around.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1; *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Das Inverse eines Produkts.* Die Reihenfolge dreht sich um.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1; *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::solution
```
apply inv_eq_of_mul_eq_one_right
rw [mul_assoc, mul_inv_cancel_left, mul_inv_cancel]
```
:::
:::solution
```
apply inv_eq_of_mul_eq_one_right
rw [mul_assoc]
rw [mul_inv_cancel_left]
rw [mul_inv_cancel]
```
:::
:::solution
```
apply inv_eq_of_mul_eq_one_right
rw [← mul_assoc, mul_assoc a, mul_inv_cancel, mul_one, mul_inv_cancel]
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] (hsq : ∀ g : G, g * g = 1) : ∀ a b : G, a * b = b * a") (new := "") (uses := "inv_eq_of_mul_eq_one_right, mul_inv_rev, mul_one, mul_assoc, one_mul, mul_inv_cancel_left, bad_mul, mul_inv_cancel, mul_eq_of_eq_inv_mul, have, intro, rw")
:::en
*Boss: every element its own inverse.* Then the group is commutative.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Boss: jedes Element sein eigenes Inverses.* Dann ist die Gruppe kommutativ.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::solution
```
intro a b
rw [← inv_eq_of_mul_eq_one_right (hsq (a * b)), mul_inv_rev, inv_eq_of_mul_eq_one_right (hsq a), inv_eq_of_mul_eq_one_right (hsq b)]
```
:::
:::solution
```
intro a b
have ha := inv_eq_of_mul_eq_one_right (hsq a)
have hb := inv_eq_of_mul_eq_one_right (hsq b)
have hab := inv_eq_of_mul_eq_one_right (hsq (a * b))
rw [← hab, mul_inv_rev, ha, hb]
```
:::
:::solution
```
intro a b
rw [← mul_one (a * b), ← hsq (b * a), ← mul_assoc (a * b), mul_assoc a b, ← mul_assoc b b a, hsq b, one_mul, hsq a, one_mul]
```
:::
::::

::::leanonly (proof := "{G : Type} [Group G] (a b : G) : (b⁻¹ * a⁻¹)⁻¹ * 1⁻¹⁻¹ * b⁻¹ * (a⁻¹ * a⁻¹⁻¹⁻¹) * a = 1") (new := "group") (uses := "mul_inv_rev, inv_inv, inv_eq_of_mul_eq_one_right, mul_inv_cancel_left, group")
:::en
*Your reward: the tactic `group`.* It proves every equation that holds in all groups, from your lemmas. From now on it is in your inventory.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Deine Belohnung: die Taktik `group`.* Sie beweist jede Gleichung, die in allen Gruppen gilt, aus deinen Lemmas. Ab jetzt ist sie in deinem Inventar.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::solution
```
group
```
:::
::::
