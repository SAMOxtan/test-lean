/-
  Round153.lean — Deep Study 153 ledger and kernel certificates.

  NO new method name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET. Records the multiplicative
  renormalization semigroup of the modulus tower, its composition
  law, strict contraction / density collapse, the exact
  renormalization of the frontier variable, and the DIRECTION
  REVERSAL (pointwise upward blind, eventual upward with the same
  rate). chi FLAT at 73 (100*140/191 = 73 Nat division); reported
  FLAT.
-/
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
import Rounds.Round152

namespace GoldbachATG.Rounds.Round153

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round152

set_option maxRecDepth 100000

def chain153_real : List Nat := List.range 153
theorem chain153_real_length : chain153_real.length = 153 := by decide
def forward153 : List Nat := List.range 19
theorem forward153_length : forward153.length = 19 := by decide

/- ---------- Z590-Z593 ---------- -/

def Z590_RenormalizationSemigroup : Prop :=
  (∀ z m, scaleProd153 z (m + 1) =
    scaleProd153 z m * modulusStep152 (z + m)) ∧
  (∀ z m, 0 < scaleProd153 z m) ∧
  (∀ z m, 1 ≤ scaleProd153 z m) ∧
  (∀ z m, 3 * scaleProd153 z m ≤ scaleProd153 z (m + 1)) ∧
  (∀ z m, 3 ^ m ≤ scaleProd153 z m) ∧
  (∀ z m, scaleProd153 z m < scaleProd153 z (m + 1)) ∧
  (∀ z m1 m2, scaleProd153 z (m1 + m2) =
    scaleProd153 z m1 * scaleProd153 (z + m1) m2) ∧
  (∀ z m, oddProd123 (z + m) = oddProd123 z * scaleProd153 z m) ∧
  (∀ z m t, 1 ≤ t → scaleIndex153 z m t + 1 = scaleProd153 z m * t)

theorem Z590_holds : Z590_RenormalizationSemigroup := by
  exact ⟨scaleProd153_succ, scaleProd_pos153, scaleProd_ge_one153,
         scaleProd_triple153, scaleProd_ge_pow153, scaleProd_strict153,
         scaleProd_compose153, oddProd_ladder153, scaleIndex_succ153⟩

def Z591_TowerRenormalizationOfFrontier : Prop :=
  (∀ z m t, 1 ≤ t → crtPoint123 (z + m) (t - 1) =
    crtPoint123 z (scaleIndex153 z m t)) ∧
  (∀ z m t, 1 ≤ t → halfCount131 (z + m) (t - 1) =
    halfCount131 z (scaleIndex153 z m t)) ∧
  Frontier153 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z591_holds : Z591_TowerRenormalizationOfFrontier := by
  exact ⟨crtPoint_tower153, halfCount_tower153, frontier153_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

def Z592_DirectionReversalAndDensityCollapse : Prop :=
  (∀ z k, k + 1 < modulusStep152 z → ∀ j, sampledIndex152 z j ≠ k) ∧
  (0 < halfCount131 2 0 ∧ ∀ j, sampledIndex152 2 j ≠ 0) ∧
  (∀ z m, eventualHalfCount150 z → eventualHalfCount150 (z + m)) ∧
  (∀ z m k, 1 ≤ z + m →
    crtPoint123 (z + m) k % oddProd123 (z + m + 1) ≠ 1) ∧
  (∀ z m, 3 ^ m ≤ scaleProd153 z m ∧
    scaleProd153 z m < scaleProd153 z (m + 1) ∧
    3 * scaleProd153 z m ≤ scaleProd153 z (m + 1)) ∧
  (∀ z k, 0 < halfCount131 (z + 1) k →
    0 < halfCount131 z (sampledIndex152 z k))

theorem Z592_holds : Z592_DirectionReversalAndDensityCollapse := by
  exact ⟨upward_blind_segment153, pointwise_blind_witness153,
         eventual_upward153, covering_gap_tower153,
         density_collapse153, downward_inheritance152⟩

def Z593_NewWitnessCertificates : Prop :=
  (scaleProd153 2 0 = 1) ∧ (scaleProd153 2 1 = 7) ∧
  (scaleProd153 2 2 = 63) ∧ (scaleProd153 2 3 = 693) ∧
  (scaleIndex153 2 2 1 = 62) ∧
  (halfCount131 2 0 = 3) ∧ (halfCount131 3 0 = 19) ∧
  (halfCount131 2 6 = 19) ∧
  (modulusStep152 2 = 7) ∧ (modulusStep152 3 = 9) ∧
  (certWinD149 2 0 9 = 9) ∧ (excWinD149 2 0 9 = 0) ∧
  (legCount144 (oddProd123 2 * (0 + 1)) = 5) ∧
  (crtPoint123 3 0 = 210) ∧ (crtPoint123 2 6 = 210) ∧
  (probe153 = [1, 7, 63, 693, 62, 3, 19, 19, 9]) ∧
  (crtPoint123 3 0 % oddProd123 3 ≠ 1)

theorem Z593_holds : Z593_NewWitnessCertificates := by
  unfold Z593_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round153_thm1 : Frontier153 := frontier153_compiles

theorem round153_thm2 : Z590_RenormalizationSemigroup := Z590_holds

theorem round153_thm3 : Z591_TowerRenormalizationOfFrontier := Z591_holds

theorem round153_thm4 : Z592_DirectionReversalAndDensityCollapse := Z592_holds

theorem round153_thm5 : Z593_NewWitnessCertificates := Z593_holds

theorem round153_thm6 :
    chain152_real.length = 152 /\ forward152.length = 19 /\
    chain153_real.length = 153 /\ forward153.length = 19 /\
    claims153.length = 191 /\ provedCount153 status153 = 140 /\
    frontierSize153 status153 = 51 /\ closureNum153 status153 = 73 /\
    history153.length = 148 /\
    provedCount153 status153 + frontierSize153 status153 = claims153.length := by
  exact ⟨chain152_real_length, forward152_length,
         chain153_real_length, forward153_length, by decide,
         progress153_proved, progress153_frontier, progress153_closure,
         progress153_history, progress153_partition⟩

theorem round153_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round153_thm8 :
    closureNum152 status152 = closureNum153 status153 ∧
    frontierSize152 status152 = frontierSize153 status153 := by
  exact ⟨progress153_chi_flat, progress153_flat_frontier⟩

theorem round153_semigroup : Z590_RenormalizationSemigroup := Z590_holds
theorem round153_tower : Z591_TowerRenormalizationOfFrontier := Z591_holds
theorem round153_direction : Z592_DirectionReversalAndDensityCollapse := Z592_holds
theorem round153_certificates : Z593_NewWitnessCertificates := Z593_holds

end GoldbachATG.Rounds.Round153
