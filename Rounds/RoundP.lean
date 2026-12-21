/-
  RoundP.lean — Deep Study P.

  Formalizes: Thm 22.2's five hypotheses as an explicit structure,
  `collision_is_generic` (no torsor in the type), `budget_is_absolute`,
  `OGPLower` as the last gap, and the honest conditional headline.
  No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.W1W2
import GoldbachATG.Dictionary
import GoldbachATG.Transposition
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundP

open GoldbachATG
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/-- P2: Thm 21.3's budget hypothesis is absolute. -/
theorem roundP_budget (T : TensorModel) : T.budget_us ≤ 1 := budget_is_absolute T

/-- P1: the collision has NO torsor hypothesis in its type. -/
theorem roundP_collision_generic
    (T : TensorModel) (D : CollisionData)
    (hP : P_large D) (hq : D.qv_free) (he : T.entropy_bound) (hPhi : T.mean_Phi) :
    OGP_upper := collision_is_generic T D hP hq he hPhi

/-- P5.4: raw bound already below P^-4. -/
theorem roundP_raw (D : CollisionData) : raw_bound D ≤ p4 := raw_le D

/-- Z32: the singular series gives a positive absolute fixed constant. -/
theorem roundP_singularSeries : 0 < singularSeriesLower := singularSeries_pos

/-- The contradiction (O.6.4) is unchanged. -/
theorem roundP_no_upper : ¬ OGP_upper := ogp_contradiction pUpper_lt lower_all

/-- Honest conditional headline: Result2 only from explicit assumptions. -/
theorem roundP_headline
    (hC : CorpusAxioms) (hFN : FrontierN) (hFO : FrontierO) (hFP : FrontierP)
    (hE : sha_prop26_3_4_E) (hS : sha_thm27_6_shift)
    (hK : sha_thm27_6_cost) (hL : sha_29_4_lower)
    (hU : sha_thm22_2_upper) (hX : sha_30_contradiction) : Result2 :=
  roundP_conditional hC hFN hFO hFP hE hS hK hL hU hX

theorem frontierP_spelled : FrontierP = (OGPLower ∧ singularSeries_is_fixed) :=
  frontierP_components

end GoldbachATG.Rounds.RoundP
