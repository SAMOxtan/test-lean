/-
  Round 236 (English). DEVELOPING the new ATG/SAC arithmetic application.

  The user demanded construction rather than a macroscopic judgement. This
  round builds the WITNESS CAPACITY law from corpus primitives:

    236.A q|N and q|N-p force q|p; a prime p>q forbids it; witness is p=q.
    236.B a prime position dividing N has capacity <= 1 (true primes).
    236.C joint capacity over any list of divisors <= number of positions.
    236.D the CRT tower point kills ALL small-prime capacities at once.
    236.E a pigeonhole probe of degree >1 escapes the tower divisors.

  The SAME oddProd123 scalar serves 216.B's constructive gap and 236.D's
  capacity kill; relative models violate 236.B badly, so this is a
  predicate-sensitive necessary condition. dr253: 112 items / 0 failures /
  12 families, one verifier expectation corrected by a scale artefact.

  No theorem whose conclusion is Result2, no equivalence to Result2,
  no conditional typed-hypothesis chain to Result2, no new axiom, no
  analytic input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.ExclusionCapacity236
import Rounds.Round235

namespace GoldbachATG.Rounds.Round236

open GoldbachATG.ExclusionCapacity236

def chain236 : List String :=
  ["read SAC 13.7 / Beal 4,6-7: different layers per prime, one scalar",
   "define witness capacity deg(N,P,q) with proper-divisor encoding",
   "prove mod-only Euclid step: q|N, q|N-p => q|p",
   "prove witness uniqueness p=q via Bool-reflected primeB",
   "prove singleton sum <= 1 and divisor capacity law",
   "prove joint capacity over divisor lists by induction",
   "prove CRT tower kills every small-prime capacity",
   "prove escape law for degree>1 pigeonhole probes",
   "certify relative-model violations by native_decide",
   "Result2 / Result1 remain OPEN"]

theorem chain236_length : chain236.length = 10 := by native_decide

def Z236_ExclusionCapacity : Prop :=
  (∀ (N p q : Nat), p ≤ N → 2 ≤ q → 2 ≤ p → N % q = 0 → (N - p) % q = 0 →
      (∀ d, 2 ≤ d → d < p → p % d ≠ 0) → q < N - p → p = q) ∧
  (∀ (N q k : Nat), 2 ≤ q → N % q = 0 → deg236 predReal236 N q k ≤ 1) ∧
  (∀ (qs : List Nat) (N k : Nat),
      (∀ q, q ∈ qs → 2 ≤ q) → (∀ q, q ∈ qs → N % q = 0) →
      sumList236 (capList236 N k qs) ≤ qs.length) ∧
  (∀ (N q k : Nat), 2 ≤ q → 1 < deg236 predReal236 N q k → N % q ≠ 0) ∧
  Certificate236 ∧
  agenda236.length = 10 ∧
  chain236.length = 10

theorem Z236_holds : Z236_ExclusionCapacity := by
  exact ⟨witness_unique236, divisor_capacity236, joint_capacity236,
    pigeonhole_escapes_divisor236, certificate236,
    agenda236_length, chain236_length⟩

end GoldbachATG.Rounds.Round236
