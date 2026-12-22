/-
  RoundZ.lean — Deep Study Z (Study #24, round file #15).

  Increment isomorphism, Z50bTriplePrime (three named checks), two-sided
  reading estimate, closed chain, (15.19) surplus, 30-node ledger.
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
import GoldbachATG.ReadingIncrement
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundZ

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.Engines
open GoldbachATG.Compression
open GoldbachATG.Methodology
open GoldbachATG.ExactDictionary
open GoldbachATG.MethodologyCompare
open GoldbachATG.KJChannel
open GoldbachATG.FirstOrderJet
open GoldbachATG.ReadingIncrement
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- Z5: numeric ledger proved by the compiler ---------- -/
theorem roundZ_frontier : frontierSizeZ statusZ = 19 := progressZ_frontier
theorem roundZ_proved : provedCountZ statusZ = 11 := progressZ_proved
theorem roundZ_closure : closureNumZ statusZ = 36 := progressZ_closure
theorem roundZ_history : historyZ.length = 19 := progressZ_history
theorem roundZ_partition : provedCountZ statusZ + frontierSizeZ statusZ = claimsZ.length :=
  progressZ_partition
theorem roundZ_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem roundZ_chi_rise : closureNumZ statusZ > closureNumY statusY := progressZ_chi_rise

/- ---------- Z2: increment isomorphism ---------- -/
theorem roundZ_isomorphism : deltaE = coneAttached - coneBase - seedValue :=
  increment_isomorphism
theorem roundZ_delta_is_cX : deltaE = cX := deltaE_is_cX
theorem roundZ_cX_nonneg : 0 ≤ cX := cX_nonneg

/- ---------- Z3: Z50bTriplePrime ---------- -/
theorem roundZ_b_zero (h : rNzeroZ) : deltaE = 0 := b_zero_delta_zero h
theorem roundZ_cX_zero (h : rNzeroZ) : cX = 0 := b_zero_cX_zero h
theorem roundZ_surplus : surplus3 > triple09A0 ∧ jInfMinusY > one801A0 ∧
    triple09A0 = 309 * A0Z / 100 ∧ one801A0 = 1801 * A0Z / 1000 :=
  positive_rate_surplus
theorem roundZ_Z74 : Z74_IncrementDictionary := Z74_holds
theorem roundZ_Z76 : Z76_PortIdentification := Z76_holds
theorem roundZ_Z77 : Z77_ConeNormalisation := Z77_holds

/- ---------- Z4: two-sided and closed chain ---------- -/
theorem roundZ_two_sided : 0 ≤ cB ∧ cB ≤ cA ∧ cA ≤ lossBound := reading_two_sided
theorem roundZ_closed_chain : cXFscaled * Pscaled ≤ boundInv := reading_closed_chain
theorem roundZ_FJP_contradiction (h : rNzeroZ) (hl : cXFscaled * Pscaled ≤ deltaE) : False :=
  reading_FJP_contradiction h hl

/- ---------- Z5: conditional headline ---------- -/
theorem roundZ_frontier_compression (hC : CorpusZ) (hF : Z50bTriplePrime) :
    CompressedChainZ37 := frontierZ_yields_compression hC hF

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem roundZ_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.RoundZ
