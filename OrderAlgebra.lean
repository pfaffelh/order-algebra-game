import VersoManual
import OrderAlgebra.Level
import OrderAlgebra.Worlds.«00a-Sets»
import OrderAlgebra.Worlds.«00b-Functions»
import OrderAlgebra.Worlds.«01-Orders»
import OrderAlgebra.Worlds.«02-Lattices»
import OrderAlgebra.Worlds.«03-Complete»
import OrderAlgebra.Worlds.«04-Galois»
import OrderAlgebra.Worlds.«05-GroupAxioms»
import OrderAlgebra.Worlds.«06-Groups»
import OrderAlgebra.Worlds.«07-Homomorphisms»
import OrderAlgebra.Worlds.«08-Subgroups»
import OrderAlgebra.Worlds.«09-Rings»
import OrderAlgebra.Worlds.«10-Fields»
import OrderAlgebra.Worlds.«11-Gfp»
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
theorem of Knaster and Tarski and to Galois connections, from three group axioms to groups,
homomorphisms and subgroups, and on to rings, fields and ideals.
:::

:::de
*Ziel.* Ordnungen, Verbände und die algebraische Hierarchie sind axiomatisch: Wenige Regeln sind gegeben,
alles Weitere wird hergeleitet. In diesem Spiel leitest du es selbst her. Jedes Lemma, das du beweist,
kommt in dein Inventar, unter dem Namen, den es in Mathlib hat, und spätere Level bauen darauf auf: von
Mengen und Funktionen, Element für Element, zu Halbordnungen zum Fixpunktsatz von Knaster und Tarski und zu Galois-Verbindungen, von drei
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

:::en
*Sources.* The levels come from three sources, and each level names its own:

- *Formalising Mathematics 2025* by Bhavik Mehta and Kevin Buzzard, Imperial College London
  (`github.com/b-mehta/formalising-mathematics-notes`, Sections 5 to 7; Apache 2.0): the group axioms, the
  weak and the bad group, lattices, subgroups and homomorphisms.
- *Mathematics in Lean* by Jeremy Avigad and Patrick Massot (`github.com/leanprover-community/mathematics_in_lean`,
  Sections 2.2, 2.5 and 9.1; Apache 2.0): the ring axioms, lattices and distributivity, subgroups.
- The exercise sheets 2.3-a, 2.3-b, 2.3-c (sets and functions), 2.4-a (orders and lattices) and 2.5-a (the algebraic hierarchy) and the notes of
  Peter Pfaffelhuber's Lean course at the University of Freiburg, which this game replaces.
:::

:::de
*Quellen.* Die Level stammen aus drei Quellen, und jedes Level nennt seine:

- *Formalising Mathematics 2025* von Bhavik Mehta und Kevin Buzzard, Imperial College London
  (`github.com/b-mehta/formalising-mathematics-notes`, Abschnitte 5 bis 7; Apache 2.0): die Gruppenaxiome,
  die schwache und die schlechte Gruppe, Verbände, Untergruppen und Homomorphismen.
- *Mathematics in Lean* von Jeremy Avigad und Patrick Massot
  (`github.com/leanprover-community/mathematics_in_lean`, Abschnitte 2.2, 2.5 und 9.1; Apache 2.0): die
  Ringaxiome, Verbände und Distributivität, Untergruppen.
- Die Übungsblätter 2.3-a, 2.3-b, 2.3-c (Mengen und Funktionen), 2.4-a (Ordnungen und Verbände) und 2.5-a (die algebraische Hierarchie) und das Skript
  von Peter Pfaffelhubers Lean-Kurs an der Universität Freiburg, die dieses Spiel ersetzt.
:::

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

{include 1 OrderAlgebra.Worlds.«05-GroupAxioms»}

{include 1 OrderAlgebra.Worlds.«06-Groups»}

{include 1 OrderAlgebra.Worlds.«07-Homomorphisms»}

{include 1 OrderAlgebra.Worlds.«08-Subgroups»}

{include 1 OrderAlgebra.Worlds.«09-Rings»}

{include 1 OrderAlgebra.Worlds.«10-Fields»}

{include 1 OrderAlgebra.Worlds.«11-Gfp»}

{include 1 OrderAlgebra.Lexicon}
