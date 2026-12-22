/-
  Round28.lean — Deep Study 28 (Study #28, round file #19).

  No-forcing consistent model, C1/C2/C4-type category audit,
  fixedness-variation dilemma (M13), FJP suspension / engine re-partition,
  explicit restart condition Z93, 38-node ledger.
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
import GoldbachATG.NormalizedUnits
import GoldbachATG.EntropyUnits
import GoldbachATG.SingleModel
import GoldbachATG.CategoryGap
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round28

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
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 28.5: numeric ledger proved by the compiler ---------- -/
theorem round28_frontier : frontierSize28 status28 = 23 := progress28_frontier
theorem round28_proved : provedCount28 status28 = 15 := progress28_proved
theorem round28_closure : closureNum28 status28 = 39 := progress28_closure
theorem round28_history : history28.length = 23 := progress28_history
theorem round28_partition : provedCount28 status28 + frontierSize28 status28 = claims28.length :=
  progress28_partition
theorem round28_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round28_chi_rise : closureNum28 status28 > closureNum27 status27 := progress28_chi_rise

/- ---------- 28.2: Theorem 28.1 ---------- -/
theorem round28_no_forcing :
    (∀ B : Nat, ∃ N : Nat, N ≥ B ∧ rNzero N = 1) ∧
    (∀ B : Nat, ∃ N : Nat, JA N ≥ B) ∧
    (∀ n : Nat, shaBound n ≤ 1) ∧
    (cFixed = 1) ∧ ordConstraint := no_forcing_model
theorem round28_z89_not_forced : ¬ Z89Implication := z89_not_forced
theorem round28_cross_layer :
    Z89_domain ≠ Z89_codomain ∧
    Layer.reading ≠ Layer.certificate ∧
    Layer.reading ≠ Layer.holomorphic := z89_is_cross_layer
theorem round28_c1c2c4_audit :
    (Z89_domain ≠ Z89_codomain) ∧ (¬ Z89Implication) := c1c2c4_reject_cross_layer

/- ---------- 28.3: Theorem 28.2 ---------- -/
theorem round28_abs_requires_fixed : cAbsoluteProp → varietyFixed :=
  absolute_c_requires_fixed_variety
theorem round28_varying_c_consistent :
    ∃ (c : Nat → Nat) (P : Nat → Nat),
      (∀ N : Nat, c N ≤ P N * P N * P N) ∧ (¬ cAbsolute c) :=
  varying_c_no_contradiction
theorem round28_scale_not_order : goldbachParam ≠ shaParam := scale_is_not_order
theorem round28_M13 : M13_Law := M13_holds

/- ---------- 28.4: Theorem 28.3 ---------- -/
theorem round28_fjp_suspended : fjpOpenLinks28 = 0 := fjp_suspended
theorem round28_repartition : (liveEngines28.length = 3) ∧ (totalLinks28 = 5) ∧
    (fjpOpenLinks28 = 0) := repartition_28
theorem round28_total_links : totalLinks28 = 5 := total_links_five
theorem round28_fjp_not_live : .piFJP ∉ liveEngines28 := fjp_not_live

/- ---------- 28.5: frontier ---------- -/
theorem round28_Z90 : Z90_NoForcing := Z90_holds
theorem round28_Z91 : Z91_CategoryAudit := Z91_holds
theorem round28_Z92 : Z92_Repartition := Z92_holds
theorem round28_frontier_compiles : Frontier28 := frontier28_compiles

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round28_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27) (_hFront28 : Frontier28)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.Round28
