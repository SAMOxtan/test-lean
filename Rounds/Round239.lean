/-
  Round 239 (English). MAKING THE USER'S IDEA FEASIBLE: A CONSTRUCTIVE
  TOWER SIEVE. The 238 supply/demand comparison is optimised by replacing
  the trivial per-position bound with a local measurement priced by ONE
  scalar, the SAC 13.7 / Beal mechanism. General theorems:
  coprimeAux239_spec, sieve_period239, witness_cofactor_coprime239 (the
  (q, N-q, (N-q)/q) structure proved in pure Nat),
  one_period_degeneracy239 and external_scale_condition239. Verdict: the
  optimisation is FEASIBLE and kernel-certified, but A ~ N forces the
  cofactor range inside one period, so the bound collapses to phi(A) and
  cannot sharpen the supply. dr256: 26737 items / 0 failures / 15
  families, four of my own expectations refuted by data first.

  No theorem whose conclusion is Result2, no equivalence to Result2, no
  conditional typed-hypothesis chain to Result2, no new axiom, no analytic
  input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.SieveOptimisation239
import Rounds.Round238

namespace GoldbachATG.Rounds.Round239

open GoldbachATG.SieveOptimisation239

def chain239 : List String :=
  ["dr256 compute the coprime-sieve optimisation before proving anything",
   "refute four expectations: small p, scale implication, degeneracy, ledgers",
   "define coprimeAux239 / towerCoprime239 / sieveCount239",
   "prove coprimeAux239_spec by real induction",
   "prove sieve_period239 by Nat.add_mod",
   "prove witness_cofactor_coprime239: r|A and r|s gives r|p, forbidden",
   "prove one_period_degeneracy239: 2*m<q gives (N-2)/q < A",
   "prove external_scale_condition239",
   "certify phi(A), periodicity and model violations by native_decide",
   "verdict: optimisation proved but degenerates at tower scale",
   "identify feasible continuation: small LCM-type scalar",
   "Result2 / Result1 remain OPEN"]

theorem chain239_length : chain239.length = 12 := by native_decide

def Z239_SieveOptimisation : Prop :=
  (∀ n s,
     (towerCoprime239 n
       (s + GoldbachATG.BonferroniCeiling123.oddProd123 n) = true ↔
      towerCoprime239 n s = true)) ∧
  (∀ n m q, 2 * m < q →
     (2 * GoldbachATG.BonferroniCeiling123.oddProd123 n * m - 2) / q <
       GoldbachATG.BonferroniCeiling123.oddProd123 n) ∧
  (∀ n m q, 2 * n + 1 < q → 2 * m ≤ 2 * n + 1 → 2 * m < q) ∧
  Certificate239 ∧
  verdict239.length = 14 ∧
  chain239.length = 12

theorem Z239_holds : Z239_SieveOptimisation := by
  exact ⟨sieve_period239, one_period_degeneracy239,
    external_scale_condition239, certificate239,
    verdict239_length, chain239_length⟩

end GoldbachATG.Rounds.Round239
