/-
  Round154.lean — Deep Study 154 ledger and kernel certificates.

  NO new method name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET. Records the EXACT TWO-AXIS EXCHANGE
  LAW (precision A vs tower depth m): the layer-(z+m) window IS an
  R-spaced sparse sub-window of layer z, the exact price A + R with
  R >= 3^m, the measured NUMERICAL commutation vs STRUCTURAL
  disjointness distinction, and the EMPTY INVERSE LIMIT of the
  information filtration. chi FLAT at 73 (100*141/192 = 73 Nat
  division); reported FLAT.
-/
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
import Rounds.Round153

namespace GoldbachATG.Rounds.Round154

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round153

set_option maxRecDepth 100000

def chain154_real : List Nat := List.range 154
theorem chain154_real_length : chain154_real.length = 154 := by decide
def forward154 : List Nat := List.range 19
theorem forward154_length : forward154.length = 19 := by decide

/- ---------- Z594-Z597 ---------- -/

def Z594_ExactTwoAxisAlgebra : Prop :=
  (∀ A B, twoPow148 (A + B) = twoPow148 A * twoPow148 B) ∧
  (∀ z k d e, hitWindow150 z k (d + e) =
    hitWindow150 z k d + hitWindow150 z (k + d) e) ∧
  (∀ z k d, hitWindow150 z k (d + 1) =
    (if 0 < halfCount131 z k then 1 else 0) + hitWindow150 z (k + 1) d) ∧
  (∀ z k d e, d ≤ e → hitWindow150 z k d ≤ hitWindow150 z k e) ∧
  (∀ z k e, 1 ≤ e → (if 0 < halfCount131 z k then 1 else 0) ≤
    hitWindow150 z k e) ∧
  (∀ z m t j, 1 ≤ t → scaleIndex153 z m t + scaleProd153 z m * j =
    scaleIndex153 z m (t + j)) ∧
  (∀ n, n + 1 ≤ 3 ^ n)

theorem Z594_holds : Z594_ExactTwoAxisAlgebra := by
  exact ⟨twoPow_add154, hitWindow_add154, hitWindow_head154,
         hitWindow_mono154, atom_le_hitWindow154, scaleIndex_add154,
         three_pow_ge_succ154⟩

def Z595_SparseIdentificationAndExchange : Prop :=
  (∀ z m k0 d, sparseHitWindow154 z (scaleIndex153 z m (k0 + 1))
    (scaleProd153 z m) d = hitWindow150 (z + m) k0 d) ∧
  (∀ z k R d, 1 ≤ R → sparseHitWindow154 z k R d ≤
    hitWindow150 z k (R * d)) ∧
  (∀ z m k0 A, 2 ≤ z → certWin149 (z + m) k0 A ≤
    certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m)) ∧
  (∀ z m A, A + 3 ^ m ≤ A + scaleProd153 z m) ∧
  (∀ z m A, scaleProd153 z m * twoPow148 A ≤
    twoPow148 (A + scaleProd153 z m)) ∧
  Frontier154 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z595_holds : Z595_SparseIdentificationAndExchange := by
  exact ⟨sparseHitWindow_eq_tower154, sparseHitWindow_le_window154,
         twoAxisExchange154, exchange_price154, window_price154,
         frontier154_compiles, gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

def Z596_StructuralDisjointnessAndEmptyLimit : Prop :=
  (∀ K R d j, d ≤ R → 1 ≤ j → K + d ≤ K + R * j) ∧
  (∀ z m A, twoPow148 A ≤ 3 ^ m → ∀ j, 1 ≤ j →
    scaleIndex153 z m (A + 1) + twoPow148 A ≤
      scaleIndex153 z m (A + 1) + scaleProd153 z m * j) ∧
  (∀ z k, ∃ m, ∀ t, 1 ≤ t → scaleIndex153 z m t ≠ k) ∧
  (∀ z m, scaleIndex153 z m 0 = 0 ∧
    (∀ t, 1 ≤ t → scaleIndex153 z m t + 1 = scaleProd153 z m * t)) ∧
  (∀ z m, 3 ^ m ≤ scaleProd153 z m ∧
    scaleProd153 z m < scaleProd153 z (m + 1)) ∧
  (∀ z m, eventualHalfCount150 z → eventualHalfCount150 (z + m))

theorem Z596_holds : Z596_StructuralDisjointnessAndEmptyLimit := by
  exact ⟨sparse_outside_window154, support_threshold154,
         no_common_index154, truncation_artifact154,
         (fun z m => ⟨scaleProd_ge_pow153 z m, scaleProd_strict153 z m⟩),
         eventual_upward153⟩

def Z597_NewWitnessCertificates : Prop :=
  (scaleProd153 2 1 = 7) ∧ (scaleProd153 2 2 = 63) ∧
  (scaleProd153 2 3 = 693) ∧
  (scaleIndex153 2 1 1 = 6) ∧ (scaleIndex153 2 2 1 = 62) ∧
  (twoPow148 7 = 128) ∧ (twoPow148 8 = 256) ∧
  (certWin149 3 0 0 = 1) ∧ (certWin149 2 6 0 = 1) ∧
  (certWin149 2 6 0 = certWin149 3 0 0) ∧
  (hitWindow150 2 6 7 = 7) ∧
  (sparseHitWindow154 2 6 7 1 = 1) ∧
  (halfCount131 2 6 = 19) ∧ (halfCount131 3 0 = 19) ∧
  (crtPoint123 3 0 = 210) ∧ (oddProd123 2 = 15) ∧
  (certWinD149 2 0 9 = 9) ∧
  (3 ^ 1 ≤ scaleProd153 2 1) ∧ (3 ^ 2 ≤ scaleProd153 2 2) ∧
  (probe154 = [7, 63, 693, 6, 62, 128, 1, 1, 7, 1, 19, 9])

theorem Z597_holds : Z597_NewWitnessCertificates := by
  unfold Z597_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round154_thm1 : Frontier154 := frontier154_compiles

theorem round154_thm2 : Z594_ExactTwoAxisAlgebra := Z594_holds

theorem round154_thm3 : Z595_SparseIdentificationAndExchange := Z595_holds

theorem round154_thm4 : Z596_StructuralDisjointnessAndEmptyLimit := Z596_holds

theorem round154_thm5 : Z597_NewWitnessCertificates := Z597_holds

theorem round154_thm6 :
    chain153_real.length = 153 /\ forward153.length = 19 /\
    chain154_real.length = 154 /\ forward154.length = 19 /\
    claims154.length = 192 /\ provedCount154 status154 = 141 /\
    frontierSize154 status154 = 51 /\ closureNum154 status154 = 73 /\
    history154.length = 149 /\
    provedCount154 status154 + frontierSize154 status154 = claims154.length := by
  exact ⟨chain153_real_length, forward153_length,
         chain154_real_length, forward154_length, by decide,
         progress154_proved, progress154_frontier, progress154_closure,
         progress154_history, progress154_partition⟩

theorem round154_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round154_thm8 :
    closureNum153 status153 = closureNum154 status154 ∧
    frontierSize153 status153 = frontierSize154 status154 := by
  exact ⟨progress154_chi_flat, progress154_flat_frontier⟩

theorem round154_algebra : Z594_ExactTwoAxisAlgebra := Z594_holds
theorem round154_exchange : Z595_SparseIdentificationAndExchange := Z595_holds
theorem round154_disjoint : Z596_StructuralDisjointnessAndEmptyLimit := Z596_holds
theorem round154_certificates : Z597_NewWitnessCertificates := Z597_holds

end GoldbachATG.Rounds.Round154
