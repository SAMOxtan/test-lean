/-
  Round181.lean — Deep Study 181 ledger: THE SAC III/IV MECHANISMS
  PORTED AND TESTED. NOT a barrier about the conjecture, NOT a shadow /
  target Iff / bound on the target / analytic input; it is a set of
  unconditional exact transport theorems plus two proved discrete
  counterexamples to the moving-disk uniqueness mechanism.
  P RISES to 168; chi FLAT at 76 (100*168/219 = 76 by Nat division),
  measured by decide, NOT copied from any template.
-/
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.APFibre136
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.ExcursionInjection144
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import Rounds.Round180

namespace GoldbachATG.Rounds.Round181

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.ExcursionInjection144
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round180

set_option maxRecDepth 100000

def chain181_real : List Nat := chain180_real ++ [180]
def forward181 : List Nat := forward180

theorem chain181_real_length : chain181_real.length = 181 := by native_decide
theorem forward181_length : forward181.length = 19 := by native_decide

def Z181_ProductFormula : Prop :=
  (∀ z m k q, apTail136 (z + m) q k =
    apTail136 z q (scaleIndex153 z m (k + 1))) ∧
  (∀ z m k t, chainCorr137 (z + m) k 1 t =
    chainCorr137 z (scaleIndex153 z m (k + 1)) 1 t) ∧
  (∀ z m k q d, (O136 (z + m) * (k + 1) - q) % d =
    (O136 z * (scaleIndex153 z m (k + 1) + 1) - q) % d) ∧
  (∀ P z m k q, abstractAtom181 P (O136 (z + m) * (k + 1) - q) =
    abstractAtom181 P (O136 z * (scaleIndex153 z m (k + 1) + 1) - q)) ∧
  (∀ z m k q d, localShift181 z m k q d =
    (O136 z * (scaleIndex153 z m (k + 1) + 1) - q) % d) ∧
  (∃ k, bump181 k = 1) ∧
  (∀ T, 1 ≤ T → movingMass181 bump181 T = 0) ∧
  (periodic3_181 ≢ (fun _ => 0)) ∧
  ProductStatement181 ∧ ProductCertificates181 ∧
  CoefficientCertificates180 ∧ SACCertificates179 ∧ Frontier181

theorem Z181_holds : Z181_ProductFormula := by
  exact ⟨apTail_tower181, chainCorr_tower181, all_places_tower181,
    coordinate_tower_any_predicate181, shift_zero181,
    (finite_support_undetected181).1, (finite_support_undetected181).2,
    (periodic3_low_mass181).1, product_statement181, certificates181,
    certificates180, certificates179, frontier181_compiles⟩

theorem round181_thm1 : Frontier181 := frontier181_compiles

theorem round181_thm2 :
    chain181_real.length = 181 /\
    forward181.length = 19 /\
    claims181.length = 219 /\ provedCount181 status181 = 168 /\
    frontierSize181 status181 = 51 /\ closureNum181 status181 = 76 /\
    history181.length = 176 /\
    provedCount181 status181 + frontierSize181 status181 = claims181.length := by
  exact ⟨chain181_real_length, forward181_length, by decide,
    progress181_proved, progress181_frontier, progress181_closure,
    progress181_history, progress181_partition⟩

/-- All values measured in `dr181/check.py` BEFORE being stated. -/
def probe181 : List Nat :=
  [oddProd123 0, oddProd123 1, oddProd123 2, oddProd123 3,
   O136 0, O136 1, O136 2, scaleProd153 0 2, scaleProd153 1 2,
   halfCount131 0 2, halfCount131 0 4, e148 0 2 3, legCount144 8,
   scaleIndex153 0 2 3]

theorem probe181_value :
    probe181 = [1, 3, 15, 105, 2, 6, 30, 15, 35, 1, 2, 6, 3, 44] := by
  native_decide

end GoldbachATG.Rounds.Round181
