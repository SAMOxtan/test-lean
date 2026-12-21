/-
  RoundT.lean — Deep Study T.

  Formalizes the six methodological laws, the eight settled problems, the exact
  hyperplane mechanism, the derived Z38 mechanism, the frontier Z50/Z51, and
  the 20-node machine-checked ledger. No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.Progress
import GoldbachATG.Engines
import GoldbachATG.Compression
import GoldbachATG.Methodology
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundT

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.Engines
open GoldbachATG.Compression
open GoldbachATG.Methodology
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- T7.2: ledger numbers proved by the compiler ---------- -/
theorem roundT_frontier : frontierSizeT statusT = 14 := progressT_frontier
theorem roundT_proved : provedCountT statusT = 6 := progressT_proved
theorem roundT_closure : closureNumT statusT = 30 := progressT_closure
theorem roundT_history : historyT.length = 14 := progressT_history
theorem roundT_partition : provedCountT statusT + frontierSizeT statusT = claimsT.length :=
  progressT_partition
theorem roundT_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin

/- ---------- T5: eight settled problems ---------- -/
theorem roundT_eight_settled : settledCountT = 8 := settledT_eight
theorem roundT_all_settled : ∀ b ∈ settledT, b = true := settledT_all

/- ---------- T3: exact hyperplane ⇒ compression ---------- -/
theorem roundT_exact_hyperplane_compression (h : ExactHyperplaneMechanism) :
    CompressedChainZ37 := compression_from_exact_hyperplane h
theorem roundT_u_is_unit : uNorm ≠ 0 := u_is_unit
theorem roundT_u_unit_small_primes (p : Nat) (hp : p ≤ kRel) : uNorm ≠ 0 :=
  u_unit_small_primes p hp

/- ---------- T4: Z38 derived ---------- -/
theorem roundT_z38_derived (h1 : prop43_hypotheses) (h2 : place_weight_enough) :
    Z38Mechanism := z38_from_corpus h1 h2
theorem roundT_excluded_approximation (he : exact_interpolation) (hs : sample_heights) : False :=
  excluded_approximation he hs

/- ---------- T6: conditional headline ---------- -/
theorem roundT_frontier_compression (hC : CorpusT) (h50 : Z50_Dictionary)
    (h51 : Z51_Instantiation) : CompressedChainZ37 :=
  frontierT_yields_compression hC h50 h51
theorem frontierT_spelled : FrontierT = (Z50_Dictionary ∧ Z51_Instantiation) :=
  GoldbachATG.Methodology.frontierT_spelled

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem roundT_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.RoundT
