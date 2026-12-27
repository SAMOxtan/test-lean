/-
  Round177.lean — Deep Study 177 ledger: exact arithmetic unfolding
  at the tower base, constructive dyadic tiling, and the precise
  Result2 equivalence with explicit rates. NOT another barrier, NOT
  a shadow / target Iff / bound on the target / analytic input.
  P RISES to 164; chi FLAT at 76 (100*164/215 = 76 by Nat
  division), measured by decide, NOT copied from any template.
-/
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.KAxisStructure140
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.ExcursionInjection144
import GoldbachATG.APFibre136
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Ledge113
import Rounds.Round176

namespace GoldbachATG.Rounds.Round177

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.CoverageRadius125
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExcursionInjection144
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.FiniteObservationDepth172
open GoldbachATG.CutSeparability171
open GoldbachATG.CauchyTautology170
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round176

set_option maxRecDepth 100000

def chain177_real : List Nat := chain176_real ++ [176]
def forward177 : List Nat := forward176

theorem chain177_real_length : chain177_real.length = 177 := by native_decide
theorem forward177_length : forward177.length = 19 := by native_decide

def Z650_DyadicUnfolding : Prop :=
  (∀ z K t, chainCorr137 z K 1 t = m123 t (crtPoint123 z K)) ∧
  (∀ k m, k + 2 ≤ m →
    ∃ A j, j < twoPow148 A ∧ m = k + 1 + twoPow148 A + j) ∧
  (∀ N, 2 ≤ N → IsEven N → ∃ K, N = crtPoint123 0 K) ∧
  (∀ z k A, twoErrorGain176 z k A =
    blockMass177 z (k + twoPow148 A) (oddProd123 z * (k + 1))
      (twoPow148 A)) ∧
  (∀ k A, 0 < twoErrorGain176 0 k A →
    ∃ j, j < twoPow148 A ∧
      0 < CoreAttack112.rC (crtPoint123 0 (k + twoPow148 A + j))) ∧
  (Result2 ↔ DyadicPlatform177) ∧
  (∀ k, (∀ A, 0 < twoErrorGain176 0 k A) →
    ∀ A, ∃ j, j < twoPow148 A ∧
      0 < CoreAttack112.rC (crtPoint123 0 (k + twoPow148 A + j))) ∧
  DyadicStatement177 ∧
  DyadicCertificates177 ∧
  Frontier177

theorem Z650_holds : Z650_DyadicUnfolding := by
  exact ⟨chainCorr_eq_m123_177, dyadicCoord_covers177,
    even_is_crt0_177, twoErrorGain_eq_blockMass177,
    squeeze_block_rC177, result2_iff_dyadic_platform177,
    (fun k A h => squeeze_gives_atleast_one177 k h A),
    ⟨chainCorr_eq_m123_177, dyadicCoord_spec177,
      dyadic_block_seamless177, twoErrorGain_eq_blockMass177,
      squeeze_block_rC177, result2_iff_dyadic_platform177,
      certificates177⟩,
    certificates177, frontier177_compiles⟩

theorem round177_thm1 : Frontier177 := frontier177_compiles

theorem round177_thm2 :
    chain177_real.length = 177 /\
    forward177.length = 19 /\
    claims177.length = 215 /\ provedCount177 status177 = 164 /\
    frontierSize177 status177 = 51 /\ closureNum177 status177 = 76 /\
    history177.length = 172 /\
    provedCount177 status177 + frontierSize177 status177 = claims177.length := by
  exact ⟨chain177_real_length, forward177_length, by decide,
    progress177_proved, progress177_frontier, progress177_closure,
    progress177_history, progress177_partition⟩

/-- All values measured in `dr177/check.py` BEFORE being stated.
    Corpus truth (`countPairs112 N (N+1)`), NOT the F9
    ordered-pair replica defect of Study 175. -/
def probe177 : List Nat :=
  [oddProd123 0, O136 0, crtPoint123 0 3,
   chainCorr137 0 4 1 3, twoErrorGain176 0 2 2,
   blockMass177 0 (2 + twoPow148 2) 3 (twoPow148 2),
   (dyadicCoord177 8).1, (dyadicCoord177 8).2,
   (dyadicCoord177 15).1, (dyadicCoord177 15).2,
   CoreAttack112.rC 6, CoreAttack112.rC 8, CoreAttack112.rC 10]

theorem probe177_value :
    probe177 = [1, 2, 8, 1, 3, 3, 3, 1, 4, 0, 1, 2, 3] := by native_decide

end GoldbachATG.Rounds.Round177
