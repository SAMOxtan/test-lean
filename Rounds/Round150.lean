/-
  Round150.lean — Deep Study 150 ledger and kernel certificates.

  NO new method name, NO new interface, NO new shadow model, NO new
  target Iff, NO new certificate family, NO new bound ON THE TARGET.
  Records the EXACT loss-excess dichotomy, the EXACT certificate-
  window identification, the collapse of infinite-precision
  uniformity to the A=0 finite fact, the barrier theorem
  `uniformLossDeficit150 <-> eventualHalfCount150`, and the
  CONSTRUCTIVE finite-window <-> unbounded-hit bridge with an
  explicit rate. chi FLAT at 72 (100*137/188 = 72 Nat division);
  reported FLAT.
-/
import GoldbachATG.Result2Unwinding149
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.ReflectionDuality130
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.KAxisStructure140
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round149

namespace GoldbachATG.Rounds.Round150

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141
open GoldbachATG.PathInjection142
open GoldbachATG.UpMassExchange143
open GoldbachATG.ExcursionInjection144
open GoldbachATG.FlatEdgeSplit145
open GoldbachATG.TelescopeExchange146
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round149

set_option maxRecDepth 100000

def chain150_real : List Nat := List.range 150
theorem chain150_real_length : chain150_real.length = 150 := by decide
def forward150 : List Nat := List.range 19
theorem forward150_length : forward150.length = 19 := by decide

/- ---------- Z578-Z581 ---------- -/

def Z578_GrowthMonotonicityAndDichotomy : Prop :=
  (∀ A, A ≤ twoPow148 A) ∧
  (∀ A, A < twoPow148 (A + 1)) ∧
  (∀ z k n t s, chainCorr137 z k n t ≤ chainCorr137 z k n (t + s)) ∧
  (∀ z k n t u, t ≤ u → chainCorr137 z k n t ≤ chainCorr137 z k n u) ∧
  (∀ z k j, oddProd123 z * (k + 1) ≤ oddProd123 z * (k + j + 1)) ∧
  (∀ z k' j, 0 < chainCorr137 z (k' + j) 1 (oddProd123 z * (k' + 1)) →
    0 < halfCount131 z (k' + j)) ∧
  (∀ z k A, 0 < e148 z k A ↔
    loss148 z k A < twoPow148 A * legCount144 (oddProd123 z * (k + 1))) ∧
  (∀ z k A, loss148 z k A = twoPow148 A * legCount144 (oddProd123 z * (k + 1)) ↔
    (∀ j, j < twoPow148 A →
      chainCorr137 z (k + j) 1 (oddProd123 z * (k + 1)) = 0)) ∧
  (∀ z k, e148 z k 0 = chainCorr137 z k 1 (oddProd123 z * (k + 1))) ∧
  (∀ z k, certWin149 z k 0 = certEvenStep119 (crtPoint123 z k))

theorem Z578_holds : Z578_GrowthMonotonicityAndDichotomy := by
  exact ⟨twoPow_ge_self150, twoPow_gt_self150, chainCorr_mono_add150,
         (fun z k n t u h => chainCorr_mono150 z k n t u h),
         H_mono_add150, chainCorr_lift_to_halfCount150,
         e148_pos_iff_loss_deficit150, loss_saturation_iff_no_window_hit150,
         e148_at_zero150, certWin_at_zero150⟩

def Z579_ExactWindowIdentification : Prop :=
  (∀ z k d, 2 ≤ z → certWinD149 z k d = hitWindow150 z k d) ∧
  (∀ z k d, 0 < hitWindow150 z k d ↔
    ∃ j, j < d ∧ 0 < halfCount131 z (k + j)) ∧
  (∀ z k A, 2 ≤ z → (0 < certWin149 z k A ↔
    ∃ j, j < twoPow148 A ∧ 0 < halfCount131 z (k + j))) ∧
  (∀ z k, 2 ≤ z → ((∀ A, 0 < certWin149 z k A) ↔ 0 < halfCount131 z k))

theorem Z579_holds : Z579_ExactWindowIdentification := by
  exact ⟨certWinD_eq_hitWindow150, hitWindow_pos_iff150,
         certWin_pos_iff_exists150, certWin_all_precisions_iff_halfCount150⟩

def Z580_BarrierAndBridge : Prop :=
  (∀ z, uniformLossDeficit150 z → eventualHalfCount150 z) ∧
  (∀ z, eventualHalfCount150 z → uniformLossDeficit150 z) ∧
  (∀ z, uniformLossDeficit150 z ↔ eventualHalfCount150 z) ∧
  (∀ z, 2 ≤ z → Result2 → uniformLossDeficit150 z) ∧
  (∀ z k, 2 ≤ z → (unboundedHit150 z k ↔ windowCover150 z k)) ∧
  (∀ z k, (∀ j, k ≤ j → 0 < halfCount131 z j) → unboundedHit150 z k) ∧
  (∀ z k, 2 ≤ z → Result2 → windowCover150 z k) ∧
  Frontier150 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z580_holds : Z580_BarrierAndBridge := by
  exact ⟨eventual_halfCount_of_uniform_loss_deficit150,
         uniform_loss_deficit_of_eventual_halfCount150, dichotomy_iff150,
         result2_gives_uniform_loss_deficit150,
         unbounded_hit_iff_window_cover150,
         (fun z k h => eventual_gives_unbounded150 z k h),
         result2_gives_window_cover150, frontier150_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

def Z581_NewWitnessCertificates : Prop :=
  (crtPoint123 3 2 = 630) ∧ (oddProd123 3 = 105) ∧
  (oddProd123 3 * (2 + 1) = 315) ∧
  (halfCount131 3 2 = 41) ∧ (legCount144 315 = 64) ∧
  (twoPow148 2 = 4) ∧ (e148 3 2 2 = 155) ∧
  (loss148 3 2 2 = 101) ∧
  (twoPow148 2 * legCount144 315 = 256) ∧
  (e148 3 2 2 + loss148 3 2 2 = 256) ∧
  (certWin149 3 2 2 = 4) ∧ (hitWindow150 3 2 4 = 4) ∧
  (excWinD149 3 2 4 = 0) ∧ (hitWinD149 3 2 315 4 = 4) ∧
  (chainCorr137 3 2 1 315 = 41) ∧
  (certEvenStep119 630 = 1) ∧ (excStep115 630 = 0) ∧
  (CoreAttack112.rC 630 = 82) ∧ (m123 630 630 = 82) ∧
  (probe150 = [41, 1, 0, 64, 155, 101, 4, 4, 0, 4, 41, 4]) ∧
  (loss148 3 2 2 < twoPow148 2 * legCount144 315)

theorem Z581_holds : Z581_NewWitnessCertificates := by
  unfold Z581_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round150_thm1 : Frontier150 := frontier150_compiles

theorem round150_thm2 : Z578_GrowthMonotonicityAndDichotomy := Z578_holds

theorem round150_thm3 : Z579_ExactWindowIdentification := Z579_holds

theorem round150_thm4 : Z580_BarrierAndBridge := Z580_holds

theorem round150_thm5 : Z581_NewWitnessCertificates := Z581_holds

theorem round150_thm6 :
    chain149_real.length = 149 /\ forward149.length = 19 /\
    chain150_real.length = 150 /\ forward150.length = 19 /\
    claims150.length = 188 /\ provedCount150 status150 = 137 /\
    frontierSize150 status150 = 51 /\ closureNum150 status150 = 72 /\
    history150.length = 145 /\
    provedCount150 status150 + frontierSize150 status150 = claims150.length := by
  exact ⟨chain149_real_length, forward149_length,
         chain150_real_length, forward150_length, by decide,
         progress150_proved, progress150_frontier, progress150_closure,
         progress150_history, progress150_partition⟩

theorem round150_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round150_thm8 :
    closureNum149 status149 = closureNum150 status150 ∧
    frontierSize149 status149 = frontierSize150 status150 := by
  exact ⟨progress150_chi_flat, progress150_flat_frontier⟩

theorem round150_dichotomy : Z578_GrowthMonotonicityAndDichotomy := Z578_holds
theorem round150_identification : Z579_ExactWindowIdentification := Z579_holds
theorem round150_barrier : Z580_BarrierAndBridge := Z580_holds
theorem round150_certificates : Z581_NewWitnessCertificates := Z581_holds

end GoldbachATG.Rounds.Round150
