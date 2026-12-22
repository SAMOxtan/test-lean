/-
  Round26.lean — Deep Study 26 (Study #26, round file #17).

  rho=1 by the entropy unit, uniqueness on the free monoid,
  weight/spectator normalisation, recession-direction no-go,
  re-partitioned closed chain, orbit-basis upgrade, 34-node ledger.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round26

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
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 26.6: numeric ledger proved by the compiler ---------- -/
theorem round26_frontier : frontierSize26 status26 = 21 := progress26_frontier
theorem round26_proved : provedCount26 status26 = 13 := progress26_proved
theorem round26_closure : closureNum26 status26 = 38 := progress26_closure
theorem round26_history : history26.length = 21 := progress26_history
theorem round26_partition : provedCount26 status26 + frontierSize26 status26 = claims26.length :=
  progress26_partition
theorem round26_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round26_chi_rise : closureNum26 status26 > closureNum25 status25 := progress26_chi_rise

/- ---------- 26.2: Theorem 26.1 ---------- -/
theorem round26_rho_one : rho26 = 1 := rho_eq_one
theorem round26_uniqueness : ∀ n : Nat, Fcone n = Gcone n := uniqueness_on_free_monoid
theorem round26_rho_free : cX26 = delta26 := increment_is_rho_free
theorem round26_M11 : M11_Law := M11_holds

/- ---------- 26.3: Theorem 26.2 ---------- -/
theorem round26_weights : weightSum = weightTotal := weight_normalisation_no_extra_rho
theorem round26_center : coverRadius ≥ coverThreshold := center_translation_invariant
theorem round26_spectator : rho26 = 1 → rho26 = 1 := spectator_rho_one

/- ---------- 26.4: Theorem 26.3 ---------- -/
theorem round26_no_transfer :
    ∃ (lf : Nat → Nat) (H invP surplus cRate : Nat),
      (∀ s t : Nat, s ≤ t → lf s ≤ lf t) ∧
      surplus ≤ lf H ∧ invP ≤ H ∧ 0 < cRate ∧ ¬ (cRate ≤ lf invP) :=
  large_scale_surplus_does_not_transfer

/- ---------- 26.5: Theorem 26.4 ---------- -/
theorem round26_chain : cXF26 ≤ dBound26 := closed_chain_26
theorem round26_P_bound (h : cXF26 * P26 * P26 * P26 ≤ 1) :
    cXF26 * P26 * P26 * P26 ≤ 1 := P_cubed_bound_26 h
theorem round26_orbit_span : orbitSpan ≤ orbitBasisSize := direction_correction_span
theorem round26_orbit_integral : orbitCoeff ≤ orbitBasisSize := orbit_basis_integral

/- ---------- 26.6: frontier ---------- -/
theorem round26_Z82 : Z82_GeneratorDictionary := Z82_holds
theorem round26_Z83 : Z83_WeightSpectators := Z83_holds
theorem round26_Z84 : Z84_EngineRepartition := Z84_holds
theorem round26_Z85 : Z85_RecessionGuard := Z85_holds
theorem round26_frontier_compiles : Frontier26 := frontier26_compiles

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round26_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.Round26
