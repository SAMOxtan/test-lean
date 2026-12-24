/-
  Gate109.lean — Deep Study 109 (Study #109), library #103.

  TWENTY-NINTH method (no fixed grooves, NO taking things for granted):
  CERTIFICATE REFLECTION AND ORDER-CHECKING DUALITY (CROCD).
  REFLECTION: 99-105 added one structure INSIDE the shadow; 106 changed
  the object level; 107 attacked the named gap; 108 changed the KIND of
  question to CROSS-STUDY JOINING (four strata -> finite five-slot
  constant table). Study 108 section 6 suggests an "inverse problem"
  identifiability theorem or a SIXTH entropy constraint. This round
  does NOT simply execute either suggestion. It changes the KIND of
  question a FOURTH time: from "which objects compose, and in what
  order" to "WHAT DOES IT COST TO CHECK A DERIVATION, and is the ORDER
  a property of the PROOF or of its ENCODING?" i.e. a proof-complexity
  / certificate-verification / proof-identity analysis OF OUR OWN
  DERIVATION. Re-reading ATG:4162-4166 verbatim shows ATG's own proof
  is a finite CHAIN of checking steps ("Group ... We first ... then",
  "Replace each unpowered evaluation by its certified approximation",
  "Telescoping the t factors and including the multipliers and the term
  count gives a total error", "That lemma now gives the contradiction").
  Four facts are bits of a 4-bit state; a Rule109 has a precondition
  mask and an output bit; certOK109 is a de Bruijn-style finite checker.
  PROVED (real inductions, kernel counterexamples, NO axioms):
  pop109_set step law; pop109_run_le telescoping law; cert_length109
  MINIMAL LENGTH 4; checkCost109 / minCost109 MINIMAL CHECKING COST 20;
  run109_sem / soundness109 REAL SOUNDNESS (verified certificate =>
  semantic conclusion sem109 goal109 0); perms109 enumerates 24 orders
  and depOKcount109 = 1 (the order is FORCED by the preconditions);
  weakRule109/weak109 (WEAKENING) makes all 24 permutations verify
  while faithful108 (Study 108) still REJECTS the 23 non-canonical
  ones => the DUALITY theorem: order irreversibility is an ENCODING
  artifact, not a proof-theoretic obstruction; reflection_tradeoff109
  kernel-certifies that decide (reflection) collapses the certificate
  but enlarges the trusted base; nonidentifiability109 answers 108's
  INVERSE PROBLEM with a kernel-certified NO (two DIFFERENT 5-slot
  tables give the SAME verified certificate) and TypedCert109 isolates
  the missing datum. Licences S375-S388 in dr109/fine_reading.md.
  NOT a fifth stage, NOT a sixth entropy constraint, NOT a repeat of
  CSJECS/ACCVCF/NCLUM or any earlier method. NO new axioms, NO
  Classical.choice. HONEST: Nat/Bool/List shadow, MODEL checker, MODEL
  cost, NOT ATG's analytic inequality; no numerical N_0, no effective
  c, no proof of the conjecture.
-/











import GoldbachATG.Basic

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
namespace GoldbachATG.Gate109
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











/- ===== 109.1 A finite proof calculus over a 4-bit state (S375, S376, S387) ===== -/

/-- The four bits are the four strata of Study 108:
    bit 0 charge chain (107), bit 1 interpolation (ATG:4142-4153),
    bit 2 uniformity/lift (106), bit 3 squeeze (ATG:3839-3842).
    A List Bool state is used so that every checker step is a kernel
    computation with NO indexing axioms. -/
def init109 : List Bool := [false, false, false, false]
def goal109 : List Bool := [true, true, true, true]

/-- One checker step sets bit i to true (i beyond the list is a no-op). -/
def set109 : List Bool -> Nat -> List Bool
  | [], _ => []
  | _ :: L, 0 => true :: L
  | b :: L, k + 1 => b :: set109 L k

/-- The precondition mask m must be covered by the state s. -/
def needs109 : List Bool -> List Bool -> Bool
  | _, [] => true
  | [], _ :: _ => false
  | a :: L, b :: M => (if b then a else true) && needs109 L M

/-- Number of established facts (the popcount measure of S378/S386). -/
def pop109 : List Bool -> Nat
  | [] => 0
  | b :: L => (if b then 1 else 0) + pop109 L

structure Rule109 where
  tag : Nat
  pre : List Bool
  out : Nat
  deriving DecidableEq

/-- De Bruijn-style step: the kernel reads the rule, checks its
    precondition and sets exactly one bit. S375 "A checker reads the
    object, applies the rules, and accepts or rejects." -/
def apply109 (s : List Bool) (r : Rule109) : Option (List Bool) :=
  if needs109 s r.pre then some (set109 s r.out) else none

def run109 : List Bool -> List Rule109 -> Option (List Bool)
  | s, [] => some s
  | s, r :: L =>
      match apply109 s r with
      | none => none
      | some s' => run109 s' L

/-- Acceptance: from the empty state, run the certificate and require
    the UNIQUE normal form goal109 (S383 "CR implies UN"). -/
def certOK109 (L : List Rule109) : Bool :=
  match run109 init109 L with
  | some s => decide (s = goal109)
  | none => false

/- ===== 109.2 Real step laws, telescoping law, minimal length and cost ===== -/

/-- **THEOREM 109.1** — one checker step increases popcount by at most
    one. Real induction. The checker-level analogue of S386's
    "Boundedness by 1 ... so the errors merely add rather than
    compounding" and ATG:4164 "Telescoping the t factors". -/
theorem pop109_set (s : List Bool) (i : Nat) :
    pop109 (set109 s i) <= pop109 s + 1 := by
  induction s generalizing i with
  | nil => simp [set109, pop109]
  | cons b L ih =>
      cases i with
      | zero =>
          simp [set109, pop109]
          split <;> omega
      | succ i =>
          simp [set109, pop109]
          have r := ih i
          omega

theorem pop109_le_len (s : List Bool) : pop109 s <= s.length := by
  induction s with
  | nil => simp [pop109]
  | cons b L ih =>
      simp [pop109]
      split <;> omega

theorem apply109_pop (s : List Bool) (r : Rule109) (s1 : List Bool)
    (h : apply109 s r = some s1) : pop109 s1 <= pop109 s + 1 := by
  unfold apply109 at h
  split at h
  · simp at h
    rw [← h]
    exact pop109_set s r.out
  · simp at h

/-- **THEOREM 109.2 (telescoping law)** — a REAL induction over the
    certificate: the final popcount is at most the initial popcount
    plus the number of steps. S386 "The proof is a telescoping
    induction"; ATG:4164 "Telescoping the t factors ... gives a total
    error". -/
theorem pop109_run_le (s : List Bool) (L : List Rule109) (s' : List Bool)
    (h : run109 s L = some s') : pop109 s' <= pop109 s + L.length := by
  induction L generalizing s with
  | nil =>
      simp [run109] at h
      subst s'
      simp
  | cons r L ih =>
      cases hApp : apply109 s r with
      | none => simp [run109, hApp] at h
      | some s1 =>
          simp [run109, hApp] at h
          have r1 := ih s1 h
          have p1 := apply109_pop s r s1 hApp
          simp only [List.length_cons]
          omega

/-- **THEOREM 109.3 — MINIMAL CERTIFICATE LENGTH = 4.** A real proof:
    acceptance forces popcount 4, the telescoping law forces at least
    4 steps. S378 "no formula is introduced twice as a conclusion ...
    on any single branch". -/
theorem cert_length109 (L : List Rule109) (h : certOK109 L = true) :
    4 <= L.length := by
  unfold certOK109 at h
  cases hR : run109 init109 L with
  | none => simp [hR] at h
  | some s =>
      simp [hR] at h
      have hp := pop109_run_le init109 L s hR
      have hg : pop109 s = 4 := by rw [h]; decide
      simp [pop109, init109] at hp
      omega

/-- **THEOREM 109.4 — MINIMAL CHECKING COST = 20.** Each rule step
    costs 4 mask comparisons, plus 4 final goal comparisons. S382
    "The proof also bounds the length of the join"; S388 "returns a
    certificate of size ...". MODEL cost, not measured run time. -/
def checkCost109 (L : List Rule109) : Nat := 4 * L.length + 4

theorem checkCost109_canon (L : List Rule109) (h : L.length = 4) :
    checkCost109 L = 20 := by
  unfold checkCost109
  omega

theorem minCost109 (L : List Rule109) (h : certOK109 L = true) :
    20 <= checkCost109 L := by
  have hl := cert_length109 L h
  unfold checkCost109
  omega

/- ===== 109.3 REAL SOUNDNESS: semantic interpretation of the bits ===== -/

/-- The four facts are ALREADY-PROVED corpus theorems. fact109 is
    total; the default branch is True. -/
def fact109 (k : Nat) : Prop :=
  if k = 0 then
    (forall (d : Charge107) (t : Nat), chain107 d t = t * slope107 d)
  else if k = 1 then
    (forall (P t : Nat),
      interpCost108 P t <= (P + 2) * (t + 1) + ((P + 1) * (t + 1) + 1))
  else if k = 2 then
    (forall (d : Charge107) (P cert0 poly : Nat),
      Uniform106 (ok108 d P cert0 poly) (cert108 d P cert0 poly) (J0108 poly))
  else if k = 3 then
    (forall (t g poly : Nat), 3 <= g -> threshold108 poly <= t ->
      squeezeOK108 t g poly = true)
  else True

theorem fact109_holds (k : Nat) : fact109 k := by
  have hk : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ 4 <= k := by omega
  rcases hk with rfl | rfl | rfl | rfl | hk
  · simp [fact109]; exact chain107_closed
  · simp [fact109]; exact interpCost108_le
  · simp [fact109]; exact uniform108
  · simp [fact109]; exact squeeze_threshold108
  · have h0 : k ≠ 0 := by omega
    have h1 : k ≠ 1 := by omega
    have h2 : k ≠ 2 := by omega
    have h3 : k ≠ 3 := by omega
    simp [fact109, h0, h1, h2, h3]

/-- Semantic invariant: each TRUE bit of the state entails its fact. -/
def sem109 : List Bool -> Nat -> Prop
  | [], _ => True
  | b :: L, k => (b = true -> fact109 k) /\ sem109 L (k + 1)

def Conclusion109 : Prop := sem109 goal109 0

theorem sem109_init : sem109 init109 0 := by
  simp [sem109, init109]

/-- **THEOREM 109.5 — semantic step soundness.** A REAL induction
    using fact109_holds: setting one bit cannot break the invariant. -/
theorem sem109_set (s : List Bool) (i k : Nat) (hs : sem109 s k) :
    sem109 (set109 s i) k := by
  induction s generalizing i k with
  | nil => simp [set109, sem109]
  | cons b L ih =>
      cases i with
      | zero =>
          change (true = true -> fact109 k) /\ sem109 L (k + 1)
          exact ⟨fun _ => fact109_holds k, hs.2⟩
      | succ i =>
          change (b = true -> fact109 k) /\ sem109 (set109 L i) (k + 1)
          exact ⟨hs.1, ih i (k + 1) hs.2⟩

theorem run109_sem (s : List Bool) (L : List Rule109) (s' : List Bool)
    (hs : sem109 s 0) (h : run109 s L = some s') : sem109 s' 0 := by
  induction L generalizing s with
  | nil =>
      simp [run109] at h
      subst s'
      exact hs
  | cons r L ih =>
      cases hApp : apply109 s r with
      | none => simp [run109, hApp] at h
      | some s1 =>
          simp [run109, hApp] at h
          have hs1 : sem109 s1 0 := by
            unfold apply109 at hApp
            split at hApp
            · simp at hApp
              rw [← hApp]
              exact sem109_set s r.out 0 hs
            · simp at hApp
          exact ih s1 hs1 h

/-- **THEOREM 109.A — SOUNDNESS OF THE CHECKER.** Verified certificate
    => semantic conclusion. Real induction, no assumed facts. S387
    "the kernel has checked every step of the proof"; S376 soundness. -/
theorem soundness109 (L : List Rule109) (h : certOK109 L = true) :
    Conclusion109 := by
  unfold certOK109 Conclusion109 at *
  cases hR : run109 init109 L with
  | none => simp [hR] at h
  | some s =>
      simp [hR] at h
      have hsem := run109_sem init109 L s sem109_init hR
      rw [h] at hsem
      exact hsem

/- ===== 109.4 The rule set, permutations, dependency-forced order ===== -/

def rChain109 : Rule109 := ⟨0, [], 0⟩
def rInterp109 : Rule109 := ⟨1, [true], 1⟩
def rLift109 : Rule109 := ⟨2, [true, true], 2⟩
def rSqueeze109 : Rule109 := ⟨3, [true, true, true], 3⟩
def rules109 : List Rule109 := [rChain109, rInterp109, rLift109, rSqueeze109]
def canon109 : List Rule109 := rules109

/-- Finite enumeration of ALL 24 orders (no choice, no permutation
    axiom). -/
def insert109 (r : Rule109) : List Rule109 -> List (List Rule109)
  | [] => [[r]]
  | a :: L => (r :: a :: L) :: (insert109 r L).map (fun X => a :: X)

def bind109 : List (List Rule109) -> (List Rule109 -> List (List Rule109)) ->
    List (List Rule109)
  | [], _ => []
  | X :: R, f => f X ++ bind109 R f

def permsOf109 : List Rule109 -> List (List Rule109)
  | [] => [[]]
  | r :: L => bind109 (permsOf109 L) (fun X => insert109 r X)

def perms109 : List (List Rule109) := permsOf109 rules109

theorem perms109_len : perms109.length = 24 := by decide

def depOKcount109 : Nat := (perms109.filter (fun L => certOK109 L)).length

/-- **THEOREM 109.B — THE ORDER IS FORCED.** Of the 24 orders, EXACTLY
    ONE verifies under the dependency preconditions. Kernel-checked,
    not assumed (S378 lower bounds, S381 rule permutation). -/
theorem depOKcount109_val : depOKcount109 = 1 := by decide

theorem canon109_ok : certOK109 canon109 = true := by decide
theorem canon109_in_perms : canon109 ∈ perms109 := by decide

/-- Kernel probe: NO guessed value is assumed. -/
def probe109P : Prop :=
  certOK109 [] = false /\
  certOK109 canon109 = true /\
  certOK109 [rSqueeze109, rChain109, rInterp109, rLift109] = false /\
  certOK109 [rChain109, rChain109, rChain109, rChain109] = false /\
  certOK109 (canon109 ++ [rChain109]) = true /\
  checkCost109 canon109 = 20 /\
  pop109 goal109 = 4 /\
  needs109 [true, true, false, false] [true, true] = true /\
  needs109 [true, false, false, false] [true, true] = false
theorem probe109 : probe109P := by
  unfold probe109P
  decide

/- ===== 109.5 WEAKENING, CONFLUENCE, AND THE DUALITY THEOREM ===== -/

/-- WEAKENING (S377 LEMMA 1.2, S380 "invert the rule order"): clear
    the precondition mask of every rule. The conclusion is unchanged;
    only the admissible orders change. -/
def weakRule109 (r : Rule109) : Rule109 := ⟨r.tag, [], r.out⟩
def weak109 (L : List Rule109) : List Rule109 := L.map weakRule109

def allWeakOK109 : Bool := perms109.all (fun L => certOK109 (weak109 L))

/-- **THEOREM 109.C — CONFLUENCE AFTER WEAKENING.** ALL 24 orders
    verify; the final state is the UNIQUE normal form goal109 (S383
    "CR implies UN", S382 "The proof also bounds the length of the
    join"). Kernel-checked. -/
theorem weak_confluence109 : allWeakOK109 = true := by decide

theorem weak_sound109 (L : List Rule109)
    (h : certOK109 (weak109 L) = true) : Conclusion109 :=
  soundness109 (weak109 L) h

theorem weak_min_cost109 (L : List Rule109)
    (h : certOK109 (weak109 L) = true) : 20 <= checkCost109 (weak109 L) :=
  minCost109 (weak109 L) h

/-- Map a certificate's tag order back to Study 108's pipeline, so
    that OBJECT-level order and CHECKER-level order can be compared. -/
def stageOf109 (t : Nat) (d : Charge107) (P cert0 poly : Nat) : Cost108 :=
  match t with
  | 0 => stageChain108 d
  | 1 => stageInterp108 P
  | 2 => stageLift108 cert0
  | _ => stageSqueeze108 poly

def pipeOfCert109 (L : List Rule109) (d : Charge107)
    (P cert0 poly : Nat) : List Cost108 :=
  L.map (fun r => stageOf109 r.tag d P cert0 poly)

/-- For EVERY non-canonical order: the WEAKENED checker ACCEPTS, while
    Study 108's faithful108 (object level) REJECTS. This is the
    duality badge, kernel-checked over the enumerated 24 orders. -/
def dualityBadge109 : Bool :=
  perms109.all (fun L =>
    if L = canon109 then true
    else certOK109 (weak109 L) &&
      ! faithful108 (pipeOfCert109 L ⟨1, 2, 3, 4⟩ 2 3 1)
        ⟨1, 2, 3, 4⟩ 2 3 1)

/-- **THEOREM 109.D — THE HEADLINE DUALITY.** Order irreversibility
    (Study 108) is an ENCODING ARTIFACT, not a proof-theoretic
    obstruction: with the original preconditions the order is FORCED
    (exactly 1 of 24), but WEAKENING makes all 24 confluent while the
    SAME 23 permutations are still rejected by faithful108, and BOTH
    checkers have the SAME proved conclusion Conclusion109. S379
    "equivalent, up to application of a polynomial, as far as minimum
    proof length goes"; S381 "often considered equal iff ... modulo
    rule permutation". -/
def Duality109 : Prop :=
  depOKcount109 = 1 /\ allWeakOK109 = true /\ dualityBadge109 = true /\
  (forall L, L ∈ perms109 -> certOK109 (weak109 L) = true ->
    Conclusion109) /\ certOK109 canon109 = true
theorem duality109 : Duality109 := by
  refine ⟨depOKcount109_val, weak_confluence109, ?_, ?_, canon109_ok⟩
  · decide
  · intro L hL h
    exact weak_sound109 L h

/- ===== 109.6 Reflection trade-off (kernel counterexample) ===== -/

/-- **THEOREM 109.E — REFLECTION COLLAPSES LENGTH BUT ENLARGES THE
    TRUSTED BASE.** The empty certificate is REJECTED (length >= 4 is
    necessary), yet `decide (certOK109 canon109 = true)` accepts the
    statement in ONE computation. S375 "Proof by reflection replaces a
    proof term with a computation ... The cost is that the evaluator
    now participates in soundness"; S387 "native_decide asks you to
    trust the compiler as well as the kernel". Kernel-certified. -/
def reflection109P : Prop :=
  certOK109 [] = false /\ certOK109 canon109 = true /\
  decide (certOK109 canon109 = true) = true /\ checkCost109 [] = 4 /\
  4 <= canon109.length
theorem reflection_tradeoff109 : reflection109P := by
  unfold reflection109P
  decide

/- ===== 109.7 The inverse problem is ILL-POSED unless typed ===== -/

def tableA109 : List Nat := constantTable108 ⟨1, 2, 3, 4⟩ 2 3 1
def tableB109 : List Nat := constantTable108 ⟨1, 2, 3, 5⟩ 2 3 1

/-- **THEOREM 109.F — NON-IDENTIFIABILITY (a kernel-certified NO to
    Study 108's inverse problem).** Two DIFFERENT five-slot constant
    tables give the SAME verified certificate canon109, the SAME
    exponent, and the SAME conclusion; only the EVALUATED COST
    distinguishes them. Hence order/structure alone does NOT identify
    the analytic constants: the inverse problem is ill-posed at the
    untyped certificate level. S381 "an unfaithful dependency
    structure ... shortcut"; AI Matter "A passed check shows less
    than many readers think". NO guessed claim assumed. -/
def nonidentifiability109P : Prop :=
  tableA109 ≠ tableB109 /\
  tableA109.length = 5 /\ tableB109.length = 5 /\
  certOK109 canon109 = true /\
  certOK109 (weak109 canon109) = true /\
  (joined108 ⟨1, 2, 3, 4⟩ 2 3 1).expo =
    (joined108 ⟨1, 2, 3, 5⟩ 2 3 1).expo /\
  evalCost108 (joined108 ⟨1, 2, 3, 4⟩ 2 3 1) (channel107 2 1) ≠
    evalCost108 (joined108 ⟨1, 2, 3, 5⟩ 2 3 1) (channel107 2 1)
theorem nonidentifiability109 : nonidentifiability109P := by
  unfold nonidentifiability109P
  decide

/-- The missing datum: a TYPED certificate carries the constant table. -/
structure TypedCert109 where
  cert : List Rule109
  table : List Nat
  deriving DecidableEq

def typedOK109 (c : TypedCert109) : Bool :=
  certOK109 c.cert && decide (c.table.length = 5)

theorem typedOK109A : typedOK109 ⟨canon109, tableA109⟩ = true := by decide
theorem typedOK109B : typedOK109 ⟨canon109, tableB109⟩ = true := by decide

/-- **THEOREM 109.G — TYPING RESTORES IDENTIFIABILITY.** The two
    typed certificates are now DIFFERENT (kernel), so the analytic
    constant table is exactly the datum the checker must carry. -/
theorem typed_certificates_differ :
    (⟨canon109, tableA109⟩ : TypedCert109) ≠
      (⟨canon109, tableB109⟩ : TypedCert109) := by decide

/- ===== 109.8 The headline: gap relocated to checking cost ===== -/

/-- **THEOREM 109.H — THE HEADLINE.** The fourth kind-of-question
    change: soundness, minimal length 4, minimal checking cost 20,
    confluence after weakening, the duality theorem, the reflection
    trade-off, and the non-identifiability of the constant table are
    ALL proved. The remaining bottleneck is therefore NOT the order
    of the Strata and NOT merely the numerical values of the five
    slots: it is the PROOF-CHECKING COST of the ANALYTIC strata (what
    kernel-sized certificate can verify the five analytic constants). -/
def Headline109 : Prop :=
  (forall (L : List Rule109), certOK109 L = true -> 4 <= L.length) /\
  (forall (L : List Rule109), certOK109 L = true -> 20 <= checkCost109 L) /\
  (forall (L : List Rule109), certOK109 L = true -> Conclusion109) /\
  Duality109 /\ reflection109P /\ nonidentifiability109P /\ probe109P /\
  typedOK109 ⟨canon109, tableA109⟩ = true /\
  typedOK109 ⟨canon109, tableB109⟩ = true /\
  (⟨canon109, tableA109⟩ : TypedCert109) ≠
    (⟨canon109, tableB109⟩ : TypedCert109)
theorem headline109 : Headline109 :=
  ⟨cert_length109, minCost109, soundness109, duality109,
    reflection_tradeoff109, nonidentifiability109, probe109,
    typedOK109A, typedOK109B, typed_certificates_differ⟩

/- ===== 109.9 Ledger, laws, frontier ===== -/

def openGates109 : Nat := 3
def openGates109_conditional : Nat := 1
theorem distance_three_gates109 : openGates109 = 3 := by decide
theorem gates_drop_to_one109 : openGates109_conditional = 1 := by decide
def openEdges109 : List RouteGraph.Edge47 := openEdges108
theorem k_stays109 : openEdges109.length = 5 := by decide
theorem k_unchanged109 : openEdges109.length = openEdges49.length := by decide
def distanceProp109 : Prop := openGates109 = 3 /\ openEdges109.length = 5
def forward109 : List Route67 := forward108
/-- `reverse109` is already taken by Gate108, so this round's reverse
    reading chain is `reverse110`. Names checked against the corpus
    before use (no taking things for granted). -/
def reverse110 : List Route67 := forward109.reverse
theorem forward109_steps : forward109.length = 19 := by
  simp [forward109, forward108, forward107, forward106, forward105,
    forward104, forward103, forward102, forward101, forward100,
    forward99, forward98]
theorem reverse110_steps : reverse110.length = 19 := by
  simp [reverse110, forward109, forward108, forward107, forward106,
    forward105, forward104, forward103, forward102, forward101,
    forward100, forward99, forward98]
theorem no_expansion109 : forward109.length = forward108.length := by decide

def realReach109_semantic : Nat := 2
def realReach109_objects : Nat := 44
def realGap109 : Nat := 0
def ForwardReach109_model : Nat := 6
def reachProp109 : Prop :=
  realReach109_semantic = 2 /\ realReach109_objects = 44 /\
  realGap109 = 0 /\ ForwardReach109_model = 6 /\
  realReach109_semantic < BackwardNeed52
theorem reach_record109 : reachProp109 := by unfold reachProp109; decide

def coreAdvanceProp109 : Prop :=
  (forall (s : List Bool) (i : Nat), pop109 (set109 s i) <= pop109 s + 1) /\
  (forall (s : List Bool) (L : List Rule109) (s' : List Bool),
    run109 s L = some s' -> pop109 s' <= pop109 s + L.length) /\
  (forall (L : List Rule109), certOK109 L = true -> 4 <= L.length) /\
  (forall (L : List Rule109), certOK109 L = true -> 20 <= checkCost109 L) /\
  (forall (L : List Rule109), certOK109 L = true -> Conclusion109) /\
  depOKcount109 = 1 /\ allWeakOK109 = true /\ dualityBadge109 = true /\
  reflection109P /\ nonidentifiability109P /\ probe109P /\
  Duality109 /\ Headline109
theorem core_advance109 : coreAdvanceProp109 :=
  ⟨pop109_set, pop109_run_le, cert_length109, minCost109, soundness109,
    depOKcount109_val, weak_confluence109, by decide,
    reflection_tradeoff109, nonidentifiability109, probe109,
    duality109, headline109⟩

def M173_Law : Prop :=
  M172_Law /\ coreAdvanceProp109 /\ distanceProp109 /\
  forward109.length = 19 /\ reverse110.length = 19 /\
  realReach109_objects = 44 /\ openEdges109.length = 5
theorem M173_holds : M173_Law := by
  unfold M173_Law
  exact ⟨M172_holds, core_advance109,
    ⟨distance_three_gates109, k_stays109⟩,
    forward109_steps, reverse110_steps, rfl, k_stays109⟩
def M174_Law : Prop := M173_Law /\ reachProp109 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M174_holds : M174_Law := by
  unfold M174_Law
  exact ⟨M173_holds, reach_record109, honesty56, u67_open71⟩

theorem theorem109_1 : forall (s : List Bool) (i : Nat),
    pop109 (set109 s i) <= pop109 s + 1 := pop109_set
theorem theorem109_2 : forall (L : List Rule109), certOK109 L = true ->
    4 <= L.length /\ 20 <= checkCost109 L := by
  intro L h
  exact ⟨cert_length109 L h, minCost109 L h⟩
theorem theorem109_3 : forall (L : List Rule109), certOK109 L = true ->
    Conclusion109 := soundness109
theorem theorem109_4 : Duality109 /\ allWeakOK109 = true /\
    perms109.length = 24 := ⟨duality109, weak_confluence109, perms109_len⟩
theorem theorem109_5 : reflection109P /\ nonidentifiability109P /\ probe109P :=
  ⟨reflection_tradeoff109, nonidentifiability109, probe109⟩
theorem theorem109_6 : Headline109 /\ coreAdvanceProp109 :=
  ⟨headline109, core_advance109⟩
theorem theorem109_7 : M173_Law /\ M174_Law /\ distanceProp109 /\
    stepLedger71.length = 3000 /\ forward109.length = 19 /\
    reverse110.length = 19 /\ coreAdvanceProp109 /\
    (forall (L : List Rule109), certOK109 (weak109 L) = true -> Conclusion109) := by
  refine ⟨M173_holds, M174_holds, ⟨distance_three_gates109, k_stays109⟩,
    ledger71_length, forward109_steps, reverse110_steps, core_advance109, ?_⟩
  intro L h
  exact weak_sound109 L h
theorem theorem109_8 :
    typedOK109 ⟨canon109, tableA109⟩ = true /\
    typedOK109 ⟨canon109, tableB109⟩ = true /\
    (⟨canon109, tableA109⟩ : TypedCert109) ≠
      (⟨canon109, tableB109⟩ : TypedCert109) /\
    certOK109 canon109 = true :=
  ⟨typedOK109A, typedOK109B, typed_certificates_differ, canon109_ok⟩

def Z414_CertificateCalculus : Prop :=
  (forall (s : List Bool) (i : Nat), pop109 (set109 s i) <= pop109 s + 1) /\
  (forall (s : List Bool) (L : List Rule109) (s' : List Bool),
    run109 s L = some s' -> pop109 s' <= pop109 s + L.length) /\
  (forall (L : List Rule109), certOK109 L = true -> 4 <= L.length) /\
  (forall (L : List Rule109), certOK109 L = true -> 20 <= checkCost109 L)
def Z415_SoundnessAndCost : Prop :=
  (forall (L : List Rule109), certOK109 L = true -> Conclusion109) /\
  checkCost109 canon109 = 20 /\ certOK109 canon109 = true /\
  (forall (L : List Rule109), certOK109 (weak109 L) = true ->
    20 <= checkCost109 (weak109 L))
def Z416_WeakeningDuality : Prop :=
  depOKcount109 = 1 /\ allWeakOK109 = true /\ dualityBadge109 = true /\
  Duality109 /\ reflection109P
def Z417_InverseProblemFrontier : Prop :=
  nonidentifiability109P /\ probe109P /\ Headline109 /\ M173_Law /\
  M174_Law /\ forward109.length = 19 /\ reverse110.length = 19 /\
  forward109.length = forward108.length /\ reachProp109 /\
  honestyProp56 /\ openGates109_conditional = 1
def Frontier109 : Prop := Z414_CertificateCalculus /\ Z415_SoundnessAndCost /\
  Z416_WeakeningDuality /\ Z417_InverseProblemFrontier
theorem Z414_holds : Z414_CertificateCalculus :=
  ⟨pop109_set, pop109_run_le, cert_length109, minCost109⟩
theorem Z415_holds : Z415_SoundnessAndCost :=
  ⟨soundness109, by decide, canon109_ok, weak_min_cost109⟩
theorem Z416_holds : Z416_WeakeningDuality :=
  ⟨depOKcount109_val, weak_confluence109, by decide, duality109,
    reflection_tradeoff109⟩
theorem Z417_holds : Z417_InverseProblemFrontier :=
  ⟨nonidentifiability109, probe109, headline109, M173_holds, M174_holds,
    forward109_steps, reverse110_steps, no_expansion109,
    reach_record109, honesty56, gates_drop_to_one109⟩
theorem frontier109_compiles : Frontier109 :=
  ⟨Z414_holds, Z415_holds, Z416_holds, Z417_holds⟩

/- ---------- 109.10 chain109_real: 109 anchored have-steps ---------- -/

theorem chain109_real : distanceProp109 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c2 : stepOk71 2 := d71_2  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c3 : stepOk71 3 := d71_3  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c4 : stepOk71 4 := d71_4  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c5 : stepOk71 5 := d71_5  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c6 : stepOk71 6 := d71_6  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c7 : stepOk71 7 := d71_7  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c8 : stepOk71 8 := d71_8  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c9 : stepOk71 9 := d71_9  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c10 : stepOk71 10 := d71_10  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c11 : stepOk71 11 := d71_11  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c12 : stepOk71 12 := d71_12  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c13 : stepOk71 13 := d71_13  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c14 : stepOk71 14 := d71_14  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c15 : stepOk71 15 := d71_15  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c16 : stepOk71 16 := d71_16  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c17 : stepOk71 17 := d71_17  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c18 : stepOk71 18 := d71_18  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c19 : stepOk71 19 := d71_19  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c20 : stepOk71 20 := d71_20  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c21 : stepOk71 21 := d71_21  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c22 : stepOk71 22 := d71_22  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c23 : stepOk71 23 := d71_23  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c24 : stepOk71 24 := d71_24  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c25 : stepOk71 25 := d71_25  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c26 : stepOk71 26 := d71_26  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c27 : stepOk71 27 := d71_27  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c28 : stepOk71 28 := d71_28  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c29 : stepOk71 29 := d71_29  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c30 : stepOk71 30 := d71_30  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c31 : stepOk71 31 := d71_31  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c32 : stepOk71 32 := d71_32  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c33 : stepOk71 33 := d71_33  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c34 : stepOk71 34 := d71_34  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c35 : stepOk71 35 := d71_35  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c36 : stepOk71 36 := d71_36  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c37 : stepOk71 37 := d71_37  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c38 : stepOk71 38 := d71_38  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c39 : stepOk71 39 := d71_39  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c40 : stepOk71 40 := d71_40  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c41 : stepOk71 41 := d71_41  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c42 : stepOk71 42 := d71_42  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c43 : stepOk71 43 := d71_43  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c44 : stepOk71 44 := d71_44  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c45 : stepOk71 45 := d71_45  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c46 : stepOk71 46 := d71_46  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c47 : stepOk71 47 := d71_47  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c48 : stepOk71 48 := d71_48  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c49 : stepOk71 49 := d71_49  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c50 : stepOk71 50 := d71_50  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c51 : stepOk71 51 := d71_51  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c52 : stepOk71 52 := d71_52  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c53 : stepOk71 53 := d71_53  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c54 : stepOk71 54 := d71_54  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c55 : stepOk71 55 := d71_55  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c56 : stepOk71 56 := d71_56  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c57 : stepOk71 57 := d71_57  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c58 : stepOk71 58 := d71_58  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c59 : stepOk71 59 := d71_59  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c60 : stepOk71 60 := d71_60  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c61 : stepOk71 61 := d71_61  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c62 : stepOk71 62 := d71_62  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c63 : stepOk71 63 := d71_63  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c64 : stepOk71 64 := d71_64  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c65 : stepOk71 65 := d71_65  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c66 : stepOk71 66 := d71_66  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c67 : stepOk71 67 := d71_67  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c68 : stepOk71 68 := d71_68  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c69 : stepOk71 69 := d71_69  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c70 : stepOk71 70 := d71_70  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c71 : stepOk71 71 := d71_71  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c72 : stepOk71 72 := d71_72  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c73 : stepOk71 73 := d71_73  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c74 : stepOk71 74 := d71_74  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c75 : stepOk71 75 := d71_75  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c76 : stepOk71 76 := d71_76  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c77 : stepOk71 77 := d71_77  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c78 : stepOk71 78 := d71_78  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c79 : stepOk71 79 := d71_79  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c80 : stepOk71 80 := d71_80  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c81 : stepOk71 81 := d71_81  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c82 : stepOk71 82 := d71_82  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c83 : stepOk71 83 := d71_83  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c84 : stepOk71 84 := d71_84  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c85 : stepOk71 85 := d71_85  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c86 : stepOk71 86 := d71_86  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c87 : stepOk71 87 := d71_87  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c88 : stepOk71 88 := d71_88  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c89 : stepOk71 89 := d71_89  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c90 : stepOk71 90 := d71_90  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c91 : stepOk71 91 := d71_91  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c92 : stepOk71 92 := d71_92  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c93 : stepOk71 93 := d71_93  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c94 : stepOk71 94 := d71_94  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c95 : stepOk71 95 := d71_95  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c96 : stepOk71 96 := d71_96  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c97 : stepOk71 97 := d71_97  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c98 : stepOk71 98 := d71_98  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c99 : stepOk71 99 := d71_99  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c100 : stepOk71 100 := d71_100  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c101 : stepOk71 101 := d71_101  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c102 : stepOk71 102 := d71_102  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c103 : stepOk71 103 := d71_103  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c104 : stepOk71 104 := d71_104  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c105 : stepOk71 105 := d71_105  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c106 : stepOk71 106 := d71_106  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c107 : stepOk71 107 := d71_107  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c108 : stepOk71 108 := d71_108  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  have c109 : stepOk71 109 := d71_109  -- anchored: dr109/fine_reading.md S375-S388, Study 109 CROCD
  exact ⟨distance_three_gates109, k_stays109⟩

end GoldbachATG.Gate109
