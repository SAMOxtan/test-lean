/-
  Round184.lean — Deep Study 184 ledger. READ, WRITE, PROVE AT ONCE.
  AR 3.3 "Any shortfall ... is subtracted only once at this prime,
  however many such intervals there are" is made a constructive Nat
  theorem: ONE shared divisor cache reproduces the real residual for
  every window (184.A), with a LINEAR instead of QUADRATIC cost (184.B),
  an EXPLICIT discrete Prop 5.2 scaling separation (184.C), and the
  same mechanism on the precision axis via 178.C (184.D). 184.E records
  the honest capability boundary: the cost theorem does NOT give
  positivity. NOT a proof of Result2, NOT an impossibility theorem.
  P RISES to 171; chi FLAT at 76 (100*171/222 = 76), measured by decide.
-/
import GoldbachATG.SharedWitness184
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.Renormalization153
import GoldbachATG.APFibre136
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress
import Rounds.Round183

namespace GoldbachATG.Rounds.Round184

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.Renormalization153
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SharedWitness184
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round183

set_option maxRecDepth 100000

def chain184_real : List Nat := chain183_real ++ [183]
def forward184 : List Nat := forward183

theorem chain184_real_length : chain184_real.length = 184 := by native_decide
theorem forward184_length : forward184.length = 19 := by native_decide

def Z184_SharedWitness : Prop :=
  (∀ P K k, k < K →
    residualFromCache184 (cache184 P (2 * (K + 1))) k = residual183 P k) ∧
  (∀ K, 3 ≤ K → sharedCost184 K < naiveCost184 K) ∧
  (∀ C, ∃ A, 1 ≤ A ∧ C * (1 + 2 * A) < A * A) ∧
  (∀ K, 2 * triSum184 K = K * (K + 1)) ∧
  (∀ k A, e148 0 k A = e148 0 k 0 +
    (List.range A).foldl (fun s a => s + twoErrorGain176 0 k a) 0) ∧
  SharedCostCorners184 ∧ ScalingCertificate184 ∧
  BudgetCertificates184 ∧ CapabilityBoundary184 ∧
  Statement184 ∧ SecondDiffNontrivial183 ∧
  SensitivityStatement182 ∧ CouplingStatement183 ∧
  IndependentStatement182 ∧ ProductCertificates181 ∧
  CoefficientCertificates180 ∧ SACCertificates179 ∧ Frontier184

theorem Z184_holds : Z184_SharedWitness := by
  exact ⟨fun P K k hk => residualFromCache_eq184 P K k hk,
    fun K hK => shared_beats_naive184 K hK,
    scaling_separation184, triangular184, telescope184,
    shared_cost_corners184, scaling_certificate184,
    budget_certificates184, shared_budget_does_not_give_positivity184,
    statement184, secondDiff183_nontrivial183,
    indep_transport_is_prime_sensitive182,
    coupling_cannot_certify_positivity183,
    independent_statement182, certificates181, certificates180,
    certificates179, frontier184_compiles⟩

theorem round184_thm1 : Frontier184 := frontier184_compiles

theorem round184_thm2 :
    chain184_real.length = 184 /\
    forward184.length = 19 /\
    claims184.length = 222 /\ provedCount184 status184 = 171 /\
    frontierSize184 status184 = 51 /\ closureNum184 status184 = 76 /\
    history184.length = 179 /\
    provedCount184 status184 + frontierSize184 status184 = claims184.length := by
  exact ⟨chain184_real_length, forward184_length, by decide,
    progress184_proved, progress184_frontier, progress184_closure,
    progress184_history, progress184_partition⟩

def probe184 : List Nat :=
  [sharedCost184 1, naiveCost184 1, sharedCost184 2, naiveCost184 2,
   sharedCost184 7, naiveCost184 7, budget184 1 7,
   3 * 10 + 1, triSum184 7, residual183 primePred182 0,
   residual183 flip1_183 0]

theorem probe184_value :
    probe184 = [4, 2, 6, 6, 16, 56, 85, 31, 28, 0, 1] := by
  native_decide

end GoldbachATG.Rounds.Round184
