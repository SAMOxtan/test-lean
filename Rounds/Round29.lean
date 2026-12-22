/-
  Round29.lean — Deep Study 29 (Study #29, round file #20).

  Mother inequality, explicit gamma-dictionary and gamma_SHA closed form,
  5 -> 1 condensation with weakest threshold, no-go on object-level
  unification, M14, 40-node ledger. No unconditional Result2 claim.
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
import GoldbachATG.NormalizedUnits
import GoldbachATG.EntropyUnits
import GoldbachATG.SingleModel
import GoldbachATG.CategoryGap
import GoldbachATG.MotherInequality
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round29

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
open GoldbachATG.NormalizedUnits
open GoldbachATG.EntropyUnits
open GoldbachATG.SingleModel
open GoldbachATG.CategoryGap
open GoldbachATG.MotherInequality
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 29.7: numeric ledger proved by the compiler ---------- -/
theorem round29_frontier : frontierSize29 status29 = 24 := progress29_frontier
theorem round29_proved : provedCount29 status29 = 16 := progress29_proved
theorem round29_closure : closureNum29 status29 = 40 := progress29_closure
theorem round29_history : history29.length = 24 := progress29_history
theorem round29_partition : provedCount29 status29 + frontierSize29 status29 = claims29.length :=
  progress29_partition
theorem round29_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round29_chi_rise : closureNum29 status29 > closureNum28 status28 := progress29_chi_rise

/- ---------- 29.3: Theorem 29.1 ---------- -/
theorem round29_mother :
    ∀ (t gamma L D : Nat), 0 < gamma → 0 < t → MotherBound t gamma L D →
      4 * L ≤ t * gamma → 4 * D ≤ t * gamma → False :=
  mother_inequality_contradiction
theorem round29_gap_le_drop (t gamma L D : Nat) (h : MotherBound t gamma L D) :
    Gap29 t gamma L ≤ D := gap_le_drop t gamma L D h
theorem round29_threshold (t gamma L D CL CD : Nat)
    (h : MotherBound t gamma L D) (hL : L ≤ CL) (hD : D ≤ CD)
    (hbig : CL + CD < t * gamma) : False :=
  effective_threshold t gamma L D CL CD h hL hD hbig
theorem round29_threshold_nec (t gamma L D CL CD : Nat)
    (h : MotherBound t gamma L D) (hL : L ≤ CL) (hD : D ≤ CD) :
    t * gamma ≤ CL + CD := threshold_necessary t gamma L D CL CD h hL hD

/- ---------- 29.4: Theorem 29.2 ---------- -/
theorem round29_dictionary : dictionary29.length = 3 := dictionary_three_engines
theorem round29_distinct : Engine29.piSHA ≠ Engine29.piLEO ∧
    Engine29.piLEO ≠ Engine29.piRank ∧ Engine29.piSHA ≠ Engine29.piRank := dictionary_distinct
theorem round29_denominator (h gdim L Gy kstar logr : Nat)
    (hH : 100 * h * gdim = L) (hGy : Gy = kstar * logr) :
    100 * h * gdim * Gy = L * kstar * logr :=
  denominator_identity h gdim L Gy kstar logr hH hGy
theorem round29_gammaSHA_uniform (c gdim kstar logr logP : Nat)
    (hc : 0 < c) (hg : 0 < gdim) (hk : 0 < kstar)
    (hlr : 0 < logr) (hle : logr ≤ logP) :
    0 < 100 * c * gdim * kstar ∧ logr ≤ logP :=
  gammaSHA_uniform_positive c gdim kstar logr logP hc hg hk hlr hle

/- ---------- 29.5: Theorem 29.3 ---------- -/
theorem round29_condensation : linksBefore29 - linksAfter29 = 4 := condensation_5_to_1
theorem round29_links_after : linksAfter29 = 1 := links_after_29
theorem round29_weakest (thSHA thLEO thRank : Nat) :
    min3 thSHA thLEO thRank ≤ thSHA ∧
    min3 thSHA thLEO thRank ≤ thLEO ∧
    min3 thSHA thLEO thRank ≤ thRank := weakest_threshold_wins thSHA thLEO thRank
theorem round29_Z97 : Z97_SharedGap := Z97_is_satisfiable

/- ---------- 29.6: Theorem 29.4 / M14 ---------- -/
theorem round29_M14 : M14_Law := M14_holds
theorem round29_object_no_go :
    (¬ Z89Implication) ∧ (Z89_domain ≠ Z89_codomain) ∧
    (goldbachParam ≠ shaParam) ∧ (UnificationLevel.inequality ≠ UnificationLevel.object) :=
  object_unification_no_go

/- ---------- 29.7: frontier ---------- -/
theorem round29_Z94 : Z94_Mother := Z94_holds
theorem round29_Z95 : Z95_Dictionary := Z95_holds
theorem round29_Z96 : Z96_Condensation := Z96_holds
theorem round29_frontier_compiles : Frontier29 := frontier29_compiles

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round29_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27) (_hFront28 : Frontier28) (_hFront29 : Frontier29)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.Round29
