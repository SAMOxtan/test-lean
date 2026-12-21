/-
  RoundO.lean — Deep Study O.

  Formalizes: the free-digit correction (ell=0,1), `b` not a gate,
  Z26 rank-zero cancellation, the exact fP=P^.6 penalty cancellation,
  and the honest conditional headline with O-GP / FrontierO in its type.
  No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.W1W2
import GoldbachATG.Dictionary
import GoldbachATG.Transposition
import GoldbachATG.TwoReductions
namespace GoldbachATG.Rounds.RoundO

open GoldbachATG
open GoldbachATG.Dictionary
open GoldbachATG.Transposition
open GoldbachATG.TwoReductions

theorem roundO_shift_ell0 (o b t : Nat) : shift29_7 o b t false = o := shift_ell0 o b t
theorem roundO_shift_ell1 (o b t : Nat) :
    shift29_7 o b t true = o + b * t := shift_ell1 o b t

/-- RETRACTION 6: b free. -/
theorem roundO_b_free (b : Nat) :
    fHalf ≤ eventPr false b ∧ fHalf ≤ eventPr true b := b_is_free b

theorem roundO_two_reductions :
    (eq28_4_D false ∧ eq28_4_A false) ∧ (eq28_4_D true ∧ eq28_4_A true) :=
  reductions_are_independent

/-- Z26: correction rank = 0 <= s^-3000. -/
theorem roundO_rank_zero : rankRelCorrection ≤ sPow3000 := correction_rank_is_zero
theorem roundO_scales_match : letters19_1 < levels20_7_2 :=
  scales_match letter_scale level_scale k_pos

/-- `(O.6.2)` exact cancellation. -/
theorem roundO_penalty (s f P Q : Nat) (hQ : Q = f * P) :
    4 * EtC s ≤ 4 * s * (f * P) * R := penalty_cancellation s f P Q hQ

/-- `(O.6.4)` contradiction. -/
theorem roundO_no_upper : ¬ OGP_upper := ogp_contradiction pUpper_lt lower_all

/-- Honest conditional headline. -/
theorem roundO_headline
    (hC : CorpusAxioms) (hFN : FrontierN) (hFO : FrontierO)
    (hE : sha_prop26_3_4_E) (hS : sha_thm27_6_shift)
    (hK : sha_thm27_6_cost) (hL : sha_29_4_lower)
    (hU : sha_thm22_2_upper) (hX : sha_30_contradiction) : Result2 :=
  roundO_conditional hC hFN hFO hE hS hK hL hU hX

theorem frontierO_spelled :
    FrontierO = (GoldbachPacking ∧ D3prime ∧ D4prime ∧ Z21 ∧ Z23 ∧ Z24 ∧ Z25 ∧ Z26) :=
  frontierO_components

end GoldbachATG.Rounds.RoundO
