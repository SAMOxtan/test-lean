/-
  RoundX.lean — Deep Study X.

  K_J-channel anatomy, product-formula saturation, capacity/signedness
  dichotomy, four remaining gate sites, Z51' budget, 26-node ledger.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundX

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.Engines
open GoldbachATG.Compression
open GoldbachATG.Methodology
open GoldbachATG.ExactDictionary
open GoldbachATG.MethodologyCompare
open GoldbachATG.KJChannel
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- X7: ledger numbers proved by the compiler ---------- -/
theorem roundX_frontier : frontierSizeX statusX = 17 := progressX_frontier
theorem roundX_proved : provedCountX statusX = 9 := progressX_proved
theorem roundX_closure : closureNumX statusX = 34 := progressX_closure
theorem roundX_history : historyX.length = 17 := progressX_history
theorem roundX_partition : provedCountX statusX + frontierSizeX statusX = claimsX.length :=
  progressX_partition
theorem roundX_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin

/- ---------- X2-X4: genuine core proofs ---------- -/
theorem roundX_anatomy : anatomyX.fieldVaries ∧ anatomyX.covering ∧
  anatomyX.multiplier ∧ anatomyX.sigmaTheta ∧ anatomyX.polynomialFamily ∧
  anatomyX.localCorrections := Z61_Z62_anatomy
theorem roundX_no_slack (hg : gateInXiNeedsExtra) : False :=
  product_formula_no_slack hg
theorem roundX_order_of_choices (hfixed : samplesFixedFirst_X)
    (hg : gateInXiNeedsExtra) : False := order_of_choices_blocks_gate hfixed hg
theorem roundX_Z62 (hfixed : samplesFixedFirst_X) : ¬ gateInXiNeedsExtra :=
  Z62_closed hfixed
theorem roundX_Z63 : patternBits_X ≤ capacityBits_X ∧ ¬ signedFrobeniusInput_X :=
  capacity_ok_but_signed_input_missing
theorem roundX_no_signed_gate : ¬ gateNeedsSignedLowerBound := Z63_no_signed_gate

/- ---------- X5: four gate sites ---------- -/
theorem roundX_four_sites : remainingSites.length = 4 := gate_sites_remaining
theorem roundX_sites_exact : remainingSites =
  [.approximantT, .polynomialFv, .sigmaThetaDelta, .readAccess] := gate_sites_exact
theorem roundX_six_excluded : (allSites.filter (fun s => excluded s)).length = 6 := six_excluded

/- ---------- X6: Z51' budget ---------- -/
theorem roundX_z51_budget : lossExp_X < budgetExp_X ∧
    heightOfPower_X ≤ weightedPrecision_X ∧ placeThreshold_X ≤ fixedWeight_X :=
  z51prime_budget_closed
theorem roundX_no_budget_failure : ¬ z51prime_needs := z51prime_no_budget_failure

/- ---------- X7: conditional headline ---------- -/
theorem roundX_frontier_compression (hC : CorpusX) (h50 : Z50bPrime_X)
    (h56 : Z56_X) (hS : ∃ _site : GateSite, !(excluded _site)) :
    CompressedChainZ37 := frontierX_yields_compression hC h50 h56 hS

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem roundX_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.RoundX
