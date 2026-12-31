/-
  Round 238 (English). EXTERNAL PRIME CAPACITY AND THE EXACT ARITHMETIC GAP.

  The ATG/SAC line is continued. dr255 (10805 items / 0 failures / 23
  families) refuted two of my own expectations with minimal counterexamples
  before any Lean was written: Omega>=3 is neither necessary nor sufficient
  for >=2 witnessing positions, and "total capacity >= #candidates" needs
  the failure hypothesis. General theorems proved kernel-grade: 238.A
  divisor_capacity_exact238 (every prime divisor of N has capacity exactly
  1, generalising 237.C), divisor_cofactor_rigidity238 (the structural
  incompatibility between q|N and q not dividing N), witness_quotient238,
  fubini238, excess_decomposition238, divisor_positions_lossless238 and
  external_demand238. The last one is the exact supply/demand comparison:
  external supply >= cnt1 + cnt2 - |D|. With the trivial per-position
  bound the supply is abundant (dr255 E4), so the contradiction requires a
  bound sharper by ~log log N, exactly 232(P2)'s second-log threshold.

  No theorem whose conclusion is Result2, no equivalence to Result2, no
  conditional typed-hypothesis chain to Result2, no new axiom, no analytic
  input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.ExternalCapacity238
import Rounds.Round237

namespace GoldbachATG.Rounds.Round238

open GoldbachATG.ExternalCapacity238

def chain238 : List String :=
  ["dr255 compute external capacity distribution before proving anything",
   "refute Omega>=3 iff-mult>=2 with 420/97 and 1000/19",
   "prove divisor_cofactor_rigidity238 (q, N-q, (N-q)/q structure)",
   "prove witness_quotient238 exact cofactor s>=2",
   "prove divisor_capacity_exact238 for every q|N",
   "prove divisor_positions_lossless238 exact baseline",
   "prove fubini238 exact double counting",
   "prove excess_decomposition238 strict multiplicity bound",
   "prove external_demand238 supply/demand comparison",
   "certify dr255 values and model violations by native_decide",
   "localise the remaining obstacle to the second-log threshold",
   "Result2 / Result1 remain OPEN"]

theorem chain238_length : chain238.length = 12 := by native_decide

def Z238_ExternalCapacity : Prop :=
  (∀ N q k, 2 ≤ q → GoldbachATG.ExclusionCapacity236.predReal236 q = true →
     q * q ≤ N → q ≤ k → N % q = 0 →
     GoldbachATG.ExclusionCapacity236.deg236
       GoldbachATG.ExclusionCapacity236.predReal236 N q k = 1) ∧
  (∀ (qs : List Nat) N k,
     (∀ q, q ∈ qs → 2 ≤ q) →
     (∀ q, q ∈ qs → GoldbachATG.ExclusionCapacity236.predReal236 q = true) →
     (∀ q, q ∈ qs → q * q ≤ N) →
     (∀ q, q ∈ qs → q ≤ k) →
     (∀ q, q ∈ qs → N % q = 0) →
     GoldbachATG.ExclusionCapacity236.sumList236 (GoldbachATG.ExclusionCapacity236.capList236 N k qs) = qs.length) ∧
  (∀ N k (qs : List Nat),
     cnt1_238 N k qs + cnt2_238 N k qs ≤
       GoldbachATG.SecondCoordinate235.sumUpTo235
         (fun p => mult238 N p qs) k) ∧
  (∀ (qs : List Nat) N k,
     GoldbachATG.ExclusionCapacity236.sumList236 (GoldbachATG.ExclusionCapacity236.capList236 N k qs) =
       GoldbachATG.SecondCoordinate235.sumUpTo235
         (fun p => mult238 N p qs) k) ∧
  Certificate238 ∧
  verdict238.length = 11 ∧
  chain238.length = 12

theorem Z238_holds : Z238_ExternalCapacity := by
  exact ⟨divisor_capacity_exact238, divisor_positions_lossless238,
    excess_decomposition238, fubini238, certificate238,
    verdict238_length, chain238_length⟩

end GoldbachATG.Rounds.Round238
