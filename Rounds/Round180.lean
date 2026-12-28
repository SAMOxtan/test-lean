/-
  Round180.lean — Deep Study 180 ledger: THE COEFFICIENT-PRIME
  LAYER ATTEMPT (ATG two-error divisibility x SAC I/II structure).
  NOT a barrier, NOT a shadow / target Iff / bound on the target /
  analytic input; it is a set of unconditional exact restriction
  laws for the three-axis tensor (CRT index, precision, prime leg)
  plus a constructive sufficient condition in covering-system
  language, with an explicitly measured residual input.
  P RISES to 167; chi FLAT at 76 (100*167/218 = 76 by Nat
  division), measured by decide, NOT copied from any template.
-/
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.APFibre136
import GoldbachATG.ExcursionInjection144
import Rounds.Round178

namespace GoldbachATG.Rounds.Round180

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.ExcursionInjection144
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round178

set_option maxRecDepth 100000

def chain180_real : List Nat := chain178_real ++ [178, 179]
def forward180 : List Nat := forward178

theorem chain180_real_length : chain180_real.length = 180 := by native_decide
theorem forward180_length : forward180.length = 19 := by native_decide

def Z650_CoefficientLayer : Prop :=
  (∀ k A j q, q ≤ k + 1 →
    (2 * (k + 1 + twoPow148 A + j) - q) % twoPow148 (A + 1) =
      (2 * (k + 1 + j) - q) % twoPow148 (A + 1)) ∧
  (∀ d k A j q, 1 ≤ d → q ≤ k + 1 → d ∣ twoPow148 (A + 1) →
    (d ∣ (2 * (k + 1 + twoPow148 A + j) - q) ↔
      d ∣ (2 * (k + 1 + j) - q))) ∧
  (∀ d K q j, 1 ≤ d → q ≤ K + 1 →
    (covered180 d K q j ↔ d ∣ (2 * (K + 1 + j) - q))) ∧
  (∀ k A, 0 < twoErrorGain176 0 k A ↔
    ∃ j, j < twoPow148 A ∧
      ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧
        gramAtom180 (k + twoPow148 A + j) q = 1) ∧
  (∀ K, (∀ k, K ≤ k → 0 < halfCount131 0 k) →
    (∀ k, K ≤ k → ∀ A, ∃ j, j < twoPow148 A ∧
      ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧
        gramAtom180 (k + twoPow148 A + j) q = 1) → Result2) ∧
  CoefficientStatement180 ∧ CoefficientCertificates180 ∧
  BaseCertificates178 ∧ SACCertificates179 ∧ Frontier180

theorem Z650_holds : Z650_CoefficientLayer := by
  exact ⟨digit_layer_congruence180, twoadic_layer_periodic180,
    cover_class_exact180, squeeze_iff_coefficient_complement180,
    result2_of_coefficient_certificate180,
    coefficient_statement180, certificates180,
    certificates178, certificates179, frontier180_compiles⟩

theorem round180_thm1 : Frontier180 := frontier180_compiles

theorem round180_thm2 :
    chain180_real.length = 180 /\
    forward180.length = 19 /\
    claims180.length = 218 /\ provedCount180 status180 = 167 /\
    frontierSize180 status180 = 51 /\ closureNum180 status180 = 76 /\
    history180.length = 175 /\
    provedCount180 status180 + frontierSize180 status180 = claims180.length := by
  exact ⟨chain180_real_length, forward180_length, by decide,
    progress180_proved, progress180_frontier, progress180_closure,
    progress180_history, progress180_partition⟩

/-- All values measured in `dr180/check.py` BEFORE being stated. -/
def probe180 : List Nat :=
  [twoPow148 4, legCount144 8, chainCorr137 0 4 1 5,
   e148 0 2 3, twoErrorGain176 0 2 2, halfCount131 0 3,
   halfCount131 0 4, coverClass180 5 2 3, coverClass180 7 4 5,
   2 * (2 + 1 + 0) - 3, 2 * (2 + 1 + twoPow148 2 + 0) - 3]

theorem probe180_value :
    probe180 = [16, 3, 2, 6, 3, 1, 2, 2, 2, 3, 11] := by native_decide

end GoldbachATG.Rounds.Round180
