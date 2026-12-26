import VersoManual
import OrderAlgebra.Level

open Verso.Genre Manual
open OrderAlgebra

#doc (Manual) "Lexicon" =>

%%%
htmlSplit := .never
number := false
%%%

:::en
Everything the game offers, in one place: the tactics,
rules and lemmas of the proofs, each with what it does. The same texts are in the tips of the levels
that bring them.
:::

:::de
Alles, was das Spiel anbietet, an einem Ort: die Taktiken, Regeln
und Lemmas der Beweise, jeweils mit dem, was sie tun. Dieselben Texte stehen in den Tipps der Level,
die sie bringen.
:::

:::en
*Basic notions of Lean*, as the game uses them:

- `a : b` — `a` is a term of type `b`: `a : α`, `H : Subgroup G`, `f : G →* H`.
- A statement, `example (a : α) : a ≤ a`: before the last `:` the variables and assumptions,
  after it the claim. `theorem name …` gives it a name, to be used later (your inventory).
- The goal: above `⊢` what you have, below it what is to be shown. A tactic is one step, one per
  line; Lean checks each line and shows the new goal, until none is left.
- Proofs are terms too: `h : a ≤ b` is a proof of `a ≤ b` with the name `h`, used like a rule
  (`exact h hx`, `apply h`).
- Applying a function needs no brackets: `f x`, `le_trans hab hbc`. Brackets only group:
  `le_trans hab (le_trans hbc hcd)`.
- Three kinds of brackets: `( )` arguments you give, `{ }` arguments Lean finds itself, `[ ]`
  assumptions Lean looks up, `[LinearOrder α]`.
- `→` for functions, `α → β`, and for *then*, `A → B`: the same arrow; `apply` with a rule `A → B`
  turns the goal `B` into `A`.
- `A ∧ B` (*and*): `constructor` makes two goals, `obtain ⟨h1, h2⟩ := h` takes `h : A ∧ B` apart.
  `A ↔ B` (*exactly when*): `rw` rewrites with it. `∃ a, P a`: `use a` names the `a`.
- Names: `inst✝` is an assumption without a name (from `[ ]`); `OrderHom.lfp_le` is the name
  `lfp_le` in the namespace `OrderHom`.
- A line Lean does not take: the message says why, e.g. *unsolved goals* (something is left to
  show) or *did not find pattern* (`rw` found nothing to rewrite).
:::

:::de
*Grundbegriffe von Lean*, wie das Spiel sie benutzt:

- `a : b` — `a` ist ein Term vom Typ `b`: `a : α`, `H : Subgroup G`, `f : G →* H`.
- Eine Aussage, `example (a : α) : a ≤ a`: vor dem letzten `:` die Variablen und Annahmen,
  danach die Behauptung. `theorem name …` gibt ihr einen Namen, zum späteren Gebrauch (dein
  Inventar).
- Das Ziel: über `⊢` steht, was du hast, darunter, was zu zeigen ist. Eine Taktik ist ein Schritt,
  einer pro Zeile; Lean prüft jede Zeile und zeigt das neue Ziel, bis keins mehr übrig ist.
- Auch Beweise sind Terme: `h : a ≤ b` ist ein Beweis von `a ≤ b` mit dem Namen `h`, benutzt wie
  eine Regel (`exact h hx`, `apply h`).
- Anwenden braucht keine Klammern: `f x`, `le_trans hab hbc`. Klammern gruppieren nur:
  `le_trans hab (le_trans hbc hcd)`.
- Drei Arten von Klammern: `( )` Argumente, die du angibst, `{ }` Argumente, die Lean selbst findet,
  `[ ]` Annahmen, die Lean nachschlägt, `[LinearOrder α]`.
- `→` für Funktionen, `α → β`, und für *dann*, `A → B`: derselbe Pfeil; `apply` mit einer Regel
  `A → B` macht aus dem Ziel `B` das Ziel `A`.
- `A ∧ B` (*und*): `constructor` macht zwei Ziele, `obtain ⟨h1, h2⟩ := h` nimmt `h : A ∧ B`
  auseinander. `A ↔ B` (*genau dann, wenn*): `rw` schreibt damit um. `∃ a, P a`: `use a` nennt das `a`.
- Namen: `inst✝` ist eine Annahme ohne Namen (aus `[ ]`); `OrderHom.lfp_le` ist der Name
  `lfp_le` im Namensraum `OrderHom`.
- Eine Zeile, die Lean nicht annimmt: Die Meldung sagt, warum, etwa *unsolved goals* (es bleibt
  etwas zu zeigen) oder *did not find pattern* (`rw` fand nichts zum Umschreiben).
:::

::::lexicon
::::

:::en
*All texts of the game*, world by world: the intro of each world, the text of each level and its tips. To search in (Ctrl+F).
:::

:::de
*Alle Texte des Spiels*, Welt für Welt: die Einführung jeder Welt, der Text jedes Levels und seine Tipps. Zum Durchsuchen (Strg+F).
:::

:::en
*World Sets*
:::

:::de
*Welt Mengen*
:::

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

:::en
*Level 1.* *Subset.* `s ⊆ t` means: every `x ∈ s` lies in `t`.
:::

:::de
*Level 1.* *Teilmenge.* `s ⊆ t` heißt: Jedes `x ∈ s` liegt in `t`.
:::

:::en
*Level 2.* *Transitive.* `h1 : s ⊆ t` is a function: from `hx : x ∈ s` it makes `h1 hx : x ∈ t`.
:::

:::de
*Level 2.* *Transitiv.* `h1 : s ⊆ t` ist eine Funktion: Aus `hx : x ∈ s` macht sie `h1 hx : x ∈ t`.
:::

:::en
*Level 3.* *Intersection.* `Set.mem_inter_iff : x ∈ s ∩ t ↔ x ∈ s ∧ x ∈ t`.
:::

:::de
*Level 3.* *Durchschnitt.* `Set.mem_inter_iff : x ∈ s ∩ t ↔ x ∈ s ∧ x ∈ t`.
:::

:::en
*Level 4.* *Union.* `Set.mem_union : x ∈ s ∪ t ↔ x ∈ s ∨ x ∈ t`. For a goal `A ∨ B`, `left` leaves `A`.
:::

:::de
*Level 4.* *Vereinigung.* `Set.mem_union : x ∈ s ∪ t ↔ x ∈ s ∨ x ∈ t`. Bei einem Ziel `A ∨ B` lässt `left` das Ziel `A`.
:::

:::en
*Level 5.* *Into the intersection.* For a goal `A ∧ B`, `constructor` makes two goals; `⟨a, b⟩` does both at once.
:::

:::de
*Level 5.* *In den Durchschnitt.* Bei einem Ziel `A ∧ B` macht `constructor` zwei Ziele; `⟨a, b⟩` erledigt beide auf einmal.
:::

:::en
*Level 6.* *Out of the union.* An assumption `h : A ∨ B` gives two cases: `obtain h | h := h`.
:::

:::de
*Level 6.* *Aus der Vereinigung.* Eine Annahme `h : A ∨ B` gibt zwei Fälle: `obtain h | h := h`.
:::

:::en
*Level 7.* *Difference.* `Set.mem_sdiff x : x ∈ s \ t ↔ x ∈ s ∧ x ∉ t`.
:::

:::de
*Level 7.* *Differenz.* `Set.mem_sdiff x : x ∈ s \ t ↔ x ∈ s ∧ x ∉ t`.
:::

:::en
*Level 8.* *Complement.* `Set.mem_compl_iff s x : x ∈ sᶜ ↔ x ∉ s`.
:::

:::de
*Level 8.* *Komplement.* `Set.mem_compl_iff s x : x ∈ sᶜ ↔ x ∉ s`.
:::

:::en
*Level 9.* *Equal sets.* Two sets are equal when they have the same elements: `ext x` leaves `x ∈ s ↔ x ∈ t`. For a goal `A ↔ B`, `constructor` gives the two directions.
:::

:::de
*Level 9.* *Gleiche Mengen.* Zwei Mengen sind gleich, wenn sie dieselben Elemente haben: `ext x` lässt `x ∈ s ↔ x ∈ t`. Bei einem Ziel `A ↔ B` gibt `constructor` die beiden Richtungen.
:::

:::en
*Level 10.* *Twice the complement.* `not_not : ¬¬a ↔ a`. Mathlib's `compl_compl` holds in every Boolean algebra; you prove it for sets.
:::

:::de
*Level 10.* *Zweimal das Komplement.* `not_not : ¬¬a ↔ a`. Mathlibs `compl_compl` gilt in jeder booleschen Algebra; du beweist es für Mengen.
:::

:::en
*Level 11.* *Empty.* `Set.notMem_empty x : x ∉ ∅`. From `x ∈ ∅` anything follows: `exfalso` makes the goal `False`.
:::

:::de
*Level 11.* *Leer.* `Set.notMem_empty x : x ∉ ∅`. Aus `x ∈ ∅` folgt alles: `exfalso` macht das Ziel zu `False`.
:::

:::en
*Level 12.* *De Morgan.* `not_or : ¬(a ∨ b) ↔ ¬a ∧ ¬b`.
:::

:::de
*Level 12.* *De Morgan.* `not_or : ¬(a ∨ b) ↔ ¬a ∧ ¬b`.
:::

:::en
*Level 13.* *Distributive.* `obtain ⟨hs, ht | hu⟩ := h` takes an `∧` with an `∨` inside apart. `Or.inl : a → a ∨ b`, `Or.inr : b → a ∨ b`.
:::

:::de
*Level 13.* *Distributiv.* `obtain ⟨hs, ht | hu⟩ := h` nimmt ein `∧` mit einem `∨` darin auseinander. `Or.inl : a → a ∨ b`, `Or.inr : b → a ∨ b`.
:::

:::en
*Level 14.* *Everything, or no exception.* `not_exists : (¬∃ x, p x) ↔ ∀ x, ¬p x`. `have hx := h x` keeps `h x` as an assumption.
:::

:::de
*Level 14.* *Alles, oder keine Ausnahme.* `not_exists : (¬∃ x, p x) ↔ ∀ x, ¬p x`. `have hx := h x` behält `h x` als Annahme.
:::

:::en
*Level 15.* *The union of a family.* `⋃₀ S` is the union of all sets in `S`: `Set.mem_sUnion : x ∈ ⋃₀ S ↔ ∃ t ∈ S, x ∈ t`. For a goal `∃ t, P t`, `use t` names the `t`.
:::

:::de
*Level 15.* *Die Vereinigung einer Familie.* `⋃₀ S` ist die Vereinigung aller Mengen in `S`: `Set.mem_sUnion : x ∈ ⋃₀ S ↔ ∃ t ∈ S, x ∈ t`. Bei einem Ziel `∃ t, P t` nennt `use t` das `t`.
:::

:::en
*Level 16.* *An indexed union.* `⋃ i, s i` is the union of the sets `s i`: `Set.mem_iUnion : x ∈ ⋃ i, s i ↔ ∃ i, x ∈ s i`.
:::

:::de
*Level 16.* *Eine indizierte Vereinigung.* `⋃ i, s i` ist die Vereinigung der Mengen `s i`: `Set.mem_iUnion : x ∈ ⋃ i, s i ↔ ∃ i, x ∈ s i`.
:::

:::en
*Level 17.* *In some interval `[0, n]`.* `Set.mem_Icc : x ∈ Set.Icc a b ↔ a ≤ x ∧ x ≤ b`, `Set.mem_Ici : x ∈ Set.Ici a ↔ a ≤ x`. Every real number lies below a natural one: `exists_nat_ge x : ∃ n : ℕ, x ≤ n`. `simp_rw [h]` rewrites like `rw`, also under a bound name such as the `n` in `∃ n, …`.
:::

:::de
*Level 17.* *In einem Intervall `[0, n]`.* `Set.mem_Icc : x ∈ Set.Icc a b ↔ a ≤ x ∧ x ≤ b`, `Set.mem_Ici : x ∈ Set.Ici a ↔ a ≤ x`. Jede reelle Zahl liegt unter einer natürlichen: `exists_nat_ge x : ∃ n : ℕ, x ≤ n`. `simp_rw [h]` schreibt um wie `rw`, auch unter einem gebundenen Namen wie dem `n` in `∃ n, …`.
:::

:::en
*Level 18.* *Boss: a union of intervals.* Every real number lies below a natural one.
:::

:::de
*Level 18.* *Boss: eine Vereinigung von Intervallen.* Jede reelle Zahl liegt unter einer natürlichen.
:::

:::en
*World Functions*
:::

:::de
*Welt Funktionen*
:::

:::en
Image and preimage of a function `f : α → β`, and the properties *injective* and *surjective*. In many levels you first choose what holds: tap the gap ▢ in the statement.
:::

:::de
Bild und Urbild einer Funktion `f : α → β`, und die Eigenschaften *injektiv* und *surjektiv*. In vielen Leveln wählst du zuerst, was gilt: Tippe auf die Lücke ▢ in der Aussage.
:::

```
x ∈ f ⁻¹' U          : f x ∈ U
y ∈ f '' s           : ∃ x ∈ s, f x = y
y ∈ Set.range f      : ∃ x, f x = y
Function.Injective f  : ∀ a b, f a = f b → a = b
Function.Surjective f : ∀ y, ∃ x, f x = y
```

:::en
*Level 1.* *Preimage.* `f ⁻¹' U` is the set of all `x` with `f x ∈ U`: `Set.mem_preimage : x ∈ f ⁻¹' U ↔ f x ∈ U`.
:::

:::de
*Level 1.* *Urbild.* `f ⁻¹' U` ist die Menge aller `x` mit `f x ∈ U`: `Set.mem_preimage : x ∈ f ⁻¹' U ↔ f x ∈ U`.
:::

:::en
*Level 2.* *Preimage of a union.*
:::

:::de
*Level 2.* *Urbild einer Vereinigung.*
:::

:::en
*Level 3.* *The preimage keeps `⊆`.*
:::

:::de
*Level 3.* *Das Urbild erhält `⊆`.*
:::

:::en
*Level 4.* *Preimage of a composition.* `Function.comp_apply : (g ∘ f) x = g (f x)`.
:::

:::de
*Level 4.* *Urbild einer Verkettung.* `Function.comp_apply : (g ∘ f) x = g (f x)`.
:::

:::en
*Level 5.* *Image.* `f '' s` is the set of all `f x` with `x ∈ s`: `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`. `obtain ⟨x, hx, rfl⟩ := hy` takes the `x` and puts `f x` for `y` everywhere.
:::

:::de
*Level 5.* *Bild.* `f '' s` ist die Menge aller `f x` mit `x ∈ s`: `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`. `obtain ⟨x, hx, rfl⟩ := hy` nimmt das `x` und setzt überall `f x` für `y` ein.
:::

:::en
*Level 6.* *Image of an intersection.* Only `⊆`: two different points can have the same image.
:::

:::de
*Level 6.* *Bild eines Durchschnitts.* Nur `⊆`: Zwei verschiedene Punkte können dasselbe Bild haben.
:::

:::en
*Level 7.* *Image of a composition.*
:::

:::de
*Level 7.* *Bild einer Verkettung.*
:::

:::en
*Level 8.* *Image of the preimage.* `Set.range f` is the set of all values: `Set.mem_range : y ∈ Set.range f ↔ ∃ x, f x = y`.
:::

:::de
*Level 8.* *Bild des Urbilds.* `Set.range f` ist die Menge aller Werte: `Set.mem_range : y ∈ Set.range f ↔ ∃ x, f x = y`.
:::

:::en
*Level 9.* *Image of the preimage, for every `f`.*
:::

:::de
*Level 9.* *Bild des Urbilds, für jedes `f`.*
:::

:::en
*Level 10.* *Preimage of the image, for every `f`.*
:::

:::de
*Level 10.* *Urbild des Bilds, für jedes `f`.*
:::

:::en
*Level 11.* *Injective.* `Function.Injective f` means `∀ a b, f a = f b → a = b`; `intro a b h` takes `a`, `b` and the equation. `rw [Function.injective_def] at hf` writes the definition out.
:::

:::de
*Level 11.* *Injektiv.* `Function.Injective f` heißt `∀ a b, f a = f b → a = b`; `intro a b h` nimmt `a`, `b` und die Gleichung. `rw [Function.injective_def] at hf` schreibt die Definition aus.
:::

:::en
*Level 12.* *Surjective.* `Function.Surjective f` means `∀ y, ∃ x, f x = y`.
:::

:::de
*Level 12.* *Surjektiv.* `Function.Surjective f` heißt `∀ y, ∃ x, f x = y`.
:::

:::en
*Level 13.* *Back from the composition (1).* If `g ∘ f` is injective, so is `f`.
:::

:::de
*Level 13.* *Zurück aus der Verkettung (1).* Ist `g ∘ f` injektiv, dann auch `f`.
:::

:::en
*Level 14.* *Back from the composition (2).* If `g ∘ f` is surjective, so is `g`.
:::

:::de
*Level 14.* *Zurück aus der Verkettung (2).* Ist `g ∘ f` surjektiv, dann auch `g`.
:::

:::en
*Level 15.* *A left inverse.* `Function.LeftInverse k f` means `∀ x, k (f x) = x`; so `h a : k (f a) = a`.
:::

:::de
*Level 15.* *Ein Linksinverses.* `Function.LeftInverse k f` heißt `∀ x, k (f x) = x`; also ist `h a : k (f a) = a`.
:::

:::en
*Level 16.* *A right inverse.* `Function.RightInverse k f` means `∀ y, f (k y) = y`.
:::

:::de
*Level 16.* *Ein Rechtsinverses.* `Function.RightInverse k f` heißt `∀ y, f (k y) = y`.
:::

:::en
*Level 17.* *The successor.* Injective, but `0` is no value. `Nat.add_right_cancel : n + m = k + m → n = k`, `Nat.succ_ne_zero n : n + 1 ≠ 0`.
:::

:::de
*Level 17.* *Der Nachfolger.* Injektiv, aber `0` ist kein Wert. `Nat.add_right_cancel : n + m = k + m → n = k`, `Nat.succ_ne_zero n : n + 1 ≠ 0`.
:::

:::en
*Level 18.* *Surjective: image of the preimage.*

Source: Mathlib, `Set.image_preimage_eq`.
:::

:::de
*Level 18.* *Surjektiv: Bild des Urbilds.*

Quelle: Mathlib, `Set.image_preimage_eq`.
:::

:::en
*Level 19.* *Boss: injective, preimage of the image.* For a function that is not injective this fails: `f '' s` also catches the other points with the same value.

Source: Mathlib, `Set.preimage_image_eq`.
:::

:::de
*Level 19.* *Boss: injektiv, Urbild des Bilds.* Für eine nicht injektive Funktion stimmt das nicht: `f '' s` erfasst auch die anderen Punkte mit demselben Wert.

Quelle: Mathlib, `Set.preimage_image_eq`.
:::

:::en
*World Orders*
:::

:::de
*Welt Ordnungen*
:::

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

:::en
*Level 1.* *Three steps.* `le_trans` links two inequalities.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 1.
:::

:::de
*Level 1.* *Drei Schritte.* `le_trans` verkettet zwei Ungleichungen.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 1.
:::

:::en
*Level 2.* *Sets again.* On sets, `⊆` is the order `≤`: Lean reads `s ⊆ t` as `s ≤ t`.
:::

:::de
*Level 2.* *Wieder Mengen.* Auf Mengen ist `⊆` die Ordnung `≤`: Lean liest `s ⊆ t` als `s ≤ t`.
:::

:::en
*Level 3.* *In a circle.* An equation from two inequalities: `le_antisymm`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 1.
:::

:::de
*Level 3.* *Im Kreis.* Eine Gleichung aus zwei Ungleichungen: `le_antisymm`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 1.
:::

:::en
*Level 4.* *Same upper bounds, same element.* Choose `c` well. You will need this lemma for the Galois connections.

Source: Mathlib, `eq_of_forall_ge_iff`.
:::

:::de
*Level 4.* *Gleiche obere Schranken, gleiches Element.* Wähle `c` geschickt. Dieses Lemma brauchst du bei den Galois-Verbindungen.

Quelle: Mathlib, `eq_of_forall_ge_iff`.
:::

:::en
*Level 5.* *The identity is monotone.*
:::

:::de
*Level 5.* *Die Identität ist monoton.*
:::

:::en
*Level 6.* *A constant is monotone.*
:::

:::de
*Level 6.* *Eine Konstante ist monoton.*
:::

:::en
*Level 7.* *Composition.* `(g ∘ f) a` is `g (f a)`.
:::

:::de
*Level 7.* *Verkettung.* `(g ∘ f) a` ist `g (f a)`.
:::

:::en
*Level 8.* *The preimage is monotone.* From *Functions*: `Set.preimage_mono : U ⊆ V → f ⁻¹' U ⊆ f ⁻¹' V`.

Source: world *Functions*.
:::

:::de
*Level 8.* *Das Urbild ist monoton.* Aus *Funktionen*: `Set.preimage_mono : U ⊆ V → f ⁻¹' U ⊆ f ⁻¹' V`.

Quelle: Welt *Funktionen*.
:::

:::en
*Level 9.* *An example in ℕ.* `Nat.mul_le_mul_left k : m ≤ n → k * m ≤ k * n`.
:::

:::de
*Level 9.* *Ein Beispiel in ℕ.* `Nat.mul_le_mul_left k : m ≤ n → k * m ≤ k * n`.
:::

:::en
*Level 10.* *Complements.* A larger set has a smaller complement. On sets, `≤` is `⊆`. `Set.compl_subset_compl : sᶜ ⊆ tᶜ ↔ t ⊆ s`. Mathlib calls this lemma `compl_antitone (Set X)`.
:::

:::de
*Level 10.* *Komplemente.* Eine größere Menge hat ein kleineres Komplement. Auf Mengen ist `≤` dasselbe wie `⊆`. `Set.compl_subset_compl : sᶜ ⊆ tᶜ ↔ t ⊆ s`. Mathlib nennt dieses Lemma `compl_antitone (Set X)`.
:::

:::en
*Level 11.* *Twice around.* Two antitone functions in a row keep the order.

Source: Mathlib, `Antitone.comp`.
:::

:::de
*Level 11.* *Zweimal umgedreht.* Zwei antitone Funktionen hintereinander erhalten die Ordnung.

Quelle: Mathlib, `Antitone.comp`.
:::

:::en
*Level 12.* *Boss: the double complement.* Without looking at elements: from the last two levels.
:::

:::de
*Level 12.* *Boss: das doppelte Komplement.* Ohne Elemente anzuschauen: aus den letzten beiden Leveln.
:::

:::en
*World Lattices*
:::

:::de
*Welt Verbände*
:::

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

:::en
*Level 1.* *Above `a`.*
:::

:::de
*Level 1.* *Über `a`.*
:::

:::en
*Level 2.* *Commutative.* Two inequalities, each with `sup_le`.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5; *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 2.
:::

:::de
*Level 2.* *Kommutativ.* Zwei Ungleichungen, jede mit `sup_le`.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5; *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 2.
:::

:::en
*Level 3.* *And the infimum.* The same, upside down.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5.
:::

:::de
*Level 3.* *Und das Infimum.* Dasselbe, auf den Kopf gestellt.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5.
:::

:::en
*Level 4.* *Sets again.* On sets, `∩` is the infimum `⊓` and `∪` the supremum `⊔`.
:::

:::de
*Level 4.* *Wieder Mengen.* Auf Mengen ist `∩` das Infimum `⊓` und `∪` das Supremum `⊔`.
:::

:::en
*Level 5.* *Idempotent.*
:::

:::de
*Level 5.* *Idempotent.*
:::

:::en
*Level 6.* *Below `c`.* The supremum is below `c` exactly when both are.

Source: Mathlib, `sup_le_iff`.
:::

:::de
*Level 6.* *Unter `c`.* Das Supremum liegt genau dann unter `c`, wenn beide es tun.

Quelle: Mathlib, `sup_le_iff`.
:::

:::en
*Level 7.* *Associative.* `sup_le_iff` takes a supremum on the left apart.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5; *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 2.
:::

:::de
*Level 7.* *Assoziativ.* `sup_le_iff` zerlegt ein Supremum auf der linken Seite.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5; *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 2.
:::

:::en
*Level 8.* *Absorption.*

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5.
:::

:::de
*Level 8.* *Absorption.*

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5.
:::

:::en
*Level 9.* *Absorption for sets.* In *Sets* this would take elements.

Source: world *Sets*.
:::

:::de
*Level 9.* *Absorption für Mengen.* In *Mengen* bräuchte das Elemente.

Quelle: Welt *Mengen*.
:::

:::en
*Level 10.* *Absorption, the other way.* `a ⊔ a ⊓ b` is `a ⊔ (a ⊓ b)`.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5.
:::

:::de
*Level 10.* *Absorption, andersherum.* `a ⊔ a ⊓ b` ist `a ⊔ (a ⊓ b)`.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5.
:::

:::en
*Level 11.* *Monotone.* Mathlib writes it `inf_le_inf_left a h`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 2.
:::

:::de
*Level 11.* *Monoton.* Mathlib schreibt es `inf_le_inf_left a h`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 2.
:::

:::en
*Level 12.* *Half of distributivity.* This half holds in every lattice.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 2.
:::

:::de
*Level 12.* *Die Hälfte der Distributivität.* Diese Hälfte gilt in jedem Verband.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 2.
:::

:::en
*Level 13.* *Boss: distributive both ways.* If `⊓` distributes over `⊔`, then also `⊔` over `⊓`. Not every lattice is distributive: in the lattice of subspaces of ℝ², three lines through 0 are a counterexample. Rewrite the right side with `h`, then absorb.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.5; *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 3.
:::

:::de
*Level 13.* *Boss: distributiv in beide Richtungen.* Verteilt sich `⊓` über `⊔`, dann auch `⊔` über `⊓`. Nicht jeder Verband ist distributiv: Im Verband der Unterräume von ℝ² sind drei Geraden durch 0 ein Gegenbeispiel. Schreib die rechte Seite mit `h` um, dann absorbiere.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.5; *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 3.
:::

:::en
*World Complete Lattices*
:::

:::de
*Welt Vollständige Verbände*
:::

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

:::en
*Level 1.* *Bottom and top.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 4.
:::

:::de
*Level 1.* *Unten und oben.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 4.
:::

:::en
*Level 2.* *Below the supremum.*
:::

:::de
*Level 2.* *Unter dem Supremum.*
:::

:::en
*Level 3.* *Sets again.* The sets of `α` form a complete lattice: `sSup S` is the union `⋃₀ S`.

Source: world *Sets*.
:::

:::de
*Level 3.* *Wieder Mengen.* Die Mengen von `α` bilden einen vollständigen Verband: `sSup S` ist die Vereinigung `⋃₀ S`.

Quelle: Welt *Mengen*.
:::

:::en
*Level 4.* *Below the bottom.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 4.
:::

:::de
*Level 4.* *Unter dem Boden.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 4.
:::

:::en
*Level 5.* *A larger set, a larger supremum.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 6, Sheet 4.
:::

:::de
*Level 5.* *Größere Menge, größeres Supremum.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 6, Blatt 4.
:::

:::en
*Level 6.* *The empty set.* `Set.notMem_empty x : x ∉ ∅`.
:::

:::de
*Level 6.* *Die leere Menge.* `Set.notMem_empty x : x ∉ ∅`.
:::

:::en
*Level 7.* *The union of no sets.* `⊥` for sets is `∅`.

Source: world *Sets*.
:::

:::de
*Level 7.* *Die Vereinigung keiner Menge.* `⊥` ist für Mengen `∅`.

Quelle: Welt *Mengen*.
:::

:::en
*Level 8.* *Below every point that `f` moves down.*
:::

:::de
*Level 8.* *Unter jedem Punkt, den `f` nach unten schiebt.*
:::

:::en
*Level 9.* *Above it.*
:::

:::de
*Level 9.* *Darüber.*
:::

:::en
*Level 10.* *Below every fixed point.*
:::

:::de
*Level 10.* *Unter jedem Fixpunkt.*
:::

:::en
*Level 11.* *The identity.* Every point is a fixed point of `OrderHom.id`, and `OrderHom.id a` is `a`.
:::

:::de
*Level 11.* *Die Identität.* Jeder Punkt ist ein Fixpunkt von `OrderHom.id`, und `OrderHom.id a` ist `a`.
:::

:::en
*Level 12.* *Iterating.* `f^[n]` is `f` applied `n` times. `induction' n with n ih` gives the case `0` and the step; `Function.iterate_succ_apply' : f^[n + 1] x = f (f^[n] x)`.
:::

:::de
*Level 12.* *Iterieren.* `f^[n]` ist `f`, `n`-mal angewandt. `induction' n with n ih` gibt den Fall `0` und den Schritt; `Function.iterate_succ_apply' : f^[n + 1] x = f (f^[n] x)`.
:::

:::en
*Level 13.* *Boss: Knaster–Tarski.* First `f (lfp f) ≤ lfp f`: `have h : f (lfp f) ≤ lfp f` makes it a goal of its own. Then the other inequality follows from it.
:::

:::de
*Level 13.* *Boss: Knaster–Tarski.* Zuerst `f (lfp f) ≤ lfp f`: `have h : f (lfp f) ≤ lfp f` macht daraus ein eigenes Ziel. Die andere Ungleichung folgt dann daraus.
:::

:::en
*World Galois Connections*
:::

:::de
*Welt Galois-Verbindungen*
:::

:::en
Two monotone maps `l : α → β` and `u : β → α` form a Galois connection when `l a ≤ b` and `a ≤ u b` say the same. Examples: image and preimage of a map, multiplication and division by `k` in ℕ, and later the image and preimage of subgroups. Mathlib proves the consequences once, for all Galois connections. Here you do it yourself.
:::

:::de
Zwei monotone Abbildungen `l : α → β` und `u : β → α` bilden eine Galois-Verbindung, wenn `l a ≤ b` und `a ≤ u b` dasselbe sagen. Beispiele: Bild und Urbild einer Abbildung, Multiplikation und Division mit `k` in ℕ, und später Bild und Urbild von Untergruppen. Mathlib beweist die Folgerungen einmal für alle Galois-Verbindungen. Hier tust du es selbst.
:::

```
gc_def : GaloisConnection l u ↔ ∀ a b, l a ≤ b ↔ a ≤ u b
```

:::en
*Level 1.* *Up and back.* `rw [gc_def] at gc` makes `gc` an equivalence for every `a` and `b`.
:::

:::de
*Level 1.* *Hin und zurück.* `rw [gc_def] at gc` macht `gc` zu einer Äquivalenz für jedes `a` und `b`.
:::

:::en
*Level 2.* *Back and up.*
:::

:::de
*Level 2.* *Zurück und hin.*
:::

:::en
*Level 3.* *`l` is monotone.* Keep `GaloisConnection.le_u_l gc b` before you rewrite `gc`.
:::

:::de
*Level 3.* *`l` ist monoton.* Halte `GaloisConnection.le_u_l gc b` fest, bevor du `gc` umschreibst.
:::

:::en
*Level 4.* *And `u` too.*
:::

:::de
*Level 4.* *Und auch `u`.*
:::

:::en
*Level 5.* *Twice is once.* `u ∘ l` is idempotent.
:::

:::de
*Level 5.* *Zweimal ist einmal.* `u ∘ l` ist idempotent.
:::

:::en
*Level 6.* *Boss 1: `l` keeps suprema.* Both sides have the same upper bounds: `eq_of_forall_ge_iff` from *Orders* and `sup_le_iff` from *Lattices*.
:::

:::de
*Level 6.* *Boss 1: `l` erhält Suprema.* Beide Seiten haben dieselben oberen Schranken: `eq_of_forall_ge_iff` aus *Ordnungen* und `sup_le_iff` aus *Verbände*.
:::

:::en
*Level 7.* *Image and preimage.* `f '' s ⊆ t` exactly when `s ⊆ f ⁻¹' t`; on sets `≤` is `⊆`. `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`, `Set.mem_preimage : x ∈ f ⁻¹' t ↔ f x ∈ t`.
:::

:::de
*Level 7.* *Bild und Urbild.* `f '' s ⊆ t` genau dann, wenn `s ⊆ f ⁻¹' t`; auf Mengen ist `≤` dasselbe wie `⊆`. `Set.mem_image : y ∈ f '' s ↔ ∃ x ∈ s, f x = y`, `Set.mem_preimage : x ∈ f ⁻¹' t ↔ f x ∈ t`.
:::

:::en
*Level 8.* *The Galois connection at work (1).* What you proved by hand in *Functions* follows from `GaloisConnection.l_u_le`.
:::

:::de
*Level 8.* *Die Galois-Verbindung bei der Arbeit (1).* Was du in *Funktionen* von Hand bewiesen hast, folgt aus `GaloisConnection.l_u_le`.
:::

:::en
*Level 9.* *The Galois connection at work (2).*
:::

:::de
*Level 9.* *Die Galois-Verbindung bei der Arbeit (2).*
:::

:::en
*Level 10.* *An injective image.* From *Functions*: the preimage undoes the image, `Set.preimage_image_eq s hf`, and a left inverse makes a function injective, `Function.LeftInverse.injective`.

Source: Mathlib, `Set.image_injective`.
:::

:::de
*Level 10.* *Ein injektives Bild.* Aus *Funktionen*: Das Urbild macht das Bild rückgängig, `Set.preimage_image_eq s hf`, und ein Linksinverses macht eine Funktion injektiv, `Function.LeftInverse.injective`.

Quelle: Mathlib, `Set.image_injective`.
:::

:::en
*Level 11.* *Multiplying and dividing in ℕ.* `Nat.le_div_iff_mul_le : 0 < k → (x ≤ y / k ↔ x * k ≤ y)`.
:::

:::de
*Level 11.* *Multiplizieren und Dividieren in ℕ.* `Nat.le_div_iff_mul_le : 0 < k → (x ≤ y / k ↔ x * k ≤ y)`.
:::

:::en
*Level 12.* *Boss 2: the image of a union, without elements.* On sets `⊔` is `∪`.
:::

:::de
*Level 12.* *Boss 2: das Bild einer Vereinigung, ohne Elemente.* Auf Mengen ist `⊔` dasselbe wie `∪`.
:::

:::en
*World Group Axioms*
:::

:::de
*Welt Gruppenaxiome*
:::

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

:::en
*Level 1.* *Cancel on the left.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Level 1.* *Links kürzen.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::en
*Level 2.* *Left cancellation.* `b` is `a⁻¹ * (a * b)`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 2.
:::

:::de
*Level 2.* *Linkskürzung.* `b` ist `a⁻¹ * (a * b)`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 2.
:::

:::en
*Level 3.* *Solving for `b`.* `apply mul_left_cancel (a := a⁻¹)` cancels `a⁻¹` on both sides.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 2.
:::

:::de
*Level 3.* *Nach `b` auflösen.* `apply mul_left_cancel (a := a⁻¹)` kürzt `a⁻¹` auf beiden Seiten.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 2.
:::

:::en
*Level 4.* *Neutral on the right.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 2; *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 4.* *Rechtsneutral.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 2; *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 5.* *Inverse on the right.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 2; *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 5.* *Rechtsinvers.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 2; *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 6.* *A bad group.* What if `1` is only neutral on the right? In `BadGroup` the elements are `true` (that is `1`) and `false`; `a * b` is `a`, and every `a⁻¹` is `1`. Then `a * b * c = a * (b * c)`, `a * 1 = a` and `a⁻¹ * a = 1` hold, but `1` is not neutral on the left. `bad_mul : a * b = a`, `bad_exists : ∃ a, a ≠ 1`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 2.
:::

:::de
*Level 6.* *Eine schlechte Gruppe.* Was, wenn `1` nur von rechts neutral ist? In `BadGroup` sind die Elemente `true` (das ist `1`) und `false`; `a * b` ist `a`, und jedes `a⁻¹` ist `1`. Dann gelten `a * b * c = a * (b * c)`, `a * 1 = a` und `a⁻¹ * a = 1`, aber `1` ist nicht von links neutral. `bad_mul : a * b = a`, `bad_exists : ∃ a, a ≠ 1`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 2.
:::

:::en
*Level 7.* *Boss: a group.* A weak group with all axioms of Mathlib's groups: give each field its proof, `exact { mul_assoc := …, one_mul := …, mul_one := …, inv_mul_cancel := … }`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 2.
:::

:::de
*Level 7.* *Boss: eine Gruppe.* Eine schwache Gruppe mit allen Axiomen von Mathlibs Gruppen: Gib jedem Feld seinen Beweis, `exact { mul_assoc := …, one_mul := …, mul_one := …, inv_mul_cancel := … }`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 2.
:::

:::en
*World Groups*
:::

:::de
*Welt Gruppen*
:::

:::en
From now on Mathlib's groups, `[Group G]`. Your lemmas from *Group Axioms* hold there with the same names. With them you compute in a group: inverses of products, of `1`, of inverses.
:::

:::de
Ab jetzt Mathlibs Gruppen, `[Group G]`. Deine Lemmas aus *Gruppenaxiome* gelten dort mit denselben Namen. Mit ihnen rechnest du in einer Gruppe: Inverse von Produkten, von `1`, von Inversen.
:::

:::en
*Level 1.* *Cancel on the left, the other way.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Level 1.* *Links kürzen, andersherum.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::en
*Level 2.* *A left and a right inverse are equal.* `b` is `b * 1`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Level 2.* *Ein Links- und ein Rechtsinverses sind gleich.* `b` ist `b * 1`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::en
*Level 3.* *The inverse is unique.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Level 3.* *Das Inverse ist eindeutig.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::en
*Level 4.* *The inverse of `1`.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Level 4.* *Das Inverse von `1`.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::en
*Level 5.* *Twice inverted.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Level 5.* *Zweimal invertiert.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::en
*Level 6.* *The inverse of a product.* The order turns around.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1; *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 6.* *Das Inverse eines Produkts.* Die Reihenfolge dreht sich um.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1; *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 7.* *Boss: every element its own inverse.* Then the group is commutative.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Level 7.* *Boss: jedes Element sein eigenes Inverses.* Dann ist die Gruppe kommutativ.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::en
*Level 8.* *Your reward: the tactic `group`.* It proves every equation that holds in all groups, from your lemmas. From now on it is in your inventory.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 1.
:::

:::de
*Level 8.* *Deine Belohnung: die Taktik `group`.* Sie beweist jede Gleichung, die in allen Gruppen gilt, aus deinen Lemmas. Ab jetzt ist sie in deinem Inventar.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 1.
:::

:::en
*World Homomorphisms*
:::

:::de
*Welt Homomorphismen*
:::

:::en
A homomorphism `f : G →* H` respects the multiplication: `map_mul f a b : f (a * b) = f a * f b`. That is the only rule; that it also respects `1` and inverses, you prove. Two homomorphisms are equal when they agree everywhere (`MonoidHom.ext`, or the tactic `ext`).
:::

:::de
Ein Homomorphismus `f : G →* H` respektiert die Multiplikation: `map_mul f a b : f (a * b) = f a * f b`. Das ist die einzige Regel; dass er auch `1` und Inverse respektiert, beweist du. Zwei Homomorphismen sind gleich, wenn sie überall übereinstimmen (`MonoidHom.ext`, oder die Taktik `ext`).
:::

```
map_mul f a b : f (a * b) = f a * f b
MonoidHom.ext : (∀ x, φ x = ψ x) → φ = ψ
```

:::en
*Level 1.* *`1` goes to `1`.* Cancel `f 1` in `f 1 * f 1 = f 1 * 1`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*Level 1.* *`1` geht auf `1`.* Kürze `f 1` in `f 1 * f 1 = f 1 * 1`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::en
*Level 2.* *Inverses go to inverses.* `symm` turns the goal around.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*Level 2.* *Inverse gehen auf Inverse.* `symm` dreht das Ziel um.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::en
*Level 3.* *Everything at once.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 3.
:::

:::de
*Level 3.* *Alles auf einmal.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 3.
:::

:::en
*Level 4.* *Powers.* By induction: `pow_zero a : a ^ 0 = 1`, `pow_succ a n : a ^ (n + 1) = a ^ n * a`.
:::

:::de
*Level 4.* *Potenzen.* Per Induktion: `pow_zero a : a ^ 0 = 1`, `pow_succ a n : a ^ (n + 1) = a ^ n * a`.
:::

:::en
*Level 5.* *Equal everywhere, equal.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 5, Sheet 3.
:::

:::de
*Level 5.* *Überall gleich, also gleich.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 5, Blatt 3.
:::

:::en
*Level 6.* *Composing with the identity.* `MonoidHom.comp_apply : (ψ.comp φ) x = ψ (φ x)`, `MonoidHom.id_apply : (MonoidHom.id G) x = x`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*Level 6.* *Verkettung mit der Identität.* `MonoidHom.comp_apply : (ψ.comp φ) x = ψ (φ x)`, `MonoidHom.id_apply : (MonoidHom.id G) x = x`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::en
*Level 7.* *Boss: injective exactly when the kernel is trivial.* For the way back: `f (a * b⁻¹) = 1`.

Source: Mathlib, `injective_iff_map_eq_one`.
:::

:::de
*Level 7.* *Boss: injektiv genau dann, wenn der Kern trivial ist.* Für die Rückrichtung: `f (a * b⁻¹) = 1`.

Quelle: Mathlib, `injective_iff_map_eq_one`.
:::

:::en
*World Subgroups*
:::

:::de
*Welt Untergruppen*
:::

:::en
A subgroup `H : Subgroup G` contains `1` and is closed under multiplication and inverses: `one_mem H`, `mul_mem`, `inv_mem`. The subgroups of `G` form a complete lattice: `H ≤ K` means `H ⊆ K` (so `intro x hx` works), `⊥` is `{1}`, `⊤` is all of `G`. Image and preimage under a homomorphism are a Galois connection, as for sets.
:::

:::de
Eine Untergruppe `H : Subgroup G` enthält `1` und ist abgeschlossen unter Multiplikation und Inversen: `one_mem H`, `mul_mem`, `inv_mem`. Die Untergruppen von `G` bilden einen vollständigen Verband: `H ≤ K` heißt `H ⊆ K` (also geht `intro x hx`), `⊥` ist `{1}`, `⊤` ist ganz `G`. Bild und Urbild unter einem Homomorphismus sind eine Galois-Verbindung, wie bei Mengen.
:::

```
one_mem H : 1 ∈ H
mul_mem   : a ∈ H → b ∈ H → a * b ∈ H
inv_mem   : a ∈ H → a⁻¹ ∈ H
```

:::en
*Level 1.* *The smallest and the largest subgroup.* `Subgroup.mem_bot : a ∈ ⊥ ↔ a = 1`, `Subgroup.mem_top a : a ∈ ⊤`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 1.
:::

:::de
*Level 1.* *Die kleinste und die größte Untergruppe.* `Subgroup.mem_bot : a ∈ ⊥ ↔ a = 1`, `Subgroup.mem_top a : a ∈ ⊤`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 1.
:::

:::en
*Level 2.* *Closed.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 1.
:::

:::de
*Level 2.* *Abgeschlossen.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 1.
:::

:::en
*Level 3.* *The inverse is in `H` exactly when the element is.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 1.
:::

:::de
*Level 3.* *Das Inverse liegt genau dann in `H`, wenn das Element es tut.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 1.
:::

:::en
*Level 4.* *Cancelling in a subgroup.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 1.
:::

:::de
*Level 4.* *Kürzen in einer Untergruppe.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 1.
:::

:::en
*Level 5.* *The same elements, the same subgroup.*
:::

:::de
*Level 5.* *Dieselben Elemente, dieselbe Untergruppe.*
:::

:::en
*Level 6.* *The kernel, closed under multiplication.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*Level 6.* *Der Kern, abgeschlossen unter Multiplikation.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::en
*Level 7.* *The kernel, closed under inverses.*

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*Level 7.* *Der Kern, abgeschlossen unter Inversen.*

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::en
*Level 8.* *Build the kernel.* A subgroup is its set (`carrier`) with three proofs. `{a | f a = 1}` is the set of the `a` with `f a = 1`: `exact { carrier := {a | f a = 1}, mul_mem' := …, one_mem' := …, inv_mem' := … }`. Mathlib calls it `f.ker`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2.
:::

:::de
*Level 8.* *Bau den Kern.* Eine Untergruppe ist ihre Menge (`carrier`) mit drei Beweisen. `{a | f a = 1}` ist die Menge der `a` mit `f a = 1`: `exact { carrier := {a | f a = 1}, mul_mem' := …, one_mem' := …, inv_mem' := … }`. Mathlib nennt ihn `f.ker`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2.
:::

:::en
*Level 9.* *The preimage is monotone.* `Subgroup.mem_comap : x ∈ S.comap f ↔ f x ∈ S`.

Source: *Formalising Mathematics* (Mehta, Buzzard), Section 7, Sheet 2; *Mathematics in Lean* (Avigad, Massot), Section 9.1.
:::

:::de
*Level 9.* *Das Urbild ist monoton.* `Subgroup.mem_comap : x ∈ S.comap f ↔ f x ∈ S`.

Quelle: *Formalising Mathematics* (Mehta, Buzzard), Abschnitt 7, Blatt 2; *Mathematics in Lean* (Avigad, Massot), Abschnitt 9.1.
:::

:::en
*Level 10.* *Image and preimage of subgroups.* `Subgroup.mem_map : y ∈ H.map f ↔ ∃ x ∈ H, f x = y`.
:::

:::de
*Level 10.* *Bild und Urbild von Untergruppen.* `Subgroup.mem_map : y ∈ H.map f ↔ ∃ x ∈ H, f x = y`.
:::

:::en
*Level 11.* *The image of a supremum.* Boss 1 of *Galois Connections* once more.
:::

:::de
*Level 11.* *Das Bild eines Supremums.* Noch einmal Boss 1 aus *Galois-Verbindungen*.
:::

:::en
*Level 12.* *Inside, or an element outside.* `by_cases h : P` splits the proof in two cases: one with `h : P`, one with `h : ¬P`. `exists_of_not_le : ¬ H ≤ K → ∃ a ∈ H, a ∉ K`.
:::

:::de
*Level 12.* *Enthalten, oder ein Element außerhalb.* `by_cases h : P` teilt den Beweis in zwei Fälle: einen mit `h : P`, einen mit `h : ¬P`. `exists_of_not_le : ¬ H ≤ K → ∃ a ∈ H, a ∉ K`.
:::

:::en
*Level 13.* *Boss: a union of two subgroups.* If `H ∪ K` is closed under multiplication, one contains the other. Two cases: `by_cases hHK : H ≤ K`. `Or.inl : p → p ∨ q`, `Or.inr : q → p ∨ q`.

Source: a classic of algebra.
:::

:::de
*Level 13.* *Boss: eine Vereinigung zweier Untergruppen.* Ist `H ∪ K` abgeschlossen unter Multiplikation, dann enthält eine die andere. Zwei Fälle: `by_cases hHK : H ≤ K`. `Or.inl : p → p ∨ q`, `Or.inr : q → p ∨ q`.

Quelle: ein Klassiker der Algebra.
:::

:::en
*World Rings*
:::

:::de
*Welt Ringe*
:::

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

:::en
*Level 1.* *Zero on the right.*

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 1.* *Null von rechts.*

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 2.* *Cancelling.* `b` is `-a + a + b`.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 2.* *Kürzen.* `b` ist `-a + a + b`.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 3.* *Times zero.* `a * 0 + a * 0 = a * 0 + 0`, then cancel.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 3.* *Mal null.* `a * 0 + a * 0 = a * 0 + 0`, dann kürzen.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 4.* *Zero times.*

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 4.* *Null mal.*

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 5.* *The negative is unique.*

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 5.* *Das Negative ist eindeutig.*

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 6.* *Twice negated.*

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 6.* *Zweimal negiert.*

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 7.* *A sign in front.*
:::

:::de
*Level 7.* *Ein Vorzeichen vorne.*
:::

:::en
*Level 8.* *Subtracting.* This holds in every commutative group, written with `+`.
:::

:::de
*Level 8.* *Abziehen.* Das gilt in jeder kommutativen Gruppe, mit `+` geschrieben.
:::

:::en
*Level 9.* *Your reward: the tactic `ring`.* In a commutative ring it proves every equation that follows from the axioms by computing. From now on it is in your inventory.

Source: *Mathematics in Lean* (Avigad, Massot), Section 2.2.
:::

:::de
*Level 9.* *Deine Belohnung: die Taktik `ring`.* In einem kommutativen Ring beweist sie jede Gleichung, die durch Rechnen aus den Axiomen folgt. Ab jetzt ist sie in deinem Inventar.

Quelle: *Mathematics in Lean* (Avigad, Massot), Abschnitt 2.2.
:::

:::en
*Level 10.* *A finite sum.* `∑ i ∈ Finset.range n, a i` is `a 0 + … + a (n - 1)`. `Finset.sum_range_zero : ∑ i ∈ Finset.range 0, a i = 0`, `Finset.sum_range_succ : ∑ i ∈ Finset.range (n + 1), a i = ∑ i ∈ Finset.range n, a i + a n`; then `ring`.
:::

:::de
*Level 10.* *Eine endliche Summe.* `∑ i ∈ Finset.range n, a i` ist `a 0 + … + a (n - 1)`. `Finset.sum_range_zero : ∑ i ∈ Finset.range 0, a i = 0`, `Finset.sum_range_succ : ∑ i ∈ Finset.range (n + 1), a i = ∑ i ∈ Finset.range n, a i + a n`; dann `ring`.
:::

:::en
*Level 11.* *Ring homomorphisms.* `f : R →+* S` respects `+` and `*`: `map_add f a b : f (a + b) = f a + f b`. That it sends `0` to `0` follows, as for `1` in *Homomorphisms*.
:::

:::de
*Level 11.* *Ringhomomorphismen.* `f : R →+* S` respektiert `+` und `*`: `map_add f a b : f (a + b) = f a + f b`. Dass er `0` auf `0` schickt, folgt daraus, wie bei `1` in *Homomorphismen*.
:::

:::en
*Level 12.* *Cancelling on the right.*
:::

:::de
*Level 12.* *Kürzen von rechts.*
:::

:::en
*Level 13.* *Boss: a Boolean ring.* If `a * a = a` for every `a`, then `a + a = 0`, and the ring is commutative. Look at `(a + a) * (a + a)` and `(a + b) * (a + b)`. Without `ring`: it knows only commutative rings.

Source: a classic of algebra.
:::

:::de
*Level 13.* *Boss: ein Boolescher Ring.* Ist `a * a = a` für jedes `a`, dann ist `a + a = 0`, und der Ring ist kommutativ. Schau dir `(a + a) * (a + a)` und `(a + b) * (a + b)` an. Ohne `ring`: Es kennt nur kommutative Ringe.

Quelle: ein Klassiker der Algebra.
:::

:::en
*World Fields and Ideals*
:::

:::de
*Welt Körper und Ideale*
:::

:::en
In a field every `a ≠ 0` has an inverse: `mul_inv_cancel₀ : a ≠ 0 → a * a⁻¹ = 1`, and the multiplication is commutative. An ideal `I : Ideal R` of a commutative ring is closed under addition and under multiplication by any element; `R ⧸ I` is the quotient ring, `Ideal.Quotient.mk I` the map onto it.
:::

:::de
In einem Körper hat jedes `a ≠ 0` ein Inverses: `mul_inv_cancel₀ : a ≠ 0 → a * a⁻¹ = 1`, und die Multiplikation ist kommutativ. Ein Ideal `I : Ideal R` eines kommutativen Rings ist abgeschlossen unter Addition und unter Multiplikation mit beliebigen Elementen; `R ⧸ I` ist der Quotientenring, `Ideal.Quotient.mk I` die Abbildung darauf.
:::

```
mul_inv_cancel₀ : a ≠ 0 → a * a⁻¹ = 1
mul_comm        : a * b = b * a
div_eq_mul_inv  : a / b = a * b⁻¹
```

:::en
*Level 1.* *An inverse.*
:::

:::de
*Level 1.* *Ein Inverses.*
:::

:::en
*Level 2.* *Unique.* `b` is `1 * b`.
:::

:::de
*Level 2.* *Eindeutig.* `b` ist `1 * b`.
:::

:::en
*Level 3.* *Dividing and multiplying.*
:::

:::de
*Level 3.* *Dividieren und multiplizieren.*
:::

:::en
*Level 4.* *No zero divisors.* Two cases: `by_cases ha : a = 0`.
:::

:::de
*Level 4.* *Keine Nullteiler.* Zwei Fälle: `by_cases ha : a = 0`.
:::

:::en
*Level 5.* *In the ideal, zero in the quotient.* `Ideal.Quotient.eq_zero_iff_mem : Ideal.Quotient.mk I a = 0 ↔ a ∈ I`.
:::

:::de
*Level 5.* *Im Ideal, null im Quotienten.* `Ideal.Quotient.eq_zero_iff_mem : Ideal.Quotient.mk I a = 0 ↔ a ∈ I`.
:::

:::en
*Level 6.* *The quotient map is a homomorphism.*
:::

:::de
*Level 6.* *Die Quotientenabbildung ist ein Homomorphismus.*
:::

:::en
*Level 7.* *Computing in `ZMod 7`.* `decide` computes it.
:::

:::de
*Level 7.* *Rechnen in `ZMod 7`.* `decide` rechnet es aus.
:::

:::en
*Level 8.* *Above a nonzero ideal.* `Submodule.ne_bot_iff I : I ≠ ⊥ ↔ ∃ x ∈ I, x ≠ 0`.
:::

:::de
*Level 8.* *Über einem Ideal ungleich null.* `Submodule.ne_bot_iff I : I ≠ ⊥ ↔ ∃ x ∈ I, x ≠ 0`.
:::

:::en
*Level 9.* *An ideal with a unit.* `Ideal.eq_top_iff_one I : I = ⊤ ↔ 1 ∈ I`, `Ideal.mul_mem_left I a : b ∈ I → a * b ∈ I`.
:::

:::de
*Level 9.* *Ein Ideal mit einer Einheit.* `Ideal.eq_top_iff_one I : I = ⊤ ↔ 1 ∈ I`, `Ideal.mul_mem_left I a : b ∈ I → a * b ∈ I`.
:::

:::en
*Level 10.* *Boss: a field has only two ideals.* An ideal with an element `x ≠ 0` contains `x⁻¹ * x = 1`.

Source: Mathlib, `Ideal.eq_bot_or_top`.
:::

:::de
*Level 10.* *Boss: Ein Körper hat nur zwei Ideale.* Ein Ideal mit einem Element `x ≠ 0` enthält `x⁻¹ * x = 1`.

Quelle: Mathlib, `Ideal.eq_bot_or_top`.
:::

:::en
*World The Greatest Fixed Point*
:::

:::de
*Welt Der größte Fixpunkt*
:::

:::en
An extra world, for those who want more: everything from *Complete Lattices* upside down. The greatest fixed point `gfp f` is the supremum of all `a` with `a ≤ f a`.
:::

:::de
Eine Extra-Welt, für alle, die mehr wollen: alles aus *Vollständige Verbände*, auf den Kopf gestellt. Der größte Fixpunkt `gfp f` ist das Supremum aller `a` mit `a ≤ f a`.
:::

```
gfp_def : gfp f = sSup {a | a ≤ f a}
```

:::en
*Level 1.* *Above every point that `f` moves up.*
:::

:::de
*Level 1.* *Über jedem Punkt, den `f` nach oben schiebt.*
:::

:::en
*Level 2.* *Below it.*

Source: Mathlib, `OrderHom.gfp_le`.
:::

:::de
*Level 2.* *Darunter.*

Quelle: Mathlib, `OrderHom.gfp_le`.
:::

:::en
*Level 3.* *Knaster–Tarski, upside down.*
:::

:::de
*Level 3.* *Knaster–Tarski, auf den Kopf gestellt.*
:::

:::en
*Level 4.* *The identity.* `top_le_iff : ⊤ ≤ a ↔ a = ⊤`.
:::

:::de
*Level 4.* *Die Identität.* `top_le_iff : ⊤ ≤ a ↔ a = ⊤`.
:::

:::en
*Level 5.* *Least below greatest.*
:::

:::de
*Level 5.* *Der kleinste unter dem größten.*
:::

:::en
*Level 6.* *Boss: a fixed point.* Every monotone map of the subsets of `X` has a fixed point.
:::

:::de
*Level 6.* *Boss: ein Fixpunkt.* Jede monotone Abbildung der Teilmengen von `X` hat einen Fixpunkt.
:::
