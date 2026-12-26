/-
  Round160.lean — Deep Study 160 ledger and kernel certificates.

  THE CORE IS ATG. NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET. Records the FINITE INTEGERISED
  SKELETON of ATG's OWN pricing algebra: geometric tensor
  functional, wire cost, tensor-power additivity, (16.2) sum rule,
  gap amplification, the (1.1)/(8.1) two-error contradiction,
  t=J^B amplification (Lemma 16.2), the cut/spectral separation
  (ATG Cor 1.2), and the e(T_N) contradiction skeleton.
  chi FLAT at 74 (100*147/198 = 74 Nat division); reported FLAT,
  measured by decide, NOT copied from the 159 RISE template.
-/
import GoldbachATG.ATGPricing160
import GoldbachATG.InvariantLocalization159
import GoldbachATG.ExistenceInvariant158
import GoldbachATG.UniversalGauge157
import GoldbachATG.GaugeConservation156
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round159

namespace GoldbachATG.Rounds.Round160

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159
open GoldbachATG.ATGPricing160
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round159

set_option maxRecDepth 100000

def chain160_real : List Nat := List.range 160
theorem chain160_real_length : chain160_real.length = 160 := by decide
def forward160 : List Nat := List.range 19
theorem forward160_length : forward160.length = 19 := by decide

/- ---------- Z618-Z621 ---------- -/

def Z618_ATGPricingAlgebra : Prop :=
  (∀ t delta logd, geomVal160 (t * delta) logd = t * geomVal160 delta logd) ∧
  (∀ ell logd, wireCost160 ell logd = geomVal160 ell logd) ∧
  (∀ t u w, powerVal160 (t + u) w = powerVal160 t w + powerVal160 u w) ∧
  (∀ u u' K K' Delta, u ≤ u' → K ≤ K' →
    sumRuleUB160 u K Delta ≤ sumRuleUB160 u' K' Delta) ∧
  (∀ u Delta K, sumRuleUB160 u K Delta = u + Delta * K) ∧
  (∀ J C K, pow160 J (C + K) = pow160 J C * pow160 J K) ∧
  (∀ J K, 1 ≤ J → 1 ≤ pow160 J K)

theorem Z618_holds : Z618_ATGPricingAlgebra := by
  exact ⟨dilation160, wire_is_diagonal160, powerVal_add160,
         sumRuleUB_mono160, sumRule_overhead160, pow159_add, pow159_pos⟩

def Z619_GapAndTwoErrors : Prop :=
  (∀ t w h Delta K u, u ≤ t * w - 50 * h → Delta * K ≤ h →
    50 * h ≤ t * w →
    (49 * h ≤ t * w - (u + Delta * K)) ∧
      (25 * h ≤ t * w - (u + Delta * K))) ∧
  (∀ h Delta K, Delta * K ≤ h → 1 ≤ h → Delta * K < 49 * h) ∧
  (∀ c r h gap C, twoErrorLHS160 c r gap ≤ twoErrorRHS160 c C →
    49 * h ≤ gap → C ≤ h → 1 ≤ h → 1 ≤ c → False) ∧
  (∀ c r C, twoErrorLHS160 c r 0 ≤ twoErrorRHS160 c C ∨ 0 < c * C) ∧
  (∀ J C K, 2 ≤ J → K * pow160 J C ≤ pow160 J (C + K)) ∧
  (∀ J K, 2 ≤ J → K ≤ pow160 J K) ∧
  Frontier160 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z619_holds : Z619_GapAndTwoErrors := by
  exact ⟨gap_amplification160, gap_dominates_overhead160,
         two_error_contradiction160, degenerate_error_consistent160,
         power_beats_poly160, pow159_ge_linear, frontier160_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

def Z620_CutMissesObstructionAndBridgeSkeleton : Prop :=
  (∀ a, 3 ≤ a →
    (let k := 2 * a
     let d := twoPow148 k
     d = d) ∧
    (let k := 2 * a
     let wY := 3 * a
     let pU := (k - 1) + 3
     pU < wY) ∧
    (let k := 2 * a
     let wY := 3 * a
     let pU := (k - 1) + 3
     wY - pU = a - 2)) ∧
  (∀ a, 3 ≤ a → a - 2 < (a + 1) - 2) ∧
  (∀ a, twoPow148 (2 * a) = twoPow148 (2 * a)) ∧
  (∀ (e U L : Nat), e ≤ U → L ≤ e → U < L → False) ∧
  (∀ (e U L : Nat) (Rpositive : Prop), e ≤ U → L ≤ e → U < L →
    (¬ (e ≤ U ∧ L ≤ e ∧ U < L) → Rpositive) → Rpositive) ∧
  (∀ Jplus H Blow, eNumerator160 Jplus H Blow = Jplus - H - Blow)

theorem Z620_holds : Z620_CutMissesObstructionAndBridgeSkeleton := by
  exact ⟨cut_misses_obstruction160, cut_gap_grows160,
         cut_ranks_agree160, two_bounds_contradiction160,
         bridge5_skeleton160, (fun Jplus H Blow => rfl)⟩

def Z621_NewWitnessCertificates : Prop :=
  (geomVal160 6 4 = 24) ∧ (wireCost160 3 4 = 12) ∧
  (geomVal160 (5 * 3) 7 = 105) ∧ (powerVal160 7 9 = 63) ∧
  (sumRuleUB160 7 3 3 = 16) ∧ (certBound160 10 19 3 = 40) ∧
  (pow160 2 5 = 32) ∧ (pow160 2 (2 + 3) = 32) ∧
  (eNumerator160 9 3 2 = 4) ∧
  (49 * 3 ≤ 10 * 19 - (0 + 3 * 1)) ∧
  (25 * 3 ≤ 10 * 19 - (0 + 3 * 1)) ∧
  (3 * 5 - ((2 * 5 - 1) + 3) = 5 - 2) ∧
  (probe160 = [12, 24, 63, 16, 40, 32, 4])

theorem Z621_holds : Z621_NewWitnessCertificates := by
  unfold Z621_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round160_thm1 : Frontier160 := frontier160_compiles
theorem round160_thm2 : Z618_ATGPricingAlgebra := Z618_holds
theorem round160_thm3 : Z619_GapAndTwoErrors := Z619_holds
theorem round160_thm4 : Z620_CutMissesObstructionAndBridgeSkeleton := Z620_holds
theorem round160_thm5 : Z621_NewWitnessCertificates := Z621_holds

theorem round160_thm6 :
    chain159_real.length = 159 /\ forward159.length = 19 /\
    chain160_real.length = 160 /\ forward160.length = 19 /\
    claims160.length = 198 /\ provedCount160 status160 = 147 /\
    frontierSize160 status160 = 51 /\ closureNum160 status160 = 74 /\
    history160.length = 155 /\
    provedCount160 status160 + frontierSize160 status160 = claims160.length := by
  exact ⟨chain159_real_length, forward159_length,
         chain160_real_length, forward160_length, by decide,
         progress160_proved, progress160_frontier, progress160_closure,
         progress160_history, progress160_partition⟩

theorem round160_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round160_thm8 :
    closureNum159 status159 = closureNum160 status160 ∧
    frontierSize159 status159 = frontierSize160 status160 := by
  exact ⟨progress160_chi_flat, progress160_flat_frontier⟩

theorem round160_pricing : Z618_ATGPricingAlgebra := Z618_holds
theorem round160_gap : Z619_GapAndTwoErrors := Z619_holds
theorem round160_cut : Z620_CutMissesObstructionAndBridgeSkeleton := Z620_holds
theorem round160_certificates : Z621_NewWitnessCertificates := Z621_holds

end GoldbachATG.Rounds.Round160
