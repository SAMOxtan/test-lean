/-
  Round197.lean — Deep Study 197 ledger. THE ATG/SAC METHODOLOGY,
  REDUCED TO ONE SUFFICIENT PREMISE, PROVED POSITIVELY, AND PROVED TO
  FAIL ON THE CORPUS. Continuous close reading of atg_fulltext.txt
  3848-3986 (16.4 size/common denominator/tensor power/integrality
  of Y/Lemma 16.3 covering), ar_full.txt 977-1046 (Prop 5.2
  bounded-gap returns, linear signal, quadratic error), sac2_full.txt
  16745-16790 (52.7 min(m,t) kernel, negative second difference,
  alternating sum determines the rank only) and 17366-17441 (52.21
  three nonnegative terms, adjacent levels suffice, independent
  lower bound q, no uniform precision). THE COMMON PREMISE = ONE
  uniform finite-level certificate serving EVERY layer; corpus form
  = an eventual period of the prime predicate (the CRT tower is
  linear by 177). 197.A bounded_certificate_upgrades197 (POSITIVE,
  TRUE): Step197 (nonnegative adjacent-period increment) + ONE
  finite block of M consecutive positives => exists K', forall k>=K',
  0<h k, explicit rate K'=K. This DISSOLVES 188.F's quantifier
  direction under the ATG/SAC premise; general Nat-sequence lemma,
  NOT a restatement of Result2. 197.A' uniform_size_gives_step197
  (THE BRIDGE): the ATG premise FORCES Step197 on residual183 P,
  so ATG+SAC WOULD close A. 197.B primeB_not_eventually_periodic197
  (HEADLINE, UNCONDITIONAL): for ALL K, M>=1 the real divisor scan
  is NOT eventually periodic; from newPrime117 + primeB_spec, take
  p>max K (M+2), iterate the period p times to p*(M+1) which has
  proper divisor p. So ATG size(A)<=H, SAC finiteness at each level
  and SBSD discreteness FAIL AT THE SAME POINT: the divisor-scan
  depth p-2 has no uniform bound. 197.C step_alone_insufficient197:
  a kernel-refuted guess -- Step197 alone + infinitely many positive
  k (evenIndicator197) does NOT give eventual positivity, so the
  finite block cannot be weakened to one point. 197.D
  mixed_difference_atom197: subtraction-free mixed difference of the
  2D cumulative isolates EXACTLY ONE gram atom for ANY predicate
  (SAC 13.2/52.7 carrier; shape free, value arithmetic);
  nonconvex_certificate197 records that the corpus length sequence
  is NOT min(m,t)-convex, so 52.7's torsion inversion does not apply.
  dr200: 14798 checks / 0 failures / 24 families; F1 mixed
  difference 80x80 exact; F4 Qblock (two classes + eventual window
  supply, K=27) still has 279 residual zeros; F8 density law
  diverges on false universes; F9 non-convexity; one checker defect
  (window supply must carry its K) corrected. NOT a proof of
  Result2, NOT an impossibility theorem. P RISES to 184; chi FLAT
  at 78 (100*184/235 = 78), by decide.
-/
import GoldbachATG.UniformSizeBarrier197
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
import Rounds.Round196

namespace GoldbachATG.Rounds.Round197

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
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round196

set_option maxRecDepth 100000

def chain197_real : List Nat := chain196_real ++ [196]
def forward197 : List Nat := forward196

theorem chain197_real_length : chain197_real.length = 197 := by native_decide
theorem forward197_length : forward197.length = 19 := by native_decide

def Z197_UniformSizeBarrier : Prop :=
  Frontier197 ∧
  (∀ P K M, UniformSize197 P K M → Step197 (residual183 P) (K + 1) M) ∧
  (∀ K M, 1 ≤ M → ¬ UniformSize197 primePred182 K M) ∧
  (Step197 evenIndicator197 0 2 ∧ FEHit197 evenIndicator197 ∧
    ¬ BHit197 evenIndicator197) ∧
  NonConvexCertificate197 ∧
  Statement197 ∧ Statement196 ∧ Statement195

theorem Z197_holds : Z197_UniformSizeBarrier := by
  exact ⟨frontier197,
    uniform_size_gives_step197,
    fun K M hM => primeB_not_eventually_periodic197 K M hM,
    step_alone_insufficient197,
    nonconvex_certificate197,
    statement197, statement196, statement195⟩

theorem round197_thm1 : Frontier197 := frontier197

theorem round197_thm2 :
    chain197_real.length = 197 /\
    forward197.length = 19 /\
    claims197.length = 235 /\ provedCount197 status197 = 184 /\
    frontierSize197 status197 = 51 /\ closureNum197 status197 = 78 /\
    history197.length = 192 /\
    provedCount197 status197 + frontierSize197 status197 = claims197.length := by
  exact ⟨chain197_real_length, forward197_length, by decide,
    progress197_proved, progress197_frontier, progress197_closure,
    progress197_history, progress197_partition⟩

def probe197 : List Nat :=
  [evenIndicator197 0, evenIndicator197 1, evenIndicator197 2,
   evenIndicator197 3, halfCount131 0 2, halfCount131 0 3,
   halfCount131 0 4, halfCount131 0 5,
   cum197 primePred182 3 3, atom197 primePred182 2 3]

theorem probe197_value : probe197 = [1, 0, 1, 0, 1, 1, 2, 1, 1, 1] := by
  native_decide

end GoldbachATG.Rounds.Round197
