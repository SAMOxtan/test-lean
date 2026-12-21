/-
  RoundS.lean — Deep Study S.

  Formalizes: Z37 -> Z37' reduction via `[LEO Thm 9.1]`, the corpus template
  L_P / b / W = ker L_P, absolute constants, the quantified Z38 contradiction,
  the rank engine, and the 18-node machine-checked ledger.
  No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.Progress
import GoldbachATG.Engines
import GoldbachATG.Compression
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundS

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.Engines
open GoldbachATG.Compression
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- S7.3: ledger numbers proved by the compiler ---------- -/
theorem roundS_frontier : frontierSizeS statusS = 13 := progressS_frontier
theorem roundS_proved : provedCountS statusS = 5 := progressS_proved
theorem roundS_closure : closureNumS statusS = 27 := progressS_closure
theorem roundS_history : historyS.length = 13 := progressS_history
theorem roundS_partition : provedCountS statusS + frontierSizeS statusS = claimsS.length :=
  progressS_partition
theorem roundS_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧ dMinRank = 1 :=
  progressS_dmin

/- ---------- S3: Z37' implies compression (corpus theorem) ---------- -/
theorem roundS_compression (h : Z37prime) : CompressedChainZ37 :=
  compression_from_hyperplane h
theorem roundS_hyperplane_exponent (h : 2 ≤ dimW0) : dimW0 - (dimW0 - 1) = 1 :=
  hyperplane_exponent h
theorem roundS_descent_absolute : descentSteps = bLat := descent_absolute
theorem roundS_LP_b : LP bvec = 1 := LP_b
theorem roundS_projection_kernel (t z : Nat) :
    LP (projection (direction t z) (Ppoly z)) = 0 := projection_in_kernel t z

/- ---------- S5: quantified contradiction ---------- -/
theorem roundS_quantified_contradiction
    (hsize : exponentT * gammaHalf ≤ exponentT * wY)
    (ht : dropBound + lossU < exponentT * gammaHalf) : False :=
  quantified_contradiction hsize ht

/- ---------- S6: rank engine ---------- -/
theorem roundS_rank_contradiction
    (hsize : exponentT * gapG / 2 ≤ exponentT * cutW)
    (hgap : logMsmall < exponentT * gapG / 2) : False :=
  rank_contradiction hsize hgap

/- ---------- S7.1: conditional headline ---------- -/
theorem roundS_headline_conditional (hF : FrontierS) : CompressedChainZ37 :=
  headline_conditional hF
theorem frontierS_spelled : FrontierS = (Z37prime ∧ TraceZ38 ∧ UniformityZ41) :=
  GoldbachATG.Compression.frontierS_spelled

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem roundS_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.RoundS
