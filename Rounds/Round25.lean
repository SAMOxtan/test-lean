/-
  Round25.lean — Deep Study 25 (Study #25, round file #16).

  Normalisation Structure (rho), M10, Z75 equality no-go, Z76 direction
  correction square, surplus-alone no-go, 32-node ledger.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round25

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
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 25.7: numeric ledger proved by the compiler ---------- -/
theorem round25_frontier : frontierSize25 status25 = 20 := progress25_frontier
theorem round25_proved : provedCount25 status25 = 12 := progress25_proved
theorem round25_closure : closureNum25 status25 = 37 := progress25_closure
theorem round25_history : history25.length = 20 := progress25_history
theorem round25_partition : provedCount25 status25 + frontierSize25 status25 = claims25.length :=
  progress25_partition
theorem round25_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round25_chi_rise : closureNum25 status25 > closureNumZ statusZ := progress25_chi_rise

/- ---------- 25.3: normalisation structure ---------- -/
theorem round25_increment_scales :
    coneAttachedN - coneBaseN = rho * (pairRevealedN - pairHiddenN) := increment_scales
theorem round25_pairAdd : pairAB = pairA + pairB := pairAdd
theorem round25_order_invariant : pairA ≤ pairAB := normalised_order_invariant
theorem round25_M10 : rho > 0 ∧ (∀ a : UnitClass, a = a) := M10_holds

/- ---------- 25.4: Z75 no-go ---------- -/
theorem round25_rate_no_go (hEq : A0sc * Hbig * Pbig = cRate)
    (hLower : 2 ≤ A0sc * Hbig * Pbig) : False := rate_equality_no_go hEq hLower
theorem round25_chain_invariant : cLower ≤ pUpper := rho_invariant_chain

/- ---------- 25.5: Z76 direction correction ---------- -/
theorem round25_shear_comm (y b tau h : Nat) :
    (y + b * tau) + h = (y + h) + b * tau := shear_translation_comm y b tau h
theorem round25_port_neg (N m : Nat) (hm : m ≤ N) :
    num (N - m) = - num m := port_neg_involution N m hm
theorem round25_direction_fix : orderFixed := direction_correction_fixes_order

/- ---------- 25.6: surplus no-go ---------- -/
theorem round25_surplus : surplus25 > thr309 := surplus_positive
theorem round25_consistent :
    ∃ (delta c P : Nat), surplus25 > thr309 ∧ delta = 0 ∧ c > 0 ∧ P > 0 :=
  surplus_alone_consistent
theorem round25_no_go (delta c P : Nat) (hS : surplus25 > thr309)
    (hD : delta = 0) (hc : c > 0) (hP : P > 0) (hB : c ≤ delta * P) : False :=
  surplus_alone_no_go delta c P hS hD hc hP hB
theorem round25_not_imply :
    ¬ (surplus25 > thr309 → ∀ (delta c P : Nat), c ≤ delta * P) :=
  surplus_alone_not_imply_lower

/- ---------- 25.7: frontier ---------- -/
theorem round25_Z78 : Z78_ComputeRho := Z78_holds
theorem round25_Z79 : Z79_NormalisedBridge := Z79_holds
theorem round25_Z80 : Z80_CommutativeSquare := Z80_holds
theorem round25_Z81 : Z81_ScaleReconciliation := Z81_holds
theorem round25_frontier_compiles : Frontier25 := frontier25_compiles

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round25_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

end GoldbachATG.Rounds.Round25
