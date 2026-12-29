/-!
# The rules of the world Group Axioms

A group from fewer axioms (Formalising Mathematics 2025, Bhavik Mehta and Kevin Buzzard, Section 5,
Sheet 2): `WeakGroup` has an associative multiplication, a left neutral element and left inverses.
The player proves that this is a group. The levels are proved in the namespace `WeakGroup`, so that
`mul_one` is the player's lemma about weak groups (and not Mathlib's about monoids, which a weak
group is not yet). The file ends inside the namespace on purpose.
-/


/-! The goals with what hovering over their parts shows (for the game's goal display: the bridge,
`server/bridge.py`, asks for them after a proof with the tactic `game_hovers`). As in the Lean Game
Server (`GameServer/CheckProof/Hovers.lean`) and VS Code's infoview: each part of a goal with its
type, its form with the implicit arguments, and the docstring of its constant. -/

namespace OrderAlgebra.Hovers
open Lean Elab Tactic Meta Widget

/-- Constants written with notation (`+`, `=`, a numeral, …): for them the popup has no explicit form. -/
def notations : List Name :=
  [``HAdd.hAdd, ``HSub.hSub, ``HMul.hMul, ``HDiv.hDiv, ``HPow.hPow, ``Neg.neg, ``Inv.inv, ``OfNat.ofNat,
   ``Eq, ``Ne, ``LE.le, ``LT.lt, ``GE.ge, ``GT.gt, ``Iff, ``And, ``Or, ``Not, ``Membership.mem]

/-- What hovering over a part shows: its type, its form with the implicit arguments, the first
paragraph of the docstring of its constant, and the constant. -/
def popup (ti : TermInfo) : MetaM (Option Json) :=
  withLCtx ti.lctx {} do
    try
      let e ← instantiateMVars ti.expr
      let ty ← try pure (some (toString (← ppExpr (← inferType e)))) catch _ => pure none
      let c := e.getAppFn.constName?
      -- (the explicit form with `_` for instances; not for numbers and the operations with notation,
      -- whose explicit form only lists the types: `@HAdd.hAdd ℝ ℝ ℝ _ a b`)
      let plain := c.any fun n => notations.contains n || e.isRawNatLit
      let ex ← if plain then pure none else
        some <$> toString <$> withOptions (fun o => (pp.explicit.set o true).setBool `pp.instances false) (ppExpr e)
      let doc ← match c with
        | some n => pure ((← findDocString? (← getEnv) n).map fun d => (d.splitOn "\n\n").head!)
        | none => pure none
      return some (Json.mkObj [("type", toJson ty), ("expr", toJson ex), ("doc", toJson doc),
        ("name", toJson (c.map toString))])
    catch _ => return none

/-- The text of `c` as JSON (`{text}`, `{append}`, `{tag: [i, …]}`), each tag an index into the hovers. -/
partial def encode (c : CodeWithInfos) : StateT (Array Json × Std.HashMap String Nat) MetaM Json := do
  match c with
  | .text t => return Json.mkObj [("text", t)]
  | .append cs => return Json.mkObj [("append", Json.arr (← cs.mapM encode))]
  | .tag i sub =>
    let inner ← encode sub
    let some (ti : TermInfo) := (match i.info.val.info with
      | .ofTermInfo ti => some ti | .ofDelabTermInfo d => some d.toTermInfo | _ => none) | return inner
    let hover ← liftM (popup ti)
    let some h := hover | return inner
    let key := h.compress
    let (hs, keys) ← get
    let idx ← match keys[key]? with
      | some k => pure k
      | none => do set (hs.push h, keys.insert key hs.size); pure hs.size
    return Json.mkObj [("tag", Json.arr #[toJson idx, inner])]

/-- The name of a hypothesis as the goal shows it (`x✝` for an inaccessible one). -/
def shown (n : Name) : String :=
  if n.hasMacroScopes then toString n.eraseMacroScopes ++ "✝" else toString n

/-- For each goal: its case, its hypotheses (names of the same type together, as Lean prints a goal)
and its target; and the hovers. As JSON in an info message. -/
elab "game_hovers" : tactic => do
  let mut goals : Array Json := #[]
  let mut st : Array Json × Std.HashMap String Nat := (#[], {})
  for g in ← getGoals do
    let (j, st') ← g.withContext do
      -- (the names as Lean prints the goal, h✝ for a hidden h, as `ppGoal` does: else the text of the hovers
      -- was not the goal's and the game showed no hovers, the user 2026-12-28)
      let lctx : LocalContext := Id.run <| (← getLCtx).sanitizeNames.run' { options := (← getOptions) }
      let mut hyps : Array (Array String × Expr × Option Expr) := #[]
      for d in lctx do
        if d.isImplementationDetail then continue
        let ty ← instantiateMVars d.type
        let v ← d.value?.mapM instantiateMVars
        match hyps.back? with
        | some (ns, t, none) =>
          if v.isNone && t == ty then hyps := hyps.pop.push (ns.push (shown d.userName), t, none)
          else hyps := hyps.push (#[shown d.userName], ty, v)
        | _ => hyps := hyps.push (#[shown d.userName], ty, v)
      let run : StateT (Array Json × Std.HashMap String Nat) MetaM Json := do
        let mut hs : Array Json := #[]
        for (ns, t, v) in hyps do
          let tj ← encode (← liftM (ppExprTagged t))
          let vj ← v.mapM fun v => do encode (← liftM (ppExprTagged v))
          hs := hs.push (Json.mkObj [("names", toJson ns), ("type", tj), ("value", toJson vj)])
        let target ← encode (← liftM (ppExprTagged (← instantiateMVars (← g.getType))))
        let case := (← g.getTag).eraseMacroScopes
        return Json.mkObj [("case", toJson (if case.isAnonymous then none else some (toString case))),
          ("hyps", Json.arr hs), ("type", target)]
      withLCtx lctx (← getLocalInstances) (run.run st)
    goals := goals.push j
    st := st'
  logInfo m!"{(Json.mkObj [("goals", Json.arr goals), ("hovers", Json.arr st.1)]).compress}"

end OrderAlgebra.Hovers

/-- `by_cases h : a = b`: the second case gets `h : a ≠ b`, not `h : ¬a = b` (the user, 2026-12-29: a rule with
`≠`, as `Submodule.ne_bot_iff`, then rewrites `h`; `rw` does not see `¬a = b` as `a ≠ b`). -/
macro_rules
  | `(tactic| by_cases $h:ident : $a = $b) =>
    `(tactic| open Classical in refine (dite ($a = $b) (fun $h : $a = $b => ?pos) (fun $h : $a ≠ $b => ?neg)))

/-- On a goal `Monoid G`, `Group G` or `Subgroup G`: one goal per field with a proof (the game's `constructor`
there, the user, 2026-12-28; Lean's own finds no constructor, or one for `toSubmonoid`). Fails on other goals. -/
syntax "game_fields" : tactic

open Lean Elab Tactic Meta in
elab_rules : tactic
  | `(tactic| game_fields) => do
    let t ← whnfR (← instantiateMVars (← getMainTarget))
    match t.getAppFn.constName? with
    | some ``Monoid => evalTactic (← `(tactic| refine { mul_assoc := ?mul_assoc, one_mul := ?one_mul, mul_one := ?mul_one }))
    | some ``Group => evalTactic (← `(tactic| refine { mul_assoc := ?mul_assoc, one_mul := ?one_mul, mul_one := ?mul_one, inv_mul_cancel := ?inv_mul_cancel }))
    | some ``Subgroup => evalTactic (← `(tactic| refine { carrier := ?carrier, mul_mem' := ?mul_mem', one_mem' := ?one_mem', inv_mem' := ?inv_mem' }))
    | _ => throwError "game_fields: not a monoid, group or subgroup"

open Lean Elab Tactic in
/-- `constructor` in the solutions (check-proofs): on those structures as in the game, else Lean's. -/
@[tactic Lean.Parser.Tactic.constructor] def OrderAlgebra.evalGameConstructor : Tactic := fun stx => do
  try evalTactic (← `(tactic| game_fields)) catch _ => Lean.Elab.Tactic.evalConstructor stx


/-- A weak group: one, multiplication and inverse with three axioms only. -/
class WeakGroup (G : Type) extends One G, Mul G, Inv G where
  mul_assoc : ∀ a b c : G, a * b * c = a * (b * c)
  one_mul : ∀ a : G, 1 * a = a
  inv_mul_cancel : ∀ a : G, a⁻¹ * a = 1

/-- A bad group (Formalising Mathematics 2025, Section 5, Sheet 2): the two truth values, where
`a * b` is `a`, every inverse is `1`, and `1` is `true`. It has `mul_assoc`, `mul_one` and
`inv_mul_cancel`, but not `one_mul`. -/
def BadGroup := Bool

instance : One BadGroup := ⟨(true : Bool)⟩
instance : Mul BadGroup := ⟨fun a _ => a⟩
instance : Inv BadGroup := ⟨fun _ => (true : Bool)⟩

/-- Given: in the bad group, `a * b` is `a`. -/
theorem bad_mul (a b : BadGroup) : a * b = a := rfl

/-- Given: the bad group has an element other than `1`. -/
theorem bad_exists : ∃ a : BadGroup, a ≠ 1 := ⟨(false : Bool), fun h => Bool.noConfusion (h : (false : Bool) = true)⟩

namespace WeakGroup

section lemmas
variable {G : Type} [WeakGroup G]

theorem inv_mul_cancel_left (a b : G) : a⁻¹ * (a * b) = b := by
  rw [← mul_assoc, inv_mul_cancel, one_mul]

theorem mul_left_cancel {a b c : G} (h : a * b = a * c) : b = c := by
  rw [← inv_mul_cancel_left a b, h, inv_mul_cancel_left]

theorem mul_eq_of_eq_inv_mul {a b c : G} (h : b = a⁻¹ * c) : a * b = c := by
  apply mul_left_cancel (a := a⁻¹)
  rw [inv_mul_cancel_left, h]

theorem mul_one (a : G) : a * 1 = a := by
  apply mul_eq_of_eq_inv_mul
  rw [inv_mul_cancel]

theorem mul_inv_cancel (a : G) : a * a⁻¹ = 1 := by
  apply mul_eq_of_eq_inv_mul
  rw [mul_one]

end lemmas

-- (the levels follow here, in the namespace, without variables: each level names its own)
