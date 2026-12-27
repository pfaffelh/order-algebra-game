import VersoManual

/-!
# Levels of the probability game

The directives of a world's page: `::::circuit` (a board of gates and coins, with the proof of its
statement), `::::leanonly` (a proof alone, or with a board of maps to fill in: `board := "maps"`),
`::::quiz` (which statements does a tactic prove?), and inside a level `:::en`, `:::de`,
`:::proofen`, `:::proofde`, `:::hint` and `:::solution`; `::::lexicon` on its page. `game.js` plays
them.

````
::::leanonly (proof := "(p : I) (b : Bool) : (coin p).map (fun _ => b) = pure b") (lemma := "coin_const")
:::proofen
Always `b`: the coin is not needed.
:::
:::proofde
Immer `b`: Die Münze wird nicht gebraucht.
:::
:::solution
```
apply bool_ext
…
```
:::
::::
````
-/

open Lean Elab
open Verso Doc Elab ArgParse
open Verso.Genre Manual
open Verso.Output (Html)

namespace OrderAlgebra

def gameJs : String := include_str "game.js"
def gameCss : String := include_str "game.css"

/-- A Lean context of the game (the rules of a world: the board and the proofs are checked in it),
read from its file when the level is elaborated. The worlds name their contexts (`context`,
`proofContext`); `lakefile.lean` lists the folder `Lean/` as an input, so that a change of a context
rebuilds the site. -/
def readContext (path : String) : DocElabM String := do
  match ← (IO.FS.readFile path).toBaseIO with
  | .ok s => pure s
  | .error e => throwError "the context {path} of the level cannot be read: {e}"

/-! ## What a level brings, and what it may use

A level names what it brings into the inventory (`(new := "bool_ext, apply")`) and the lemma it
becomes (`(lemma := "coin_not")`); it has no number. In the traverse pass each level is entered in
`OrderAlgebra.levels`, in the order of the document, with its group (`chance` or `bool`: each
group has an inventory of its own; the chance group also keeps what the bool group brought; a side
route of the chance worlds, `(route := "count")`, is the group `chance.count`: it keeps what `chance`
brought before it, and the main route does not see what it brings). When a level is rendered, its inventory is what the levels of its
group before it brought, and what it brings itself: so a level can be moved or removed alone. -/

/-- The world of a level: the module it is in (`OrderAlgebra.Worlds.05-Bernoulli`, without «»), for the tests. -/
def worldOf : DocElabM String := return (← getMainModule).toString (escape := false)

/-- The names in a list `"a, b, c"`. -/
def namesIn (s : String) : Array String :=
  (s.splitOn ",").toArray.map (·.trimAscii.toString) |>.filter (!·.isEmpty)

/-- Enters a level in `OrderAlgebra.levels` (once: the traverse pass runs until nothing changes). -/
def registerLevel {m : Type → Type} [Monad m] [MonadState Manual.TraverseState m] (id : InternalId) (data : Json) : m Unit := do
  let levels : Array Json := match (← get).get? `OrderAlgebra.levels with
    | some (.ok (ls : Array Json)) => ls
    | _ => #[]
  unless levels.any (·.getObjValD "id" == toJson id) do
    let entry := Json.mkObj [("id", toJson id), ("group", data.getObjValD "group"),
      ("new", data.getObjValD "new"), ("lemma", data.getObjValD "lemma")]
    modify (·.set `OrderAlgebra.levels (levels.push entry))

/-- The inventory of the level `id` (what the levels of its group before it brought, and what it
brings itself) and what is new in it, as JSON lists of names. -/
def inventoryOf (id : InternalId) (st : Manual.TraverseState) : String × String := Id.run do
  let levels : Array Json := match st.get? `OrderAlgebra.levels with
    | some (.ok (ls : Array Json)) => ls
    | _ => #[]
  let str (l : Json) (k : String) := (l.getObjValAs? String k).toOption.getD ""
  let some i := levels.findIdx? (·.getObjValD "id" == toJson id) | return ("[]", "[]")
  let me := levels[i]!
  let mut inv : Array String := #[]
  for l in levels.extract 0 i do
    -- (the chance worlds come after the circuits and keep what was earned there; a side route
    -- `chance.count` keeps what the main route brought before it, not what another side route brought)
    let lg := str l "group"; let mg := str me "group"
    if lg == mg || mg.startsWith (lg ++ ".") || (lg == "bool" && mg.startsWith "chance") then
      inv := inv ++ namesIn (str l "new") ++ namesIn (str l "lemma")
  let new := namesIn (str me "new")
  return ((toJson (inv ++ new)).compress, (toJson new).compress)

/-- The attributes of the proof of a level: its statement (binders and type, for `example`), the
lemma it becomes, the rules (its context), its group, its inventory and what is new in it. -/
def proofAttrs (id : InternalId) (st : Manual.TraverseState) (data : Json) (context : String) : Array (String × String) :=
  let get (k : String) := (data.getObjValAs? String k).toOption.getD ""
  let (inv, new) := inventoryOf id st
  #[("data-world", get "world"), ("data-group", get "group")] ++
  if (get "proof").isEmpty then #[] else
    #[("data-proof", get "proof"), ("data-lemma", get "lemma"), ("data-proof-context", context),
      ("data-inventory", inv), ("data-new", new), ("data-uses", get "uses")]

/-- The solution of a level: `:::solution` with the proof as a code block, as a player types it. It
is not shown (not even in the page): `check-proofs.sh` and the tests read it from the source. -/
@[directive]
def solution : DirectiveExpanderOf Unit
  | (), _ => ``(Verso.Doc.Block.concat #[])

-- A circuit: inputs above (`x y`), gates that the player drags onto the board and wires, and an
-- output below. Without coins the target is a truth table (`table := "0110"`: the output for the
-- rows ff, ft, tf, tt), the goal in Lean is `goal` (`x ^^ y`), and the group is that of the first
-- world (`bool`). With coins (`coins := "p p"`: a coin `coin p` at each input) the target is the
-- distribution of the output (`target := "bool true:2p(1-p) false:1-2p(1-p)"`), and the group is
-- that of chance.
block_extension Block.circuit (inputs gates table goal coins target new proof lemma context world shape start size height group uses : String) where
  data := Json.mkObj [("inputs", inputs), ("gates", gates), ("table", table), ("goal", goal), ("coins", coins),
    ("target", target), ("new", new), ("proof", proof), ("lemma", lemma), ("context", context), ("world", world),
    ("shape", shape), ("start", start), ("size", size), ("height", height), ("group", group), ("uses", uses)]
  traverse id data _ := do registerLevel id data; pure none
  extraJs := {JS.mk gameJs}
  extraCss := {CSS.mk gameCss}
  toHtml := some fun _ goB id data content => do
    let get (k : String) := (data.getObjValAs? String k).toOption.getD ""
    pure <| .element "div" (#[("class", "pg-level pg-circuit"), ("data-inputs", get "inputs"), ("data-gates", get "gates"),
        ("data-table", get "table"), ("data-goal", get "goal"), ("data-coins", get "coins"), ("data-target", get "target"),
        ("data-shape", get "shape"), ("data-start", get "start"), ("data-size", get "size"), ("data-height", get "height")] ++
        proofAttrs id (← Doc.Html.HtmlT.state) data (get "context")) <|
      .seq #[.element "div" #[("class", "pg-text")] (← content.mapM goB), .element "div" #[("class", "pg-board")] .empty]
  toTeX := none

structure CircuitConfig where
  inputs : String
  gates : String
  table : String
  goal : String
  coins : String
  target : String
  new : String
  proof : String
  lemma : String
  context : String
  play : String
  shape : String
  start : String
  size : String
  -- the height of the board (its width stays): `height := "420"` for a level with few gates
  height : String
  route : String
  -- the theorems shown in this level (the tactics are all there): `uses := "map_true, coin_true"`
  uses : String

instance : FromArgs CircuitConfig DocElabM where
  fromArgs := CircuitConfig.mk <$> .namedD `inputs .string "x y" <*> .named `gates .string false <*>
    .namedD `table .string "" <*> .namedD `goal .string "" <*> .namedD `coins .string "" <*> .namedD `target .string "" <*>
    .namedD `new .string "" <*> .namedD `proof .string "" <*> .namedD `lemma .string "" <*>
    .namedD `context .string "Lean/WorldBool.lean" <*> .namedD `play .string "" <*>
    .namedD `shape .string "" <*> .namedD `start .string "" <*>
    .namedD `size .string "" <*> .namedD `height .string "" <*> .namedD `route .string "" <*> .namedD `uses .string ""

/-- A circuit: `::::circuit (inputs := "x y") (gates := "and, or, not") (table := "0110") (goal := "x ^^ y")`. -/
@[directive]
def circuit : DirectiveExpanderOf CircuitConfig
  | cfg, contents => do
    let blocks ← contents.mapM elabBlock
    let context ← readContext cfg.context
    let world ← worldOf
    ``(Verso.Doc.Block.other (Block.circuit $(quote cfg.inputs) $(quote cfg.gates) $(quote cfg.table) $(quote cfg.goal)
        $(quote cfg.coins) $(quote cfg.target) $(quote cfg.new) $(quote cfg.proof) $(quote cfg.lemma) $(quote context)
        $(quote world) $(quote cfg.shape) $(quote cfg.start) $(quote cfg.size) $(quote cfg.height)
        $(quote (if cfg.coins.isEmpty then "bool" else if cfg.route.isEmpty then "chance" else s!"chance.{cfg.route}")) $(quote cfg.uses)) #[$blocks,*])

-- A level in Lean only, without a board: for a statement the board cannot show (every
-- distribution, an implication, an existence, an inequality). `group` is whose inventory it shares.
-- With `board := "maps"`: a board where the player fills in masses (`Fill` in game.js) before the proof.
block_extension Block.leanOnly (new proof lemma context world group uses board label : String) where
  data := Json.mkObj [("new", new), ("proof", proof), ("lemma", lemma), ("context", context), ("world", world), ("group", group), ("uses", uses), ("board", board), ("label", label)]
  traverse id data _ := do registerLevel id data; pure none
  extraJs := {JS.mk gameJs}
  extraCss := {CSS.mk gameCss}
  toHtml := some fun _ goB id data content => do
    let get (k : String) := (data.getObjValAs? String k).toOption.getD ""
    let cls := if (get "board").isEmpty then "pg-level pg-leanonly" else "pg-level pg-fill"
    pure <| .element "div" (#[("class", cls), ("data-board", get "board"), ("data-label", get "label")] ++ proofAttrs id (← Doc.Html.HtmlT.state) data (get "context")) <|
      .seq #[.element "div" #[("class", "pg-text")] (← content.mapM goB), .element "div" #[("class", "pg-board")] .empty]
  toTeX := none

structure LeanOnlyConfig where
  new : String
  proof : String
  lemma : String
  context : String
  group : String
  uses : String
  board : String
  -- (a name of the level that stays when levels come: its lemma name, or this; the sources on the front page use it)
  label : String

instance : FromArgs LeanOnlyConfig DocElabM where
  fromArgs := LeanOnlyConfig.mk <$> .namedD `new .string "" <*> .named `proof .string false <*>
    .namedD `lemma .string "" <*> .namedD `context .string "Lean/Rules.lean" <*> .namedD `group .string "chance" <*> .namedD `uses .string "" <*>
    .namedD `board .string "" <*> .namedD `label .string ""

/-- A level in Lean only: `::::leanonly (proof := "…") (lemma := "…") (new := "…")`. -/
@[directive]
def leanonly : DirectiveExpanderOf LeanOnlyConfig
  | cfg, contents => do
    let blocks ← contents.mapM elabBlock
    let context ← readContext cfg.context
    let world ← worldOf
    ``(Verso.Doc.Block.other (Block.leanOnly $(quote cfg.new) $(quote cfg.proof) $(quote cfg.lemma) $(quote context)
        $(quote world) $(quote cfg.group) $(quote cfg.uses) $(quote cfg.board)
        $(quote (if cfg.label.isEmpty then ((cfg.lemma.splitOn ",").headD "").trimAscii.toString else cfg.label))) #[$blocks,*])

-- A choice: which of the statements does the tactic prove? The player taps those, and the game asks
-- Lean (the bridge) about each statement, in the rules `context`. `answer`: the numbers (from 1) of the
-- statements the tactic proves, for a game without Lean and for the tests (`check-proofs.sh` checks it).
-- Its inventory (as for a proof) decides the rules of the game's `simp` in the tactic.
block_extension Block.quiz (tactic statements answer new context world group : String) where
  data := Json.mkObj [("tactic", tactic), ("statements", statements), ("answer", answer), ("new", new), ("lemma", ""),
    ("context", context), ("world", world), ("group", group)]
  traverse id data _ := do registerLevel id data; pure none
  extraJs := {JS.mk gameJs}
  extraCss := {CSS.mk gameCss}
  toHtml := some fun _ goB id data content => do
    let get (k : String) := (data.getObjValAs? String k).toOption.getD ""
    let stmts := (get "statements").splitOn ";;" |>.map (·.trimAscii.toString) |>.filter (!·.isEmpty)
    let (inv, new) := inventoryOf id (← Doc.Html.HtmlT.state)
    pure <| .element "div" #[("class", "pg-level pg-quiz"), ("data-world", get "world"), ("data-group", get "group"),
        ("data-tactic", get "tactic"), ("data-statements", (toJson stmts).compress), ("data-answer", get "answer"),
        ("data-context", get "context"), ("data-inventory", inv), ("data-new", new)] <|
      .seq #[.element "div" #[("class", "pg-text")] (← content.mapM goB), .element "div" #[("class", "pg-board")] .empty]
  toTeX := none

structure QuizConfig where
  tactic : String
  statements : String
  answer : String
  new : String
  context : String
  group : String

instance : FromArgs QuizConfig DocElabM where
  fromArgs := QuizConfig.mk <$> .named `tactic .string false <*> .named `statements .string false <*>
    .named `answer .string false <*> .namedD `new .string "" <*> .namedD `context .string "Lean/WorldBool.lean" <*>
    .namedD `group .string "bool"

/-- A choice: `::::quiz (tactic := "cases x <;> rfl") (statements := "(x : Bool) : (x && x) = x ;; …") (answer := "1")`. -/
@[directive]
def quiz : DirectiveExpanderOf QuizConfig
  | cfg, contents => do
    let blocks ← contents.mapM elabBlock
    let context ← readContext cfg.context
    let world ← worldOf
    ``(Verso.Doc.Block.other (Block.quiz $(quote cfg.tactic) $(quote cfg.statements) $(quote cfg.answer) $(quote cfg.new)
        $(quote context) $(quote world) $(quote cfg.group)) #[$blocks,*])

-- The lexicon: every move, building block, tactic and rule of the game, which `game.js` writes
-- into this block (`::::lexicon` with no content), from the same tables as the tips.
block_extension Block.lexicon where
  data := Json.null
  traverse _ _ _ := pure none
  extraJs := {JS.mk gameJs}
  extraCss := {CSS.mk gameCss}
  toHtml := some fun _ goB _ _ content => do
    -- the names that the levels of the game bring, for the lexicon of tactics and rules
    let levels : Array Json := match (← Doc.Html.HtmlT.state).get? `OrderAlgebra.levels with
      | some (.ok (ls : Array Json)) => ls
      | _ => #[]
    let str (l : Json) (k : String) := (l.getObjValAs? String k).toOption.getD ""
    let items := levels.foldl (fun acc l => acc ++ namesIn (str l "new") ++ namesIn (str l "lemma")) #[]
    pure <| .element "div" #[("class", "pg-lexicon"), ("data-items", (toJson items).compress)] (← content.mapM goB)
  toTeX := none

/-- The lexicon of the game, filled by `game.js`. -/
@[directive]
def lexicon : DirectiveExpanderOf Unit
  | (), contents => do
    let blocks ← contents.mapM elabBlock
    ``(Verso.Doc.Block.other Block.lexicon #[$blocks,*])

-- A hint, shown as a bubble of the tips at a part of the board: `:::hint (anchor := "output")` in a
-- level (with `:::en` and `:::de` inside); `(anchor := "world")` in the text of a world: what the
-- first tip of the world says, in place of the whole text of the world.
block_extension Block.hint (anchor : String) where
  data := Json.str anchor
  traverse _ _ _ := pure none
  extraJs := {JS.mk gameJs}
  extraCss := {CSS.mk gameCss}
  toHtml := some fun _ goB _ data content => do
    let anchor := data.getStr?.toOption.getD ""
    pure <| .element "div" #[("class", "pg-hint"), ("data-at", anchor)] (← content.mapM goB)
  toTeX := none

structure HintConfig where
  anchor : String

instance : FromArgs HintConfig DocElabM where
  fromArgs := HintConfig.mk <$> .named `anchor .string false

/-- A hint at a part of the board, for the tips. -/
@[directive]
def hint : DirectiveExpanderOf HintConfig
  | cfg, contents => do
    let blocks ← contents.mapM elabBlock
    ``(Verso.Doc.Block.other (Block.hint $(quote cfg.anchor)) #[$blocks,*])

-- Text in one language: `:::en` and `:::de`; `game.js` shows the language chosen.
block_extension Block.lang (lang : String) where
  data := Json.str lang
  traverse _ _ _ := pure none
  extraJs := {JS.mk gameJs}
  extraCss := {CSS.mk gameCss}
  toHtml := some fun _ goB _ data content => do
    let lang := data.getStr?.toOption.getD "en"
    pure <| .element "div" #[("class", s!"pg-lang pg-lang-{lang}"), ("lang", lang)] (← content.mapM goB)
  toTeX := none

-- The text of the proof of a level, in one language: `:::proofen` and `:::proofde` (inside the
-- level); `game.js` shows it in the proof, below the board.
block_extension Block.proofLang (lang : String) where
  data := Json.str lang
  traverse _ _ _ := pure none
  extraJs := {JS.mk gameJs}
  extraCss := {CSS.mk gameCss}
  toHtml := some fun _ goB _ data content => do
    let lang := data.getStr?.toOption.getD "en"
    pure <| .element "div" #[("class", s!"pg-proof-text pg-lang pg-lang-{lang}"), ("lang", lang)] (← content.mapM goB)
  toTeX := none

/-- The English text of the proof of a level. -/
@[directive]
def proofen : DirectiveExpanderOf Unit
  | (), contents => do
    let blocks ← contents.mapM elabBlock
    ``(Verso.Doc.Block.other (Block.proofLang "en") #[$blocks,*])

/-- The German text of the proof of a level. -/
@[directive]
def proofde : DirectiveExpanderOf Unit
  | (), contents => do
    let blocks ← contents.mapM elabBlock
    ``(Verso.Doc.Block.other (Block.proofLang "de") #[$blocks,*])

/-- English text; see `de`. -/
@[directive]
def en : DirectiveExpanderOf Unit
  | (), contents => do
    let blocks ← contents.mapM elabBlock
    ``(Verso.Doc.Block.other (Block.lang "en") #[$blocks,*])

/-- German text, shown instead of the `en` blocks when German is chosen. -/
@[directive]
def de : DirectiveExpanderOf Unit
  | (), contents => do
    let blocks ← contents.mapM elabBlock
    ``(Verso.Doc.Block.other (Block.lang "de") #[$blocks,*])

-- A block that opens on a tap, on the front page: `:::expand (title := "Sources")`.
block_extension Block.expand (title : String) where
  data := Json.str title
  traverse _ _ _ := pure none
  extraJs := {JS.mk gameJs}
  extraCss := {CSS.mk gameCss}
  toHtml := some fun _ goB _ data content => do
    let title := data.getStr?.toOption.getD ""
    pure <| Html.element "details" #[("class", "pg-expand")]
      (Html.seq (#[Html.element "summary" #[] (Html.text title)] ++ (← content.mapM goB)))
  toTeX := none

structure ExpandConfig where
  title : String

instance : FromArgs ExpandConfig DocElabM where
  fromArgs := ExpandConfig.mk <$> .named `title .string false

/-- A block that opens on a tap. -/
@[directive]
def expand : DirectiveExpanderOf ExpandConfig
  | cfg, contents => do
    let blocks ← contents.mapM elabBlock
    ``(Verso.Doc.Block.other (Block.expand $(quote cfg.title)) #[$blocks,*])

end OrderAlgebra
