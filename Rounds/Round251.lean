/-
  Round 251 (English). MULTIPLICATIVE GAP NECESSITY: THE ×2 LACUNARITY
  BARRIER.

  Does NOT add a sixth localisation, an equivalence, or a conditional
  chain to Result2. Derives from the ATOM STRUCTURE (250 primitives):
  a positive atom is a SYMMETRIC PAIR (q,z), q+z=2(k+1), q<=k+1<=z.
  Taking k=B gives a support element in (B,2(B+1)], so an eventual
  carrier FORBIDS a multiplicative gap > 2 (251.B). 251.C gives a
  counting gain per doubling; 251.E is the constructive contrapositive
  kill tool; 251.F certifies the 219.C n=2 alphabet violates ×2 at B=2,
  explaining 250.G theorem-level. NECESSARY but NOT sufficient:
  predLac251 satisfies ×2 on a 199-prefix yet carrier at k=199 is ZERO.

  dr268 (6234 items / 0 intended refutations / 6 families) computed
  first: 298 symmetric-pair hits with ZERO violations; real/allOdd/mod4
  have ZERO x2 failures on B=2..600; U_2/U_3/U_5/U_8 have 430/189/304/375
  failures; max consecutive ratio 4.1429, 18.2174, 13303.9411 (>2).
  One verifier perf fix recorded; prediction P1 SURVIVED.

  The constant 2 is the SAME as 195.E's ratio-2 window and 216's
  hitting threshold, now at the P-layer carrier coordinate.

  NO new axiom, NO analytic input, NO Mathlib, NO equivalence, NO
  conditional chain to Result2, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.MultiplicativeGap251
import Rounds.Round250

namespace GoldbachATG.Rounds.Round251

open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.IndependentScale182
open GoldbachATG.UniformSizeBarrier197

def chain251 : List String :=
  ["derive from the ATOM structure, not another localisation",
   "dr268 compute first: 6234 items, 6 families, 0 intended refutations",
   "define suppCount251 and prove monotonicity plus suppCount_gain251",
   "prove carrier_pair251 (251.A, SYMMETRIC PAIR necessity)",
   "prove gap_two_necessary251 (251.B, x2 lacunarity barrier)",
   "prove gap_two_single_gain251 (251.C, one doubling gains >= 1 support point)",
   "prove gap_violation_kills_eventual251 (251.E, constructive contrapositive)",
   "prove injected_gap_fails251 and injected_no_eventual251 (251.F)",
   "certify NECESSARY but NOT sufficient with predLac251 finite instance",
   "audit the constant 2 against 195.E and 216; record prediction P1 survived",
   "Result2 / Result1 remain OPEN"]

theorem chain251_length : chain251.length = 11 := by native_decide

def Z251_MultiplicativeGap : Prop :=
  (∀ (P : Nat → Bool) (k : Nat), 0 < row197 P k (k + 1) →
     ∃ q z, 1 ≤ q ∧ q ≤ k + 1 ∧ k + 1 ≤ z ∧ z ≤ 2 * (k + 1) ∧
       P q = true ∧ P z = true ∧ q + z = 2 * (k + 1)) ∧
  (∀ (P : Nat → Bool) (K : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       ∀ B, K ≤ B → ∃ q, B < q ∧ q ≤ 2 * (B + 1) ∧ P q = true) ∧
  (∀ (P : Nat → Bool) (K B : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) → K ≤ B →
       suppCount251 P B + 1 ≤ suppCount251 P (2 * (B + 1))) ∧
  (¬ ∃ q, 2 < q ∧ q ≤ 2 * (2 + 1) ∧ predInj249 2 q = true) ∧
  Certificate251 ∧ verdict251.length = 15 ∧ chain251.length = 11

theorem Z251_holds : Z251_MultiplicativeGap := by
  exact ⟨carrier_pair251, gap_two_necessary251, gap_two_single_gain251,
    injected_gap_fails251, certificate251,
    verdict251_length, chain251_length⟩

end GoldbachATG.Rounds.Round251
