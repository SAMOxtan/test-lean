/-
  Round194.lean — Deep Study 194 ledger. "PRESCRIBING INTEGRAL
  CONGRUENCES FIRST LEAVES AN ARITHMETIC PROGRESSION" (ATG (16.4))
  IN THE CORPUS'S OWN VOCABULARY, THE WHOLE COEFFICIENT LAYER, AND THE
  FIRST INJECTION OF EUCLID SUPPLY INTO 180.E'S CERTIFICATE SHAPE.
  Close reading: ATG (16.4) 3859-3860, AR 3.3 489-511 / Cor 3.5,
  SAC II Cor 1.6 / Thm 52.21, ATG Lemma 16.2 / Thm 16.7.
  194.A dyadic_window_escapes_coefficient194: explicit j=0 or 1
  escapes covered180 d K q j whenever 3<=d<=2^A (no pigeonhole).
  194.B odd_q_two_never_covers194: d=2 never covers odd q.
  194.C four_coefficient_escape194: j=1 escapes d=3,4,7,11 at once.
  194.D euclid_supply_not_covered194: 193.E generalised to EVERY
  coefficient d>=2, d!=p, via cover_class_exact180 + primeB_spec.
  194.E self_coefficient_covers194 + supply_coefficient_exact194:
  EXACTLY d=p covers (the trivial divisor), so 180.C's certificate
  must restrict to proper divisors -- a real angle point of the
  corpus's own definition. 194.F supply_gives_gramAtom194 +
  supply_gives_certificate_shape194: each p>=7 prime gives an
  EXPLICIT dyadic slot (A,j) from dyadicCoord177 with k=4, q=5<=k+1,
  and gramAtom180 (4+2^A+j) 5 = 1 -- the exact witness SHAPE of
  180.E's hs. 194.G supply_certificate_infinite194 is the unbounded
  forall-exists family; 188.F's quantifier direction (forall A,
  exists j) is NOT discharged. 194.H frontier UNCHANGED, NOT a
  proof of Result2, NOT an impossibility theorem. P RISES to 181;
  chi FLAT at 77 (100*181/232 = 77), by decide.
-/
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
import Rounds.Round193

namespace GoldbachATG.Rounds.Round194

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
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.InterfaceAmplification148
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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round193

set_option maxRecDepth 100000

def chain194_real : List Nat := chain193_real ++ [193]
def forward194 : List Nat := forward193

theorem chain194_real_length : chain194_real.length = 194 := by native_decide
theorem forward194_length : forward194.length = 19 := by native_decide

def Z194_CoefficientProgression : Prop :=
  (∀ d K q A, 3 ≤ d → d ≤ twoPow148 A →
    ∃ j, j < twoPow148 A ∧ ¬ covered180 d K q j) ∧
  (∀ K q j, q % 2 = 1 → q ≤ 2 * (K + 1) → ¬ covered180 2 K q j) ∧
  (∀ d K j p, 2 ≤ d → 5 ≤ K + 1 → d ≠ p →
    CoreAttack112.primeB p = true → 2 * (K + 1 + j) - 5 = p →
    ¬ covered180 d K 5 j) ∧
  (∀ d K j p, 2 ≤ d → 5 ≤ K + 1 →
    CoreAttack112.primeB p = true → 2 * (K + 1 + j) - 5 = p →
    (covered180 d K 5 j ↔ d = p)) ∧
  ProgressionCertificates194 ∧
  Statement194 ∧ Statement193 ∧ Statement192 ∧ Frontier194

theorem Z194_holds : Z194_CoefficientProgression := by
  exact ⟨dyadic_window_escapes_coefficient194,
    odd_q_two_never_covers194,
    euclid_supply_not_covered194,
    supply_coefficient_exact194,
    progression_certificates194,
    statement194, statement193, statement192,
    frontier194⟩

theorem round194_thm1 : Frontier194 := frontier194

theorem round194_thm2 :
    chain194_real.length = 194 /\
    forward194.length = 19 /\
    claims194.length = 232 /\ provedCount194 status194 = 181 /\
    frontierSize194 status194 = 51 /\ closureNum194 status194 = 78 /\
    history194.length = 189 /\
    provedCount194 status194 + frontierSize194 status194 = claims194.length := by
  exact ⟨chain194_real_length, forward194_length, by decide,
    progress194_proved, progress194_frontier, progress194_closure,
    progress194_history, progress194_partition⟩

def probe194 : List Nat :=
  [coverClass180 2 0 5, coverClass180 3 0 5, coverClass180 7 0 5,
   coverClass180 11 0 5,
   gramAtom180 5 5, gramAtom180 7 5,
   (4 + twoPow148 2 + 1), (4 + twoPow148 3 + 3)]

theorem probe194_value :
    probe194 = [0, 0, 0, 0, 1, 1, 9, 15] := by
  native_decide

end GoldbachATG.Rounds.Round194
