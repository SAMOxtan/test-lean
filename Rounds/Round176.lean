/-
  Round176.lean — Deep Study 176 ledger: the ATG TWO-ERROR SQUEEZE
  made constructive, propagating true-target positivity along an
  explicit unbounded CRT progression. NOT another barrier, NOT
  another shadow / target Iff / bound on the target.
  P RISES to 163; chi FLAT at 76 (100*163/214 = 76 by Nat
  division), measured by decide, NOT copied from any template.
-/
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.KAxisStructure140
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.ExcursionInjection144
import GoldbachATG.DiagonalEven165
import GoldbachATG.BonferroniCeiling123
import Rounds.Round175

namespace GoldbachATG.Rounds.Round176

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round175

set_option maxRecDepth 100000

def chain176_real : List Nat := chain175_real ++ [175]
def forward176 : List Nat := forward175

theorem chain176_real_length : chain176_real.length = 176 := by native_decide
theorem forward176_length : forward176.length = 19 := by native_decide

def Z649_ATGSqueezePropagation : Prop :=
  (∀ z k A, twoPow148 A * legCount144 (oddProd123 z * (k + 1)) =
    twoErrorGain176 z k A + lossGain176 z k A) ∧
  (∀ z k A, (0 < twoErrorGain176 z k A) ↔
    (lossGain176 z k A <
      twoPow148 A * legCount144 (oddProd123 z * (k + 1)))) ∧
  (∀ z k A, 0 < twoErrorGain176 z k A →
    ∃ k', k + twoPow148 A ≤ k' ∧
      k' < k + twoPow148 (A + 1) ∧
      0 < CoreAttack112.rC (crtPoint123 z k')) ∧
  (∀ z k, (∀ A, 0 < twoErrorGain176 z k A) →
    ∀ B, ∃ k', B ≤ k' ∧
      0 < CoreAttack112.rC (crtPoint123 z k')) ∧
  (∀ A, A + 1 ≤ twoPow148 A) ∧
  SqueezeStatement176 ∧
  SqueezeCertificates176 ∧
  Frontier176

theorem Z649_holds : Z649_ATGSqueezePropagation := by
  exact ⟨two_error_conservation176, squeeze_iff176,
    squeeze_propagates176, squeeze_unbounded176,
    twoPow_ge_succ176,
    ⟨two_error_conservation176, squeeze_iff176,
      squeeze_propagates176, squeeze_unbounded176,
      twoPow_ge_succ176, certificates176⟩,
    certificates176, frontier176_compiles⟩

theorem round176_thm1 : Frontier176 := frontier176_compiles

theorem round176_thm2 :
    chain176_real.length = 176 /\
    forward176.length = 19 /\
    claims176.length = 214 /\ provedCount176 status176 = 163 /\
    frontierSize176 status176 = 51 /\ closureNum176 status176 = 76 /\
    history176.length = 171 /\
    provedCount176 status176 + frontierSize176 status176 = claims176.length := by
  exact ⟨chain176_real_length, forward176_length, by decide,
    progress176_proved, progress176_frontier, progress176_closure,
    progress176_history, progress176_partition⟩

/-- All values measured in `dr176/check.py` BEFORE being stated.
    NOTE: `rC 6 = 1` and `orbitRep113 6 = 1` are the CORPUS truth
    (`countPairs112 N (N+1)` scan), NOT the ordered-pair replica
    values that the kernel rejected in Study 175's first CI run. -/
def probe176 : List Nat :=
  [twoPow148 7, twoErrorGain176 0 0 4, twoErrorGain176 0 2 2,
   lossGain176 0 2 2, e148 0 2 3, halfCount131 0 2,
   crtPoint123 0 2, CoreAttack112.rC 6, diag113 6, orbitRep113 6]

theorem probe176_value :
    probe176 = [128, 0, 3, 1, 6, 1, 6, 1, 1, 1] := by native_decide

end GoldbachATG.Rounds.Round176
