/-!
# The rules of the game Orders and Algebra

The context in which the levels are proved (base: `import Mathlib`). Almost every statement is
Mathlib's own, with Mathlib's name: the game unlocks them one after another, and the player proves
most of them first. What Mathlib does not state in the form the game needs is here, in
`OrderAlgebra`: the definitions of the least and greatest fixed point and of a Galois connection as
rules, and a few steps for the subgroups. The world *Group Axioms* has a context of its own,
`Lean/WeakGroup.lean`.
-/

open OrderHom (lfp gfp)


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


namespace OrderAlgebra

/-! ## Knaster–Tarski: the least and the greatest fixed point, by their definitions -/

section fixedPoints
variable {α : Type*} [CompleteLattice α]

/-- Given: the least fixed point of a monotone `f` is the infimum of the points that `f` moves down. -/
theorem lfp_def (f : α →o α) : lfp f = sInf {a | f a ≤ a} := rfl


end fixedPoints

/-! ## Injective, by its definition -/

/-- Given: `f` is injective when equal values come from equal points (as `gc_def` for Galois
connections; Mathlib has no such lemma, `Function.Injective` is a definition). -/
theorem Function.injective_def {α β : Type*} {f : α → β} :
    Function.Injective f ↔ ∀ a b, f a = f b → a = b := Iff.rfl

/-! ## Galois connections, by their definition -/

/-- Given: `l` and `u` form a Galois connection when `l a ≤ b` and `a ≤ u b` say the same. -/
theorem gc_def {α β : Type*} [Preorder α] [Preorder β] {l : α → β} {u : β → α} :
    GaloisConnection l u ↔ ∀ a b, l a ≤ b ↔ a ≤ u b := Iff.rfl

/-! ## Subgroups -/

section subgroups
variable {G N : Type*} [Group G] [Group N]

/-- Given: a subgroup not inside another has an element outside it. -/
theorem exists_of_not_le {H K : Subgroup G} (h : ¬ H ≤ K) : ∃ a ∈ H, a ∉ K :=
  IsConcreteLE.not_le_iff_exists.mp h

/-- The kernel is closed under multiplication (a level of *Subgroups*). -/
theorem ker_mul_mem (f : G →* N) {a b : G} (ha : f a = 1) (hb : f b = 1) : f (a * b) = 1 := by
  rw [map_mul, ha, hb, one_mul]

/-- The kernel is closed under inverses (a level of *Subgroups*). -/
theorem ker_inv_mem (f : G →* N) {a : G} (ha : f a = 1) : f a⁻¹ = 1 := by
  rw [map_inv, ha, inv_one]

/-- Generated subgroup and underlying set form a Galois connection (a level of *Subgroups*). -/
theorem Subgroup.gc_closure_coe : GaloisConnection (Subgroup.closure : Set G → Subgroup G) (↑) :=
  fun _ K => Subgroup.closure_le K

end subgroups

/-! ## Rings -/

/-- In a ring with a * a = a for all a, every a + a is 0 (a level of *Rings*). -/
theorem add_self_eq_zero_of_mul_self {R : Type*} [Ring R] (hsq : ∀ a : R, a * a = a) (a : R) : a + a = 0 := by
  have h1 := hsq (a + a)
  rw [add_mul, mul_add, hsq a] at h1
  apply add_left_cancel (a := a + a)
  rw [h1, add_zero]

/-! ## The Chinese Remainder Theorem -/

/-- Half of the solution (a level of *The Chinese Remainder Theorem*). -/
theorem chinese_remainder_half {R : Type*} [CommRing R] (I : Ideal R) (a b x y : R) (ha : a ∈ I) (hab : a + b = 1) :
    Ideal.Quotient.mk I (x * b + y * a) = Ideal.Quotient.mk I x := by
  rw [Ideal.Quotient.eq]
  have e : x * b + y * a - x = (y - x) * a + x * (a + b - 1) := by ring
  rw [e, hab, sub_self, mul_zero, add_zero]
  exact Ideal.mul_mem_left I (y - x) ha

/-- Existence (a level of *The Chinese Remainder Theorem*). -/
theorem chinese_remainder_exists {R : Type*} [CommRing R] (I J : Ideal R) (h : I ⊔ J = ⊤) (x y : R) :
    ∃ z, Ideal.Quotient.mk I z = Ideal.Quotient.mk I x ∧ Ideal.Quotient.mk J z = Ideal.Quotient.mk J y := by
  rw [Ideal.eq_top_iff_one, Submodule.mem_sup] at h
  obtain ⟨a, ha, b, hb, hab⟩ := h
  refine ⟨x * b + y * a, ?_, ?_⟩
  · rw [Ideal.Quotient.eq]
    have e : x * b + y * a - x = (y - x) * a + x * (a + b - 1) := by ring
    rw [e, hab, sub_self, mul_zero, add_zero]
    exact Ideal.mul_mem_left I (y - x) ha
  · rw [Ideal.Quotient.eq]
    have e : x * b + y * a - y = (x - y) * b + y * (a + b - 1) := by ring
    rw [e, hab, sub_self, mul_zero, add_zero]
    exact Ideal.mul_mem_left J (x - y) hb

/-- Uniqueness up to `I ⊓ J` (a level of *The Chinese Remainder Theorem*). -/
theorem chinese_remainder_unique {R : Type*} [CommRing R] (I J : Ideal R) {z z' : R}
    (h1 : Ideal.Quotient.mk I z = Ideal.Quotient.mk I z') (h2 : Ideal.Quotient.mk J z = Ideal.Quotient.mk J z') :
    z - z' ∈ I ⊓ J := by
  rw [Submodule.mem_inf, ← Ideal.Quotient.eq, ← Ideal.Quotient.eq]
  exact ⟨h1, h2⟩

end OrderAlgebra

open OrderAlgebra
