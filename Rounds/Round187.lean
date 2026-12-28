/-
  Round187.lean — Deep Study 187 ledger. SUM THE DIAGONAL DOMINATION,
  THEN CHECK WHETHER THE OBVIOUS CONCLUSION SURVIVES. 187.A gives a
  TWO-SIDED sandwich for every predicate and table length; 187.B proves
  the LOWER end IS the cumulative Goldbach half-count (the frontier
  variable of 186.I), the first kernel-certified inequality in the
  program with the target on its lower side; 187.C extracts constructive
  positive lower bounds 4 <= halfCount131 0 26 and 13 <= halfCount131 0
  104 from off-diagonal witnesses; 187.D FALSIFIES the obvious guess --
  at K=80 the summed upper end 12164 > 9480 = 3*pairs185 80 while
  sumOverlaps185 primePred182 80 = 4841 <= 9480, so diagonal domination
  is TOO LOOSE to explain Cor35 (first loose K=55). NOT a proof of
  Result2, NOT an impossibility theorem. P RISES to 174; chi FLAT at
  77 (100*174/225 = 77), measured by decide.
-/
import GoldbachATG.SandwichFrontier187
import GoldbachATG.DiagonalReduction186
import GoldbachATG.ArithmeticInequality185
import GoldbachATG.SharedWitness184
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress
import Rounds.Round186

namespace GoldbachATG.Rounds.Round187

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.RankContraction131
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.IndependentScale182
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SharedWitness184
open GoldbachATG.ArithmeticInequality185
open GoldbachATG.DiagonalReduction186
open GoldbachATG.SandwichFrontier187
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round186

set_option maxRecDepth 100000

def chain187_real : List Nat := chain186_real ++ [186]
def forward187 : List Nat := forward186

theorem chain187_real_length : chain187_real.length = 187 := by native_decide
theorem forward187_length : forward187.length = 19 := by native_decide

def Z187_SandwichFrontier : Prop :=
  (∀ P K, diagSum187 P K ≤ fullSum187 P K ∧
    fullSum187 P K ≤ diagBound187 P K + diagSum187 P K) ∧
  (∀ K, diagSum187 primePred182 K = halfSumGo187 K) ∧
  (∀ P K, sumOverlaps185 P K ≤ diagBound187 P K) ∧
  (halfCount131 0 26 ≥ 4) ∧ (halfCount131 0 104 ≥ 13) ∧
  SandwichCertificates187 ∧ LooseBoundCertificates187 ∧
  Statement187 ∧ Statement186 ∧ Statement185 ∧
  ScalingCertificate184 ∧ CapabilityBoundary184 ∧
  CouplingStatement183 ∧ IndependentStatement182 ∧
  ProductCertificates181 ∧ CoefficientCertificates180 ∧
  SACCertificates179 ∧ Frontier187

theorem Z187_holds : Z187_SandwichFrontier := by
  exact ⟨diagonal_sandwich187,
    diagSum_eq_halfSum187,
    sumOverlaps_le_diagBound187,
    halfCount_ge_four187,
    halfCount_ge_thirteen187,
    sandwich_certificates187,
    summed_upper_end_too_loose187,
    statement187, statement186, statement185,
    scaling_certificate184,
    shared_budget_does_not_give_positivity184,
    coupling_cannot_certify_positivity183,
    independent_statement182, certificates181, certificates180,
    certificates179, frontier187⟩

theorem round187_thm1 : Frontier187 := frontier187

theorem round187_thm2 :
    chain187_real.length = 187 /\
    forward187.length = 19 /\
    claims187.length = 225 /\ provedCount187 status187 = 174 /\
    frontierSize187 status187 = 51 /\ closureNum187 status187 = 77 /\
    history187.length = 182 /\
    provedCount187 status187 + frontierSize187 status187 = claims187.length := by
  exact ⟨chain187_real_length, forward187_length, by decide,
    progress187_proved, progress187_frontier, progress187_closure,
    progress187_history, progress187_partition⟩

def probe187 : List Nat :=
  [diagSum187 primePred182 30, fullSum187 primePred182 30,
   diagBound187 primePred182 30, sumOverlaps185 primePred182 30,
   3 * pairs185 30, diagBound187 primePred182 80,
   3 * pairs185 80, overlap185 primePred182 26 29,
   overlap185 primePred182 104 134, overlap185 primePred182 38 44]

theorem probe187_value :
    probe187 = [83, 507, 893, 424, 1305, 12164, 9480, 4, 13, 6] := by
  native_decide

end GoldbachATG.Rounds.Round187
