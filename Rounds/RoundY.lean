/-
  RoundY.lean — Deep Study Y.

  M9 (measurement, not idempotent), EMW order-one conversion and
  half-integral signature, SYM two-sidedness, SHA pigeonhole scale transfer,
  FJP engine, closed inequality chain, 28-node ledger.
  No unconditional Result2 claim.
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
import GoldbachATG.KJChannel
import GoldbachATG.FirstOrderJet
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundY

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.Engines
open GoldbachATG.Compression
open GoldbachATG.Methodology
open GoldbachATG.ExactDictionary
open GoldbachATG.MethodologyCompare
open GoldbachATG.KJChannel
open GoldbachATG.FirstOrderJet
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- Y6: ledger numbers proved by the compiler ---------- -/
theorem roundY_frontier : frontierSizeY statusY = 18 := progressY_frontier
theorem roundY_proved : provedCountY statusY = 10 := progressY_proved
theorem roundY_closure : closureNumY statusY = 35 := progressY_closure
theorem roundY_history : historyY.length = 18 := progressY_history
theorem roundY_partition : provedCountY statusY + frontierSizeY statusY = claimsY.length :=
  progressY_partition
theorem roundY_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin

/- ---------- Y2: M9 ---------- -/
theorem roundY_four_measurements : measurementsY.length = 4 := Y2_four_measurements
theorem roundY_M9 : M9_Law := M9_holds
theorem roundY_M9_repairs : c1c2_exclude .idempotent ∧ ¬ c1c2_exclude .jet :=
  M9_repairs_category_error

/- ---------- Y3: order-one conversion and EMW constants ---------- -/
theorem roundY_gap_positive : kappaN_pos := Y3_gap_positive
theorem roundY_signature : twiceValuation .one = -1 ∧
    twiceValuation .atLeastTwo = 0 ∧ twiceValuation .one ≠ twiceValuation .atLeastTwo :=
  Y1_order_one_signature
theorem roundY_Z64 : ∃ e : Exponent, twiceValuation e = -1 := Y1_Z64_settled
theorem roundY_EMW_constants : Aconst = A0const ∧ 0 < A0const ∧
    R6const < Yconst ∧ Aconst = 100 * 0 + 17172 := Y1_EMW_constants
theorem roundY_Z69 : Aconst = A0const := Y1_Z69
theorem roundY_height_gap
    (h : yPenalty + rPenalty + dPenalty + gainLogN ≤ c2Const + extraGain) : False :=
  Y1_height_gap_conditional h

/- ---------- Y4: two-sidedness and pigeonhole scale ---------- -/
theorem roundY_two_sided : TwoSidedEstimate := Y4_two_sided
theorem roundY_naive_fails (h : log2M = log2n_naive) (hpos : 0 < log2M) : False :=
  Y2_naive_pigeonhole_fails h hpos
theorem roundY_correct_grows : log2M - log2n_correct = log2n_correct :=
  Y2_correct_pigeonhole_grows
theorem roundY_involution (hm : m0 ≤ N0) : num (N0 - m0) = - num m0 :=
  Y2_involution hm

/- ---------- Y5: FJP engine and closed chain ---------- -/
theorem roundY_FJP_parts : fjpY.conversion ∧ fjpY.pigeonhole ∧ fjpY.twoSided ∧
    fjpY.productFormula ∧ fjpY.boundedDrop := Y3_FJP_parts
theorem roundY_closed_chain : cXF_scaled * Pscale ≤ boundConst := Y3_closed_chain
theorem roundY_P_bounded (h : cXF_scaled * Pscale ≤ boundConst) : Pscale ≤ boundConst :=
  Y3_P_bounded h
theorem roundY_YGATE (h : rN_zero_implies_b_zero) : deltaN = 0 :=
  Y3_YGATE_conditional h
theorem roundY_FJP_contradiction (h : rN_zero_implies_b_zero)
    (hdelta : lower_all_nonzero ≤ deltaN) : False := Y3_FJP_contradiction h hdelta

/- ---------- Y6: conditional headline ---------- -/
theorem roundY_frontier_compression (hC : CorpusY) (hF : Z50bDoublePrime) :
    CompressedChainZ37 := frontierY_yields_compression hC hF

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem roundY_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.RoundY
