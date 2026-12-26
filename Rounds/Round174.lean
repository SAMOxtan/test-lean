/-
  Round174.lean — Deep Study 174 ledger and kernel certificates.

  THE CONSTRUCTIVE TURN: SUMSET SPECTRUM, ADDITIVE-CLOSURE
  STRUCTURAL INPUT, UNBOUNDED EQUIVALENCE, CONSTRUCTIVE WITNESS
  CALCULUS, FINITE-BASIS STABILIZATION. NO new interface theorem
  about the conjecture, NO new shadow model, NO new target Iff,
  NO new bound ON THE TARGET. chi FLAT at 75
  (100*161/212 = 75 Nat division); measured by decide, NOT copied
  from any template; P RISES to 161.
-/
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.FiniteObservationDepth172
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.PairRegion167
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import Rounds.Round173

namespace GoldbachATG.Rounds.Round174

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ExceptionBridge115
open GoldbachATG.PrimeDensity117
open GoldbachATG.ExactAccounting119
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.PairRegion167
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.CauchyTautology170
open GoldbachATG.CutSeparability171
open GoldbachATG.FiniteObservationDepth172
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.AdditiveBasis174
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round173

set_option maxRecDepth 100000

def chain174_real : List Nat := chain173_real ++ [173]
def forward174 : List Nat := forward173

theorem chain174_real_length : chain174_real.length = 174 := by native_decide
theorem forward174_length : forward174.length = 19 := by native_decide

def Z647_AdditiveBasis : Prop :=
  (∀ (A : Nat → Bool), P170 A 0 = 0 →
    (AddClosed174 A ↔ ∀ N, (neither170 A N = 0 ↔ P170 A N = 1))) ∧
  (∀ m, 2 ≤ m → CoreAttack112.primeB (2 * m) = false) ∧
  (∀ m, 2 ≤ m → 0 < neither170 primeSet169 (2 * m)) ∧
  (∀ m, 2 ≤ m → 2 ≤ neither170 primeSet169 (2 * m)) ∧
  (∀ (A : Nat → Bool) (N a : Nat),
    witness174 A N a → witness174 A N (N - a)) ∧
  (∀ (A : Nat → Bool) (m : Nat), U170 A m = 1 → witness174 A (2 * m) m) ∧
  (∀ (A : Nat → Bool) (N0 : Nat), P170 A 0 = 0 → AddClosed174 A →
    TailMember174 A N0 → stabilizes174 A N0) ∧
  (¬ AddClosed174 primeSet169) ∧
  AddClosed174 singletonCompl174 ∧
  TailMember174 singletonCompl174 1 ∧
  stabilizes174 singletonCompl174 1 ∧
  FiniteBasisStatement174 ∧
  FrontierCertificates174

theorem Z647_holds : Z647_AdditiveBasis := by
  exact ⟨addClosed_iff_cover_eq_member174,
    primeB_even_composite174, prime_even_no_cover174,
    prime_even_neither_ge_two174, witness_reflect174, witness_fixed174,
    (fun A N0 h0 hAC ht => (finite_basis_from_addClosed174 A N0 h0 hAC ht).1),
    primeSet_not_addClosed174, singleton_compl_addClosed174,
    singleton_compl_tail174, singleton_compl_finite_basis174.1,
    ⟨addClosed_iff_cover_eq_member174,
      primeB_even_composite174, prime_even_no_cover174,
      prime_even_neither_ge_two174, witness_reflect174, witness_fixed174,
      finite_basis_from_addClosed174, primeSet_not_addClosed174,
      singleton_compl_addClosed174, singleton_compl_tail174,
      certificates174⟩,
    certificates174⟩

theorem round174_thm1 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
    result2_iff_gap_plateau119⟩

theorem round174_thm2 : Frontier174 := frontier174_compiles

theorem round174_thm3 :
    chain174_real.length = 174 /\
    forward174.length = 19 /\
    claims174.length = 212 /\ provedCount174 status174 = 161 /\
    frontierSize174 status174 = 51 /\ closureNum174 status174 = 75 /\
    history174.length = 169 /\
    provedCount174 status174 + frontierSize174 status174 = claims174.length := by
  exact ⟨chain174_real_length, forward174_length, by decide,
    progress174_proved, progress174_frontier, progress174_closure,
    progress174_history, progress174_partition⟩

def probe174 : List Nat :=
  [neither170 primeSet169 4, neither170 primeSet169 8,
   neither170 primeSet169 10, neither170 primeSet169 20,
   P170 primeSet169 1, P170 primeSet169 2, P170 primeSet169 13,
   (sumsetSpec174 primeSet169 20).length,
   (sumsetSpec174 singletonCompl174 20).length]

theorem probe174_value :
    probe174 = [2, 3, 6, 9, 0, 1, 1, 21, 21] := by native_decide

end GoldbachATG.Rounds.Round174
