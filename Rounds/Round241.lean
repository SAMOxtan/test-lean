/-
  Round 241 (English). AFTER 240: RELOCATING THE GAP TO THE
  PRIME-COUNTING UPPER-BOUND DIRECTION. dr258 (71 items + asymptotic
  scan) reparameterises 240's Sigma_q(M_q/L) EXACTLY as Sigma_t C(t)
  with C(t) a truncated pi count, and REFUTES my own 240 reading: at
  every computable tower point demand <= S*|Q|, so needed_periodSum = 0
  and the gap is relocated to the baseline phi(L_r)*|Q|. The only
  corpus-provable pi upper bound is density-1/2; Chebyshev/BT's 1/log
  is the qualitatively different missing lemma. Asymptotic crossover
  at r ~ 55 (scale analysis, not a theorem).

  General theorems: baseline_sufficiency241, pi_upper_half241,
  pi_upper_self241, crossover_condition241, gap_relocated241,
  period_sum_trivial_bound241. All unconditional, pure Nat.

  No theorem whose conclusion is Result2, no equivalence to Result2, no
  conditional typed-hypothesis chain to Result2, no new axiom, no analytic
  input, no Mathlib, 0 sorry. Result2/Result1 remain OPEN.
-/
import GoldbachATG.GapRelocation241
import Rounds.Round240

namespace GoldbachATG.Rounds.Round241

open GoldbachATG.GapRelocation241

def chain241 : List String :=
  ["dr258 exact Fubini: Sigma(M_q/L) = Sigma_t C(t)",
   "identify C(t) as a TRUNCATED PRIME COUNT",
   "discover needed_periodSum = 0 at every computable tower point",
   "refute my own 240 interpretation (sixth self-refutation)",
   "relocate the gap to baseline phi(L_r)*|Q| versus N/log N",
   "inspect the corpus pi bounds: density-1/2, Euclid lower, 1/4 ceiling",
   "identify Chebyshev/BT 1/log as the qualitatively missing lemma",
   "run asymptotic crossover scan: log r = 4, r ~ 55",
   "prove baseline_sufficiency241, pi_upper_half241, crossover_condition241",
   "prove period_sum_trivial_bound241 by real induction",
   "certify dr258 values by native_decide",
   "Result2 / Result1 remain OPEN"]

theorem chain241_length : chain241.length = 12 := by native_decide

def Z241_GapRelocation : Prop :=
  (∀ (Ms : List Nat) (L S d : Nat), d ≤ S * Ms.length →
     ¬ (supplyExpr241 Ms L S < d)) ∧
  (∀ (S k : Nat),
     2 * (S * GoldbachATG.PrimeDensity117.piCount117 k) ≤ S * (k + 3)) ∧
  (∀ (S X d : Nat), S * (X + 4) < 2 * d →
     S * GoldbachATG.PrimeDensity117.piCount117 (X + 1) < d) ∧
  (∀ (Ms : List Nat) (L S d : Nat), d ≤ S * Ms.length →
     d ≤ 2 * (S * Ms.length) + S * GoldbachATG.ScalarResonance240.periodSum240 L Ms) ∧
  Certificate241 ∧
  verdict241.length = 14 ∧
  chain241.length = 12

theorem Z241_holds : Z241_GapRelocation := by
  exact ⟨baseline_sufficiency241, pi_upper_half241,
    crossover_condition241, gap_relocated241, certificate241,
    verdict241_length, chain241_length⟩

end GoldbachATG.Rounds.Round241
