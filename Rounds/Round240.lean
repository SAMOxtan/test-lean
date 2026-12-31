/-
  Round 240 (English). THE FINITE SEARCH ON THE LCM SCALAR: RESONANCE
  CANCELLATION. Runs the falsifiable target left by 239. dr257 (110 + 145
  items, 0 failures) REFUTED my own 239 verdict: removing the m cut shows
  two-period configurations are abundant (r=7,m=2 gives 10 periods).
  The real result: phi(L_r)/L_r = phi(A_r)/A_r exactly (same prime
  divisors), so the Mertens product resonates with and cancels the
  log log N factor, leaving EXACTLY ONE logarithm -- the second log of
  232(P2), pinned to the single term Sigma_q (M_q/L).

  General theorems: coprimeAuxL240_spec, sieve_periodL240,
  same_divisor_set240, multi_period_bound240, period_antitone240,
  supply_split240, demand_split240. All unconditional, pure Nat.

  No theorem whose conclusion is Result2, no equivalence to Result2, no
  conditional typed-hypothesis chain to Result2, no new axiom, no analytic
  input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.ScalarResonance240
import Rounds.Round239

namespace GoldbachATG.Rounds.Round240

open GoldbachATG.ScalarResonance240

def chain240 : List String :=
  ["dr257 run the finite search over r with m unbounded",
   "refute my own 239 scale dilemma: two-period configurations abound",
   "prove S3 phi(L_r)/L_r = phi(A_r)/A_r structurally",
   "measure the resonance band (phi/L)*loglogN in [0.93,1.24]",
   "define coprimeAuxL240 / towerCoprimeL240 for an arbitrary scalar",
   "prove coprimeAuxL240_spec by real induction",
   "prove sieve_periodL240 (239.A generalised to any L)",
   "prove same_divisor_set240 (LCM changes only the period)",
   "prove multi_period_bound240 and period_antitone240",
   "prove supply_split240 and demand_split240",
   "pin the remaining single log to Sigma_q (M_q/L)",
   "Result2 / Result1 remain OPEN"]

theorem chain240_length : chain240.length = 12 := by native_decide

def Z240_ScalarResonance : Prop :=
  (∀ (L r s : Nat),
     (towerCoprimeL240 L r (s + L) = true ↔ towerCoprimeL240 L r s = true)) ∧
  (∀ (M L : Nat), 2 ≤ M / L → 2 * L ≤ M) ∧
  (∀ (M L' L : Nat), (∃ c : Nat, L = L' * c) → M / L ≤ M / L') ∧
  (∀ (Ms : List Nat) (L S : Nat),
     supplyL240 L S Ms = S * Ms.length + S * periodSum240 L Ms) ∧
  Certificate240 ∧
  verdict240.length = 14 ∧
  chain240.length = 12

theorem Z240_holds : Z240_ScalarResonance := by
  exact ⟨sieve_periodL240, multi_period_bound240, period_antitone240,
    supply_split240, certificate240, verdict240_length, chain240_length⟩

end GoldbachATG.Rounds.Round240
