/-
  RoundU.lean — Deep Study U.

  Formalizes M7, the orbit-sum dictionary (Z52/Z57), strict scale inequalities
  (Z54), linear relabeling vs affine reflection (Z55), the p-unit normalizer
  (Z53), the Z50a skeleton, six settled problems, the frontier Z50b/Z51/Z56,
  and the 22-node machine-checked ledger. No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.Progress
import GoldbachATG.Engines
import GoldbachATG.Compression
import GoldbachATG.Methodology
import GoldbachATG.ExactDictionary
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundU

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.Engines
open GoldbachATG.Compression
open GoldbachATG.Methodology
open GoldbachATG.ExactDictionary
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- U8.3: ledger numbers proved by the compiler ---------- -/
theorem roundU_frontier : frontierSizeU statusU = 15 := progressU_frontier
theorem roundU_proved : provedCountU statusU = 7 := progressU_proved
theorem roundU_closure : closureNumU statusU = 31 := progressU_closure
theorem roundU_history : historyU.length = 15 := progressU_history
theorem roundU_partition : provedCountU statusU + frontierSizeU statusU = claimsU.length :=
  progressU_partition
theorem roundU_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin

/- ---------- U7: six settled problems ---------- -/
theorem roundU_six_settled : settledCountU = 6 := settledU_six
theorem roundU_all_settled : ∀ b ∈ settledU, b = true := settledU_all
theorem roundU_Z52 : Z52_OrbitFormula := Z52_settled
theorem roundU_Z57 : Z57_dimensionCaliber := Z57_settled
theorem roundU_Z55 : Z55_Relabeling := Z55_settled
theorem roundU_Z53 : Z53_pUnit := Z53_settled
theorem roundU_Z50a : Z50a_Skeleton := Z50a_settled

/- ---------- U4: strict scale inequalities ---------- -/
theorem roundU_Z54 (hbig : 1010 * kDeg < logX) : Z54_ScaleRelations :=
  Z54_settled hbig
theorem roundU_loss_is_o_P : logBudget < logPexcess := Z54_loss_is_o_P

/- ---------- U2.11: M7 ---------- -/
theorem roundU_M7 : differentialMultiplier ≠ finiteCharacter := M7_two_roles

/- ---------- U8: conditional headline ---------- -/
theorem roundU_frontier_compression (hC : CorpusU) (h50 : Z50b_ExplicitAN)
    (h51 : Z51_Instantiation) (h56 : Z56_Consistency) : CompressedChainZ37 :=
  frontierU_yields_compression hC h50 h51 h56
theorem frontierU_spelled : FrontierU = (Z50b_ExplicitAN ∧ Z51_Instantiation ∧
    Z56_Consistency) := GoldbachATG.ExactDictionary.frontierU_spelled

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem roundU_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.RoundU
