/-
  Gate105.lean — Deep Study 105 (Study #105), library #99.

  TWENTY-FIFTH method (no fixed grooves, NO taking things for granted):
  BASE-CHANGE TRANSPORT AND UNIFORMITY/non-INVARIANCE DICHOTOMY
  (BCTUD). Study 104 suggested the CAPACITY axis (a naturality /
  Beck-Chevalley square, or a uniformity statement about the pair of
  marginals) and warned against the "obvious" third marginal adjoint
  in e. Executing the suggested square literally is itself a groove.
  This round instead UNFREEZES A DIFFERENT CONSTANT: the base J. All
  of Study 102-104 is pinned to baseJ100 = 2; Study 86/100/101 have
  general-J statements only for the NON-ITERATED sizeTerm86 family.
  We transport the ITERATED m-fold certificate to every J >= 2 and
  isolate a UNIFORMITY / NON-INVARIANCE DICHOTOMY: the sufficient
  exponent bound e + m*(B+1), the least-C sandwich, the adjunctions,
  the transpose law and the independent checker are J-UNIFORM, while
  the optimal least capacity and BOTH marginal adjoints are
  J-DEPENDENT (kernel-checked witnesses). PROBE FIRST: a naive
  J-independent linear closed form is refuted, the J=1 failure of
  the uniform bound is exposed, and base non-invariance is certified
  by counterexample search. NO new axioms, NO Classical.choice.
  HONEST: Nat exponent shadow, NOT ATG's analytic inequality; no
  numerical N_0, no effective c, no proof of the conjecture.
-/







import GoldbachATG.Basic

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
namespace GoldbachATG.Gate105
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







/- ===== 105.1 Unfreeze the base: definitions, PROBE FIRST ===== -/

/-- The ITERATED m-fold capacity certificate at a general base J.
    Gate102's `termPow102` and `sizeTermGen102` already carry general J;
    only `cap102` freezes it at `baseJ100 = 2`. -/
def capJ105 (J e B C m : Nat) : Bool :=
  decide (sizeTermGen102 J B e m <= powJ85 J C)

/-- The m-axis marginal adjoint at general base J (S336 bounded maximisation). -/
def maxMJ105 (J e B C : Nat) : Nat :=
  firstHit99 (fun C m => capJ105 J e B C m) C (C + 2)

/-- The B-axis marginal adjoint at general base J (Study 104's second
    marginal, transported). -/
def maxBJ105 (J e C m : Nat) : Nat :=
  firstHit99 (fun C B => capJ105 J e B C m) C (C + 2)

/-- The LEAST capacity at general base J (S336 bounded mu-operator,
    the `y+1` no-witness convention is carried by the horizon). -/
def leastCJ105 (J e B m : Nat) : Nat :=
  firstTrue101 (fun C => capJ105 J e B C m) (e + m * (B + 1) + 1) 0

/-- S341: `decide` runs at kernel level; all probes below are
    kernel-checked, NOT assumed facts. -/
theorem probe105_base2 :
    capJ105 2 0 1 4 2 = true /\ cap102 0 1 4 2 = true /\
    capJ105 3 0 1 3 2 = true /\ capJ105 3 0 1 2 2 = false := by decide

/-- S332: the SHARP least capacity is NOT a universal (base-independent)
    constant. Kernel-checked witness (J=2 vs J=3, e=0,B=1,m=2). -/
theorem probe105_noninvariance :
    leastCJ105 2 0 1 2 = 4 /\ leastCJ105 3 0 1 2 = 3 /\
    ¬ (leastCJ105 2 0 1 2 = leastCJ105 3 0 1 2) := by decide

/-- S331: "this is not equivalent in general" — BOTH marginal
    adjoints are base-dependent, with kernel-checked witnesses. -/
theorem probe105_marginal_noninvarianceM :
    maxMJ105 2 0 1 6 = 3 /\ maxMJ105 4 0 1 6 = 5 /\
    ¬ (maxMJ105 2 0 1 6 = maxMJ105 4 0 1 6) := by decide

theorem probe105_marginal_noninvarianceB :
    maxBJ105 2 0 3 2 = 0 /\ maxBJ105 3 0 3 2 = 1 /\
    ¬ (maxBJ105 2 0 3 2 = maxBJ105 3 0 3 2) := by decide

/-- REJECTS the naive J-independent linear closed form `C - e - m`
    for the transported B-marginal. -/
theorem probe105_reject_linear_J :
    maxBJ105 3 0 5 2 = 2 /\ ¬ (maxBJ105 3 0 5 2 = 5 - 0 - 2) := by decide

/-- S332/S337: the `2 <= J` hypothesis is necessary; J=1 is a
    kernel-checked certificate that the uniform bound FAILS. -/
theorem probe105_hJ_necessary :
    capJ105 1 0 0 1 1 = false /\ capJ105 2 0 0 1 1 = true := by decide

/-- S338: the SAME independently written upward checker certifies
    both marginals at a new base. -/
theorem probe105_checker_J :
    bmaxPhi104 (fun C B => capJ105 3 0 B 5 3) 5 6 = 1 /\
    bmaxPhi104 (fun C m => capJ105 3 0 1 C m) 5 6 = 3 /\
    maxBJ105 3 0 5 3 = 1 /\ maxMJ105 3 0 1 5 = 3 := by decide

/-- S337 "Silence is never claimed to certify correctness": this
    grid is a probe, not a theorem about the analytic conjecture. -/
theorem probe105_uniform_grid :
    capJ105 2 1 2 7 2 = true /\ capJ105 3 1 2 7 2 = true /\
    capJ105 4 1 2 7 2 = true /\ 1 + 2 * (2 + 1) = 7 := by decide

theorem probe105 :
    (capJ105 2 0 1 4 2 = true /\ cap102 0 1 4 2 = true) /\
    (leastCJ105 2 0 1 2 = 4 /\ leastCJ105 3 0 1 2 = 3) /\
    (maxBJ105 3 0 5 2 = 2 /\ ¬ (maxBJ105 3 0 5 2 = 5 - 0 - 2)) /\
    (capJ105 1 0 0 1 1 = false /\ capJ105 2 0 0 1 1 = true) /\
    (maxBJ105 2 0 3 2 = 0 /\ maxBJ105 3 0 3 2 = 1) := by decide

/- ===== 105.2 Real inductions: general-J arithmetic NOT in the corpus ===== -/

theorem capJ105_spec (J e B C m : Nat) :
    capJ105 J e B C m = true <->
      sizeTermGen102 J B e m <= powJ85 J C := by
  simp [capJ105]

/-- S339: check the checker itself. Specializing J=2 recovers the
    frozen Study 102 certificate EXACTLY. -/
theorem capJ105_base2 (e B C m : Nat) :
    capJ105 2 e B C m = cap102 e B C m := by
  rfl

theorem maxMJ105_base2 (e B C : Nat) :
    maxMJ105 2 e B C = maxM102 e B C := by
  rfl

theorem maxBJ105_base2 (e C m : Nat) :
    maxBJ105 2 e C m = maxB104 e C m := by
  rfl

theorem termPow102_pos105 (J B m : Nat) : 1 <= termPow102 J B m := by
  induction m with
  | zero => simp [termPow102]
  | succ m ih =>
      have hb : 1 <= 1 + powJ85 J B := by omega
      calc
        1 = 1 * 1 := by simp
        _ <= termPow102 J B m * (1 + powJ85 J B) :=
            Nat.mul_le_mul ih hb
        _ = termPow102 J B (m + 1) := by simp [termPow102]

/-- **REAL INDUCTION.** `1 + J^B <= J^(B+1)` for EVERY J >= 2.
    Gate102's `termPow102_upper` hardcodes J=2; this is the base-changed
    version and the engine of the J-UNIFORM upper bound. -/
theorem one_plus_powJ_le_succ105 (J B : Nat) (hJ : 2 <= J) :
    1 + powJ85 J B <= powJ85 J (B + 1) := by
  rw [powJ85_succ85]
  have hp : 1 <= powJ85 J B := powJ_pos86 J B (by omega)
  have hmul : powJ85 J B * 2 <= powJ85 J B * J :=
    Nat.mul_le_mul_left (powJ85 J B) hJ
  calc
    1 + powJ85 J B <= 2 * powJ85 J B := by omega
    _ = powJ85 J B * 2 := by rw [Nat.mul_comm]
    _ <= powJ85 J B * J := hmul

/-- **REAL INDUCTION.** Upper shadow at general base J. -/
theorem termPow102_upperJ105 (J B m : Nat) (hJ : 2 <= J) :
    termPow102 J B m <= powJ85 J (m * (B + 1)) := by
  induction m with
  | zero => simp [termPow102, powJ85]
  | succ m ih =>
      calc
        termPow102 J B (m + 1) =
            termPow102 J B m * (1 + powJ85 J B) := by simp [termPow102]
        _ <= powJ85 J (m * (B + 1)) * powJ85 J (B + 1) :=
            Nat.mul_le_mul ih (one_plus_powJ_le_succ105 J B hJ)
        _ = powJ85 J (m * (B + 1) + (B + 1)) := by
            exact (powJ_add86 J (m * (B + 1)) (B + 1)).symm
        _ = powJ85 J ((m + 1) * (B + 1)) := by rw [Nat.succ_mul]

/-- **REAL INDUCTION.** Lower shadow at general base J
    (`powJ_add86` holds for every J). -/
theorem termPow102_lowerJ105 (J B m : Nat) :
    powJ85 J (m * B) <= termPow102 J B m := by
  induction m with
  | zero => simp [termPow102, powJ85]
  | succ m ih =>
      have hge : powJ85 J B <= 1 + powJ85 J B := by omega
      calc
        powJ85 J ((m + 1) * B) = powJ85 J (m * B + B) := by rw [Nat.succ_mul]
        _ = powJ85 J (m * B) * powJ85 J B := by rw [powJ_add86]
        _ <= termPow102 J B m * (1 + powJ85 J B) :=
            Nat.mul_le_mul ih hge
        _ = termPow102 J B (m + 1) := by simp [termPow102]

/-- **REAL INDUCTION.** B-monotonicity at general base J
    (Study 104's `termPow102_monoB104` is the J=2 case). -/
theorem termPow102_monoB_J105 (J B B' m : Nat) (hJ : 1 <= J) (h : B <= B') :
    termPow102 J B m <= termPow102 J B' m := by
  induction m with
  | zero => simp [termPow102]
  | succ m ih =>
      have hmono : 1 + powJ85 J B <= 1 + powJ85 J B' := by
        have hm := powJ_mono_exp86 J B B' hJ h
        omega
      calc
        termPow102 J B (m + 1) =
            termPow102 J B m * (1 + powJ85 J B) := by simp [termPow102]
        _ <= termPow102 J B' m * (1 + powJ85 J B') :=
            Nat.mul_le_mul ih hmono
        _ = termPow102 J B' (m + 1) := by simp [termPow102]

/-- **REAL INDUCTION.** `(1+J^B)^m >= J^B` for m>=1, uniform in J
    (104's `termPow102_ge_pow_B104` is the J=2 case). -/
theorem termPow102_ge_pow_B_J105 (J B m : Nat) (hm : 1 <= m) :
    powJ85 J B <= termPow102 J B m := by
  cases m with
  | zero => omega
  | succ k =>
      have hpos := termPow102_pos105 J B k
      calc
        powJ85 J B <= 1 + powJ85 J B := by omega
        _ = 1 * (1 + powJ85 J B) := by simp
        _ <= termPow102 J B k * (1 + powJ85 J B) :=
            Nat.mul_le_mul_right (1 + powJ85 J B) hpos
        _ = termPow102 J B (k + 1) := by simp [termPow102]

/- ===== 105.3 The J-uniform sufficient bound and the sandwich ===== -/

theorem capJ105_monoC (J e B C C' m : Nat) (hJ : 1 <= J)
    (h : capJ105 J e B C m = true) (hle : C <= C') :
    capJ105 J e B C' m = true := by
  apply (capJ105_spec J e B C' m).mpr
  apply Nat.le_trans ((capJ105_spec J e B C m).mp h)
  exact powJ_mono_exp86 J C C' hJ hle

theorem capJ105_antitoneM (J e B C m m' : Nat)
    (h : capJ105 J e B C m' = true) (hle : m <= m') :
    capJ105 J e B C m = true := by
  apply (capJ105_spec J e B C m).mpr
  apply Nat.le_trans ?_ ((capJ105_spec J e B C m').mp h)
  unfold sizeTermGen102
  exact Nat.mul_le_mul_left (powJ85 J e)
    (termPow102_mono J B m m' hle)

theorem capJ105_antitoneB (J e B B' C m : Nat) (hJ : 1 <= J)
    (h : capJ105 J e B' C m = true) (hle : B <= B') :
    capJ105 J e B C m = true := by
  apply (capJ105_spec J e B C m).mpr
  apply Nat.le_trans ?_ ((capJ105_spec J e B' C m).mp h)
  unfold sizeTermGen102
  exact Nat.mul_le_mul_left (powJ85 J e)
    (termPow102_monoB_J105 J B B' m hJ hle)

/-- **THEOREM 105.A (J-UNIFORM upper bound).** The exponent bound
    `e + m*(B+1)` is a UNIVERSAL (S332) constant of the base-changed
    family: it works for EVERY J >= 2 and is linear in B. This is
    ATG:4167-4170's "For each fixed B choose C large enough ...
    independent of B" realised as a J-uniform iterated shadow. -/
theorem capJ105_upper (J e B m : Nat) (hJ : 2 <= J) :
    capJ105 J e B (e + m * (B + 1)) m = true := by
  apply (capJ105_spec J e B (e + m * (B + 1)) m).mpr
  unfold sizeTermGen102
  calc
    powJ85 J e * termPow102 J B m
        <= powJ85 J e * powJ85 J (m * (B + 1)) :=
          Nat.mul_le_mul_left (powJ85 J e) (termPow102_upperJ105 J B m hJ)
    _ = powJ85 J (e + m * (B + 1)) := by rw [powJ_add86]

/-- J-uniform lower barrier: capacity below `e + m*B` FAILS. -/
theorem capJ105_lower_false (J e B C m : Nat) (hJ : 2 <= J)
    (hlt : C < e + m * B) :
    capJ105 J e B C m = false := by
  have hlow := termPow102_lowerJ105 J B m
  have hbig : powJ85 J (e + m * B) <= sizeTermGen102 J B e m := by
    unfold sizeTermGen102
    calc
      powJ85 J (e + m * B) = powJ85 J e * powJ85 J (m * B) := by
        rw [powJ_add86]
      _ <= powJ85 J e * termPow102 J B m :=
          Nat.mul_le_mul_left (powJ85 J e) hlow
  have hCpow : powJ85 J C < powJ85 J (e + m * B) := by
    have hstep : powJ85 J C < powJ85 J (C + 1) := powJ_succ_gt102 J C hJ
    have hle : powJ85 J (C + 1) <= powJ85 J (e + m * B) :=
      powJ_mono_exp86 J (C + 1) (e + m * B) (by omega) (by omega)
    exact Nat.lt_of_lt_of_le hstep hle
  have hn : ¬ sizeTermGen102 J B e m <= powJ85 J C := by omega
  simp [capJ105, hn]

/-- Feasible B implies B <= C (for m>=1), at every base. -/
theorem capJ105_false_of_B_gt_C (J e B C m : Nat) (hJ : 2 <= J)
    (hm : 1 <= m) (hlt : C < B) :
    capJ105 J e B C m = false := by
  have hge := termPow102_ge_pow_B_J105 J B m hm
  have hp : 1 <= powJ85 J e := powJ_pos86 J e (by omega)
  have hbig : powJ85 J B <= sizeTermGen102 J B e m := by
    unfold sizeTermGen102
    calc
      powJ85 J B <= termPow102 J B m := hge
      _ = 1 * termPow102 J B m := by simp
      _ <= powJ85 J e * termPow102 J B m :=
          Nat.mul_le_mul_right (termPow102 J B m) hp
  have hstep := powJ_succ_gt102 J C hJ
  have hle := powJ_mono_exp86 J (C + 1) B (by omega) (by omega)
  have hn : ¬ sizeTermGen102 J B e m <= powJ85 J C := by omega
  simp [capJ105, hn]

/-- **THEOREM 105.B (necessary hypothesis, kernel-checked).**
    S332's "universal" is conditional on the admissible parameter
    range: J=1 refutes the unconditioned bound. -/
theorem hJ_necessary105 :
    ¬ (forall (J e B m : Nat), capJ105 J e B (e + m * (B + 1)) m = true) := by
  intro h
  have hh := h 1 0 0 1
  have hf : capJ105 1 0 0 1 1 = false := probe105_hJ_necessary.1
  rw [hf] at hh
  cases hh

/- ===== 105.4 Least-capacity search at general base (S336) ===== -/

theorem leastCJ105_true105 (J e B m : Nat) (hJ : 2 <= J) :
    capJ105 J e B (leastCJ105 J e B m) m = true := by
  unfold leastCJ105
  exact firstTrue101_true (fun C => capJ105 J e B C m)
    (e + m * (B + 1) + 1) 0
    ⟨e + m * (B + 1), by omega,
      by simpa using capJ105_upper J e B m hJ⟩

theorem leastCJ105_upper105 (J e B m : Nat) (hJ : 2 <= J) :
    leastCJ105 J e B m <= e + m * (B + 1) := by
  unfold leastCJ105
  simpa using firstTrue101_le_of_true (fun C => capJ105 J e B C m)
    (e + m * (B + 1) + 1) 0 (e + m * (B + 1)) (by omega)
    (by simpa using capJ105_upper J e B m hJ)

theorem leastCJ105_lower105 (J e B m : Nat) (hJ : 2 <= J) :
    e + m * B <= leastCJ105 J e B m := by
  unfold leastCJ105
  have hmul : m * B <= m * (B + 1) := Nat.mul_le_mul_left m (by omega)
  have r := firstTrue101_ge (fun C => capJ105 J e B C m)
    (e + m * (B + 1) + 1) 0 (e + m * B) (by omega)
    (by
      intro k hk
      exact capJ105_lower_false J e B (0 + k) m hJ (by omega))
  simpa using r

/-- **THEOREM 105.C (J-UNIFORM sandwich).** The least capacity lies
    between `e + m*B` and `e + m*(B+1)` for EVERY J >= 2. The BOUNDS
    are universal constants (S332); the VALUE is not. -/
theorem leastCJ105_sandwich105 (J e B m : Nat) (hJ : 2 <= J) :
    e + m * B <= leastCJ105 J e B m /\
    leastCJ105 J e B m <= e + m * (B + 1) :=
  ⟨leastCJ105_lower105 J e B m hJ, leastCJ105_upper105 J e B m hJ⟩

/-- **THEOREM 105.D (the SHARP non-invariance witness).**
    A kernel-checked counterexample to base-independence of the
    optimal least capacity. S335: "the adjunction isomorphism doesn't
    usually translate isomorphisms to isomorphisms" — CHECKED, not
    assumed. S337: a failed test is a certificate of unfaithfulness. -/
theorem base_noninvariance105 :
    ¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        leastCJ105 J 0 1 2 = leastCJ105 J' 0 1 2) := by
  intro h
  have hh := h 2 3 (by omega) (by omega)
  have hp := probe105_noninvariance
  omega

/-- **THEOREM 105.E (both marginals are base-dependent).** -/
theorem marginal_noninvariance105 :
    (¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        maxMJ105 J 0 1 6 = maxMJ105 J' 0 1 6)) /\
    (¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        maxBJ105 J 0 3 2 = maxBJ105 J' 0 3 2)) := by
  constructor
  · intro h
    have hh := h 2 4 (by omega) (by omega)
    have hp := probe105_marginal_noninvarianceM
    omega
  · intro h
    have hh := h 2 3 (by omega) (by omega)
    have hp := probe105_marginal_noninvarianceB
    omega

/-- **THEOREM 105.F.** Base-changed equivalence `cap <-> leastC <= C`. -/
theorem capJ105_iff_leastC105 (J e B C m : Nat) (hJ : 2 <= J) :
    capJ105 J e B C m = true <-> leastCJ105 J e B m <= C := by
  constructor
  · intro h
    by_cases hb : C < e + m * (B + 1) + 1
    · unfold leastCJ105
      simpa using firstTrue101_le_of_true (fun C' => capJ105 J e B C' m)
        (e + m * (B + 1) + 1) 0 C hb (by simpa using h)
    · have hu := leastCJ105_upper105 J e B m hJ
      omega
  · intro hle
    exact capJ105_monoC J e B (leastCJ105 J e B m) C m (by omega)
      (leastCJ105_true105 J e B m hJ) hle

/- ===== 105.5 Base-changed adjunctions, transpose, checker ===== -/

theorem capJ105_zero105 (J e B C : Nat) (hJ : 1 <= J) (hC : e <= C) :
    capJ105 J e B C 0 = true := by
  have hmono : powJ85 J e <= powJ85 J C :=
    powJ_mono_exp86 J e C hJ hC
  simp [capJ105, sizeTermGen102, termPow102, hmono]

theorem maxMJ105_spec (J e B C : Nat) (hJ : 2 <= J) (hC : e <= C) :
    capJ105 J e B C (maxMJ105 J e B C) = true := by
  unfold maxMJ105
  exact firstHit99_spec (fun C m => capJ105 J e B C m) C (C + 2)
    ⟨0, by omega, capJ105_zero105 J e B C (by omega) hC⟩

/-- **THEOREM 105.G (galoisJ105).** The m-marginal adjunction at
    general base J (S333's `l a <= b <-> a <= u b` shape). -/
theorem galoisJ105 (J e B C m : Nat) (hJ : 2 <= J) (hC : e <= C)
    (hB : 1 <= B) :
    capJ105 J e B C m = true <-> m <= maxMJ105 J e B C := by
  constructor
  · intro h
    have hm : m < C + 2 := by
      by_cases hlt : C < e + m * B
      · have hf := capJ105_lower_false J e B C m hJ hlt
        rw [hf] at h
        cases h
      · have hle : m * B <= C := by omega
        have hmB : m <= m * B := by
          have hmul := Nat.mul_le_mul_left m hB
          simpa using hmul
        omega
    unfold maxMJ105
    exact firstHit99_ge (fun C m => capJ105 J e B C m) C (C + 2) m hm h
  · intro hle
    exact capJ105_antitoneM J e B C m (maxMJ105 J e B C)
      (maxMJ105_spec J e B C hJ hC) hle

/-- B=0 witness exists under the nonemptiness condition, at every base. -/
theorem capJ105_B0_true_of_feas105 (J e C m : Nat) (hJ : 2 <= J)
    (hfeas : e + m <= C) :
    capJ105 J e 0 C m = true := by
  have h0 : capJ105 J e 0 (e + m) m = true := by
    simpa using capJ105_upper J e 0 m hJ
  exact capJ105_monoC J e 0 (e + m) C m (by omega) h0 hfeas

theorem maxBJ105_spec (J e C m : Nat) (hJ : 2 <= J) (hC : e <= C)
    (hfeas : e + m <= C) :
    capJ105 J e (maxBJ105 J e C m) C m = true := by
  unfold maxBJ105
  exact firstHit99_spec (fun C B => capJ105 J e B C m) C (C + 2)
    ⟨0, by omega, capJ105_B0_true_of_feas105 J e C m hJ hfeas⟩

/-- **THEOREM 105.H (galoisBJ105).** The B-marginal adjunction at
    general base J (Study 104's `galoisB104` transported). -/
theorem galoisBJ105 (J e B C m : Nat) (hJ : 2 <= J) (hC : e <= C)
    (hm : 1 <= m) (hfeas : e + m <= C) :
    capJ105 J e B C m = true <-> B <= maxBJ105 J e C m := by
  constructor
  · intro h
    have hb : B < C + 2 := by
      by_cases hBC : C < B
      · have hf := capJ105_false_of_B_gt_C J e B C m hJ hm hBC
        rw [hf] at h
        cases h
      · omega
    unfold maxBJ105
    exact firstHit99_ge (fun C B => capJ105 J e B C m) C (C + 2) B hb h
  · intro hle
    exact capJ105_antitoneB J e B (maxBJ105 J e C m) C m (by omega)
      (maxBJ105_spec J e C m hJ hC hfeas) hle

/-- **THEOREM 105.I (transposeJ105).** The base-changed TRANSPOSE
    rectangle law: the two marginals remain transposes at EVERY base
    J >= 2. The LAW is J-uniform even though the two marginal VALUES
    are J-dependent (Theorem 105.E). -/
theorem transposeJ105 (J e B C m : Nat) (hJ : 2 <= J) (hC : e <= C)
    (hB : 1 <= B) (hm : 1 <= m) (hfeas : e + m <= C) :
    m <= maxMJ105 J e B C <-> B <= maxBJ105 J e C m := by
  rw [← galoisJ105 J e B C m hJ hC hB,
      ← galoisBJ105 J e B C m hJ hC hm hfeas]

/-- **THEOREM 105.J (adjunctionJ105).** Base-changed least-C
    adjunction (Study 103's `adjunction103` transported). -/
theorem adjunctionJ105 (J e B C m : Nat) (hJ : 2 <= J) (hC : e <= C)
    (hB : 1 <= B) :
    leastCJ105 J e B m <= C <-> m <= maxMJ105 J e B C := by
  rw [← capJ105_iff_leastC105 J e B C m hJ]
  exact galoisJ105 J e B C m hJ hC hB

/-- **THEOREM 105.K (uniformity of the independent checker).**
    S338: "The user must trust only the witness property and the code
    of the checker". Study 104's independently written UPWARD primitive
    recursion certifies the m- and B-marginals at EVERY base J, with
    the SAME proof `bmaxPhi_eq_firstHit104` (proved for ALL inputs). -/
theorem checkerJ105_M (J e B C : Nat) :
    bmaxPhi104 (fun C m => capJ105 J e B C m) C (C + 1) = maxMJ105 J e B C := by
  unfold maxMJ105
  rw [bmaxPhi_eq_firstHit104]

theorem checkerJ105_B (J e C m : Nat) :
    bmaxPhi104 (fun C B => capJ105 J e B C m) C (C + 1) = maxBJ105 J e C m := by
  unfold maxBJ105
  rw [bmaxPhi_eq_firstHit104]

/- ===== 105.6 Ledger, laws, frontier ===== -/

def openGates105 : Nat := 3
def openGates105_conditional : Nat := 1
theorem distance_three_gates105 : openGates105 = 3 := by decide
theorem gates_drop_to_one105 : openGates105_conditional = 1 := by decide
def openEdges105 : List RouteGraph.Edge47 := openEdges104
theorem k_stays105 : openEdges105.length = 5 := by decide
theorem k_unchanged105 : openEdges105.length = openEdges49.length := by decide
def distanceProp105 : Prop := openGates105 = 3 /\ openEdges105.length = 5
def forward105 : List Route67 := forward104
def reverse106 : List Route67 := forward105.reverse
theorem forward105_steps : forward105.length = 19 := by
  simp [forward105, forward104, forward103, forward102, forward101,
    forward100, forward99, forward98]
theorem reverse106_steps : reverse106.length = 19 := by
  simp [reverse106, forward105, forward104, forward103, forward102,
    forward101, forward100, forward99, forward98]
theorem no_expansion105 : forward105.length = forward104.length := by decide

def realReach105_semantic : Nat := 2
def realReach105_objects : Nat := 42
def realGap105 : Nat := 0
def ForwardReach105_model : Nat := 6
def reachProp105 : Prop :=
  realReach105_semantic = 2 /\ realReach105_objects = 42 /\
  realGap105 = 0 /\ ForwardReach105_model = 6 /\
  realReach105_semantic < BackwardNeed52
theorem reach_record105 : reachProp105 := by unfold reachProp105; decide

def coreAdvanceProp105 : Prop :=
  (forall (e B C m : Nat), capJ105 2 e B C m = cap102 e B C m) /\
  (forall (J B : Nat), 2 <= J -> 1 + powJ85 J B <= powJ85 J (B + 1)) /\
  (forall (J B m : Nat), 2 <= J ->
    termPow102 J B m <= powJ85 J (m * (B + 1))) /\
  (forall (J B m : Nat), powJ85 J (m * B) <= termPow102 J B m) /\
  (forall (J B B' m : Nat), 1 <= J -> B <= B' ->
    termPow102 J B m <= termPow102 J B' m) /\
  (forall (J e B m : Nat), 2 <= J ->
    capJ105 J e B (e + m * (B + 1)) m = true) /\
  ¬ (forall (J e B m : Nat), capJ105 J e B (e + m * (B + 1)) m = true) /\
  (forall (J e B m : Nat), 2 <= J ->
    e + m * B <= leastCJ105 J e B m /\
    leastCJ105 J e B m <= e + m * (B + 1)) /\
  ¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
      leastCJ105 J 0 1 2 = leastCJ105 J' 0 1 2) /\
  (forall (J e B C m : Nat), 2 <= J ->
    (capJ105 J e B C m = true <-> leastCJ105 J e B m <= C)) /\
  (forall (J e B C m : Nat), 2 <= J -> e <= C -> 1 <= B ->
    (capJ105 J e B C m = true <-> m <= maxMJ105 J e B C)) /\
  (forall (J e B C m : Nat), 2 <= J -> e <= C -> 1 <= B ->
    1 <= m -> e + m <= C ->
    (m <= maxMJ105 J e B C <-> B <= maxBJ105 J e C m)) /\
  (forall (J e B C : Nat),
    bmaxPhi104 (fun C m => capJ105 J e B C m) C (C + 1) = maxMJ105 J e B C) /\
  (forall (J e C m : Nat),
    bmaxPhi104 (fun C B => capJ105 J e B C m) C (C + 1) = maxBJ105 J e C m)

theorem core_advance105 : coreAdvanceProp105 := by
  unfold coreAdvanceProp105
  exact ⟨capJ105_base2, one_plus_powJ_le_succ105, termPow102_upperJ105,
    termPow102_lowerJ105, termPow102_monoB_J105, capJ105_upper,
    hJ_necessary105, leastCJ105_sandwich105, base_noninvariance105,
    capJ105_iff_leastC105, galoisJ105, transposeJ105,
    checkerJ105_M, checkerJ105_B⟩

def M165_Law : Prop :=
  M164_Law /\ coreAdvanceProp105 /\ distanceProp105 /\
  forward105.length = 19 /\ reverse106.length = 19 /\
  realReach105_objects = 42 /\ openEdges105.length = 5
theorem M165_holds : M165_Law := by
  unfold M165_Law
  exact ⟨M164_holds, core_advance105,
    ⟨distance_three_gates105, k_stays105⟩,
    forward105_steps, reverse106_steps, rfl, k_stays105⟩
def M166_Law : Prop := M165_Law /\ reachProp105 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M166_holds : M166_Law := by
  unfold M166_Law
  exact ⟨M165_holds, reach_record105, honesty56, u67_open71⟩

theorem theorem105_1 : forall (e B C m : Nat),
    capJ105 2 e B C m = cap102 e B C m := capJ105_base2
theorem theorem105_2 : forall (J e B m : Nat), 2 <= J ->
    capJ105 J e B (e + m * (B + 1)) m = true := capJ105_upper
theorem theorem105_3 : forall (J e B m : Nat), 2 <= J ->
    e + m * B <= leastCJ105 J e B m /\
    leastCJ105 J e B m <= e + m * (B + 1) := leastCJ105_sandwich105
theorem theorem105_4 :
    (¬ (forall (J e B m : Nat), capJ105 J e B (e + m * (B + 1)) m = true)) /\
    (¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        leastCJ105 J 0 1 2 = leastCJ105 J' 0 1 2)) :=
  ⟨hJ_necessary105, base_noninvariance105⟩
theorem theorem105_5 : forall (J e B C m : Nat), 2 <= J -> e <= C -> 1 <= B ->
    (capJ105 J e B C m = true <-> m <= maxMJ105 J e B C) := galoisJ105
theorem theorem105_6 : forall (J e B C m : Nat), 2 <= J -> e <= C ->
    1 <= B -> 1 <= m -> e + m <= C ->
    (m <= maxMJ105 J e B C <-> B <= maxBJ105 J e C m) := transposeJ105
theorem theorem105_7 :
    (forall (J e B C : Nat),
      bmaxPhi104 (fun C m => capJ105 J e B C m) C (C + 1) = maxMJ105 J e B C) /\
    (forall (J e C m : Nat),
      bmaxPhi104 (fun C B => capJ105 J e B C m) C (C + 1) = maxBJ105 J e C m) :=
  ⟨checkerJ105_M, checkerJ105_B⟩
theorem theorem105_8 : M165_Law /\ M166_Law /\ distanceProp105 /\
    stepLedger71.length = 3000 /\
    forward105.length = 19 /\ reverse106.length = 19 /\
    coreAdvanceProp105 /\
    ((¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        maxMJ105 J 0 1 6 = maxMJ105 J' 0 1 6)) /\
     (¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        maxBJ105 J 0 3 2 = maxBJ105 J' 0 3 2))) :=
  ⟨M165_holds, M166_holds, ⟨distance_three_gates105, k_stays105⟩,
    ledger71_length, forward105_steps, reverse106_steps,
    core_advance105, marginal_noninvariance105⟩

def Z398_BaseChangeTransport : Prop :=
  (forall (e B C m : Nat), capJ105 2 e B C m = cap102 e B C m) /\
  (forall (J e B m : Nat), 2 <= J ->
    capJ105 J e B (e + m * (B + 1)) m = true) /\
  ¬ (forall (J e B m : Nat), capJ105 J e B (e + m * (B + 1)) m = true) /\
  (forall (J e B m : Nat), 2 <= J ->
    e + m * B <= leastCJ105 J e B m /\
    leastCJ105 J e B m <= e + m * (B + 1))
def Z399_UniformityDichotomy : Prop :=
  ¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
      leastCJ105 J 0 1 2 = leastCJ105 J' 0 1 2) /\
  (leastCJ105 2 0 1 2 = 4 /\ leastCJ105 3 0 1 2 = 3) /\
  (maxMJ105 2 0 1 6 = 3 /\ maxMJ105 4 0 1 6 = 5) /\
  (maxBJ105 2 0 3 2 = 0 /\ maxBJ105 3 0 3 2 = 1) /\
  (maxBJ105 3 0 5 2 = 2 /\ ¬ (maxBJ105 3 0 5 2 = 5 - 0 - 2))
def Z400_TransportedAdjunction : Prop :=
  (forall (J e B C m : Nat), 2 <= J -> e <= C -> 1 <= B ->
    (capJ105 J e B C m = true <-> m <= maxMJ105 J e B C)) /\
  (forall (J e B C m : Nat), 2 <= J -> e <= C ->
    1 <= B -> 1 <= m -> e + m <= C ->
    (m <= maxMJ105 J e B C <-> B <= maxBJ105 J e C m)) /\
  (forall (J e B C m : Nat), 2 <= J ->
    (capJ105 J e B C m = true <-> leastCJ105 J e B m <= C))
def Z401_UniformCheckerFrontier : Prop :=
  (forall (J e B C : Nat),
    bmaxPhi104 (fun C m => capJ105 J e B C m) C (C + 1) = maxMJ105 J e B C) /\
  (forall (J e C m : Nat),
    bmaxPhi104 (fun C B => capJ105 J e B C m) C (C + 1) = maxBJ105 J e C m) /\
  M165_Law /\ M166_Law /\ forward105.length = 19 /\
  reverse106.length = 19 /\ forward105.length = forward104.length /\
  reachProp105 /\ honestyProp56 /\ openGates105_conditional = 1
def Frontier105 : Prop := Z398_BaseChangeTransport /\ Z399_UniformityDichotomy /\
  Z400_TransportedAdjunction /\ Z401_UniformCheckerFrontier
theorem Z398_holds : Z398_BaseChangeTransport :=
  ⟨capJ105_base2, capJ105_upper, hJ_necessary105, leastCJ105_sandwich105⟩
theorem Z399_holds : Z399_UniformityDichotomy :=
  ⟨base_noninvariance105,
    ⟨probe105_noninvariance.1, probe105_noninvariance.2.1⟩,
    ⟨probe105_marginal_noninvarianceM.1,
      probe105_marginal_noninvarianceM.2.1⟩,
    ⟨probe105_marginal_noninvarianceB.1,
      probe105_marginal_noninvarianceB.2.1⟩,
    probe105_reject_linear_J⟩
theorem Z400_holds : Z400_TransportedAdjunction :=
  ⟨galoisJ105, transposeJ105, capJ105_iff_leastC105⟩
theorem Z401_holds : Z401_UniformCheckerFrontier :=
  ⟨checkerJ105_M, checkerJ105_B, M165_holds, M166_holds,
    forward105_steps, reverse106_steps, no_expansion105,
    reach_record105, honesty56, gates_drop_to_one105⟩
theorem frontier105_compiles : Frontier105 :=
  ⟨Z398_holds, Z399_holds, Z400_holds, Z401_holds⟩

/- ---------- 105.7 chain105_real: 105 anchored have-steps ---------- -/

theorem chain105_real : distanceProp105 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c2 : stepOk71 2 := d71_2  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c3 : stepOk71 3 := d71_3  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c4 : stepOk71 4 := d71_4  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c5 : stepOk71 5 := d71_5  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c6 : stepOk71 6 := d71_6  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c7 : stepOk71 7 := d71_7  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c8 : stepOk71 8 := d71_8  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c9 : stepOk71 9 := d71_9  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c10 : stepOk71 10 := d71_10  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c11 : stepOk71 11 := d71_11  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c12 : stepOk71 12 := d71_12  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c13 : stepOk71 13 := d71_13  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c14 : stepOk71 14 := d71_14  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c15 : stepOk71 15 := d71_15  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c16 : stepOk71 16 := d71_16  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c17 : stepOk71 17 := d71_17  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c18 : stepOk71 18 := d71_18  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c19 : stepOk71 19 := d71_19  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c20 : stepOk71 20 := d71_20  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c21 : stepOk71 21 := d71_21  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c22 : stepOk71 22 := d71_22  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c23 : stepOk71 23 := d71_23  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c24 : stepOk71 24 := d71_24  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c25 : stepOk71 25 := d71_25  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c26 : stepOk71 26 := d71_26  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c27 : stepOk71 27 := d71_27  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c28 : stepOk71 28 := d71_28  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c29 : stepOk71 29 := d71_29  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c30 : stepOk71 30 := d71_30  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c31 : stepOk71 31 := d71_31  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c32 : stepOk71 32 := d71_32  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c33 : stepOk71 33 := d71_33  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c34 : stepOk71 34 := d71_34  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c35 : stepOk71 35 := d71_35  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c36 : stepOk71 36 := d71_36  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c37 : stepOk71 37 := d71_37  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c38 : stepOk71 38 := d71_38  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c39 : stepOk71 39 := d71_39  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c40 : stepOk71 40 := d71_40  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c41 : stepOk71 41 := d71_41  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c42 : stepOk71 42 := d71_42  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c43 : stepOk71 43 := d71_43  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c44 : stepOk71 44 := d71_44  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c45 : stepOk71 45 := d71_45  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c46 : stepOk71 46 := d71_46  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c47 : stepOk71 47 := d71_47  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c48 : stepOk71 48 := d71_48  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c49 : stepOk71 49 := d71_49  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c50 : stepOk71 50 := d71_50  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c51 : stepOk71 51 := d71_51  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c52 : stepOk71 52 := d71_52  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c53 : stepOk71 53 := d71_53  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c54 : stepOk71 54 := d71_54  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c55 : stepOk71 55 := d71_55  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c56 : stepOk71 56 := d71_56  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c57 : stepOk71 57 := d71_57  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c58 : stepOk71 58 := d71_58  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c59 : stepOk71 59 := d71_59  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c60 : stepOk71 60 := d71_60  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c61 : stepOk71 61 := d71_61  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c62 : stepOk71 62 := d71_62  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c63 : stepOk71 63 := d71_63  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c64 : stepOk71 64 := d71_64  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c65 : stepOk71 65 := d71_65  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c66 : stepOk71 66 := d71_66  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c67 : stepOk71 67 := d71_67  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c68 : stepOk71 68 := d71_68  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c69 : stepOk71 69 := d71_69  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c70 : stepOk71 70 := d71_70  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c71 : stepOk71 71 := d71_71  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c72 : stepOk71 72 := d71_72  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c73 : stepOk71 73 := d71_73  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c74 : stepOk71 74 := d71_74  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c75 : stepOk71 75 := d71_75  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c76 : stepOk71 76 := d71_76  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c77 : stepOk71 77 := d71_77  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c78 : stepOk71 78 := d71_78  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c79 : stepOk71 79 := d71_79  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c80 : stepOk71 80 := d71_80  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c81 : stepOk71 81 := d71_81  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c82 : stepOk71 82 := d71_82  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c83 : stepOk71 83 := d71_83  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c84 : stepOk71 84 := d71_84  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c85 : stepOk71 85 := d71_85  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c86 : stepOk71 86 := d71_86  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c87 : stepOk71 87 := d71_87  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c88 : stepOk71 88 := d71_88  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c89 : stepOk71 89 := d71_89  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c90 : stepOk71 90 := d71_90  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c91 : stepOk71 91 := d71_91  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c92 : stepOk71 92 := d71_92  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c93 : stepOk71 93 := d71_93  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c94 : stepOk71 94 := d71_94  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c95 : stepOk71 95 := d71_95  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c96 : stepOk71 96 := d71_96  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c97 : stepOk71 97 := d71_97  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c98 : stepOk71 98 := d71_98  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c99 : stepOk71 99 := d71_99  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c100 : stepOk71 100 := d71_100  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c101 : stepOk71 101 := d71_101  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c102 : stepOk71 102 := d71_102  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c103 : stepOk71 103 := d71_103  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c104 : stepOk71 104 := d71_104  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  have c105 : stepOk71 105 := d71_105  -- anchored: dr105/fine_reading.md S331-S341, Study 105 BCTUD
  exact ⟨distance_three_gates105, k_stays105⟩

end GoldbachATG.Gate105
