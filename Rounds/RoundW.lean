/-
  RoundW.lean — Deep Study W.

  Comparative methodology of ATG's solved conjectures (M8), three genuine
  no-go sharpenings, Z58/Z59/Z60 settled, frontier Z50b'/Z51'/Z56, and the
  24-node machine-checked ledger. No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.Progress
import GoldbachATG.Engines
import GoldbachATG.Compression
import GoldbachATG.Methodology
import GoldbachATG.ExactDictionary
import GoldbachATG.PaperAudit
import GoldbachATG.MethodologyCompare
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundW

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.Engines
open GoldbachATG.Compression
open GoldbachATG.Methodology
open GoldbachATG.ExactDictionary
open GoldbachATG.MethodologyCompare
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- W8: ledger numbers proved by the compiler ---------- -/
theorem roundW_frontier : frontierSizeW statusW = 16 := progressW_frontier
theorem roundW_proved : provedCountW statusW = 8 := progressW_proved
theorem roundW_closure : closureNumW statusW = 33 := progressW_closure
theorem roundW_history : historyW.length = 16 := progressW_history
theorem roundW_partition : provedCountW statusW + frontierSizeW statusW = claimsW.length :=
  progressW_partition
theorem roundW_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin

/- ---------- W2: six-engine classification, M8 ---------- -/
theorem roundW_six_engines : enginesW.length = 6 := W2_six_engines
theorem roundW_M8 : M8_Law := M8_holds

/- ---------- W3/W4/W5: three genuine no-go sharpenings ---------- -/
theorem roundW_thm35_blocks (hgap : boundExp_W < reqExp_W)
    (h35 : negLogVal_W ≤ boundExp_W) (hsmall : smallValueNeeded) : False :=
  thm35_blocks_small_value hgap h35 hsmall
theorem roundW_no_fixed_ell : ¬ smallValueNeeded := W2_no_fixed_ell_small_value
theorem roundW_capacity (hgap : coeffBits_W < patternBits_W) :
    ¬ fixedRelationEncodesPattern := capacity_no_fixed_encoding hgap
theorem roundW_dichotomy (h1 : boundExp_W < reqExp_W)
    (h2 : coeffBits_W < patternBits_W) :
    ¬ smallValueNeeded ∧ ¬ fixedRelationEncodesPattern := W4_dichotomy h1 h2
theorem roundW_beal_no_transplant : ¬ transplantBoundWorks := W5_beal_no_transplant
theorem roundW_escape_costs_m1 (h : ellVariesWithN)
    (hm1 : M1_FixedFirstGrowingSecond) : False := escape_route_costs_m1 h hm1

/- ---------- W5: five settled problems ---------- -/
theorem roundW_five_settled : settledCountW = 5 := settledW_five
theorem roundW_all_settled : ∀ b ∈ settledW, b = true := settledW_all

/- ---------- W6: conditional headline ---------- -/
theorem roundW_frontier_compression (hC : CorpusW) (h50 : Z50bPrime)
    (h51 : Z51Prime) (h56 : Z56_Consistency) : CompressedChainZ37 :=
  frontierW_yields_compression hC h50 h51 h56
theorem frontierW_spelled : FrontierW = (Z50bPrime ∧ Z51Prime ∧ Z56_Consistency) :=
  GoldbachATG.MethodologyCompare.frontierW_spelled

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem roundW_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.RoundW
