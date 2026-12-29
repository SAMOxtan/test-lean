/-
  Round196.lean — Deep Study 196 ledger. AFTER RE-READING THE MAIN
  DOCUMENT AND CHECKLIST, ASSESS ROUTE A. 195 compressed the tower to
  a single layer; 188 warned the "upper/lower machine type" was a
  self-invented classification; 191.F left a POSITIVE constructive
  reduction; 117 has the corpus's only pi lower bound on the
  ITERATED-FACTORIAL scale; W1/W2 are axioms. 196.A
  result2_iff_two_class_witness196: Result2 <-> eventual k-uniform
  class witness in r=1 or r=3 (EXACT iff; forward direction new from
  195.C). So A has a positive bone and splits into two half-axes with
  different witness types (191.E); 195's "irreducible single layer"
  was too coarse about the k-axis. 196.B single_class_no_baseHit196
  (HEADLINE, UNCONDITIONAL): (2*r)%4=2 for EVERY odd r, so 191.A kills
  the N%4=0 half-axis = all odd k; any single-class predicate fails
  BaseHitFor196. window_supply_irrelevant196: EVEN a Bertrand-type
  bounded-window supply WindowSupply196 cannot certify it (hws is
  deliberately unused -- independence). dr199: Q3 had NO window holes
  in X=2..1499 and Q1 only [2,6], yet 1001/1005 residual zeros; the
  initial checker guessed Q3 kills even k and 999 counterexamples
  refuted that guess. 196.C real_scan_not_single_class196: the real
  divisor scan populates BOTH odd classes (5 is 1 mod 4, 7 is 3 mod
  4), the theorem-grade answer to which structural fact kills dr192's
  relative witness. 196.D: euclid_rate_scale196 / Frontier196 state
  the exact remaining input shape -- a UNIFORM, reflection-symmetric,
  k-by-k TWO-CLASS supply inside the ratio-2 window, i.e. the
  window-uniformation of 191.B; euclidRate117 (iterated factorial
  scale) and W1/W2 (axioms) cannot give it. NOT a proof of Result2,
  NOT an impossibility theorem. P RISES to 183; chi FLAT at 78
  (100*183/234 = 78), by decide.
-/
import GoldbachATG.RouteADissection196
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.CoefficientProgression194
import GoldbachATG.EuclidResidueLimit193
import GoldbachATG.CrossClassEuclid192
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.TraceConservation190
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.InvolutionReassessment188
import GoldbachATG.SandwichFrontier187
import GoldbachATG.DiagonalReduction186
import GoldbachATG.ArithmeticInequality185
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.MajorantCeiling124
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress
import Rounds.Round195

namespace GoldbachATG.Rounds.Round196

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.AdditiveBasis174
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.ArithmeticInequality185
open GoldbachATG.DiagonalReduction186
open GoldbachATG.SandwichFrontier187
open GoldbachATG.InvolutionReassessment188
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.TraceConservation190
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.CrossClassEuclid192
open GoldbachATG.EuclidResidueLimit193
open GoldbachATG.CoefficientProgression194
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.RouteADissection196
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round195

set_option maxRecDepth 100000

def chain196_real : List Nat := chain195_real ++ [195]
def forward196 : List Nat := forward195

theorem chain196_real_length : chain196_real.length = 196 := by native_decide
theorem forward196_length : forward196.length = 19 := by native_decide

def Z196_RouteADissection : Prop :=
  Frontier196 ∧
  (∀ P r, singleClass191 P r → r % 2 = 1 → ¬ BaseHitFor196 P) ∧
  (¬ singleClass191 primePred182 1 ∧ ¬ singleClass191 primePred182 3) ∧
  (BaseHitFor196 primePred182 ↔ BaseHit179) ∧
  Certificates196 ∧
  Statement196 ∧ Statement195 ∧ Statement194

theorem Z196_holds : Z196_RouteADissection := by
  exact ⟨frontier196,
    single_class_no_baseHit196,
    real_scan_not_single_class196,
    baseHitFor_real_is_frontier196,
    certificates196,
    statement196, statement195, statement194⟩

theorem round196_thm1 : Frontier196 := frontier196

theorem round196_thm2 :
    chain196_real.length = 196 /\
    forward196.length = 19 /\
    claims196.length = 234 /\ provedCount196 status196 = 183 /\
    frontierSize196 status196 = 51 /\ closureNum196 status196 = 78 /\
    history196.length = 191 /\
    provedCount196 status196 + frontierSize196 status196 = claims196.length := by
  exact ⟨chain196_real_length, forward196_length, by decide,
    progress196_proved, progress196_frontier, progress196_closure,
    progress196_history, progress196_partition⟩

def probe196 : List Nat :=
  [5 % 4, 7 % 4, (2 * 1) % 4, (2 * 3) % 4,
   residual183 primePred182 0, residual183 primePred182 2,
   euclidBound117 0, euclidBound117 1, euclidBound117 2]

theorem probe196_value : probe196 = [1, 3, 2, 2, 0, 1, 2, 3, 7] := by
  native_decide

end GoldbachATG.Rounds.Round196
