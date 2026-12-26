/-
  Round156.lean — Deep Study 156 ledger and kernel certificates.

  NO new method name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET. Records the exact MISS GAUGE, its
  conservation / additivity / dual fibre decomposition, the fact
  that 154-155's exchange deficit is NOTHING BUT gauge additivity
  (NO FREE LUNCH), the exact CRT tiling and one-tile / blind-class
  theorem, the conditional degeneracy theorem, and the exact
  identification of the frontier with the eventual vanishing of
  the gauge. chi FLAT at 73 (100*143/194 = 73 Nat division);
  reported FLAT.
-/
import GoldbachATG.GaugeConservation156
import GoldbachATG.ResidueDecomposition155
import GoldbachATG.TwoAxisExchange154
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.NoCounterexample151
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round155

namespace GoldbachATG.Rounds.Round156

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.ExcursionInjection144
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.NoCounterexample151
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.TwoAxisExchange154
open GoldbachATG.ResidueDecomposition155
open GoldbachATG.GaugeConservation156
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round155

set_option maxRecDepth 100000

def chain156_real : List Nat := List.range 156
theorem chain156_real_length : chain156_real.length = 156 := by decide
def forward156 : List Nat := List.range 19
theorem forward156_length : forward156.length = 19 := by decide

/- ---------- Z602-Z605 ---------- -/

def Z602_MissGaugeAlgebra : Prop :=
  (∀ z k d, hitWindow150 z k d + missWindow156 z k d = d) ∧
  (∀ z k d, missWindow156 z k d = 0 ↔
    ∀ j, j < d → 0 < halfCount131 z (k + j)) ∧
  (∀ z k d e, missWindow156 z k (d + e) =
    missWindow156 z k d + missWindow156 z (k + d) e) ∧
  (∀ z k R d, sparseHitWindow154 z k R d +
    missSparse156 z k R d = d) ∧
  (∀ z k R d i, fibreSum155 z k R d i +
    missFibreSum156 z k R d i = i * d) ∧
  (∀ z k R d, missFibreSum156 z k R d R =
    missWindow156 z k (R * d)) ∧
  (∀ z k R d i, missBlock156 z k R d i =
    missWindow156 z (k + R * d) i) ∧
  (∀ z k R d i, missFibreSum156 z k R (d + 1) i =
    missFibreSum156 z k R d i + missBlock156 z k R d i) ∧
  (∀ z k R d i, missFibreSum156 z k R d (i + 1) =
    missSparse156 z k R d + missFibreSum156 z (k + 1) R d i)

theorem Z602_holds : Z602_MissGaugeAlgebra := by
  exact ⟨hit_plus_miss156, miss_eq_zero_iff156, miss_add156,
         sparse_plus_miss156, fibre_plus_missFibre156,
         miss_fibre_decomposition156, missBlock_eq_window156,
         missFibreSum_succ_d156, missFibreSum_first_rest156⟩

def Z603_NoFreeLunch : Prop :=
  (∀ z m k0 d, missSparse156 z (scaleIndex153 z m (k0 + 1))
    (scaleProd153 z m) d = missWindow156 (z + m) k0 d) ∧
  (∀ z m k0 A, missWindow156 z (scaleIndex153 z m (k0 + 1))
      (twoPow148 (A + scaleProd153 z m)) =
    missSparse156 z (scaleIndex153 z m (k0 + 1))
      (scaleProd153 z m) (twoPow148 A) +
    discardedMiss156 z m k0 A + tailMiss156 z m k0 A) ∧
  (∀ z m k0 A, missWindow156 (z + m) k0 (twoPow148 A) ≤
    missWindow156 z (scaleIndex153 z m (k0 + 1))
      (twoPow148 (A + scaleProd153 z m))) ∧
  (∀ z m k0 A, 2 ≤ z →
    (certWin149 (z + m) k0 A + missWindow156 (z + m) k0 (twoPow148 A) =
      twoPow148 A) ∧
    (certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m) +
      missWindow156 z (scaleIndex153 z m (k0 + 1))
        (twoPow148 (A + scaleProd153 z m)) =
      twoPow148 (A + scaleProd153 z m))) ∧
  Frontier156 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z603_holds : Z603_NoFreeLunch := by
  exact ⟨miss_tower156, exchange_deficit_as_gauge156,
         exchange_is_gauge_mono156, deficit_is_gauge_complement156,
         frontier156_compiles, gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

def Z604_TilingAndFrontierGauge : Prop :=
  (∀ R d j, 1 ≤ R → j < R * d →
    ∃ i, i < R ∧ ∃ t, t < d ∧ j = i + R * t) ∧
  (∀ R i1 t1 i2 t2, 1 ≤ R → i1 < R → i2 < R →
    i1 + R * t1 = i2 + R * t2 → i1 = i2 ∧ t1 = t2) ∧
  (∀ z m t i, 1 ≤ t → 1 ≤ i → i < scaleProd153 z m →
    ∀ t', scaleIndex153 z m t' ≠ scaleIndex153 z m t + i) ∧
  (∀ z m k0, (∀ i, 1 ≤ i → i < scaleProd153 z m →
      ∀ t t', scaleIndex153 z m t' ≠
        scaleIndex153 z m (k0 + 1) + i + scaleProd153 z m * t) ∧
    3 ^ m - 1 ≤ scaleProd153 z m - 1) ∧
  (∀ z, eventualHalfCount150 z ↔
    ∃ K, ∀ k, K ≤ k → missWindow156 z k 1 = 0) ∧
  (∀ z K d, (∀ k, K ≤ k → missWindow156 z k 1 = 0) →
    missWindow156 z K d = 0) ∧
  (∀ z k W R d s, 1 ≤ R → W = R * d + s →
    (∀ j, j < W → 0 < halfCount131 z (k + j)) →
    missWindow156 z k W = 0 ∧
    hitWindow150 z k W = W ∧
    hitWindow150 z k (R * d) = R * d ∧
    sparseHitWindow154 z k R d = d ∧
    fibreSum155 z (k + 1) R d (R - 1) = (R - 1) * d ∧
    W = d + (R - 1) * d + s) ∧
  (∀ z m, 3 ^ m ≤ scaleProd153 z m ∧
    scaleProd153 z m < scaleProd153 z (m + 1)) ∧
  (∀ z m, eventualHalfCount150 z → eventualHalfCount150 (z + m))

theorem Z604_holds : Z604_TilingAndFrontierGauge := by
  exact ⟨tiling156, tiling_unique156, one_tile156, blind_classes156,
         frontier_iff_gauge156, gauge_all_windows156,
         dense_degeneracy156,
         (fun z m => ⟨scaleProd_ge_pow153 z m, scaleProd_strict153 z m⟩),
         eventual_upward153⟩

def Z605_NewWitnessCertificates : Prop :=
  (missWindow156 2 6 7 = 0) ∧
  (missWindow156 2 0 2 = 0) ∧
  (missSparse156 2 6 7 1 = 0) ∧
  (missBlock156 2 6 7 0 7 = 0) ∧
  (missFibreSum156 2 6 7 1 7 = 0) ∧
  (missFibreSum156 2 7 7 1 6 = 0) ∧
  (discardedMiss156 2 0 0 0 = 0) ∧
  (tailMiss156 2 0 0 0 = 0) ∧
  (sparseHitWindow154 2 6 7 1 = 1) ∧
  (fibreSum155 2 6 7 1 7 = 7) ∧
  (fibreSum155 2 7 7 1 6 = 6) ∧
  (hitWindow150 2 6 7 = 7) ∧
  (certWin149 2 0 1 = 2) ∧ (certWin149 3 0 0 = 1) ∧
  (exchangeTail155 2 0 0 0 = 1) ∧
  (restMass155 2 0 0 0 = 0) ∧
  (scaleProd153 2 1 = 7) ∧ (scaleProd153 2 2 = 63) ∧
  (scaleProd153 2 3 = 693) ∧
  (scaleIndex153 2 1 1 = 6) ∧ (scaleIndex153 2 1 2 = 13) ∧
  (scaleIndex153 2 2 1 = 62) ∧ (scaleIndex153 2 2 2 = 125) ∧
  (twoPow148 7 = 128) ∧ (twoPow148 8 = 256) ∧
  (halfCount131 2 6 = 19) ∧ (halfCount131 3 0 = 19) ∧
  (certWinD149 2 0 9 = 9) ∧
  (hitWindow150 2 6 7 + missWindow156 2 6 7 = 7) ∧
  (fibreSum155 2 6 7 1 7 + missFibreSum156 2 6 7 1 7 = 7) ∧
  (probe156 = [0, 0, 0, 0, 0, 0, 1, 7, 6, 7, 2, 125, 693, 128])

theorem Z605_holds : Z605_NewWitnessCertificates := by
  unfold Z605_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round156_thm1 : Frontier156 := frontier156_compiles

theorem round156_thm2 : Z602_MissGaugeAlgebra := Z602_holds

theorem round156_thm3 : Z603_NoFreeLunch := Z603_holds

theorem round156_thm4 : Z604_TilingAndFrontierGauge := Z604_holds

theorem round156_thm5 : Z605_NewWitnessCertificates := Z605_holds

theorem round156_thm6 :
    chain155_real.length = 155 /\ forward155.length = 19 /\
    chain156_real.length = 156 /\ forward156.length = 19 /\
    claims156.length = 194 /\ provedCount156 status156 = 143 /\
    frontierSize156 status156 = 51 /\ closureNum156 status156 = 73 /\
    history156.length = 151 /\
    provedCount156 status156 + frontierSize156 status156 = claims156.length := by
  exact ⟨chain155_real_length, forward155_length,
         chain156_real_length, forward156_length, by decide,
         progress156_proved, progress156_frontier, progress156_closure,
         progress156_history, progress156_partition⟩

theorem round156_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round156_thm8 :
    closureNum155 status155 = closureNum156 status156 ∧
    frontierSize155 status155 = frontierSize156 status156 := by
  exact ⟨progress156_chi_flat, progress156_flat_frontier⟩

theorem round156_gauge : Z602_MissGaugeAlgebra := Z602_holds
theorem round156_no_free_lunch : Z603_NoFreeLunch := Z603_holds
theorem round156_tiling : Z604_TilingAndFrontierGauge := Z604_holds
theorem round156_certificates : Z605_NewWitnessCertificates := Z605_holds

end GoldbachATG.Rounds.Round156
