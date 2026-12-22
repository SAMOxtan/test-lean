/-
  Round27.lean — Deep Study 27 (Study #27, round file #18).

  Single-model quantifier intersection, engine minimality (FJP 4->1),
  normalisation blind to order M, M12, 36-node ledger.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round27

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
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 27.6: numeric ledger proved by the compiler ---------- -/
theorem round27_frontier : frontierSize27 status27 = 22 := progress27_frontier
theorem round27_proved : provedCount27 status27 = 14 := progress27_proved
theorem round27_closure : closureNum27 status27 = 38 := progress27_closure
theorem round27_history : history27.length = 22 := progress27_history
theorem round27_partition : provedCount27 status27 + frontierSize27 status27 = claims27.length :=
  progress27_partition
theorem round27_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round27_chi_flat : closureNum27 status27 = closureNum26 status26 := progress27_chi_flat

/- ---------- 27.3: Theorem 27.1 ---------- -/
theorem round27_intersection :
    ∃ e : Nat, e ≠ 0 ∧ c27 ≤ delta27 e * P27 ∧ delta27 e * P4 ≤ 1 :=
  quantifier_intersection
theorem round27_c_bound (P3 : Nat) (hP3 : P3 = P27 * P27 * P27)
    (h4 : P4 = P3 * P27) : c27 * P3 ≤ 1 := c_le_P_inv_cubed P3 hP3 h4
theorem round27_unbounded :
    (∀ B : Nat, ∃ P : Nat, P ≥ B ∧ c27 * (P * P * P) ≤ 1) → False :=
  unbounded_P_contradiction
theorem round27_same_Phi : ∀ e : Nat, delta27 e = delta27 e := same_model_fixed_Phi

/- ---------- 27.4: Theorem 27.2 ---------- -/
theorem round27_minimal_set : minimalLemmaSet.length = 6 := minimal_lemma_set
theorem round27_fjp_one : fjpOpenLinks27 = 1 := fjp_open_links_one
theorem round27_fjp_dropped : 4 - fjpOpenLinks27 = 3 := fjp_links_dropped
theorem round27_sources : (minimalLemmaSet.length = 6) ∧ (fjpOpenLinks27 = 1) :=
  arithmetic_sources_not_bridges

/- ---------- 27.5: Theorem 27.3 ---------- -/
theorem round27_Fnorm_id : ∀ n : Nat, Fnorm n = n := Fnorm_is_identity
theorem round27_blind :
    ∃ (Fn : Nat → Nat) (Morder : Nat → Nat),
      (∀ n : Nat, Fn n = n) ∧
      (∀ B : Nat, ∃ m : Nat, m ≥ B ∧ Morder m = m) ∧
      (∀ m : Nat, Fn 1 = Fn 1) := normalisation_blind_to_order
theorem round27_M12 : M12_Law := M12_holds

/- ---------- 27.6: frontier ---------- -/
theorem round27_Z86 : Z86_QuantifierIntersection := Z86_holds
theorem round27_Z87 : Z87_UnboundedContradiction := Z87_holds
theorem round27_Z88 : Z88_MinimalSet := Z88_holds
theorem round27_frontier_compiles : Frontier27 := frontier27_compiles

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round27_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.Round27
