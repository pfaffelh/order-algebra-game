import VersoManual
import OrderAlgebra.Level
import OrderAlgebra.Worlds.«00a-Sets»
import OrderAlgebra.Worlds.«00b-Functions»
import OrderAlgebra.Worlds.«01-Orders»
import OrderAlgebra.Worlds.«02-Lattices»
import OrderAlgebra.Worlds.«03-Complete»
import OrderAlgebra.Worlds.«04-Galois»
import OrderAlgebra.Worlds.«04b-Insertions»
import OrderAlgebra.Worlds.«05-GroupAxioms»
import OrderAlgebra.Worlds.«06-Groups»
import OrderAlgebra.Worlds.«07-Homomorphisms»
import OrderAlgebra.Worlds.«08-Subgroups»
import OrderAlgebra.Worlds.«09-Rings»
import OrderAlgebra.Worlds.«10-Fields»
import OrderAlgebra.Worlds.«11-CRT»
import OrderAlgebra.Lexicon

open Verso.Genre Manual
open OrderAlgebra

/-! The game: its worlds and its front page. -/

#doc (Manual) "Orders and Algebra" =>

%%%
authors := []
%%%

:::en
*In development. This game is not finished: levels may still change, and new ones will be added.*
:::

:::de
*In Entwicklung. Dieses Spiel ist noch nicht fertig: Level können sich noch ändern, und neue kommen hinzu.*
:::

:::en
*Goal.* Orders, lattices and the algebraic hierarchy are axiomatic: a few rules are given, and everything
else is derived. In this game you derive it yourself. Each lemma you prove goes into your inventory,
under the name it has in Mathlib, and later levels build on it: from sets and functions, element by element, to partial orders to the fixed point
theorem of Knaster and Tarski and to Galois connections and insertions, from three group axioms to groups,
homomorphisms and subgroups, and on to rings, fields and ideals.
:::

:::de
*Ziel.* Ordnungen, Verbände und die algebraische Hierarchie sind axiomatisch: Wenige Regeln sind gegeben,
alles Weitere wird hergeleitet. In diesem Spiel leitest du es selbst her. Jedes Lemma, das du beweist,
kommt in dein Inventar, unter dem Namen, den es in Mathlib hat, und spätere Level bauen darauf auf: von
Mengen und Funktionen, Element für Element, zu Halbordnungen zum Fixpunktsatz von Knaster und Tarski und zu Galois-Verbindungen und -Insertionen, von drei
Gruppenaxiomen zu Gruppen, Homomorphismen und Untergruppen, und weiter zu Ringen, Körpern und Idealen.
:::

:::en
*Prerequisites.* The tactics of the Natural Number Game (`intro`, `exact`, `apply`, `rw`, `constructor`,
`obtain`, `induction`, `left`, `right`, `exfalso`, …).
:::

:::de
*Voraussetzungen.* Die Taktiken des Natural Number Game (`intro`, `exact`, `apply`, `rw`, `constructor`,
`obtain`, `induction`, `left`, `right`, `exfalso`, …).
:::

::::en
:::expand (title := "Sources")
Many levels come from two sources:

- *Formalising Mathematics 2025* (FM) by Bhavik Mehta and Kevin Buzzard, Imperial College London
  (`github.com/b-mehta/formalising-mathematics-notes`, Sections 5 to 7; Apache 2.0): the group axioms, the
  weak and the bad group, lattices, subgroups and homomorphisms. FM 5.1 is Section 5, Sheet 1.
- *Mathematics in Lean* (MIL) by Jeremy Avigad and Patrick Massot (`github.com/leanprover-community/mathematics_in_lean`,
  Sections 2.2, 2.5 and 9.1; Apache 2.0): the ring axioms, lattices and distributivity, subgroups.

Some levels are lemmas of Mathlib, under the name given. Level by level:

- *Functions*
  - Level 18, *Image of the preimage, with a property of `f`*: Mathlib `Set.image_preimage_eq`
  - Level 19, *Boss: preimage of the image, with a property of `f`*: Mathlib `Set.preimage_image_eq`
- *Orders*
  - Level 1, *Three steps*: FM 6.1
  - Level 3, *In a circle*: FM 6.1
  - Level 4, *Same upper bounds, same element*: Mathlib `eq_of_forall_ge_iff`
  - Level 11, *Twice around*: Mathlib `Antitone.comp`
- *Lattices*
  - Level 2, *Commutative*: MIL 2.5, FM 6.2
  - Level 3, *And the infimum*: MIL 2.5
  - Level 6, *Below `c`*: Mathlib `sup_le_iff`
  - Level 7, *Associative*: MIL 2.5, FM 6.2
  - Level 8, *Absorption*: MIL 2.5
  - Level 10, *Absorption, the other way*: MIL 2.5
  - Level 11, *Monotone*: FM 6.2
  - Level 12, *Half of distributivity*: FM 6.2
  - Level 13, *Boss: distributive both ways*: MIL 2.5, FM 6.3
- *Complete Lattices*
  - Level 1, *Bottom and top*: FM 6.4
  - Level 4, *Below the bottom*: FM 6.4
  - Level 5, *A larger set, a larger supremum*: FM 6.4
- *Galois Connections*
  - Level 10, *An injective image*: Mathlib `Set.image_injective`
- *Group Axioms*
  - Level 1, *Cancel on the left*: FM 5.1
  - Level 2, *Left cancellation*: FM 5.2
  - Level 3, *Solving for `b`*: FM 5.2
  - Level 4, *Neutral on the right*: FM 5.2, MIL 2.2
  - Level 5, *Inverse on the right*: FM 5.2, MIL 2.2
  - Level 6, *A bad group*: FM 5.2
  - Level 7, *Boss: a group*: FM 5.2
- *Groups*
  - Level 1, *Cancel on the left, the other way*: FM 5.1
  - Level 2, *A left and a right inverse are equal*: FM 5.1
  - Level 3, *The inverse is unique*: FM 5.1
  - Level 4, *The inverse of `1`*: FM 5.1
  - Level 5, *Twice inverted*: FM 5.1
  - Level 6, *The inverse of a product*: FM 5.1, MIL 2.2
  - Level 7, *Your reward: the tactic `group`*: FM 5.1
  - Level 8, *Boss: every element its own inverse*: FM 5.1
- *Homomorphisms*
  - Level 1, *`1` goes to `1`*: FM 7.2
  - Level 2, *Inverses go to inverses*: FM 7.2
  - Level 3, *Everything at once*: FM 5.3
  - Level 5, *Equal everywhere, equal*: FM 5.3
  - Level 6, *Composing with the identity*: FM 7.2
  - Level 7, *Boss: injective exactly when the kernel is trivial*: Mathlib `injective_iff_map_eq_one`
- *Subgroups*
  - Level 1, *The smallest and the largest subgroup*: FM 7.1
  - Level 2, *Closed*: FM 7.1
  - Level 3, *The inverse is in `H` exactly when the element is*: FM 7.1
  - Level 4, *Cancelling in a subgroup*: FM 7.1
  - Level 6, *The kernel, closed under multiplication*: FM 7.2
  - Level 7, *The kernel, closed under inverses*: FM 7.2
  - Level 8, *Build the kernel*: FM 7.2
  - Level 9, *The preimage is monotone*: FM 7.2, MIL 9.1
  - Level 17, *Boss: a union of two subgroups*: a classic of algebra
- *Rings*
  - Level 1, *Zero on the right*: MIL 2.2
  - Level 2, *Cancelling*: MIL 2.2
  - Level 3, *Times zero*: MIL 2.2
  - Level 4, *Zero times*: MIL 2.2
  - Level 5, *The negative is unique*: MIL 2.2
  - Level 6, *Twice negated*: MIL 2.2
  - Level 9, *Your reward: the tactic `ring`*: MIL 2.2
  - Level 14, *Boss: a Boolean ring is commutative*: a classic of algebra
- *Fields and Ideals*
  - Level 11, *Boss: a field has only two ideals*: Mathlib `Ideal.eq_bot_or_top`
:::
::::

::::de
:::expand (title := "Quellen")
Viele Level stammen aus zwei Quellen:

- *Formalising Mathematics 2025* (FM) von Bhavik Mehta und Kevin Buzzard, Imperial College London
  (`github.com/b-mehta/formalising-mathematics-notes`, Abschnitte 5 bis 7; Apache 2.0): die Gruppenaxiome,
  die schwache und die schlechte Gruppe, Verbände, Untergruppen und Homomorphismen. FM 5.1 ist Abschnitt 5, Blatt 1.
- *Mathematics in Lean* (MIL) von Jeremy Avigad und Patrick Massot
  (`github.com/leanprover-community/mathematics_in_lean`, Abschnitte 2.2, 2.5 und 9.1; Apache 2.0): die
  Ringaxiome, Verbände und Distributivität, Untergruppen.

Einige Level sind Lemmas aus Mathlib, unter dem angegebenen Namen. Level für Level:

- *Funktionen*
  - Level 18, *Bild des Urbilds, mit einer Eigenschaft von `f`*: Mathlib `Set.image_preimage_eq`
  - Level 19, *Boss: Urbild des Bilds, mit einer Eigenschaft von `f`*: Mathlib `Set.preimage_image_eq`
- *Ordnungen*
  - Level 1, *Drei Schritte*: FM 6.1
  - Level 3, *Im Kreis*: FM 6.1
  - Level 4, *Gleiche obere Schranken, gleiches Element*: Mathlib `eq_of_forall_ge_iff`
  - Level 11, *Zweimal umgedreht*: Mathlib `Antitone.comp`
- *Verbände*
  - Level 2, *Kommutativ*: MIL 2.5, FM 6.2
  - Level 3, *Und das Infimum*: MIL 2.5
  - Level 6, *Unter `c`*: Mathlib `sup_le_iff`
  - Level 7, *Assoziativ*: MIL 2.5, FM 6.2
  - Level 8, *Absorption*: MIL 2.5
  - Level 10, *Absorption, andersherum*: MIL 2.5
  - Level 11, *Monoton*: FM 6.2
  - Level 12, *Die Hälfte der Distributivität*: FM 6.2
  - Level 13, *Boss: distributiv in beide Richtungen*: MIL 2.5, FM 6.3
- *Vollständige Verbände*
  - Level 1, *Unten und oben*: FM 6.4
  - Level 4, *Unter dem Boden*: FM 6.4
  - Level 5, *Größere Menge, größeres Supremum*: FM 6.4
- *Galois-Verbindungen*
  - Level 10, *Ein injektives Bild*: Mathlib `Set.image_injective`
- *Gruppenaxiome*
  - Level 1, *Links kürzen*: FM 5.1
  - Level 2, *Linkskürzung*: FM 5.2
  - Level 3, *Nach `b` auflösen*: FM 5.2
  - Level 4, *Rechtsneutral*: FM 5.2, MIL 2.2
  - Level 5, *Rechtsinvers*: FM 5.2, MIL 2.2
  - Level 6, *Eine schlechte Gruppe*: FM 5.2
  - Level 7, *Boss: eine Gruppe*: FM 5.2
- *Gruppen*
  - Level 1, *Links kürzen, andersherum*: FM 5.1
  - Level 2, *Ein Links- und ein Rechtsinverses sind gleich*: FM 5.1
  - Level 3, *Das Inverse ist eindeutig*: FM 5.1
  - Level 4, *Das Inverse von `1`*: FM 5.1
  - Level 5, *Zweimal invertiert*: FM 5.1
  - Level 6, *Das Inverse eines Produkts*: FM 5.1, MIL 2.2
  - Level 7, *Deine Belohnung: die Taktik `group`*: FM 5.1
  - Level 8, *Boss: jedes Element sein eigenes Inverses*: FM 5.1
- *Homomorphismen*
  - Level 1, *`1` geht auf `1`*: FM 7.2
  - Level 2, *Inverse gehen auf Inverse*: FM 7.2
  - Level 3, *Alles auf einmal*: FM 5.3
  - Level 5, *Überall gleich, also gleich*: FM 5.3
  - Level 6, *Verkettung mit der Identität*: FM 7.2
  - Level 7, *Boss: injektiv genau dann, wenn der Kern trivial ist*: Mathlib `injective_iff_map_eq_one`
- *Untergruppen*
  - Level 1, *Die kleinste und die größte Untergruppe*: FM 7.1
  - Level 2, *Abgeschlossen*: FM 7.1
  - Level 3, *Das Inverse liegt genau dann in `H`, wenn das Element es tut*: FM 7.1
  - Level 4, *Kürzen in einer Untergruppe*: FM 7.1
  - Level 6, *Der Kern, abgeschlossen unter Multiplikation*: FM 7.2
  - Level 7, *Der Kern, abgeschlossen unter Inversen*: FM 7.2
  - Level 8, *Bau den Kern*: FM 7.2
  - Level 9, *Das Urbild ist monoton*: FM 7.2, MIL 9.1
  - Level 17, *Boss: eine Vereinigung zweier Untergruppen*: ein Klassiker der Algebra
- *Ringe*
  - Level 1, *Null von rechts*: MIL 2.2
  - Level 2, *Kürzen*: MIL 2.2
  - Level 3, *Mal null*: MIL 2.2
  - Level 4, *Null mal*: MIL 2.2
  - Level 5, *Das Negative ist eindeutig*: MIL 2.2
  - Level 6, *Zweimal negiert*: MIL 2.2
  - Level 9, *Deine Belohnung: die Taktik `ring`*: MIL 2.2
  - Level 14, *Boss: Ein Boolescher Ring ist kommutativ*: ein Klassiker der Algebra
- *Körper und Ideale*
  - Level 11, *Boss: Ein Körper hat nur zwei Ideale*: Mathlib `Ideal.eq_bot_or_top`
:::
::::

:::en
*Statistics.* The game tells our server what you do in a level: when
you open and solve it, how long you play it, which lines Lean does not take, when you ask for tips,
and the first language set in your browser.
It sends neither your name nor your IP address, only a random identifier of your browser;
your progress stays in your browser.
:::

:::de
*Statistik.* Das Spiel meldet unserem Server, was du in einem Level tust: wann du es öffnest und
löst, wie lange du spielst, welche Zeilen Lean nicht annimmt, wann du Tipps aufrufst, und die erste
in deinem Browser eingestellte Sprache. Es schickt
weder deinen Namen noch deine IP-Adresse, nur eine zufällige Kennung deines Browsers;
dein Spielstand bleibt in deinem Browser.
:::

{include 1 OrderAlgebra.Worlds.«00a-Sets»}

{include 1 OrderAlgebra.Worlds.«00b-Functions»}

{include 1 OrderAlgebra.Worlds.«01-Orders»}

{include 1 OrderAlgebra.Worlds.«02-Lattices»}

{include 1 OrderAlgebra.Worlds.«03-Complete»}

{include 1 OrderAlgebra.Worlds.«04-Galois»}

{include 1 OrderAlgebra.Worlds.«04b-Insertions»}

{include 1 OrderAlgebra.Worlds.«05-GroupAxioms»}

{include 1 OrderAlgebra.Worlds.«06-Groups»}

{include 1 OrderAlgebra.Worlds.«07-Homomorphisms»}

{include 1 OrderAlgebra.Worlds.«08-Subgroups»}

{include 1 OrderAlgebra.Worlds.«09-Rings»}

{include 1 OrderAlgebra.Worlds.«10-Fields»}

{include 1 OrderAlgebra.Worlds.«11-CRT»}

{include 1 OrderAlgebra.Lexicon}
