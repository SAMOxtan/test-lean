/-
  Round155.lean — Deep Study 155 ledger and kernel certificates.

  NO new method name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET. Records the EXACT ADDITIVE FIBRE
  DECOMPOSITION of the consecutive hit-window into residue classes
  mod R, the EXACT DEFICIT of 154's two-axis exchange law (kept
  fibre + discarded fibres + explicit tail), the fact that 154's
  headline exchange inequality is a corollary, and the lost-fibre
  count 3^m - 1. chi FLAT at 73 (100*142/193 = 73 Nat division);
  reported FLAT.
-/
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
import Rounds.Round154

namespace GoldbachATG.Rounds.Round155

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round154

set_option maxRecDepth 100000

def chain155_real : List Nat := List.range 155
theorem chain155_real_length : chain155_real.length = 155 := by decide
def forward155 : List Nat := List.range 19
theorem forward155_length : forward155.length = 19 := by decide

/- ---------- Z598-Z601 ---------- -/

def Z598_ResidueAlgebra : Prop :=
  (∀ z k R d i, fibreSum155 z k R (d + 1) i =
    fibreSum155 z k R d i + residueBlock155 z k R d i) ∧
  (∀ z k R d i, residueBlock155 z k R d i =
    hitWindow150 z (k + R * d) i) ∧
  (∀ z k R i, fibreSum155 z k R 0 i = 0) ∧
  (∀ z k R d, fibreSum155 z k R d 1 = sparseHitWindow154 z k R d) ∧
  (∀ z k R d i, fibreSum155 z k R d (i + 1) =
    sparseHitWindow154 z k R d + fibreSum155 z (k + 1) R d i) ∧
  (∀ z m k0 A, 2 ≤ z → restMass155 z m k0 A ≤
    certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m))

theorem Z598_holds : Z598_ResidueAlgebra := by
  exact ⟨fibreSum_succ_d155, residueBlock_eq_window155,
         fibreSum_zero_d155, fibre_first155, fibre_first_rest155,
         restMass_exact_complement155⟩

def Z599_ExactFibreDecompositionAndDeficit : Prop :=
  (∀ z k R d, fibreSum155 z k R d R = hitWindow150 z k (R * d)) ∧
  (∀ z k R d, 1 ≤ R → hitWindow150 z k (R * d) =
    sparseHitWindow154 z k R d + fibreSum155 z (k + 1) R d (R - 1)) ∧
  (∀ z m k0 A, 2 ≤ z →
    certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m) =
      certWin149 (z + m) k0 A + restMass155 z m k0 A +
        exchangeTail155 z m k0 A) ∧
  (∀ z m k0 A, 2 ≤ z → certWin149 (z + m) k0 A ≤
    certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m)) ∧
  Frontier155 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z599_holds : Z599_ExactFibreDecompositionAndDeficit := by
  exact ⟨fibre_decomposition155, fibre_decomposition_rest155,
         exchange_deficit155, exchange_from_deficit155,
         frontier155_compiles, gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

def Z600_LostFibresAndEmptyLimit : Prop :=
  (∀ z m, 3 ^ m - 1 ≤ scaleProd153 z m - 1) ∧
  (∀ z m, 1 ≤ m → 2 ≤ scaleProd153 z m - 1) ∧
  (∀ z k, (∃ m, ∀ t, 1 ≤ t → scaleIndex153 z m t ≠ k) ∧
    (∀ m, 3 ^ m - 1 ≤ scaleProd153 z m - 1)) ∧
  (∀ z m, 3 ^ m ≤ scaleProd153 z m ∧
    scaleProd153 z m < scaleProd153 z (m + 1)) ∧
  (∀ z m, eventualHalfCount150 z → eventualHalfCount150 (z + m))

theorem Z600_holds : Z600_LostFibresAndEmptyLimit := by
  exact ⟨lost_fibres155, discarded_fibres155,
         partition_and_empty_limit155,
         (fun z m => ⟨scaleProd_ge_pow153 z m, scaleProd_strict153 z m⟩),
         eventual_upward153⟩

def Z601_NewWitnessCertificates : Prop :=
  (fibreSum155 2 6 7 1 7 = 7) ∧
  (fibreSum155 2 6 7 2 7 = 14) ∧
  (fibreSum155 2 0 7 1 7 = 7) ∧
  (fibreSum155 2 7 7 1 6 = 6) ∧
  (sparseHitWindow154 2 6 7 1 = 1) ∧
  (residueBlock155 2 6 7 0 7 = 7) ∧
  (residueBlock155 2 6 7 1 7 = 7) ∧
  (hitWindow150 2 6 7 = 7) ∧
  (hitWindow150 2 13 7 = 7) ∧ (hitWindow150 2 20 7 = 7) ∧
  (certWin149 3 0 0 = 1) ∧ (certWin149 2 6 0 = 1) ∧
  (certWin149 2 0 0 = 1) ∧ (certWin149 2 0 1 = 2) ∧
  (hitWindow150 2 0 2 = 2) ∧
  (restMass155 2 0 0 0 = 0) ∧
  (exchangeTail155 2 0 0 0 = 1) ∧
  (scaleProd153 2 1 = 7) ∧ (scaleProd153 2 2 = 63) ∧
  (scaleProd153 2 3 = 693) ∧
  (scaleIndex153 2 1 1 = 6) ∧ (twoPow148 7 = 128) ∧
  (certWin149 2 0 1 = certWin149 2 0 0 + restMass155 2 0 0 0 +
    exchangeTail155 2 0 0 0) ∧
  (hitWindow150 2 6 7 = sparseHitWindow154 2 6 7 1 +
    fibreSum155 2 7 7 1 6) ∧
  (probe155 = [7, 14, 6, 1, 7, 7, 7, 2, 0, 1, 63, 128])

theorem Z601_holds : Z601_NewWitnessCertificates := by
  unfold Z601_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round155_thm1 : Frontier155 := frontier155_compiles

theorem round155_thm2 : Z598_ResidueAlgebra := Z598_holds

theorem round155_thm3 : Z599_ExactFibreDecompositionAndDeficit := Z599_holds

theorem round155_thm4 : Z600_LostFibresAndEmptyLimit := Z600_holds

theorem round155_thm5 : Z601_NewWitnessCertificates := Z601_holds

theorem round155_thm6 :
    chain154_real.length = 154 /\ forward154.length = 19 /\
    chain155_real.length = 155 /\ forward155.length = 19 /\
    claims155.length = 193 /\ provedCount155 status155 = 142 /\
    frontierSize155 status155 = 51 /\ closureNum155 status155 = 73 /\
    history155.length = 150 /\
    provedCount155 status155 + frontierSize155 status155 = claims155.length := by
  exact ⟨chain154_real_length, forward154_length,
         chain155_real_length, forward155_length, by decide,
         progress155_proved, progress155_frontier, progress155_closure,
         progress155_history, progress155_partition⟩

theorem round155_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round155_thm8 :
    closureNum154 status154 = closureNum155 status155 ∧
    frontierSize154 status154 = frontierSize155 status155 := by
  exact ⟨progress155_chi_flat, progress155_flat_frontier⟩

theorem round155_decomposition : Z599_ExactFibreDecompositionAndDeficit := Z599_holds
theorem round155_residue : Z598_ResidueAlgebra := Z598_holds
theorem round155_lost : Z600_LostFibresAndEmptyLimit := Z600_holds
theorem round155_certificates : Z601_NewWitnessCertificates := Z601_holds

end GoldbachATG.Rounds.Round155
