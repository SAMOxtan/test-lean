/-
  Round162.lean — Deep Study 162 ledger and kernel certificates.

  ATG's OWN CERTIFICATE COVERS EVERY PRECISION LAYER; the remaining
  input is a finite kernel-decidable fact, not an analytic estimate.
  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family, NO new bound
  ON THE TARGET. chi FLAT at 74 (100*149/200 = 74 Nat division);
  measured by decide, NOT copied from any template.
-/
import GoldbachATG.SpectralCrossing162
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.ATGPricing160
import Rounds.Round161

namespace GoldbachATG.Rounds.Round162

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round161

set_option maxRecDepth 100000

def chain162_real : List Nat := chain161_real ++ [161]
def forward162 : List Nat := forward161

theorem chain162_real_length : chain162_real.length = 162 := by native_decide
theorem forward162_length : forward162.length = 19 := by native_decide

def Z624_LayerCertificate : Prop :=
  (∀ c r u g A, 1 ≤ c → 98 ≤ g → 1 ≤ atgCost161 u c A →
    stabCost162 c u A < stabGap162 c r g u A) ∧
  (∀ c r u g A s q, 1 ≤ c → 98 ≤ g →
    1 ≤ atgCost161 u c (A + s * q) →
    stabCost162 c u (A + s * q) < stabGap162 c r g u (A + s * q)) ∧
  (∀ c r u g A, 1 ≤ c → 98 ≤ g → 1 ≤ atgCost161 u c A →
    ¬ (stabGap162 c r g u A ≤ stabCost162 c u A))

theorem Z624_holds : Z624_LayerCertificate := by
  exact ⟨atg_stability_fails_layer162, atg_certificate_covers_layers162,
    no_monotone_stability_certificate162⟩

def Z625_CrossingAndTransfer : Prop :=
  (∀ F G a d, F a ≤ G a → F (a + d + 1) > G (a + d + 1) →
    let x0 := lastGood162 F G a d
    (a ≤ x0 ∧ x0 ≤ a + d) ∧ (F x0 ≤ G x0) ∧
    (F (x0 + 1) > G (x0 + 1)) ∧
    (∀ x, a ≤ x → x ≤ x0 → F x ≤ G x)) ∧
  (∀ F G s a q, periodicOn162 F G s a → F a ≤ G a →
    F (a + s * q) ≤ G (a + s * q)) ∧
  (¬ periodicOn162 spike162 (fun _ => 0) 2 0) ∧
  FrontierCertificates162

theorem Z625_holds : Z625_CrossingAndTransfer := by
  exact ⟨crossing_certificate162, certificate_transfer162,
    broken_period_full162,
    (by simpa [FrontierCertificates162] using certificates162)⟩

theorem round162_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round162_thm2 : Frontier162 := frontier162_compiles

theorem round162_thm3 :
    chain161_real.length = 161 /\
    forward162.length = 19 /\
    claims162.length = 200 /\ provedCount162 status162 = 149 /\
    frontierSize162 status162 = 51 /\ closureNum162 status162 = 74 /\
    history162.length = 157 /\
    provedCount162 status162 + frontierSize162 status162 = claims162.length := by
  exact ⟨chain161_real_length, forward162_length, by decide,
    progress162_proved, progress162_frontier, progress162_closure,
    progress162_history, progress162_partition⟩

def probe162 : List Nat :=
  [lastGood162 spike162 (fun _ => 0) 0 5,
   atgCost161 5 7 3, atgGap161 98 3, 49 * atgCost161 5 7 3,
   atgAmplifiedPrecision161 3 7 5]

theorem probe162_value :
    probe162 = [3, 26, 784, 1274, 30] := by native_decide

end GoldbachATG.Rounds.Round162
