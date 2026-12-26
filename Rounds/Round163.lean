/-
  Round163.lean — Deep Study 163 ledger and kernel certificates.

  THE BRIDGE-5 SKELETON IS A LOGICAL NO-OP; the remaining premise
  is NOT a finite kernel-decidable fact but the target itself.
  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family, NO new bound
  ON THE TARGET. chi FLAT at 74 (100*150/201 = 74 Nat division);
  measured by decide, NOT copied from any template; P RISES to 150.
-/
import GoldbachATG.BridgeDeflation163
import GoldbachATG.SpectralCrossing162
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.ATGPricing160
import Rounds.Round162

namespace GoldbachATG.Rounds.Round163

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
open GoldbachATG.SpectralCrossing162
open GoldbachATG.BridgeDeflation163
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round162

set_option maxRecDepth 100000

def chain163_real : List Nat := chain162_real ++ [162]
def forward163 : List Nat := forward162

theorem chain163_real_length : chain163_real.length = 163 := by native_decide
theorem forward163_length : forward163.length = 19 := by native_decide

def Z628_Deflation : Prop :=
  (∀ e U L (R : Prop), (¬ impossibleBounds163 e U L → R) ↔ R) ∧
  (∀ e U L, (¬ impossibleBounds163 e U L → True) ∧
    ¬ (¬ impossibleBounds163 e U L → False)) ∧
  (∀ (e U L : Nat → Nat),
    ¬ (∀ N, (¬ (e N ≤ U N ∧ L N ≤ e N ∧ U N < L N)) ↔ 0 < rC N))

theorem Z628_holds : Z628_Deflation := by
  exact ⟨bridge5_premise_iff163, bridge_data_countermodel163,
    bridge5_criterion_impossible163⟩

def Z629_CorrectedBridge : Prop :=
  (∀ N e U L, CorrectedBridge163 N e U L ↔ 0 < rC N) ∧
  (∀ N e U L (h : CorrectedBridge163 N e U L), 0 < rC N) ∧
  (∀ N e U L (h : CorrectedBridge163 N e U L), ¬ ¬ (0 < rC N)) ∧
  FrontierCertificates163

theorem Z629_holds : Z629_CorrectedBridge := by
  exact ⟨corrected_bridge_iff163, corrected_bridge_machine163,
    corrected_bridge_dne163,
    (by simpa [FrontierCertificates163] using certificates163)⟩

theorem round163_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round163_thm2 : Frontier163 := frontier163_compiles

theorem round163_thm3 :
    chain162_real.length = 162 /\
    forward163.length = 19 /\
    claims163.length = 201 /\ provedCount163 status163 = 150 /\
    frontierSize163 status163 = 51 /\ closureNum163 status163 = 74 /\
    history163.length = 158 /\
    provedCount163 status163 + frontierSize163 status163 = claims163.length := by
  exact ⟨chain162_real_length, forward163_length, by decide,
    progress163_proved, progress163_frontier, progress163_closure,
    progress163_history, progress163_partition⟩

def probe163 : List Nat :=
  [rC 0, rC 4, rC 8, rC 10, rC 98, rC 100]

theorem probe163_value : probe163 = [0, 1, 2, 3, 6, 12] := by native_decide

end GoldbachATG.Rounds.Round163
