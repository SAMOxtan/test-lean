/-
  Round175.lean — Deep Study 175 ledger: the ATG TWO-ERROR
  AMPLIFICATION ENGINE wired into the corpus. NOT another barrier,
  NOT another shadow / target Iff / bound on the target.
  chi RISES to 76 (100*162/213 = 76 Nat division), measured by
  decide, NOT copied from any template; P RISES to 162.
-/
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.AdditiveBasis174
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.DiagonalEven165
import GoldbachATG.BonferroniCeiling123
import Rounds.Round174

namespace GoldbachATG.Rounds.Round175

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.CoverageRadius125
open GoldbachATG.RankContraction131
open GoldbachATG.DiagonalEven165
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ExcursionInjection144
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.AdditiveBasis174
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round174

set_option maxRecDepth 100000

def chain175_real : List Nat := chain174_real ++ [174]
def forward175 : List Nat := forward174

theorem chain175_real_length : chain175_real.length = 175 := by native_decide
theorem forward175_length : forward175.length = 19 := by native_decide

def Z648_ATGTwoErrorEngine : Prop :=
  (∀ A B, twoPow148 (A + B) = twoPow148 A * twoPow148 B) ∧
  (∀ z k A B, twoPow148 A * twoPow148 B *
      legCount144 (oddProd123 z * (k + 1)) =
    e148 z k (A + B) + loss148 z k (A + B)) ∧
  (∀ z k A, chainCorr137 z (k + twoPow148 A) 1
      (oddProd123 z * (k + 1)) ≤
    e148 z k (A + 1) - e148 z k A) ∧
  (∀ z k, 0 < halfCount131 z k →
    0 < CoreAttack112.rC (crtPoint123 z k)) ∧
  (∀ z k, 0 < halfCount131 z k →
    0 < orbitRep113 (crtPoint123 z k)) ∧
  (∀ z k, crtPoint123 z (k + 1) =
    crtPoint123 z k + 2 * oddProd123 z) ∧
  TwoErrorStatement175 ∧
  FrontierCertificates175 ∧
  Frontier175

theorem Z648_holds : Z648_ATGTwoErrorEngine := by
  exact ⟨twoPow_mul175, split_exponent_conservation175,
    split_residual_first_term175, crt_shadow_forces_true_target175,
    crt_shadow_forces_orbit175,
    (fun z k => (crt_route_unbounded175 z k).1),
    ⟨twoPow_mul175, split_exponent_conservation175,
      split_residual_first_term175, crt_shadow_forces_true_target175,
      (fun z k => (crt_route_unbounded175 z k).1),
      crt_shadow_forces_orbit175, certificates175⟩,
    certificates175, frontier175_compiles⟩

theorem round175_thm1 : Frontier175 := frontier175_compiles

theorem round175_thm2 :
    chain175_real.length = 175 /\
    forward175.length = 19 /\
    claims175.length = 213 /\ provedCount175 status175 = 162 /\
    frontierSize175 status175 = 51 /\ closureNum175 status175 = 76 /\
    history175.length = 170 /\
    provedCount175 status175 + frontierSize175 status175 = claims175.length := by
  exact ⟨chain175_real_length, forward175_length, by decide,
    progress175_proved, progress175_frontier, progress175_closure,
    progress175_history, progress175_partition⟩

def probe175 : List Nat :=
  [twoPow148 7, halfCount131 0 2, e148 0 2 2, e148 0 2 3,
   loss148 0 2 2, chainCorr137 0 4 1 3, crtPoint123 0 2,
   CoreAttack112.rC 6, diag113 6, orbitRep113 6]

theorem probe175_value :
    probe175 = [128, 1, 3, 6, 1, 1, 6, 1, 1, 1] := by native_decide

end GoldbachATG.Rounds.Round175
