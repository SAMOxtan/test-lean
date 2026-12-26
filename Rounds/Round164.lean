/-
  Round164.lean — Deep Study 164 ledger and kernel certificates.

  THE EXACT MISSING LEMMA IS SUPPLIED ON THE ODD HALF: an
  unconditional exact reflection double count reduces 0 < rC N to ONE
  kernel-decidable primality decision; the obstruction is measured to
  sit on the EVEN half. NO new interface theorem about the conjecture,
  NO new shadow model of the target, NO new target Iff, NO new
  certificate family, NO new bound ON THE TARGET.
  chi FLAT at 74 (100*151/202 = 74 Nat division); measured by decide,
  NOT copied from any template; P RISES to 151.
-/
import GoldbachATG.ReflectionOdd164
import GoldbachATG.BridgeDeflation163
import GoldbachATG.SpectralCrossing162
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.ATGPricing160
import Rounds.Round163

namespace GoldbachATG.Rounds.Round164

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.MajorantCeiling124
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
open GoldbachATG.SpectralCrossing162
open GoldbachATG.BridgeDeflation163
open GoldbachATG.ReflectionOdd164
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round163

set_option maxRecDepth 100000

def chain164_real : List Nat := chain163_real ++ [163]
def forward164 : List Nat := forward163

theorem chain164_real_length : chain164_real.length = 164 := by native_decide
theorem forward164_length : forward164.length = 19 := by native_decide

def Z630_ReflectionOdd : Prop :=
  (∀ N p, N % 2 = 1 → 3 ≤ N → p ≤ N →
      CoreAttack112.primeB p = true →
      CoreAttack112.primeB (N - p) = true → p = 2 ∨ p = N - 2) ∧
  (∀ N, N % 2 = 1 → 3 ≤ N →
      CoreAttack112.rC N = oddSlope164 N) ∧
  (∀ N, N % 2 = 1 → 3 ≤ N →
      (0 < CoreAttack112.rC N ↔ CoreAttack112.primeB (N - 2) = true))

theorem Z630_holds : Z630_ReflectionOdd := by
  exact ⟨(by intro N p hodd hN hp hb1 hb2;
              exact odd_pair_support164 N p hodd hN hp hb1 hb2),
    odd_rC_exact164, odd_target_iff_prime164⟩

def Z631_MissingLemma : Prop :=
  (∀ N e U L, N % 2 = 1 → 3 ≤ N →
      (CorrectedBridge163 N e U L ↔
        CoreAttack112.primeB (N - 2) = true)) ∧
  (∀ N, 4 ≤ N → oddDecisionCost164 N = N - 4) ∧
  (CoreAttack112.primeB (5 - 2) = true ∧
    CoreAttack112.primeB (11 - 2) = false) ∧
  (∀ N0, CertFull119 N0 ↔
      ∀ k, (N0 + k + 1) % 2 = 0 →
        0 < CoreAttack112.rC (N0 + k + 1)) ∧
  FrontierCertificates164

theorem Z631_holds : Z631_MissingLemma := by
  exact ⟨odd_corrected_bridge164, odd_cost_linear164,
    odd_witness_variation164, certFull_even_only164,
    (by simpa [FrontierCertificates164] using certificates164)⟩

theorem round164_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round164_thm2 : Frontier164 := frontier164_compiles

theorem round164_thm3 :
    chain163_real.length = 163 /\
    forward164.length = 19 /\
    claims164.length = 202 /\ provedCount164 status164 = 151 /\
    frontierSize164 status164 = 51 /\ closureNum164 status164 = 74 /\
    history164.length = 159 /\
    provedCount164 status164 + frontierSize164 status164 = claims164.length := by
  exact ⟨chain163_real_length, forward164_length, by decide,
    progress164_proved, progress164_frontier, progress164_closure,
    progress164_history, progress164_partition⟩

def probe164 : List Nat :=
  [CoreAttack112.rC 3, CoreAttack112.rC 5, CoreAttack112.rC 11,
   CoreAttack112.rC 19, CoreAttack112.rC 23, CoreAttack112.rC 99]

theorem probe164_value : probe164 = [0, 2, 0, 2, 0, 2] := by native_decide

end GoldbachATG.Rounds.Round164
