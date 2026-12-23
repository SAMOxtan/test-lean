/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  ATTACKING GAP65 (Study #66). dr66/close_reading.md holds 202
  verbatim lines from 19 blocks read in this session; all-English
  report dr66/result.md. R66.1 perturbed (16.11) coefficient
  system explicit expansion + size theorem (ONE extra factor t,
  absorbed by (1+t)^{O(1)} via C.8 and Q/P superpolynomial);
  R66.2 a_v^{(J)} ideal-norm control, radii unchanged
  (atg:4123-4126); R66.3 G in mZ STRUCTURALLY preserved
  (atg:4127-4138 + atg:4099); R66.4 C/B-independence provenance
  + (i)(ii) audit with honest T_J!=X_J tension; R66.5 reverse
  necessity beta_J must be S_0-dependent via §17.1 read pattern;
  R66.6 GAP66 = (66.5) e in R/J_N -> mu_J,nu_J -> beta_J, with
  G66-a/b/c and F66.1/F66.2/F66.3. GAP65 structural layer CLOSED.
  T66.1-T66.8, 21-stage forward/reverse, chain66_real 66 steps,
  M86/M87, Z242-Z245, 104-node ledger. r STILL an axiom;
  Result1/Result2 OPEN; k=5 unchanged. Local-corpus-only,
  NO web search. NO unconditional Result2; NO new axioms.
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
import GoldbachATG.JetMeasurement
import GoldbachATG.HardCore
import GoldbachATG.OmegaIncrement
import GoldbachATG.ChannelLocalization
import GoldbachATG.BetaBudget
import GoldbachATG.Conservation36
import GoldbachATG.DivisibilityExcess
import GoldbachATG.ValuationLadder
import GoldbachATG.SignedUnit
import GoldbachATG.PlaceFixedness
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
import GoldbachATG.AdelicCharge
import GoldbachATG.AbcTemplate
import GoldbachATG.ArithmeticSaving
import GoldbachATG.ClosingConditional
import GoldbachATG.RouteGraph
import GoldbachATG.AssumptionCombination
import GoldbachATG.RouteAttempts
import GoldbachATG.BridgeLayers
import GoldbachATG.PrimalityBridge
import GoldbachATG.ArcCapacity
import GoldbachATG.RealObjects
import GoldbachATG.CoreAttack
import GoldbachATG.CrossDomain
import GoldbachATG.NewMath
import GoldbachATG.DeepProof57
import GoldbachATG.CoreBreak58
import GoldbachATG.WideSpan59
import GoldbachATG.EdgeDissolve60
import GoldbachATG.CoreCrack61
import GoldbachATG.Gate62
import GoldbachATG.Gate63
import GoldbachATG.Gate64
import GoldbachATG.Gate65
import GoldbachATG.Gate66
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round66

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.ArithmeticSaving
open GoldbachATG.ClosingConditional
open GoldbachATG.RouteGraph
open GoldbachATG.AssumptionCombination
open GoldbachATG.RouteAttempts
open GoldbachATG.BridgeLayers
open GoldbachATG.PrimalityBridge
open GoldbachATG.ArcCapacity
open GoldbachATG.RealObjects
open GoldbachATG.CoreAttack
open GoldbachATG.CrossDomain
open GoldbachATG.NewMath
open GoldbachATG.DeepProof57
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.CoreCrack61
open GoldbachATG.Gate62
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
open GoldbachATG.Gate66
open GoldbachATG.TwoReductions

/- ---------- 66.9 numeric ledger ---------- -/
theorem round66_frontier : frontierSize66 status66 = 51 := progress66_frontier
theorem round66_proved : provedCount66 status66 = 53 := progress66_proved
theorem round66_closure : closureNum66 status66 = 50 := progress66_closure
theorem round66_history : history66.length = 61 := progress66_history
theorem round66_partition : provedCount66 status66 + frontierSize66 status66 = claims66.length :=
  progress66_partition
theorem round66_closure_flat : closureNum65 status65 <= closureNum66 status66 :=
  progress66_closure_flat
theorem round66_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress66_dmin
theorem round66_k_stays : openEdges66.length = 5 := k_stays66
theorem round66_k_unchanged : openEdges66.length = openEdges49.length := k_unchanged66
theorem round66_reading : forward66.length = 21 ∧ reverse66.length = 21 :=
  ⟨forward66_steps, reverse66_steps⟩

/- Theorems 66.1-66.8 -/
theorem round66_thm1_degree (e : Expansion66) (h1 : e.degChi <= e.P)
    (h2 : e.degQ <= 2 * e.t * e.degChi) : e.degQ <= 2 * e.t * e.P :=
  degree_budget_general66 e h1 h2
theorem round66_thm1_size (base t sizeBeta polyJ Pt cap : Nat)
    (hb : sizeBeta <= base) (hp : polyJ <= base) (hP : Pt <= base)
    (ht : t <= 4) (hc : 7 * base <= cap) :
    size_budget66 base t sizeBeta polyJ Pt cap :=
  cmu_size_absorbed66 base t sizeBeta polyJ Pt cap hb hp hP ht hc
theorem round66_thm1_exists : degree_budget66 expansionWitness66 ∧
    size_budget66 expansionWitness66.cmuBudget expansionWitness66.t
      expansionWitness66.sizeBeta expansionWitness66.polyJ
      expansionWitness66.Pt expansionWitness66.cap := perturbed_cmu_exists66
theorem round66_thm2_ideal : covering_survives66 idealWitness66 := ideal_witness66
theorem round66_thm2_general (f : IdealFit66) (h : ideal_norm_change66 f)
    (hr : radius_unchanged66 f) : covering_survives66 f :=
  covering_survives_general66 f h hr
theorem round66_thm3_mz (m : MZFit66) (hg : m.gInMZ = true) :
    structural_G_in_mZ66 m := structural_G_in_mZ_holds66 m hg
theorem round66_thm3_modular : modular_obstruction_applicable66 mzWitness66 := mz_witness66
theorem round66_thm4_cb : C_lives_in66 cbWitness66 ∧ B_lives_in66 cbWitness66 ∧
    cert_CBfree66 cbWitness66 ∧ i_ii_audit66 cbWitness66 ∧
    tension_T_eq_X66 cbWitness66 := cb_witness66
theorem round66_thm5_reverse (c : Carrier66) (h : contradictionOffS0_66 c)
    (hc : c.corpusConsistent = true) : c.allJ = false := s0_forced66 c h hc
theorem round66_thm5_bridge : contradictionOffS0_66 carrierWitness66 ∧
    bridging_construction66 carrierWitness66 := carrier_witness66
theorem round66_thm6_gap : GAP66 -> GAP66 := gap66_is_open_no_claim
theorem round66_thm6_structural : structuralLayerClosed66 := structural_layer_closed66
theorem round66_thm7_M86 : M86_Law := M86_holds
theorem round66_thm8_M87 : M87_Law := M87_holds
theorem round66_chain : forward66.length = 21 ∧ reverse66.length = 21 ∧
    (realReach66_semantic = 2 ∧ realReach66_objects = 13 ∧
     realGap66 = 0 ∧ ForwardReach66_model = 6 ∧
     realReach66_semantic < BackwardNeed52) ∧ honestyProp56 :=
  ⟨forward66_steps, reverse66_steps, reach_record66, honesty56⟩
theorem round66_Z242 : Z242_Expansion := Z242_holds
theorem round66_Z243 : Z243_IdealMZ := Z243_holds
theorem round66_Z244 : Z244_CBReverse := Z244_holds
theorem round66_Z245 : Z245_Honest := Z245_holds
theorem round66_frontier_compiles : Frontier66 := frontier66_compiles
theorem round66_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round66_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round66_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round66
