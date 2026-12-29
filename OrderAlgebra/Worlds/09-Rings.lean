import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Rings" =>

%%%
htmlSplit := .never
number := false
file := "Rings"
%%%

::::hint (anchor := "intro")
:::en
A ring has an addition that makes it a commutative group, and a multiplication that is associative, with `1`, and distributive over the addition. As for groups, the axioms are the rules, and everything else is yours: even `a * 0 = 0` needs a proof.
:::

:::de
Ein Ring hat eine Addition, die ihn zu einer kommutativen Gruppe macht, und eine Multiplikation, die assoziativ ist, mit `1`, und distributiv über der Addition. Wie bei Gruppen sind die Axiome die Regeln, und alles Weitere ist deins: Sogar `a * 0 = 0` braucht einen Beweis.
:::

```
add_assoc      : a + b + c = a + (b + c)
add_comm       : a + b = b + a
zero_add       : 0 + a = a
neg_add_cancel : -a + a = 0
mul_assoc      : a * b * c = a * (b * c)
one_mul        : 1 * a = a
mul_one        : a * 1 = a
mul_add        : a * (b + c) = a * b + a * c
add_mul        : (a + b) * c = a * c + b * c
sub_eq_add_neg : a - b = a + -b
```
::::

::::leanonly (proof := "{R : Type} [Ring R] (a : R) : a + 0 = a") (lemma := "add_zero") (new := "add_comm, zero_add") (uses := "add_comm, zero_add, pow_zero, Function.iterate_zero_apply, rw")
:::en
*Zero on the right.*
:::

:::de
*Null von rechts.*
:::

:::solution
```
rw [add_comm, zero_add]
```
:::
:::solution
```
rw [add_comm]
rw [zero_add]
```
:::
::::

::::leanonly (proof := "{R : Type} [Ring R] {a b c : R} (h : a + b = a + c) : b = c") (lemma := "add_left_cancel") (new := "add_assoc, neg_add_cancel") (uses := "zero_add, neg_add_cancel, add_assoc, add_zero, add_comm, pow_zero, Function.iterate_zero_apply, exact, have, rw")
:::en
*Cancelling.*
:::

:::de
*Kürzen.*
:::

:::solution
```
rw [← zero_add b, ← neg_add_cancel a, add_assoc, h, ← add_assoc, neg_add_cancel, zero_add]
```
:::
:::solution
```
have h2 : -a + (a + b) = -a + (a + c)
rw [h]
rw [← add_assoc, ← add_assoc, neg_add_cancel, zero_add, zero_add] at h2
exact h2
```
:::
::::

::::leanonly (proof := "{R : Type} [Ring R] (a : R) : a * 0 = 0") (lemma := "mul_zero") (new := "mul_add") (uses := "add_left_cancel, mul_add, zero_add, add_zero, add_assoc, neg_add_cancel, add_comm, pow_zero, apply, exact, have, rw")
:::en
*Times zero.*
:::

:::de
*Mal null.*
:::

:::solution
```
apply add_left_cancel (a := a * 0)
rw [← mul_add, zero_add, add_zero]
```
:::
:::solution
```
apply add_left_cancel (a := a * 0)
rw [← mul_add]
rw [zero_add]
rw [add_zero]
```
:::
:::solution
```
have h : a * 0 + a * 0 = a * 0 + 0
rw [← mul_add, zero_add, add_zero]
exact add_left_cancel h
```
:::
::::

::::leanonly (proof := "{R : Type} [Ring R] (a : R) : 0 * a = 0") (lemma := "zero_mul") (new := "add_mul") (uses := "add_left_cancel, add_mul, zero_add, add_zero, mul_add, add_assoc, neg_add_cancel, add_comm, pow_zero, apply, exact, have, rw")
:::en
*Zero times.*
:::

:::de
*Null mal.*
:::

:::solution
```
apply add_left_cancel (a := 0 * a)
rw [← add_mul, zero_add, add_zero]
```
:::
:::solution
```
have h : 0 * a + 0 * a = 0 * a + 0
rw [← add_mul, zero_add, add_zero]
exact add_left_cancel h
```
:::
::::

::::leanonly (proof := "{R : Type} [Ring R] {a b : R} (h : a + b = 0) : -a = b") (lemma := "neg_eq_of_add_eq_zero_right") (new := "") (uses := "add_zero, add_assoc, neg_add_cancel, zero_add, add_left_cancel, add_comm, add_mul, mul_add, pow_zero, zero_mul, apply, rw")
:::en
*The negative is unique.*
:::

:::de
*Das Negative ist eindeutig.*
:::

:::solution
```
rw [← add_zero (-a), ← h, ← add_assoc, neg_add_cancel, zero_add]
```
:::
:::solution
```
rw [← add_zero (-a)]
rw [← h]
rw [← add_assoc, neg_add_cancel, zero_add]
```
:::
:::solution
```
apply add_left_cancel (a := a)
rw [h, add_comm, neg_add_cancel]
```
:::
::::

::::leanonly (proof := "{R : Type} [Ring R] (a : R) : - -a = a") (lemma := "neg_neg") (new := "") (uses := "neg_eq_of_add_eq_zero_right, neg_add_cancel, add_zero, add_assoc, zero_add, add_mul, zero_mul, mul_add, add_left_cancel, apply, exact, rw")
:::en
*Twice negated.*
:::

:::de
*Zweimal negiert.*
:::

:::solution
```
apply neg_eq_of_add_eq_zero_right
rw [neg_add_cancel]
```
:::
:::solution
```
apply neg_eq_of_add_eq_zero_right
exact neg_add_cancel a
```
:::
:::solution
```
rw [← add_zero (- -a), ← neg_add_cancel a, ← add_assoc, neg_add_cancel, zero_add]
```
:::
::::

::::leanonly (proof := "{R : Type} [Ring R] (a b : R) : -a * b = -(a * b)") (lemma := "neg_mul") (new := "") (uses := "neg_eq_of_add_eq_zero_right, add_mul, add_comm, neg_add_cancel, zero_mul, mul_add, mul_zero, add_assoc, add_left_cancel, zero_add, add_zero, apply, have, rw, symm")
:::en
*A sign in front.*
:::

:::de
*Ein Vorzeichen vorne.*
:::

:::solution
```
symm
apply neg_eq_of_add_eq_zero_right
rw [← add_mul, add_comm a (-a), neg_add_cancel, zero_mul]
```
:::
:::solution
```
have h : a * b + -a * b = 0
rw [← add_mul, add_comm a (-a), neg_add_cancel, zero_mul]
rw [neg_eq_of_add_eq_zero_right h]
```
:::
:::solution
```
symm
apply neg_eq_of_add_eq_zero_right
rw [add_comm (a * b), ← add_mul, neg_add_cancel, zero_mul]
```
:::
::::

::::leanonly (label := "add_sub_cancel_ring") (proof := "{R : Type} [Ring R] (a b : R) : a + b - a = b") (new := "sub_eq_add_neg") (uses := "sub_eq_add_neg, add_comm, add_assoc, neg_add_cancel, add_zero, zero_add, neg_eq_of_add_eq_zero_right, add_mul, zero_mul, mul_add, rw")
:::en
*Subtracting.* Subtraction is new here, and it is a definition: `a - b` means `a + -b`, and `sub_eq_add_neg` unfolds it. The statement holds in every commutative group, written with `+`.
:::

:::de
*Abziehen.* Die Subtraktion ist hier neu, und sie ist eine Definition: `a - b` bedeutet `a + -b`, und `sub_eq_add_neg` entfaltet das. Die Aussage gilt in jeder kommutativen Gruppe, mit `+` geschrieben.
:::

:::solution
```
rw [sub_eq_add_neg, add_comm a b, add_assoc, add_comm a (-a), neg_add_cancel, add_zero]
```
:::
:::solution
```
rw [sub_eq_add_neg, add_comm, ← add_assoc, neg_add_cancel, zero_add]
```
:::
::::

::::leanonly (label := "reward_ring") (proof := "{R : Type} [CommRing R] (a b : R) : (a + b) * (a - b) = a ^ 2 - b ^ 2") (new := "ring") (uses := "neg_mul, neg_neg, sub_eq_add_neg, neg_eq_of_add_eq_zero_right, ring")
:::en
*Your reward: the tactic `ring`.* In a commutative ring it proves every equation that follows from the axioms by computing. From now on it is in your inventory.
:::

:::de
*Deine Belohnung: die Taktik `ring`.* In einem kommutativen Ring beweist sie jede Gleichung, die durch Rechnen aus den Axiomen folgt. Ab jetzt ist sie in deinem Inventar.
:::

:::solution
```
ring
```
:::
::::

::::leanonly (label := "sum_odd_eq_sq") (proof := "(n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2") (new := "Finset.sum_range_zero, Finset.sum_range_succ") (uses := "Finset.sum_range_zero, Finset.sum_range_succ, sub_eq_add_neg, neg_mul, neg_neg, neg_eq_of_add_eq_zero_right, induction', rfl, ring, rw")
:::en
*A finite sum.* `∑ i ∈ Finset.range n, a i` is `a 0 + … + a (n - 1)`. `Finset.sum_range_zero : ∑ i ∈ Finset.range 0, a i = 0`, `Finset.sum_range_succ : ∑ i ∈ Finset.range (n + 1), a i = ∑ i ∈ Finset.range n, a i + a n`; then `ring`.
:::

:::de
*Eine endliche Summe.* `∑ i ∈ Finset.range n, a i` ist `a 0 + … + a (n - 1)`. `Finset.sum_range_zero : ∑ i ∈ Finset.range 0, a i = 0`, `Finset.sum_range_succ : ∑ i ∈ Finset.range (n + 1), a i = ∑ i ∈ Finset.range n, a i + a n`; dann `ring`.
:::

:::solution
```
induction' n with n ih
rw [Finset.sum_range_zero]
ring
rw [Finset.sum_range_succ, ih]
ring
```
:::
:::solution
```
induction' n with n ih
rfl
rw [Finset.sum_range_succ, ih]
ring
```
:::
::::

::::leanonly (proof := "{R S : Type} [Ring R] [Ring S] (f : R →+* S) : f 0 = 0") (lemma := "map_zero") (new := "map_add") (uses := "add_left_cancel, map_add, add_zero, zero_add, Finset.sum_range_zero, sub_eq_add_neg, neg_mul, neg_neg, apply, rw")
:::en
*Ring homomorphisms.* `f : R →+* S` respects `+` and `*`: `map_add f a b : f (a + b) = f a + f b`. That it sends `0` to `0` follows, as for `1` in *Homomorphisms*.
:::

:::de
*Ringhomomorphismen.* `f : R →+* S` respektiert `+` und `*`: `map_add f a b : f (a + b) = f a + f b`. Dass er `0` auf `0` schickt, folgt daraus, wie bei `1` in *Homomorphismen*.
:::

:::solution
```
apply add_left_cancel (a := f 0)
rw [← map_add, add_zero, add_zero]
```
:::
:::solution
```
apply add_left_cancel (a := f 0)
rw [← map_add, zero_add, add_zero]
```
:::
::::

::::leanonly (proof := "{R : Type} [Ring R] {a b c : R} (h : a + b = c + b) : a = c") (lemma := "add_right_cancel") (new := "") (uses := "add_comm, add_left_cancel, add_assoc, neg_add_cancel, add_zero, zero_add, Finset.sum_range_zero, sub_eq_add_neg, neg_mul, neg_neg, apply, exact, have, rw")
:::en
*Cancelling on the right.*
:::

:::de
*Kürzen von rechts.*
:::

:::solution
```
rw [add_comm a b, add_comm c b] at h
exact add_left_cancel h
```
:::
:::solution
```
apply add_left_cancel (a := b)
rw [add_comm b a, add_comm b c]
exact h
```
:::
:::solution
```
have h2 : a + b + -b = c + b + -b
rw [h]
rw [add_assoc, add_assoc, add_comm b (-b), neg_add_cancel, add_zero, add_zero] at h2
exact h2
```
:::
::::

::::leanonly (proof := "{R : Type} [Ring R] (hsq : ∀ a : R, a * a = a) (a : R) : a + a = 0") (lemma := "add_self_eq_zero_of_mul_self") (new := "") (uses := "add_mul, mul_add, add_left_cancel, add_zero, add_right_cancel, zero_add, Finset.sum_range_zero, sub_eq_add_neg, neg_mul, neg_neg, apply, have, rw, -ring")
:::en
*A Boolean ring.* Without `ring`: it knows only commutative rings.
:::

:::de
*Ein Boolescher Ring.* Ohne `ring`: Es kennt nur kommutative Ringe.
:::

:::solution
```
have h1 := hsq (a + a)
rw [add_mul, mul_add, hsq a] at h1
apply add_left_cancel (a := a + a)
rw [h1, add_zero]
```
:::
:::solution
```
have h1 := hsq (a + a)
rw [add_mul, mul_add, hsq a] at h1
apply add_right_cancel (b := a + a)
rw [h1, zero_add]
```
:::
::::

::::leanonly (label := "boolean_ring") (proof := "{R : Type} [Ring R] (hsq : ∀ a : R, a * a = a) (a b : R) : a * b = b * a") (new := "") (uses := "add_mul, mul_add, add_left_cancel, add_right_cancel, add_zero, add_assoc, add_self_eq_zero_of_mul_self, neg_eq_of_add_eq_zero_right, zero_mul, zero_add, mul_zero, Finset.sum_range_zero, sub_eq_add_neg, neg_mul, neg_neg, apply, exact, have, rw, symm, -ring, +add_comm")
:::en
*Boss: a Boolean ring is commutative.*
:::

:::de
*Boss: Ein Boolescher Ring ist kommutativ.*
:::

:::solution
```
have h1 := hsq (a + b)
rw [add_mul, mul_add, mul_add, hsq a, hsq b] at h1
have h2 : a * b + b * a = 0
apply add_left_cancel (a := a)
apply add_right_cancel (b := b)
rw [add_zero, ← h1, ← add_assoc (a + a * b) (b * a) b, add_assoc a (a * b) (b * a)]
apply add_left_cancel (a := a * b)
rw [add_self_eq_zero_of_mul_self hsq (a * b), h2]
```
:::
:::solution
```
have h1 := hsq (a + b)
rw [add_mul, mul_add, mul_add, hsq a, hsq b] at h1
have h2 : a * b + b * a = 0
apply add_left_cancel (a := a)
apply add_right_cancel (b := b)
rw [add_zero, ← h1, ← add_assoc (a + a * b) (b * a) b, add_assoc a (a * b) (b * a)]
rw [← neg_eq_of_add_eq_zero_right h2, neg_eq_of_add_eq_zero_right (add_self_eq_zero_of_mul_self hsq (a * b))]
```
:::
:::solution
```
have h1 := hsq (a + b)
rw [add_mul, mul_add, mul_add, hsq a, hsq b] at h1
have h2 : a * b + b * a = 0
apply add_left_cancel (a := a)
apply add_right_cancel (b := b)
rw [add_zero, ← h1, ← add_assoc (a + a * b) (b * a) b, add_assoc a (a * b) (b * a)]
apply add_right_cancel (b := b * a)
rw [add_self_eq_zero_of_mul_self hsq (b * a)]
exact h2
```
:::
:::solution
```
have h2 := hsq (a + b)
rw [add_mul, mul_add, mul_add, hsq a, hsq b] at h2
rw [← add_assoc] at h2
have h3 := add_right_cancel h2
apply add_left_cancel (a := a * b)
rw [← add_mul, add_self_eq_zero_of_mul_self hsq, zero_mul]
have h4 : a + (a * b + b * a) = a + 0
rw [add_zero, ← add_assoc]
exact h3
symm
exact add_left_cancel h4
```
:::
::::
