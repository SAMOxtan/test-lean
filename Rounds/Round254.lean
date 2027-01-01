/-
  Round 254 (English). PERIODIC FINITE DECISION: A SUFFICIENT
  CERTIFICATE, NOT A NECESSARY CONDITION.

  CHANGE OF OUTPUT TYPE. Instead of a ninth necessary condition or
  barrier, this round builds an EXECUTABLE DECISION FRAMEWORK: for
  periodicPred254 A S, 254.F compresses the unbounded quantifier
  (exists K, forall k>=K, Carrier246 P k) into A MANY finite decidable
  checks, solving 227.F's quantifier direction ON THE PERIODIC CLASS.
  254.H then closes the whole non-trivial periodic class for
  primePred182 with the constructive minimal composite witness
  n = s*(A+1). The remaining entry is the non-periodic unbounded-state
  family of 219.C (248/249).

  dr271 (186332 items / 0 intended refutations / 6 families) computed
  first; one verifier design defect corrected by the data (empty
  boundary loop). 8 satisfiable finite-decision instances prove 254.F
  is NOT vacuous; author prediction P1 refuted (11th).

  NOT an equivalence, NOT a conditional chain to Result2, NOT a proof
  of Result2, NOT an impossibility theorem. NO new axiom, NO analytic
  input, NO Mathlib, NO by_contra/push_neg, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.PeriodicDecision254
import Rounds.Round253

namespace GoldbachATG.Rounds.Round254

open GoldbachATG.PeriodicDecision254
open GoldbachATG.MarginEvolution253
open GoldbachATG.IteratedGapGain252
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182

def chain254 : List String :=
  ["change output type from necessary condition to executable decision",
   "dr271 compute first: 186332 items, 6 families, 0 intended refutations",
   "define periodicPred254 and PROVE periodicity by Nat.add_mod (254.A/A')",
   "prove atom_periodic254 (254.B) on the exact q <= k+1 range",
   "prove row_periodic254, row_mono_Q254, carrier_propagate(_mul)254",
   "prove finite_decision254 (254.F): A finite checks => unbounded forall",
   "prove sufficient_from_periodic254 (254.G) with hsub explicit in the type",
   "prove periodic_not_subpredicate254 (254.H) with n = s*(A+1)",
   "native-decide Certificate254; record the verifier design defect",
   "Result2 / Result1 remain OPEN"]

theorem chain254_length : chain254.length = 10 := by native_decide

def Z254_PeriodicDecision : Prop :=
  (∀ (A : Nat) (S : List Nat), 0 < A → ∀ (K : Nat),
     (∀ r, r < A → Carrier246 (periodicPred254 A S) (K + r)) →
       ∀ k, K ≤ k → Carrier246 (periodicPred254 A S) k) ∧
  (∀ (A s : Nat) (S : List Nat), 1 < A → 2 ≤ s → s < A →
     inList254 s S = true →
       ∃ n, periodicPred254 A S n = true ∧ primePred182 n = false) ∧
  Certificate254 ∧ verdict254.length = 15 ∧ chain254.length = 10

theorem Z254_holds : Z254_PeriodicDecision := by
  exact ⟨finite_decision254, periodic_not_subpredicate254,
    certificate254, verdict254_length, chain254_length⟩

end GoldbachATG.Rounds.Round254
