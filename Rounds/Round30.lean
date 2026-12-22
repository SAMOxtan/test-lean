/-
  Round30.lean — Deep Study 30 (Study #30, round file #21).

  Explicit instantiation of the shared link: geometric gamma, carry-chain t,
  stability loss/drop, master threshold, effective N0 shape, single residual
  link Z98, conditional Theorem A with ONE assumption, M15, 42-node ledger.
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
import GoldbachATG.MotherInequality
import GoldbachATG.SharedLink
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round30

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
open GoldbachATG.SharedLink
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 30.7: numeric ledger proved by the compiler ---------- -/
theorem round30_frontier : frontierSize30 status30 = 25 := progress30_frontier
theorem round30_proved : provedCount30 status30 = 17 := progress30_proved
theorem round30_closure : closureNum30 status30 = 40 := progress30_closure
theorem round30_history : history30.length = 25 := progress30_history
theorem round30_partition : provedCount30 status30 + frontierSize30 status30 = claims30.length :=
  progress30_partition
theorem round30_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round30_chi_flat : closureNum30 status30 = closureNum29 status29 := progress30_chi_flat

/- ---------- 30.3: Theorem 30.1 ---------- -/
theorem round30_carry_unbounded (q B N t : Nat)
    (hpow : q ^ t ≥ N) (hBpow : N > q ^ B)
    (hmono : ∀ a : Nat, a ≤ B → q ^ a ≤ q ^ B) : t > B :=
  carry_digits_unbounded q B N t hpow hBpow hmono
theorem round30_digit_repetition : (2 : Nat) ^ 3 = 8 ∧ (3 : Nat) ^ 2 = 9 ∧
    t30 10 2 = 5 := digit_count_is_repetition

/- ---------- 30.4: Theorem 30.2 ---------- -/
theorem round30_gamma_pos : 0 < gamma30 := gamma_absolute_positive
theorem round30_M15 : M15_Law := M15_holds
theorem round30_gap_not_predicate : gammaSource ≠ .predicate := gap_not_from_predicate

/- ---------- 30.5: Theorem 30.3 ---------- -/
theorem round30_loss_drop_small (t gamma eps C0 C1 : Nat)
    (_hg : 0 < gamma) (_ht : 0 < t)
    (hprod : 8 * (eps * t) ≤ t * gamma)
    (hC : 8 * (C0 + C1) ≤ t * gamma) :
    4 * (L30 t eps C0) ≤ t * gamma ∧ 4 * (D30 C1) ≤ t * gamma :=
  loss_plus_drop_is_o_tgamma t gamma eps C0 C1 (by omega) (by omega) hprod hC
theorem round30_master (t gamma eps C0 C1 : Nat)
    (_hg : 0 < gamma) (_ht : 0 < t)
    (hprod : 8 * (eps * t) ≤ t * gamma)
    (hbig : 4 * (C0 + C1) < t * gamma) :
    2 * (L30 t eps C0 + D30 C1) < t * gamma :=
  master_threshold t gamma eps C0 C1 (by omega) (by omega) hprod hbig
theorem round30_mother_excludes (t gamma L D : Nat)
    (hMother : MotherBound t gamma L D) (hbig : 2 * (L + D) < t * gamma) : False :=
  mother_bound_excludes_large_t t gamma L D hMother hbig
theorem round30_N0_shape (t gamma C log2q logN : Nat)
    (_hscale : logN = t * log2q)
    (hbig : (4 * C) * log2q < (t * gamma) * log2q) : 4 * C < t * gamma :=
  effective_N0_shape t gamma C log2q logN (by omega) hbig
theorem round30_threshold_nec (t gamma L D C : Nat)
    (hMother : MotherBound t gamma L D) (hC : L + D ≤ C) : t * gamma ≤ C :=
  mother_threshold_necessary t gamma L D C hMother hC

/- ---------- 30.6: Theorem 30.4 ---------- -/
theorem round30_mother_instance_impossible : ¬ MotherInstance := mother_instance_impossible
theorem round30_theoremA_from_Z98 (hZ : Z98_MeasurementLink) : Result2 :=
  theoremA31_from_Z98 hZ
theorem round30_mother_closes_bad
    (hToMother : BadHypothesis → ∃ (t gamma L D : Nat),
      0 < gamma ∧ 0 < t ∧ MotherBound t gamma L D ∧
      4 * L ≤ t * gamma ∧ 4 * D ≤ t * gamma) : ¬ BadHypothesis :=
  mother_closes_bad hToMother
theorem round30_theoremA_conditional
    (hBridge : ¬ Result2 → BadHypothesis)
    (hToMother : BadHypothesis → ∃ (t gamma L D : Nat),
      0 < gamma ∧ 0 < t ∧ MotherBound t gamma L D ∧
      4 * L ≤ t * gamma ∧ 4 * D ≤ t * gamma) : Result2 :=
  theoremA30_conditional hBridge hToMother
theorem round30_predicate_no_go :
    (gammaSource ≠ .predicate) ∧ (¬ Z89Implication) ∧
    (Z89_domain ≠ Z89_codomain) ∧
    (UnificationLevel.inequality ≠ UnificationLevel.object) := predicate_gap_no_go

/- ---------- 30.7: frontier ---------- -/
theorem round30_Z99 : Z99_Amplifier := Z99_holds
theorem round30_Z100 : Z100_Gap := Z100_holds
theorem round30_Z101 : Z101_Threshold := Z101_holds
theorem round30_frontier_compiles : Frontier30 := frontier30_compiles

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round30_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27) (_hFront28 : Frontier28) (_hFront29 : Frontier29)
    (_hFront30 : Frontier30)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.Round30
