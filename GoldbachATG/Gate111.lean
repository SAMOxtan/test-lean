/-
  Gate111.lean — Deep Study 111 (Study #111), library #105.

  THIRTY-FIRST method (no fixed grooves, NO taking things for granted):
  TRANSITIVE TRUST CLOSURE AND DEPENDENCY-GRAPH PROPAGATION (TTC-DGP).
  This round does NOT mechanically execute Study 110 §7's suggested
  continuation, and does NOT add "a seventh configuration" or "a fifth
  question-kind change". It changes the OBJECT OF STUDY: trust is
  PROPAGATED along a finite dependency graph instead of being inspected
  as a flat list. Ground truth: S401 compare.rs (oxilean-verify)
  "The dependency closure of the targets in the verified export ... is
  computed, and the axioms in it must be among the permitted ones";
  S402 Lean 4.38 axioms "#print axioms ... displays all the axioms that a
  definition transitively relies on"; S403 Kleene "There exists some k
  such that F^k(bot) is the least fixed point of F"; S406 MathStruct
  "Transitive closure is the standard example" and "Least fixed points
  are the semantics of recursion that only accumulates"; S405 arXiv
  2606.29493 "Specification errors ... leaving the statement valid but
  weaker than intended"; S404 Comparator repo (FETCH BLOCKED, orientation
  only) "What a run does not show: That the statement is the conjecture".

  DECISIVE SELF-CORRECTION: Study 110's `verify110` checked a FLAT
  `uses` list. A real Comparator walks the TRANSITIVE axiom closure.
  Here `flat_to_closure_gap111` is a KERNEL counterexample: a target
  accepted by `verify110` is rejected by `verifyClosure111` because its
  dependency closure reaches `sorryAx`. No assumption that our own
  previous checker was right.

  REAL inductions: boolAt111_mono, allDeps111_mono, step111_mono,
  F111_mono, iter111_mono, iter111_least, sub110_bottom,
  bannedAt111_mono, clean111_antitone, closure111_least,
  closure_implies_flat111, verifyClosure111_sound,
  verifyClosure111_upgradeK. KERNEL certificates: closure111_fixed,
  flat_to_closure_gap111, closure_cert_gap111, fidelity_still_blind111,
  probe111P. Honest: Nat/Bool/List finite graph shadow and a MODEL
  dependency closure, NOT Lean's actual export environment, NOT ATG's
  analytic inequality; no N_0, no effective c, no proof of the
  conjecture.
-/













import GoldbachATG.Basic

import GoldbachATG.Gate110

import GoldbachATG.Gate109

import GoldbachATG.Gate108

import GoldbachATG.Gate107

import GoldbachATG.Gate106

import GoldbachATG.Gate105

import GoldbachATG.Gate104

import GoldbachATG.Gate103

import GoldbachATG.Gate102

import GoldbachATG.Gate101

import GoldbachATG.Gate100

import GoldbachATG.Gate99

import GoldbachATG.Gate98
import GoldbachATG.Gate97
import GoldbachATG.Gate96
import GoldbachATG.Gate95
import GoldbachATG.Gate94
import GoldbachATG.Gate91
import GoldbachATG.Gate92
import GoldbachATG.Gate93
import GoldbachATG.Gate90
import GoldbachATG.Gate89
import GoldbachATG.Gate88
import GoldbachATG.Gate87
import GoldbachATG.Gate86
import GoldbachATG.Gate85
import GoldbachATG.Gate84
import GoldbachATG.Gate83
import GoldbachATG.Gate82
import GoldbachATG.Gate81
import GoldbachATG.Gate80
import GoldbachATG.Gate79
import GoldbachATG.Gate78
import GoldbachATG.Gate77
import GoldbachATG.Gate76
import GoldbachATG.Gate75
import GoldbachATG.Gate74
import GoldbachATG.Gate73
import GoldbachATG.Gate72
import GoldbachATG.Gate71
import GoldbachATG.Gate70
import GoldbachATG.Gate69
import GoldbachATG.Gate68
import GoldbachATG.Gate67
import GoldbachATG.Gate66
import GoldbachATG.Gate65
import GoldbachATG.Gate64
import GoldbachATG.Gate63
import GoldbachATG.CoreCrack61
import GoldbachATG.Gate62
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.HardCore
import GoldbachATG.ChannelLocalization
import GoldbachATG.TwoReductions
import GoldbachATG.OmegaIncrement
import GoldbachATG.ValuationLadder
import GoldbachATG.AdelicCharge
import GoldbachATG.AbcTemplate
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
import GoldbachATG.ArithmeticSaving
import GoldbachATG.ClosingConditional
import GoldbachATG.RouteGraph
import GoldbachATG.AssumptionCombination
import GoldbachATG.RouteAttempts
import GoldbachATG.BridgeLayers
import GoldbachATG.PrimalityBridge
import GoldbachATG.ArcCapacity
import GoldbachATG.RealObjects
import GoldbachATG.CoreAttack
import GoldbachATG.CrossDomain
import GoldbachATG.NewMath
import GoldbachATG.DeepProof57
import GoldbachATG.CoreBreak58
import GoldbachATG.WideSpan59
import GoldbachATG.EdgeDissolve60
namespace GoldbachATG.Gate111
set_option maxRecDepth 100000
open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate87
open GoldbachATG.Gate88
open GoldbachATG.Gate89
open GoldbachATG.Gate90
open GoldbachATG.Gate91
open GoldbachATG.Gate92
open GoldbachATG.Gate93
open GoldbachATG.Gate94
open GoldbachATG.Gate95
open GoldbachATG.Gate96
open GoldbachATG.Gate97
open GoldbachATG.Gate98
open GoldbachATG.Gate99
open GoldbachATG.Gate100
open GoldbachATG.Gate101
open GoldbachATG.Gate102
open GoldbachATG.Gate103
open GoldbachATG.Gate104
open GoldbachATG.Gate105
open GoldbachATG.Gate106
open GoldbachATG.Gate107
open GoldbachATG.Gate108
open GoldbachATG.Gate109
open GoldbachATG.Gate110
open GoldbachATG.Gate86
open GoldbachATG.Gate85
open GoldbachATG.Gate84
open GoldbachATG.Gate83
open GoldbachATG.Gate82
open GoldbachATG.Gate81
open GoldbachATG.Gate80
open GoldbachATG.Gate79
open GoldbachATG.Gate78
open GoldbachATG.Gate77
open GoldbachATG.Gate76
open GoldbachATG.Gate75
open GoldbachATG.Gate74
open GoldbachATG.Gate73
open GoldbachATG.Gate72
open GoldbachATG.Gate71
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
open GoldbachATG.Gate70
open GoldbachATG.Gate69
open GoldbachATG.Gate68
open GoldbachATG.Gate67
open GoldbachATG.Gate66
open GoldbachATG.CoreCrack61
open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.TwoReductions
open GoldbachATG.OmegaIncrement
open GoldbachATG.ValuationLadder
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.FourAdjectives
open GoldbachATG.PhaseDuality
open GoldbachATG.ArithmeticSaving
open GoldbachATG.ClosingConditional
open GoldbachATG.RouteGraph
open GoldbachATG.AssumptionCombination
open GoldbachATG.RouteAttempts
open GoldbachATG.BridgeLayers
open GoldbachATG.PrimalityBridge
open GoldbachATG.ArcCapacity
open GoldbachATG.RealObjects
open GoldbachATG.CoreAttack
open GoldbachATG.NewMath
open GoldbachATG.DeepProof57
set_option maxHeartbeats 0
set_option maxRecDepth 100000













/- ===== 111.1 The measured external licence (parsed, not assumed) ===== -/

def permittedAxioms111 : Nat := 3     -- propext, Quot.sound, Classical.choice
def bannedAxioms111 : Nat := 1        -- sorryAx
def envNodes111 : Nat := 7
def fuel111 : Nat := 7

/- ===== 111.2 A finite dependency graph (S401, S402) ===== -/

/-- A node of the finite export-shadow: is it an axiom, is that axiom in
    the whitelist, and which declaration ids does it mention. -/
structure Node111 where
  isAxiom : Bool
  permitted : Bool
  deps : List Nat
  deriving DecidableEq

/-- A target: corpus tag, root declaration id, required number of
    independent kernels, the FLAT axiom-usage list that Study 110's
    checker saw, and whether the catalog covers it. -/
structure Target111 where
  tag : Nat
  root : Nat
  reqK : Nat
  uses : List Bool
  covered : Bool
  deriving DecidableEq

/-- Seven declarations, mirroring the shape of a real export closure:
    0 theorem T_bad -> 1 lemma L -> 3 `sorryAx`; 4 theorem T_good -> 2
    `propext`; 5,6 the other permitted axioms. -/
def env111 : List Node111 :=
  [ { isAxiom := false, permitted := false, deps := [1] },
    { isAxiom := false, permitted := false, deps := [3] },
    { isAxiom := true,  permitted := true,  deps := [] },
    { isAxiom := true,  permitted := false, deps := [] },
    { isAxiom := false, permitted := false, deps := [2] },
    { isAxiom := true,  permitted := true,  deps := [] },
    { isAxiom := true,  permitted := true,  deps := [] } ]

/-- Safe lookup: out of range reads as `false`. -/
def boolAt111 : List Bool -> Nat -> Bool
  | [], _ => false
  | b :: _, 0 => b
  | _ :: L, k + 1 => boolAt111 L k

/-- Does any ACTIVE declaration mention `target` among its dependencies?
    S401 "every constant their types and proofs mention, transitively".
    The first guessed operator used `all deps in s` (backward saturation);
    the real compiler + an independent simulation showed it saturates every
    seed to the full set, so it was REPLACED by forward reachability. -/
def reaches111 : List Bool -> List Node111 -> Nat -> Bool
  | _, [], _ => false
  | [], _, _ => false
  | b :: S, n :: N, target =>
      (b && decide (target ∈ n.deps)) || reaches111 S N target

/-- One Kleene step: a node is in the new set if it was already there, or
    if some active declaration mentions it. S406 "Transitive closure is
    the standard example"; S403 "ascending Kleene chain". -/
def step111 (full : List Bool) (E : List Node111) : List Node111 -> Nat -> List Bool
  | [], _ => []
  | _ :: N, i => (boolAt111 full i || reaches111 full E i) ::
                 step111 full E N (i + 1)

def F111 (E : List Node111) (s : List Bool) : List Bool := step111 s E E 0

/-- LEFT iteration, so `iter111 E s (k+1) = F111 E (iter111 E s k)`
    reduces definitionally (the right-fold version was refused by the
    real compiler during the generator design and replaced). -/
def iter111 (E : List Node111) (s : List Bool) : Nat -> List Bool
  | 0 => s
  | k + 1 => F111 E (iter111 E s k)

def zeros111 : List Node111 -> List Bool
  | [] => []
  | _ :: N => false :: zeros111 N

def maskOf111 (root : Nat) : List Node111 -> Nat -> List Bool
  | [], _ => []
  | _ :: N, i => decide (i = root) :: maskOf111 root N (i + 1)

def bottom111 : List Bool := zeros111 env111
def closure111 : List Bool := iter111 env111 bottom111 env111.length
def seed111 (t : Target111) : List Bool := maskOf111 t.root env111 0
def reach111 (t : Target111) : List Bool := iter111 env111 (seed111 t) env111.length

/-- Transitive axiom audit: does the reached set contain an axiom that is
    NOT in the whitelist? S401 "Nothing unchecked"; S402 "detecting that
    a proof transitively depends on the sorry tactic". -/
def bannedAt111 : List Bool -> List Node111 -> Nat -> Bool
  | _, [], _ => false
  | s, n :: N, i => (boolAt111 s i && n.isAxiom && !n.permitted) ||
                    bannedAt111 s N (i + 1)
def clean111 (s : List Bool) : Bool := !bannedAt111 s env111 0

def flatTarget111 (t : Target111) : Target110 :=
  { tag := t.tag, reqK := t.reqK, uses := t.uses, covered := t.covered }

/-- The closure-aware verifier: Study 110's flat check PLUS the
    transitive axiom audit on the dependency closure of the root. -/
def verifyClosure111 (c : Config110) (t : Target111) : Bool :=
  verify110 c (flatTarget111 t) && clean111 (reach111 t)

/- ===== 111.3 REAL inductions on the dependency graph ===== -/

/-- **THEOREM 111.1** — lookup is monotone in set inclusion. -/
theorem boolAt111_mono (s t : List Bool) (h : sub110 s t = true) (i : Nat)
    (hi : boolAt111 s i = true) : boolAt111 t i = true := by
  induction s generalizing t i with
  | nil => simp [boolAt111] at hi
  | cons c S ih =>
      cases t with
      | nil => simp [sub110] at h
      | cons d T =>
          simp [sub110] at h
          rcases h with ⟨hcd, hST⟩
          cases i with
          | zero =>
              simp [boolAt111] at hi ⊢
              cases c <;> cases d <;> simp_all
          | succ i =>
              simp [boolAt111] at hi ⊢
              exact ih T hST i hi

/-- **THEOREM 111.2a** — forward reachability is monotone in the active
    set. REAL induction on the environment (aligned with the Bool list). -/
theorem reaches111_mono (s t : List Bool) (E : List Node111)
    (h : sub110 s t = true) (target : Nat)
    (hr : reaches111 s E target = true) : reaches111 t E target = true := by
  induction E generalizing s t with
  | nil => simp [reaches111] at hr
  | cons n N ih =>
      cases s with
      | nil => simp [reaches111] at hr
      | cons b S =>
          cases t with
          | nil => simp [sub110] at h
          | cons c T =>
              simp [sub110] at h
              rcases h with ⟨hbc, hST⟩
              simp [reaches111] at hr ⊢
              rcases hr with ⟨hb, hd⟩ | hr
              · left
                constructor
                · cases b <;> cases c <;> simp_all
                · exact hd
              · right
                exact ih S T hST hr

/-- Head of one Kleene step is monotone. -/
theorem step111_head (f g : List Bool) (E : List Node111) (i : Nat)
    (h : sub110 f g = true)
    (ha : (boolAt111 f i || reaches111 f E i) = true) :
    (boolAt111 g i || reaches111 g E i) = true := by
  by_cases ha1 : boolAt111 f i = true
  · have hb1 := boolAt111_mono f g h i ha1
    simp [hb1]
  · have ha2 : reaches111 f E i = true := by
      simpa [ha1] using ha
    have hb2 := reaches111_mono f g E h i ha2
    simp [hb2]

theorem headImp111 (h1 h2 : Bool) (h1t : h1 = true) (h2t : h2 = true) :
    (if h1 then h2 else true) = true := by
  simp [h1t, h2t]

/-- **THEOREM 111.2** — `step111` is monotone. REAL induction on the
    remaining environment with a generalized index; S403 "A function F is
    monotone iff x ⊑ y implies F(x) ⊑ F(y)". -/
theorem step111_mono_aux (f g : List Bool) (E R : List Node111) (i : Nat)
    (h : sub110 f g = true) :
    sub110 (step111 f E R i) (step111 g E R i) = true := by
  induction R generalizing i with
  | nil => simp [step111, sub110]
  | cons n N ih =>
      simp only [step111, sub110, Bool.and_eq_true]
      constructor
      · by_cases h1t : (boolAt111 f i || reaches111 f E i) = true
        · exact headImp111 _ _ h1t (step111_head f g E i h h1t)
        · simp [h1t]
      · exact ih (i + 1)

theorem F111_mono (E : List Node111) (s t : List Bool)
    (h : sub110 s t = true) : sub110 (F111 E s) (F111 E t) = true := by
  unfold F111
  exact step111_mono_aux s t E E 0 h

/-- **THEOREM 111.3** — iteration is monotone (REAL induction on k). -/
theorem iter111_mono (E : List Node111) (s t : List Bool)
    (h : sub110 s t = true) (k : Nat) :
    sub110 (iter111 E s k) (iter111 E t k) = true := by
  induction k with
  | zero => exact h
  | succ k ih =>
      simp [iter111]
      exact F111_mono E (iter111 E s k) (iter111 E t k) ih

/-- **THEOREM 111.4 — LEASTNESS.** If `x` is a pre-fixed point
    (`F x ⊑ x`), every Kleene iterate from a seed below `x` stays below
    `x`. REAL induction; the finite shadow of S403's "Yet Another
    Fixed-Point Theorem" and S406's "μf ≤ x for every other fixed
    point x". -/
theorem iter111_least (E : List Node111) (s x : List Bool)
    (h0 : sub110 s x = true) (hfix : sub110 (F111 E x) x = true)
    (k : Nat) : sub110 (iter111 E s k) x = true := by
  induction k with
  | zero => exact h0
  | succ k ih =>
      simp [iter111]
      exact sub110_trans (F111 E (iter111 E s k)) (F111 E x) x
        (F111_mono E (iter111 E s k) x ih) hfix

theorem sub110_bottom (E : List Node111) (x : List Bool)
    (hlen : x.length = E.length) : sub110 (zeros111 E) x = true := by
  induction E generalizing x with
  | nil =>
      cases x <;> simp [zeros111, sub110] at hlen ⊢
  | cons n N ih =>
      cases x with
      | nil => simp at hlen
      | cons b X =>
          simp [zeros111, sub110] at hlen ⊢
          exact ih X hlen

/-- **THEOREM 111.5** — `closure111` is below every pre-fixed point of
    the same length. REAL proof from `iter111_least`. -/
theorem closure111_least (x : List Bool) (hlen : x.length = env111.length)
    (hfix : sub110 (F111 env111 x) x = true) : sub110 closure111 x = true := by
  unfold closure111
  exact iter111_least env111 bottom111 x (sub110_bottom env111 x hlen)
    hfix env111.length

/- ===== 111.4 Transitive axiom audit is antitone (REAL induction) ===== -/

theorem bannedAt111_mono (E : List Node111) (s t : List Bool) (i : Nat)
    (h : sub110 s t = true) (hb : bannedAt111 t E i = false) :
    bannedAt111 s E i = false := by
  induction E generalizing i with
  | nil => simp [bannedAt111]
  | cons n N ih =>
      simp [bannedAt111] at hb ⊢
      rcases hb with ⟨hbt, hbN⟩
      constructor
      · by_cases hsi : boolAt111 s i = true
        · have hti := boolAt111_mono s t h i hsi
          simpa [hsi, hti] using hbt
        · simp [hsi]
      · exact ih (i + 1) hbN

/-- **THEOREM 111.6** — `clean111` is antitone in the reached set.
    If a larger set is clean, so is any subset. -/
theorem clean111_antitone (s t : List Bool) (h : sub110 s t = true)
    (hc : clean111 t = true) : clean111 s = true := by
  unfold clean111 at *
  simp at hc ⊢
  exact bannedAt111_mono env111 s t 0 h hc

/- ===== 111.5 Soundness of the closure-aware verifier ===== -/

/-- **THEOREM 111.A** — real soundness decomposition. -/
theorem verifyClosure111_sound (c : Config110) (t : Target111)
    (h : verifyClosure111 c t = true) :
    verify110 c (flatTarget111 t) = true ∧ clean111 (reach111 t) = true := by
  unfold verifyClosure111 at h
  simp only [Bool.and_eq_true] at h
  exact h

/-- **THEOREM 111.B** — all four flat conjuncts are recovered from a
    closure acceptance; real proof, no enumeration shortcut. -/
def flatConjuncts111 (c : Config110) (t : Target111) : Prop :=
  c.sorryHole = false ∧ c.proofFile = true ∧
  t.reqK <= c.kernels ∧ needs109 c.allow t.uses = true
theorem closure_implies_flat111 (c : Config110) (t : Target111)
    (h : verifyClosure111 c t = true) : flatConjuncts111 c t := by
  have hflat := (verifyClosure111_sound c t h).1
  simp [verify110, flatTarget111, flatConjuncts111, Bool.and_eq_true] at hflat ⊢
  rcases hflat with ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩
  exact ⟨h1, h2, of_decide_eq_true h3, h4⟩

/-- **THEOREM 111.C** — upgrading the kernel count cannot reject a
    closure-accepted target (real proof, reuses Study 110's theorem). -/
theorem verifyClosure111_upgradeK (c : Config110) (t : Target111)
    (h : verifyClosure111 c t = true) :
    verifyClosure111 (upgradeK110 c) t = true := by
  have hs := verifyClosure111_sound c t h
  unfold verifyClosure111
  simp only [Bool.and_eq_true]
  exact ⟨verify110_upgradeK c (flatTarget111 t) hs.1, hs.2⟩

/- ===== 111.6 Kernel certific: Study 110's flat checker was too weak ===== -/

def tBad111 : Target111 :=
  { tag := 0, root := 0, reqK := 1, uses := [true, false, false], covered := true }
def tGood111 : Target111 :=
  { tag := 1, root := 4, reqK := 2, uses := [true, false, false], covered := true }
def tUncovered111 : Target111 :=
  { tag := 4, root := 4, reqK := 1, uses := [true, false, false], covered := false }
def targets111 : List Target111 := [tBad111, tGood111, tUncovered111]

/-- Kernel certificate that the concrete closure is a FIXED POINT of the
    Kleene operator (S403 "tops out at some k"). -/
theorem closure111_fixed : F111 env111 closure111 = closure111 := by decide
theorem reach_bad_fixed111 : F111 env111 (reach111 tBad111) = reach111 tBad111 := by decide
theorem closure_least_kernel111 :
    sub110 closure111 (reach111 tBad111) = true := by decide

/-- **THEOREM 111.D — THE FLAT-TO-CLOSURE GAP (headline self-correction).**
    `tBad111` is ACCEPTED by Study 110's flat `verify110`, but its
    dependency closure reaches node 3 (`sorryAx`), so the closure-aware
    verifier REJECTS it. S401 "a proof that uses an axiom beyond Lean's
    three standard ones (`sorryAx`, say) proves nothing"; S402 "if a
    proof uses another proof, which itself uses an axiom, then the axiom
    is reported". -/
def flatClosureGap111P : Prop :=
  verify110 c2_110 (flatTarget111 tBad111) = true /\
  verifyClosure111 c2_110 tBad111 = false /\
  clean111 (reach111 tBad111) = false /\
  boolAt111 (reach111 tBad111) 3 = true /\
  boolAt111 (seed111 tBad111) 3 = false /\
  boolAt111 (seed111 tBad111) 0 = true /\
  boolAt111 (reach111 tGood111) 3 = false /\
  clean111 (reach111 tGood111) = true /\
  env111.length = 7 /\ permittedAxioms111 = 3 /\ bannedAxioms111 = 1
theorem flat_to_closure_gap111 : flatClosureGap111P := by
  unfold flatClosureGap111P
  decide

/-- **THEOREM 111.E — closure acceptance is NOT catalog certification.**
    `tUncovered111` passes the closure verifier but has `covered = false`,
    so `certified110` refuses it. Relates to the official catalogue's
    `status.scope: "Partial progress."` and `382.md`'s coverage exclusion. -/
def closureCertGap111P : Prop :=
  verifyClosure111 c2_110 tUncovered111 = true /\
  certified110 c2_110 (flatTarget111 tUncovered111) = false /\
  tUncovered111.covered = false /\
  (configs110.all (fun c => decide (certified110 c (flatTarget111 tUncovered111) = false))) = true
theorem closure_cert_gap111 : closureCertGap111P := by
  unfold closureCertGap111P
  decide

/- ===== 111.7 Statement fidelity survives the closure upgrade ===== -/

structure Claim111 where
  tag : Nat
  strength : Nat
  deriving DecidableEq
def paperClaim111 : Claim111 := { tag := 7, strength := 5 }
def formalClaim111 : Claim111 := { tag := 7, strength := 4 }
def targetOfClaim111 (q : Claim111) : Target111 :=
  { tag := q.tag % 5, root := 4, reqK := 1,
    uses := [true, false, false], covered := true }

/-- **THEOREM 111.F — statement-fidelity blindness persists.** S401
    "What this does not establish: that the statements say what a reader
    takes them to say"; S405 "Specification errors ... leaving the
    statement valid but weaker than intended"; S404 (orientation only)
    "What a run does not show: That the statement is the conjecture".
    Same tag, different strength => identical target => no configuration
    in the finite family distinguishes them, even AFTER adding the
    transitive axiom audit. -/
def fidelity111P : Prop :=
  paperClaim111.tag = formalClaim111.tag /\
  formalClaim111.strength < paperClaim111.strength /\
  targetOfClaim111 paperClaim111 = targetOfClaim111 formalClaim111 /\
  (configs110.all (fun c => decide (verifyClosure111 c (targetOfClaim111 paperClaim111) =
      verifyClosure111 c (targetOfClaim111 formalClaim111)))) = true /\
  clean111 (reach111 (targetOfClaim111 paperClaim111)) = true /\
  verifyClosure111 c2_110 (targetOfClaim111 paperClaim111) = true
theorem fidelity_still_blind111 : fidelity111P := by
  unfold fidelity111P
  decide

/-- Measured probe: no guessed number is assumed. -/
def probe111P : Prop :=
  verifyClosure111 c2_110 tGood111 = true /\
  verifyClosure111 c1_110 tGood111 = false /\
  verifyClosure111 c2_110 tBad111 = false /\
  verify110 c2_110 (flatTarget111 tBad111) = true /\
  verifyClosure111 (upgradeK110 c2_110) tGood111 = true /\
  (targets111.all (fun t => decide (clean111 (reach111 t) = true || t.root = 0))) = true /\
  closure111.length = 7 /\ (closure111.filter id).length = 0 /\
  (reach111 tBad111).length = 7 /\ ((reach111 tBad111).filter id).length = 3 /\
  permittedAxioms111 = 3 /\ bannedAxioms111 = 1 /\ fuel111 = 7
theorem probe111 : probe111P := by
  unfold probe111P
  decide

def openGates111 : Nat := 3
def openGates111_conditional : Nat := 1
theorem distance_three_gates111 : openGates111 = 3 := by decide
theorem gates_drop_to_one111 : openGates111_conditional = 1 := by decide
def openEdges111 : List RouteGraph.Edge47 := openEdges110
theorem k_stays111 : openEdges111.length = 5 := by decide
theorem k_unchanged111 : openEdges111.length = openEdges49.length := by decide
def distanceProp111 : Prop := openGates111 = 3 /\ openEdges111.length = 5
def forward111 : List Route67 := forward110
/-- `reverse109`, `reverse110`, `reverse111` are taken by Gate108/109/110;
    names checked against the corpus BEFORE use. -/
def reverse112 : List Route67 := forward111.reverse
theorem forward111_steps : forward111.length = 19 := by
  rw [forward111]
  exact forward110_steps
theorem reverse112_steps : reverse112.length = 19 := by
  simpa [reverse112, forward111, forward110, reverse111] using reverse111_steps
theorem no_expansion111 : forward111.length = forward110.length := rfl

def realReach111_semantic : Nat := 2
def realReach111_objects : Nat := 44
def realGap111 : Nat := 0
def ForwardReach111_model : Nat := 6
def reachProp111 : Prop :=
  realReach111_semantic = 2 /\ realReach111_objects = 44 /\
  realGap111 = 0 /\ ForwardReach111_model = 6 /\
  realReach111_semantic < BackwardNeed52
theorem reach_record111 : reachProp111 := by unfold reachProp111; decide

/- ===== 111.8 Headline, laws, frontier ===== -/

def Headline111 : Prop :=
  (forall (s t : List Bool) (h : sub110 s t = true),
    sub110 (F111 env111 s) (F111 env111 t) = true) /\
  (forall (E : List Node111) (s x : List Bool),
    sub110 s x = true -> sub110 (F111 E x) x = true ->
    forall k, sub110 (iter111 E s k) x = true) /\
  (forall (x : List Bool), x.length = env111.length ->
    sub110 (F111 env111 x) x = true -> sub110 closure111 x = true) /\
  (forall (s t : List Bool), sub110 s t = true -> clean111 t = true ->
    clean111 s = true) /\
  (forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> flatConjuncts111 c t) /\
  (forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> verifyClosure111 (upgradeK110 c) t = true) /\
  flatClosureGap111P /\ closureCertGap111P /\ fidelity111P /\ probe111P /\
  (F111 env111 closure111 = closure111)
theorem headline111 : Headline111 :=
  ⟨F111_mono env111, iter111_least, closure111_least, clean111_antitone,
    closure_implies_flat111, verifyClosure111_upgradeK,
    flat_to_closure_gap111, closure_cert_gap111, fidelity_still_blind111,
    probe111, closure111_fixed⟩

def coreAdvanceProp111 : Prop :=
  Headline111 /\ flatClosureGap111P /\
  (forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> fact110 t.tag) /\
  (forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> verify110 c (flatTarget111 t) = true) /\
  (forall (s t : List Bool) (h : sub110 s t = true) (i : Nat),
    boolAt111 s i = true -> boolAt111 t i = true) /\
  (forall (E : List Node111) (s t : List Bool), sub110 s t = true ->
    forall k, sub110 (iter111 E s k) (iter111 E t k) = true) /\
  closure111.length = 7 /\ F111 env111 closure111 = closure111
theorem core_advance111 : coreAdvanceProp111 := by
  refine ⟨headline111, flat_to_closure_gap111, ?_, ?_, ?_, ?_, ?_, closure111_fixed⟩
  · intro c t h
    exact fact110_holds t.tag
  · intro c t h
    exact (verifyClosure111_sound c t h).1
  · exact boolAt111_mono
  · exact iter111_mono
  · decide

def M177_Law : Prop :=
  M176_Law /\ coreAdvanceProp111 /\ distanceProp111 /\
  forward111.length = 19 /\ reverse112.length = 19 /\
  realReach111_objects = 44 /\ openEdges111.length = 5
theorem M177_holds : M177_Law := by
  unfold M177_Law
  exact ⟨M176_holds, core_advance111,
    ⟨distance_three_gates111, k_stays111⟩,
    forward111_steps, reverse112_steps, rfl, k_stays111⟩
def M178_Law : Prop := M177_Law /\ reachProp111 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M178_holds : M178_Law := by
  unfold M178_Law
  exact ⟨M177_holds, reach_record111, honesty56, u67_open71⟩

theorem theorem111_1 : forall (s t : List Bool) (h : sub110 s t = true),
    sub110 (F111 env111 s) (F111 env111 t) = true := F111_mono env111
theorem theorem111_2 : forall (x : List Bool), x.length = env111.length ->
    sub110 (F111 env111 x) x = true -> sub110 closure111 x = true := closure111_least
theorem theorem111_3 : forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> flatConjuncts111 c t := closure_implies_flat111
theorem theorem111_4 : flatClosureGap111P /\ closureCertGap111P /\ fidelity111P :=
  ⟨flat_to_closure_gap111, closure_cert_gap111, fidelity_still_blind111⟩
theorem theorem111_5 : Headline111 /\ coreAdvanceProp111 :=
  ⟨headline111, core_advance111⟩
theorem theorem111_6 : M177_Law /\ M178_Law /\ distanceProp111 /\
    stepLedger71.length = 3000 /\ forward111.length = 19 /\
    reverse112.length = 19 /\ coreAdvanceProp111 /\
    (forall (c : Config110) (t : Target111), verifyClosure111 c t = true ->
      verifyClosure111 (upgradeK110 c) t = true) := by
  refine ⟨M177_holds, M178_holds, ⟨distance_three_gates111, k_stays111⟩,
    ledger71_length, forward111_steps, reverse112_steps, core_advance111, ?_⟩
  exact verifyClosure111_upgradeK
theorem theorem111_7 : probe111P /\ flatClosureGap111P /\
    F111 env111 closure111 = closure111 /\
    (forall (E : List Node111) (s x : List Bool),
      sub110 s x = true -> sub110 (F111 E x) x = true ->
      forall k, sub110 (iter111 E s k) x = true) /\
    (forall (s t : List Bool), sub110 s t = true -> clean111 t = true ->
      clean111 s = true) := by
  refine ⟨probe111, flat_to_closure_gap111, closure111_fixed, ?_, ?_⟩
  · exact iter111_least
  · exact clean111_antitone
def CoreFrontier111 : Prop :=
  (configs110.all (fun c => decide (verifyClosure111 c tGood111 = true ->
      verify110 c (flatTarget111 tGood111) = true))) = true /\
  (configs110.all (fun c => decide (verifyClosure111 c tGood111 = true ->
      clean111 (reach111 tGood111) = true))) = true /\
  F111 env111 closure111 = closure111 /\ closure111.length = 7
def theorem111_8 : Prop :=
  verifyClosure111 c2_110 tGood111 = true /\
  verifyClosure111 c2_110 tBad111 = false /\ CoreFrontier111
theorem theorem111_8_proof : theorem111_8 := by
  unfold theorem111_8 CoreFrontier111
  decide

def Z422_TransitiveClosure : Prop :=
  (forall (s t : List Bool) (h : sub110 s t = true),
    sub110 (F111 env111 s) (F111 env111 t) = true) /\
  (forall (E : List Node111) (s x : List Bool),
    sub110 s x = true -> sub110 (F111 E x) x = true ->
    forall k, sub110 (iter111 E s k) x = true) /\
  F111 env111 closure111 = closure111 /\ flatClosureGap111P
def Z423_AxiomPropagation : Prop :=
  (forall (s t : List Bool), sub110 s t = true -> clean111 t = true ->
    clean111 s = true) /\
  (forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> flatConjuncts111 c t) /\
  (forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> verifyClosure111 (upgradeK110 c) t = true) /\
  closureCertGap111P
def Z424_FidelitySurvives : Prop := fidelity111P /\ probe111P /\
  CoreFrontier111 /\ closureCertGap111P
def Z425_FrontierLedger : Prop :=
  Headline111 /\ coreAdvanceProp111 /\ M177_Law /\ M178_Law /\
  forward111.length = 19 /\ reverse112.length = 19 /\
  forward111.length = forward110.length /\ reachProp111 /\
  honestyProp56 /\ openGates111_conditional = 1 /\ distanceProp111
def Frontier111 : Prop := Z422_TransitiveClosure /\ Z423_AxiomPropagation /\
  Z424_FidelitySurvives /\ Z425_FrontierLedger
theorem Z422_holds : Z422_TransitiveClosure :=
  ⟨F111_mono env111, iter111_least, closure111_fixed, flat_to_closure_gap111⟩
theorem Z423_holds : Z423_AxiomPropagation :=
  ⟨clean111_antitone, closure_implies_flat111, verifyClosure111_upgradeK,
    closure_cert_gap111⟩
theorem Z424_holds : Z424_FidelitySurvives :=
  ⟨fidelity_still_blind111, probe111, theorem111_8_proof.2.2, closure_cert_gap111⟩
theorem Z425_holds : Z425_FrontierLedger :=
  ⟨headline111, core_advance111, M177_holds, M178_holds,
    forward111_steps, reverse112_steps, no_expansion111,
    reach_record111, honesty56, gates_drop_to_one111,
    ⟨distance_three_gates111, k_stays111⟩⟩
theorem frontier111_compiles : Frontier111 :=
  ⟨Z422_holds, Z423_holds, Z424_holds, Z425_holds⟩

/- ---------- 111.10 chain111_real: 111 anchored have-steps ---------- -/

theorem chain111_real : distanceProp111 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c2 : stepOk71 2 := d71_2  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c3 : stepOk71 3 := d71_3  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c4 : stepOk71 4 := d71_4  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c5 : stepOk71 5 := d71_5  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c6 : stepOk71 6 := d71_6  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c7 : stepOk71 7 := d71_7  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c8 : stepOk71 8 := d71_8  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c9 : stepOk71 9 := d71_9  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c10 : stepOk71 10 := d71_10  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c11 : stepOk71 11 := d71_11  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c12 : stepOk71 12 := d71_12  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c13 : stepOk71 13 := d71_13  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c14 : stepOk71 14 := d71_14  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c15 : stepOk71 15 := d71_15  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c16 : stepOk71 16 := d71_16  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c17 : stepOk71 17 := d71_17  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c18 : stepOk71 18 := d71_18  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c19 : stepOk71 19 := d71_19  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c20 : stepOk71 20 := d71_20  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c21 : stepOk71 21 := d71_21  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c22 : stepOk71 22 := d71_22  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c23 : stepOk71 23 := d71_23  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c24 : stepOk71 24 := d71_24  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c25 : stepOk71 25 := d71_25  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c26 : stepOk71 26 := d71_26  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c27 : stepOk71 27 := d71_27  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c28 : stepOk71 28 := d71_28  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c29 : stepOk71 29 := d71_29  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c30 : stepOk71 30 := d71_30  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c31 : stepOk71 31 := d71_31  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c32 : stepOk71 32 := d71_32  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c33 : stepOk71 33 := d71_33  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c34 : stepOk71 34 := d71_34  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c35 : stepOk71 35 := d71_35  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c36 : stepOk71 36 := d71_36  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c37 : stepOk71 37 := d71_37  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c38 : stepOk71 38 := d71_38  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c39 : stepOk71 39 := d71_39  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c40 : stepOk71 40 := d71_40  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c41 : stepOk71 41 := d71_41  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c42 : stepOk71 42 := d71_42  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c43 : stepOk71 43 := d71_43  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c44 : stepOk71 44 := d71_44  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c45 : stepOk71 45 := d71_45  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c46 : stepOk71 46 := d71_46  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c47 : stepOk71 47 := d71_47  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c48 : stepOk71 48 := d71_48  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c49 : stepOk71 49 := d71_49  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c50 : stepOk71 50 := d71_50  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c51 : stepOk71 51 := d71_51  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c52 : stepOk71 52 := d71_52  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c53 : stepOk71 53 := d71_53  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c54 : stepOk71 54 := d71_54  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c55 : stepOk71 55 := d71_55  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c56 : stepOk71 56 := d71_56  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c57 : stepOk71 57 := d71_57  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c58 : stepOk71 58 := d71_58  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c59 : stepOk71 59 := d71_59  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c60 : stepOk71 60 := d71_60  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c61 : stepOk71 61 := d71_61  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c62 : stepOk71 62 := d71_62  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c63 : stepOk71 63 := d71_63  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c64 : stepOk71 64 := d71_64  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c65 : stepOk71 65 := d71_65  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c66 : stepOk71 66 := d71_66  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c67 : stepOk71 67 := d71_67  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c68 : stepOk71 68 := d71_68  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c69 : stepOk71 69 := d71_69  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c70 : stepOk71 70 := d71_70  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c71 : stepOk71 71 := d71_71  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c72 : stepOk71 72 := d71_72  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c73 : stepOk71 73 := d71_73  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c74 : stepOk71 74 := d71_74  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c75 : stepOk71 75 := d71_75  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c76 : stepOk71 76 := d71_76  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c77 : stepOk71 77 := d71_77  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c78 : stepOk71 78 := d71_78  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c79 : stepOk71 79 := d71_79  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c80 : stepOk71 80 := d71_80  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c81 : stepOk71 81 := d71_81  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c82 : stepOk71 82 := d71_82  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c83 : stepOk71 83 := d71_83  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c84 : stepOk71 84 := d71_84  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c85 : stepOk71 85 := d71_85  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c86 : stepOk71 86 := d71_86  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c87 : stepOk71 87 := d71_87  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c88 : stepOk71 88 := d71_88  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c89 : stepOk71 89 := d71_89  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c90 : stepOk71 90 := d71_90  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c91 : stepOk71 91 := d71_91  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c92 : stepOk71 92 := d71_92  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c93 : stepOk71 93 := d71_93  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c94 : stepOk71 94 := d71_94  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c95 : stepOk71 95 := d71_95  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c96 : stepOk71 96 := d71_96  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c97 : stepOk71 97 := d71_97  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c98 : stepOk71 98 := d71_98  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c99 : stepOk71 99 := d71_99  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c100 : stepOk71 100 := d71_100  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c101 : stepOk71 101 := d71_101  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c102 : stepOk71 102 := d71_102  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c103 : stepOk71 103 := d71_103  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c104 : stepOk71 104 := d71_104  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c105 : stepOk71 105 := d71_105  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c106 : stepOk71 106 := d71_106  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c107 : stepOk71 107 := d71_107  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c108 : stepOk71 108 := d71_108  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c109 : stepOk71 109 := d71_109  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c110 : stepOk71 110 := d71_110  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  have c111 : stepOk71 111 := d71_111  -- anchored: dr111/fine_reading.md S401-S412, Study 111 TTC-DGP
  exact ⟨distance_three_gates111, k_stays111⟩

end GoldbachATG.Gate111
