/-
  Round161.lean — Deep Study 161 ledger and kernel certificates.

  ATG AMPLIFICATION ON THE CORPUS PRECISION AXIS. NO new interface
  theorem about the conjecture, NO new shadow model, NO new target
  Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records that ATG's OWN amplification (twoPow_mul_le161) supplies
  the hgap and hC inputs of 160's two_error_contradiction160, so
  ONLY the stability estimate remains an assumption.
  chi FLAT at 74 (100*148/199 = 74 Nat division); measured by decide,
  NOT copied from any RISE template.
-/
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.ATGPricing160
import GoldbachATG.UniversalGauge157
import GoldbachATG.GaugeConservation156
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round160

namespace GoldbachATG.Rounds.Round161

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159
open GoldbachATG.ATGPricing160
open GoldbachATG.ATGPricingFlow161
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round160

set_option maxRecDepth 100000

def chain161_real : List Nat := chain160_real ++ [160]
def forward161 : List Nat := forward160

theorem chain161_real_length : chain161_real.length = 161 := by native_decide
theorem forward161_length : forward161.length = 19 := by native_decide

def Z622_PrecisionAmplification : Prop :=
  (∀ g A, atgGap161 g (A + 1) = 2 * atgGap161 g A) ∧
  (∀ c B, c * B ≤ twoPow148 (B + c)) ∧
  (∀ A B, A ≤ B → twoPow148 A ≤ twoPow148 B) ∧
  (∀ g u c A, 98 ≤ g →
    49 * atgCost161 u c A ≤ atgGap161 g (A + c + u + 15))

theorem Z622_holds : Z622_PrecisionAmplification := by
  exact ⟨atgGap_succ161, twoPow_mul_le161, twoPow_mono161,
    atg_gap_dominates_49_cost161⟩

def Z623_Certificates : Prop :=
    twoPow148 15 = 32768 ∧
    atgCost161 2 3 4 = 14 ∧
    atgGap161 98 15 = 3211264 ∧
    (7 * 9 ≤ twoPow148 (9 + 7)) ∧
    (49 * atgCost161 5 7 3 = 1274) ∧
    (atgGap161 98 3 = 784) ∧
    (784 < 1274) ∧
    (49 * atgCost161 5 7 3 ≤ atgGap161 98 (3 + 7 + 5 + 15)) ∧
    (atgGap161 98 (3 + 7 + 5 + 15) = 105226698752)

def Z623_TwoErrorAbsurdity : Prop :=
  (∀ c r u g A, 1 ≤ c → 98 ≤ g → 1 ≤ atgCost161 u c A →
    twoErrorLHS160 c r (atgGap161 g (A + c + u + 15)) ≤
      twoErrorRHS160 c (atgCost161 u c A) → False) ∧
  (¬ (49 * atgCost161 5 7 3 ≤ atgGap161 98 3) ∧
    (49 * atgCost161 5 7 3 ≤ atgGap161 98 (3 + 7 + 5 + 15))) ∧
  Z623_Certificates

theorem Z623_holds : Z623_TwoErrorAbsurdity := by
  exact ⟨atg_two_error_absurd161, no_amplification_fails161,
    by simpa [Z623_Certificates] using certificates161⟩

theorem round161_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round161_thm2 : Frontier161 := frontier161_compiles

theorem round161_thm3 :
    chain160_real.length = 160 /\
    forward161.length = 19 /\
    claims161.length = 199 /\ provedCount161 status161 = 148 /\
    frontierSize161 status161 = 51 /\ closureNum161 status161 = 74 /\
    history161.length = 156 /\
    provedCount161 status161 + frontierSize161 status161 = claims161.length := by
  exact ⟨chain160_real_length, forward161_length, by decide,
    progress161_proved, progress161_frontier, progress161_closure,
    progress161_history, progress161_partition⟩

def probe161 : List Nat :=
  [twoPow148 15, atgCost161 2 3 4, atgGap161 98 3,
   49 * atgCost161 5 7 3, atgAmplifiedPrecision161 3 7 5]

theorem probe161_value :
    probe161 = [32768, 14, 784, 1274, 30] := by native_decide

end GoldbachATG.Rounds.Round161
