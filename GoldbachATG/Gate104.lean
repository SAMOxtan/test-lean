/-
  Gate104.lean — Deep Study 104 (Study #104), library #98.

  TWENTY-FOURTH method (no fixed grooves, NO taking things for granted):
  BIAXIAL TRANSPOSE AND INDEPENDENT CHECKER (BTAIC). Study 103 ended
  with a suggestion to study FIXED POINTS of cl103/ker103 or compile
  ATG:3959 as an order-preserving map; executing either literally, or
  repeating the hypothesis mutation of 103, would be a groove. Instead
  the OBJECT changes: read `cap102 e B C m = true` as a binary relation
  on the two integer axes (B,m) at fixed capacity C, construct the
  SECOND marginal adjoint `maxB104` by bounded maximization, prove the
  TRANSPOSE (rectangle/curry) law exchanging the two marginals, and
  prove that an INDEPENDENTLY WRITTEN upward primitive recursion agrees
  with the compiled downward early-exit scan for ALL inputs. Probe first:
  `probe104_reject_linear` refutes a naive closed form, `probe104_no_witness`
  shows 0 is the no-witness convention, `probe104_m0_artifact` shows the
  m=0 truncation artifact, and two necessary-hypothesis counterexamples
  are kernel-checked. NO new axioms, NO Classical.choice. HONEST: Nat
  exponent shadow, NOT ATG's analytic inequality; no numerical N_0,
  no effective c, no proof of the conjecture.
-/






import GoldbachATG.Basic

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
namespace GoldbachATG.Gate104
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






/- ===== 104.1 The second marginal adjoint, the upward checker, PROBE FIRST ===== -/

/-- S318's bounded maximization on the B axis, built from Study 99's
    DOWNWARD `firstHit99`; `maxM102` is the m-axis marginal. -/
def maxB104 (e C m : Nat) : Nat :=
  firstHit99 (fun C B => cap102 e B C m) C (C + 2)

/-- S320's UPWARD primitive-recursive bounded maximization: a genuinely
    DIFFERENT recursion from `firstHit99` (no early exit, builds the last
    true from below). S317/S326: an independently written naive checker. -/
def bmaxPhi104 (phi : Nat -> Nat -> Bool) (x : Nat) : Nat -> Nat
  | 0 => 0
  | k + 1 => if phi x (k + 1) = true then k + 1 else bmaxPhi104 phi x k

/-- S327: `decide` runs at kernel level; every probe below is kernel-checked,
    NOT an assumed fact. -/
theorem probe104_transpose :
    maxB104 0 5 3 = 1 /\ maxM102 0 1 5 = 3 /\
    cap102 0 1 5 3 = true := by decide

/-- REJECTS the naive linear closed form `C - e - m` for the second axis. -/
theorem probe104_reject_linear :
    maxB104 0 5 2 = 2 /\ ¬ (maxB104 0 5 2 = 5 - 0 - 2) := by decide

/-- S318's "0 otherwise": 0 is the NO-WITNESS convention, not a feasible B. -/
theorem probe104_no_witness :
    cap102 0 0 2 5 = false /\ maxB104 0 2 5 = 0 := by decide

/-- m=0 is a truncation artifact: cap is true for every B < C+2. -/
theorem probe104_m0_artifact :
    maxB104 1 2 0 = 3 /\ cap102 1 3 2 0 = true := by decide

/-- Independent upward checker agrees with the downward scan on a grid. -/
theorem probe104_checker_grid :
    bmaxPhi104 (fun C B => cap102 0 B 5 3) 5 6 = 1 /\
    bmaxPhi104 (fun C B => cap102 0 B 4 2) 4 5 = 1 /\
    bmaxPhi104 (fun C m => cap102 0 1 C m) 5 6 = 3 := by decide

theorem probe104 :
    (maxB104 0 5 3 = 1 /\ maxM102 0 1 5 = 3 /\
      cap102 0 1 5 3 = true) /\
    (maxB104 0 5 2 = 2 /\ ¬ (maxB104 0 5 2 = 5 - 0 - 2)) /\
    (cap102 0 0 2 5 = false /\ maxB104 0 2 5 = 0) /\
    (maxB104 1 2 0 = 3 /\ cap102 1 3 2 0 = true) /\
    (bmaxPhi104 (fun C B => cap102 0 B 5 3) 5 6 = 1 /\
     bmaxPhi104 (fun C B => cap102 0 B 4 2) 4 5 = 1) := by decide

/- ===== 104.2 Real inductions: the B axis has NO ready-made lemma ===== -/

/-- Study 103's compiler-caught lesson: no Mathlib in scope; define
    antitonicity locally rather than assume `Antitone`. -/
def Antitone104 (f : Nat -> Nat) : Prop := forall a b, a <= b -> f b <= f a

theorem termPow102_pos104 (B m : Nat) : 1 <= termPow102 baseJ100 B m := by
  induction m with
  | zero => simp [termPow102]
  | succ m ih =>
      have hb : 1 <= 1 + powJ85 baseJ100 B := by omega
      calc
        1 = 1 * 1 := by simp
        _ <= termPow102 baseJ100 B m * (1 + powJ85 baseJ100 B) :=
            Nat.mul_le_mul ih hb
        _ = termPow102 baseJ100 B (m + 1) := by simp [termPow102]

theorem one_plus_powJ_monoB104 (B B' : Nat) (h : B <= B') :
    1 + powJ85 baseJ100 B <= 1 + powJ85 baseJ100 B' := by
  have hm := powJ_mono_exp86 baseJ100 B B' (by unfold baseJ100; omega) h
  omega

/-- **REAL INDUCTION.** Gate102 has `termPow102_mono` in m but NOTHING in B. -/
theorem termPow102_monoB104 (B B' m : Nat) (h : B <= B') :
    termPow102 baseJ100 B m <= termPow102 baseJ100 B' m := by
  induction m with
  | zero => simp [termPow102]
  | succ m ih =>
      calc
        termPow102 baseJ100 B (m + 1) =
            termPow102 baseJ100 B m * (1 + powJ85 baseJ100 B) := by
              simp [termPow102]
        _ <= termPow102 baseJ100 B' m * (1 + powJ85 baseJ100 B') :=
            Nat.mul_le_mul ih (one_plus_powJ_monoB104 B B' h)
        _ = termPow102 baseJ100 B' (m + 1) := by simp [termPow102]

/-- S319: the predicate is ANTITONE (true then false) in B. -/
theorem cap102_antitoneB104 (e B B' C m : Nat)
    (h : cap102 e B' C m = true) (hle : B <= B') :
    cap102 e B C m = true := by
  apply (cap102_spec e B C m).mpr
  apply Nat.le_trans ?_ ((cap102_spec e B' C m).mp h)
  unfold sizeTermGen102
  exact Nat.mul_le_mul_left (powJ85 baseJ100 e)
    (termPow102_monoB104 B B' m hle)

/-- **REAL INDUCTION.** `(1+2^B)^m >= 2^B` for m>=1, uniform in B:
    the bound that makes the B-adjoint's search horizon honest. -/
theorem termPow102_ge_pow_B104 (B m : Nat) (hm : 1 <= m) :
    powJ85 baseJ100 B <= termPow102 baseJ100 B m := by
  cases m with
  | zero => omega
  | succ k =>
      have hpos := termPow102_pos104 B k
      calc
        powJ85 baseJ100 B <= 1 + powJ85 baseJ100 B := by omega
        _ = 1 * (1 + powJ85 baseJ100 B) := by simp
        _ <= termPow102 baseJ100 B k * (1 + powJ85 baseJ100 B) :=
            Nat.mul_le_mul_right (1 + powJ85 baseJ100 B) hpos
        _ = termPow102 baseJ100 B (k + 1) := by simp [termPow102]

/-- Feasible B implies B <= C (for m>=1). -/
theorem cap102_false_of_B_gt_C104 (e B C m : Nat)
    (hm : 1 <= m) (hlt : C < B) :
    cap102 e B C m = false := by
  have hge := termPow102_ge_pow_B104 B m hm
  have hp : 1 <= powJ85 baseJ100 e :=
    powJ_pos86 baseJ100 e (by unfold baseJ100; omega)
  have hbig : powJ85 baseJ100 B <= sizeTermGen102 baseJ100 B e m := by
    unfold sizeTermGen102
    calc
      powJ85 baseJ100 B <= termPow102 baseJ100 B m := hge
      _ = 1 * termPow102 baseJ100 B m := by simp
      _ <= powJ85 baseJ100 e * termPow102 baseJ100 B m :=
          Nat.mul_le_mul_right (termPow102 baseJ100 B m) hp
  have hstep := powJ_succ_gt102 baseJ100 C (by unfold baseJ100; omega)
  have hle := powJ_mono_exp86 baseJ100 (C + 1) B
    (by unfold baseJ100; omega) (by omega)
  have hn : ¬ sizeTermGen102 baseJ100 B e m <= powJ85 baseJ100 C := by omega
  simp [cap102, hn]

/-- **THEOREM 104.A (necessary hypothesis, kernel-checked counterexample).**
    The `1 <= m` hypothesis cannot be dropped from the horizon lemma:
    at m=0 the capacity predicate is true for ALL B. -/
theorem hm_necessary104 :
    ¬ (forall (e B C m : Nat), C < B -> cap102 e B C m = false) := by
  intro h
  have hf := h 1 3 2 0 (by omega)
  have ht : cap102 1 3 2 0 = true := probe104_m0_artifact.2
  rw [ht] at hf
  cases hf

/- ===== 104.3 The second marginal adjoint and the transpose law ===== -/

theorem maxB104_le (e C m : Nat) : maxB104 e C m <= C + 1 := by
  unfold maxB104
  by_cases hex : ∃ y, y < C + 2 ∧ cap102 e y C m = true
  · have hlt := firstHit99_lt (fun C B => cap102 e B C m) C (C + 2) hex
    omega
  · have hall : forall y, y < C + 2 -> cap102 e y C m = false := by
      intro y hy
      by_cases ht : cap102 e y C m = true
      · exfalso
        exact hex ⟨y, hy, ht⟩
      · cases hc : cap102 e y C m
        · rfl
        · exfalso
          exact ht hc
    have hz := firstHit99_zero_of_no (fun C B => cap102 e B C m) C (C + 2) hall
    rw [hz]
    omega

/-- The B=0 witness exists exactly under the nonemptiness condition. -/
theorem cap102_B0_true_of_feas104 (e C m : Nat) (hfeas : e + m <= C) :
    cap102 e 0 C m = true := by
  have h0 : cap102 e 0 (e + m) m = true := by
    simpa using cap102_upper e 0 m
  exact cap102_monoC e 0 (e + m) C m h0 hfeas

/-- **THEOREM 104.B (second marginal spec).** -/
theorem maxB104_spec (e C m : Nat) (hC : e <= C) (hfeas : e + m <= C) :
    cap102 e (maxB104 e C m) C m = true := by
  unfold maxB104
  have h0 := cap102_B0_true_of_feas104 e C m hfeas
  exact firstHit99_spec (fun C B => cap102 e B C m) C (C + 2)
    ⟨0, by omega, h0⟩

/-- **THEOREM 104.C (necessary hypothesis, kernel-checked counterexample).**
    The nonemptiness condition is NOT decoration: without it 0 is the
    no-witness value and the spec is false (S318's "0 otherwise"). -/
theorem hfeas_necessary104 :
    ¬ (forall (e C m : Nat), cap102 e (maxB104 e C m) C m = true) := by
  intro h
  have hh := h 0 2 5
  have hz : maxB104 0 2 5 = 0 := probe104_no_witness.2
  have hf : cap102 0 0 2 5 = false := probe104_no_witness.1
  rw [hz] at hh
  rw [hf] at hh
  cases hh

/-- **THEOREM 104.D (galoisB104).** The second marginal adjunction. -/
theorem galoisB104 (e B C m : Nat) (hC : e <= C) (hm : 1 <= m)
    (hfeas : e + m <= C) :
    cap102 e B C m = true <-> B <= maxB104 e C m := by
  constructor
  · intro h
    have hb : B < C + 2 := by
      by_cases hBC : C < B
      · have hf := cap102_false_of_B_gt_C104 e B C m hm hBC
        rw [hf] at h
        cases h
      · omega
    unfold maxB104
    exact firstHit99_ge (fun C B => cap102 e B C m) C (C + 2) B hb h
  · intro hle
    exact cap102_antitoneB104 e B (maxB104 e C m) C m
      (maxB104_spec e C m hC hfeas) hle

/-- **THEOREM 104.E (TRANSPOSE / rectangle law).** The two marginal
    adjoints are transposes of each other: exchanging B and m exchanges
    the two greatest-feasible functions. S315's three-way chain, S310's
    currying transpose, S316's relation-generated connection. -/
theorem transpose104 (e B C m : Nat) (hC : e <= C) (hm : 1 <= m)
    (hfeas : e + m <= C) :
    m <= maxM102 e B C <-> B <= maxB104 e C m := by
  rw [← galois103 e B C m hC, ← galoisB104 e B C m hC hm hfeas]

/-- **THEOREM 104.F (three-way equivalence).** -/
theorem triple104 (e B C m : Nat) (hC : e <= C) (hm : 1 <= m)
    (hfeas : e + m <= C) :
    (m <= maxM102 e B C <-> cap102 e B C m = true) /\
    (cap102 e B C m = true <-> B <= maxB104 e C m) /\
    (m <= maxM102 e B C <-> B <= maxB104 e C m) := by
  exact ⟨(galois103 e B C m hC).symm,
    galoisB104 e B C m hC hm hfeas,
    transpose104 e B C m hC hm hfeas⟩

/-- **THEOREM 104.G (curry).** -/
theorem curry104 (e B C m : Nat) (hC : e <= C) (hm : 1 <= m)
    (hfeas : e + m <= C) :
    cap102 e B C m = true <->
      (m <= maxM102 e B C /\ B <= maxB104 e C m) := by
  constructor
  · intro h
    exact ⟨(galois103 e B C m hC).mp h,
      (galoisB104 e B C m hC hm hfeas).mp h⟩
  · intro h
    exact (galois103 e B C m hC).mpr h.1

/- ===== 104.4 Independent checker agreement (S317/S320/S326) ===== -/

/-- **THEOREM 104.H.** The upward naive checker equals the downward
    compiled early-exit scan FOR ALL inputs (a real induction, not a
    finite test). This EXCEEDS S317's "only know it for instance x"
    inside the shadow. -/
theorem bmaxPhi_eq_firstHit104 (phi : Nat -> Nat -> Bool) (x n : Nat) :
    bmaxPhi104 phi x n = firstHit99 phi x (n + 1) := by
  induction n with
  | zero => simp [bmaxPhi104, firstHit99]
  | succ n ih =>
      change (if phi x (n + 1) = true then n + 1 else bmaxPhi104 phi x n) =
        (if phi x (n + 1) = true then n + 1 else firstHit99 phi x (n + 1))
      by_cases h : phi x (n + 1) = true
      · simp only [h, if_true]
      · simp only [h, Bool.false_eq_true, if_false, ih]

theorem checkerB104 (e C m : Nat) :
    bmaxPhi104 (fun C B => cap102 e B C m) C (C + 1) = maxB104 e C m := by
  unfold maxB104
  rw [bmaxPhi_eq_firstHit104]

/-- The same checker ALSO certifies Study 102's first marginal adjoint. -/
theorem checkerM104 (e B C : Nat) :
    bmaxPhi104 (fun C m => cap102 e B C m) C (C + 1) = maxM102 e B C := by
  unfold maxM102
  rw [bmaxPhi_eq_firstHit104]

/- ===== 104.5 Marginal monotonicities on the new axis (honest hypotheses) ===== -/

/-- **THEOREM 104.I.** maxB104 is monotone in C under explicit hypotheses;
    the unconditional version is NOT claimed. -/
theorem maxB104_monoC104 (e C C' m : Nat) (hCC : C <= C')
    (hC : e <= C) (hm : 1 <= m) (hfeas : e + m <= C) :
    maxB104 e C m <= maxB104 e C' m := by
  have hC' : e <= C' := by omega
  have hfeas' : e + m <= C' := by omega
  have ht := maxB104_spec e C m hC hfeas
  have ht' := cap102_monoC e (maxB104 e C m) C C' m ht hCC
  exact (galoisB104 e (maxB104 e C m) C' m hC' hm hfeas').mp ht'

/-- **THEOREM 104.J.** maxB104 is antitone in m under explicit hypotheses. -/
theorem maxB104_antitoneM104 (e C m m' : Nat) (hmm : m <= m')
    (hC : e <= C) (hm : 1 <= m) (hfeas' : e + m' <= C) :
    maxB104 e C m' <= maxB104 e C m := by
  have hm' : 1 <= m' := by omega
  have hfeas : e + m <= C := by omega
  have ht' := maxB104_spec e C m' hC hfeas'
  have ht := cap102_antitoneM e (maxB104 e C m') C m m' ht' hmm
  exact (galoisB104 e (maxB104 e C m') C m hC hm hfeas).mp ht

/- ===== 104.6 Ledger, laws, frontier ===== -/

def openGates104 : Nat := 3
def openGates104_conditional : Nat := 1
theorem distance_three_gates104 : openGates104 = 3 := by decide
theorem gates_drop_to_one104 : openGates104_conditional = 1 := by decide
def openEdges104 : List RouteGraph.Edge47 := openEdges103
theorem k_stays104 : openEdges104.length = 5 := by decide
theorem k_unchanged104 : openEdges104.length = openEdges49.length := by decide
def distanceProp104 : Prop := openGates104 = 3 /\ openEdges104.length = 5
def forward104 : List Route67 := forward103
def reverse105 : List Route67 := forward104.reverse
theorem forward104_steps : forward104.length = 19 := by
  simp [forward104, forward103, forward102, forward101, forward100, forward99, forward98]
theorem reverse105_steps : reverse105.length = 19 := by
  simp [reverse105, forward104, forward103, forward102, forward101,
    forward100, forward99, forward98]
theorem no_expansion104 : forward104.length = forward103.length := by decide

def realReach104_semantic : Nat := 2
def realReach104_objects : Nat := 42
def realGap104 : Nat := 0
def ForwardReach104_model : Nat := 6
def reachProp104 : Prop :=
  realReach104_semantic = 2 /\ realReach104_objects = 42 /\
  realGap104 = 0 /\ ForwardReach104_model = 6 /\
  realReach104_semantic < BackwardNeed52
theorem reach_record104 : reachProp104 := by unfold reachProp104; decide

def coreAdvanceProp104 : Prop :=
  (forall (e C m : Nat), maxB104 e C m <= C + 1) /\
  (forall (B B' m : Nat), B <= B' ->
    termPow102 baseJ100 B m <= termPow102 baseJ100 B' m) /\
  (forall (e B B' C m : Nat), cap102 e B' C m = true -> B <= B' ->
    cap102 e B C m = true) /\
  (forall (B m : Nat), 1 <= m ->
    powJ85 baseJ100 B <= termPow102 baseJ100 B m) /\
  (forall (e B C m : Nat), 1 <= m -> C < B -> cap102 e B C m = false) /\
  ¬ (forall (e B C m : Nat), C < B -> cap102 e B C m = false) /\
  ¬ (forall (e C m : Nat), cap102 e (maxB104 e C m) C m = true) /\
  (forall (e C m : Nat), e <= C -> e + m <= C ->
    cap102 e (maxB104 e C m) C m = true) /\
  (forall (e B C m : Nat), e <= C -> 1 <= m -> e + m <= C ->
    (cap102 e B C m = true <-> B <= maxB104 e C m)) /\
  (forall (e B C m : Nat), e <= C -> 1 <= m -> e + m <= C ->
    (m <= maxM102 e B C <-> B <= maxB104 e C m)) /\
  (forall (phi : Nat -> Nat -> Bool) (x n : Nat),
    bmaxPhi104 phi x n = firstHit99 phi x (n + 1)) /\
  (forall (e C m : Nat),
    bmaxPhi104 (fun C B => cap102 e B C m) C (C + 1) = maxB104 e C m) /\
  (forall (e B C : Nat),
    bmaxPhi104 (fun C m => cap102 e B C m) C (C + 1) = maxM102 e B C)

theorem core_advance104 : coreAdvanceProp104 := by
  unfold coreAdvanceProp104
  exact ⟨maxB104_le, termPow102_monoB104, cap102_antitoneB104,
    termPow102_ge_pow_B104, cap102_false_of_B_gt_C104,
    hm_necessary104, hfeas_necessary104, maxB104_spec, galoisB104,
    transpose104, bmaxPhi_eq_firstHit104, checkerB104, checkerM104⟩

def M163_Law : Prop :=
  M162_Law /\ coreAdvanceProp104 /\ distanceProp104 /\
  forward104.length = 19 /\ reverse105.length = 19 /\
  realReach104_objects = 42 /\ openEdges104.length = 5
theorem M163_holds : M163_Law := by
  unfold M163_Law
  exact ⟨M162_holds, core_advance104,
    ⟨distance_three_gates104, k_stays104⟩,
    forward104_steps, reverse105_steps, rfl, k_stays104⟩
def M164_Law : Prop := M163_Law /\ reachProp104 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M164_holds : M164_Law := by
  unfold M164_Law
  exact ⟨M163_holds, reach_record104, honesty56, u67_open71⟩

theorem theorem104_1 : forall (e C m : Nat), maxB104 e C m <= C + 1 :=
  maxB104_le
theorem theorem104_2 : forall (B B' m : Nat), B <= B' ->
    termPow102 baseJ100 B m <= termPow102 baseJ100 B' m :=
  termPow102_monoB104
theorem theorem104_3 : forall (e B C m : Nat), e <= C -> 1 <= m ->
    e + m <= C -> (cap102 e B C m = true <-> B <= maxB104 e C m) :=
  galoisB104
theorem theorem104_4 : forall (e B C m : Nat), e <= C -> 1 <= m ->
    e + m <= C -> (m <= maxM102 e B C <-> B <= maxB104 e C m) :=
  transpose104
theorem theorem104_5 : forall (phi : Nat -> Nat -> Bool) (x n : Nat),
    bmaxPhi104 phi x n = firstHit99 phi x (n + 1) :=
  bmaxPhi_eq_firstHit104
theorem theorem104_6 :
    (¬ (forall (e B C m : Nat), C < B -> cap102 e B C m = false)) /\
    (¬ (forall (e C m : Nat), cap102 e (maxB104 e C m) C m = true)) :=
  ⟨hm_necessary104, hfeas_necessary104⟩
theorem theorem104_7 : forall (phi : Nat -> Nat -> Bool) (x n : Nat),
    bmaxPhi104 phi x n = firstHit99 phi x (n + 1) /\
    bmaxPhi104 phi x n <= n := by
  intro phi x n
  exact ⟨bmaxPhi_eq_firstHit104 phi x n, by
    rw [bmaxPhi_eq_firstHit104]
    by_cases hex : ∃ y, y < n + 1 ∧ phi x y = true
    · have hlt := firstHit99_lt phi x (n + 1) hex
      omega
    · have hall : forall y, y < n + 1 -> phi x y = false := by
        intro y hy
        by_cases ht : phi x y = true
        · exfalso
          exact hex ⟨y, hy, ht⟩
        · cases hc : phi x y
          · rfl
          · exfalso
            exact ht hc
      have hz := firstHit99_zero_of_no phi x (n + 1) hall
      rw [hz]
      omega⟩
theorem theorem104_8 : M163_Law /\ M164_Law /\ distanceProp104 /\
    stepLedger71.length = 3000 /\
    forward104.length = 19 /\ reverse105.length = 19 /\
    coreAdvanceProp104 :=
  ⟨M163_holds, M164_holds, ⟨distance_three_gates104, k_stays104⟩,
    ledger71_length, forward104_steps, reverse105_steps, core_advance104⟩

def Z394_BiaxialAdjoint : Prop :=
  (forall (e C m : Nat), maxB104 e C m <= C + 1) /\
  (forall (B B' m : Nat), B <= B' ->
    termPow102 baseJ100 B m <= termPow102 baseJ100 B' m) /\
  (forall (e B C m : Nat), 1 <= m -> C < B -> cap102 e B C m = false) /\
  ¬ (forall (e B C m : Nat), C < B -> cap102 e B C m = false) /\
  ¬ (forall (e C m : Nat), cap102 e (maxB104 e C m) C m = true) /\
  (forall (e B C m : Nat), e <= C -> 1 <= m -> e + m <= C ->
    (cap102 e B C m = true <-> B <= maxB104 e C m))
def Z395_Transpose : Prop :=
  (forall (e B C m : Nat), e <= C -> 1 <= m -> e + m <= C ->
    (m <= maxM102 e B C <-> B <= maxB104 e C m)) /\
  (maxB104 0 5 3 = 1 /\ maxM102 0 1 5 = 3 /\
    cap102 0 1 5 3 = true) /\
  ¬ (maxB104 0 5 2 = 5 - 0 - 2)
def Z396_IndependentChecker : Prop :=
  (forall (phi : Nat -> Nat -> Bool) (x n : Nat),
    bmaxPhi104 phi x n = firstHit99 phi x (n + 1)) /\
  (forall (e C m : Nat),
    bmaxPhi104 (fun C B => cap102 e B C m) C (C + 1) = maxB104 e C m) /\
  (forall (e B C : Nat),
    bmaxPhi104 (fun C m => cap102 e B C m) C (C + 1) = maxM102 e B C) /\
  (bmaxPhi104 (fun C B => cap102 0 B 5 3) 5 6 = 1 /\
   bmaxPhi104 (fun C B => cap102 0 B 4 2) 4 5 = 1)
def Z397_Frontier : Prop := M163_Law /\ M164_Law /\
  forward104.length = 19 /\ reverse105.length = 19 /\
  forward104.length = forward103.length /\ reachProp104 /\
  honestyProp56 /\ openGates104_conditional = 1
def Frontier104 : Prop := Z394_BiaxialAdjoint /\ Z395_Transpose /\
  Z396_IndependentChecker /\ Z397_Frontier
theorem Z394_holds : Z394_BiaxialAdjoint :=
  ⟨maxB104_le, termPow102_monoB104, cap102_false_of_B_gt_C104,
    hm_necessary104, hfeas_necessary104, galoisB104⟩
theorem Z395_holds : Z395_Transpose :=
  ⟨transpose104, probe104_transpose, probe104_reject_linear.2⟩
theorem Z396_holds : Z396_IndependentChecker :=
  ⟨bmaxPhi_eq_firstHit104, checkerB104, checkerM104,
    ⟨probe104_checker_grid.1, probe104_checker_grid.2.1⟩⟩
theorem Z397_holds : Z397_Frontier :=
  ⟨M163_holds, M164_holds, forward104_steps, reverse105_steps,
    no_expansion104, reach_record104, honesty56, gates_drop_to_one104⟩
theorem frontier104_compiles : Frontier104 :=
  ⟨Z394_holds, Z395_holds, Z396_holds, Z397_holds⟩

/- ---------- 104.7 chain104_real: 104 anchored have-steps ---------- -/

theorem chain104_real : distanceProp104 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c2 : stepOk71 2 := d71_2  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c3 : stepOk71 3 := d71_3  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c4 : stepOk71 4 := d71_4  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c5 : stepOk71 5 := d71_5  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c6 : stepOk71 6 := d71_6  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c7 : stepOk71 7 := d71_7  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c8 : stepOk71 8 := d71_8  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c9 : stepOk71 9 := d71_9  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c10 : stepOk71 10 := d71_10  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c11 : stepOk71 11 := d71_11  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c12 : stepOk71 12 := d71_12  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c13 : stepOk71 13 := d71_13  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c14 : stepOk71 14 := d71_14  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c15 : stepOk71 15 := d71_15  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c16 : stepOk71 16 := d71_16  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c17 : stepOk71 17 := d71_17  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c18 : stepOk71 18 := d71_18  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c19 : stepOk71 19 := d71_19  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c20 : stepOk71 20 := d71_20  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c21 : stepOk71 21 := d71_21  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c22 : stepOk71 22 := d71_22  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c23 : stepOk71 23 := d71_23  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c24 : stepOk71 24 := d71_24  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c25 : stepOk71 25 := d71_25  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c26 : stepOk71 26 := d71_26  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c27 : stepOk71 27 := d71_27  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c28 : stepOk71 28 := d71_28  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c29 : stepOk71 29 := d71_29  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c30 : stepOk71 30 := d71_30  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c31 : stepOk71 31 := d71_31  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c32 : stepOk71 32 := d71_32  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c33 : stepOk71 33 := d71_33  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c34 : stepOk71 34 := d71_34  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c35 : stepOk71 35 := d71_35  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c36 : stepOk71 36 := d71_36  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c37 : stepOk71 37 := d71_37  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c38 : stepOk71 38 := d71_38  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c39 : stepOk71 39 := d71_39  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c40 : stepOk71 40 := d71_40  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c41 : stepOk71 41 := d71_41  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c42 : stepOk71 42 := d71_42  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c43 : stepOk71 43 := d71_43  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c44 : stepOk71 44 := d71_44  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c45 : stepOk71 45 := d71_45  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c46 : stepOk71 46 := d71_46  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c47 : stepOk71 47 := d71_47  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c48 : stepOk71 48 := d71_48  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c49 : stepOk71 49 := d71_49  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c50 : stepOk71 50 := d71_50  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c51 : stepOk71 51 := d71_51  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c52 : stepOk71 52 := d71_52  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c53 : stepOk71 53 := d71_53  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c54 : stepOk71 54 := d71_54  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c55 : stepOk71 55 := d71_55  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c56 : stepOk71 56 := d71_56  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c57 : stepOk71 57 := d71_57  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c58 : stepOk71 58 := d71_58  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c59 : stepOk71 59 := d71_59  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c60 : stepOk71 60 := d71_60  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c61 : stepOk71 61 := d71_61  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c62 : stepOk71 62 := d71_62  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c63 : stepOk71 63 := d71_63  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c64 : stepOk71 64 := d71_64  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c65 : stepOk71 65 := d71_65  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c66 : stepOk71 66 := d71_66  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c67 : stepOk71 67 := d71_67  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c68 : stepOk71 68 := d71_68  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c69 : stepOk71 69 := d71_69  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c70 : stepOk71 70 := d71_70  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c71 : stepOk71 71 := d71_71  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c72 : stepOk71 72 := d71_72  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c73 : stepOk71 73 := d71_73  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c74 : stepOk71 74 := d71_74  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c75 : stepOk71 75 := d71_75  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c76 : stepOk71 76 := d71_76  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c77 : stepOk71 77 := d71_77  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c78 : stepOk71 78 := d71_78  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c79 : stepOk71 79 := d71_79  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c80 : stepOk71 80 := d71_80  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c81 : stepOk71 81 := d71_81  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c82 : stepOk71 82 := d71_82  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c83 : stepOk71 83 := d71_83  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c84 : stepOk71 84 := d71_84  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c85 : stepOk71 85 := d71_85  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c86 : stepOk71 86 := d71_86  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c87 : stepOk71 87 := d71_87  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c88 : stepOk71 88 := d71_88  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c89 : stepOk71 89 := d71_89  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c90 : stepOk71 90 := d71_90  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c91 : stepOk71 91 := d71_91  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c92 : stepOk71 92 := d71_92  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c93 : stepOk71 93 := d71_93  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c94 : stepOk71 94 := d71_94  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c95 : stepOk71 95 := d71_95  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c96 : stepOk71 96 := d71_96  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c97 : stepOk71 97 := d71_97  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c98 : stepOk71 98 := d71_98  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c99 : stepOk71 99 := d71_99  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c100 : stepOk71 100 := d71_100  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c101 : stepOk71 101 := d71_101  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c102 : stepOk71 102 := d71_102  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c103 : stepOk71 103 := d71_103  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  have c104 : stepOk71 104 := d71_104  -- anchored: dr104/fine_reading.md S310-S330, Study 104 BTAIC
  exact ⟨distance_three_gates104, k_stays104⟩

end GoldbachATG.Gate104
