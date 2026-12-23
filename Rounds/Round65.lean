/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  ATTACKING G1'-num (Study #65). dr65/close_reading.md holds 244
  verbatim lines from 10 blocks read in this session; all-English
  report dr65/result.md. R65.0 LINE-SHIFT CORRECTION (dr64's
  [PAPER:340]/[342] stale -> [324]/[326]); R65.1 p∤M + chi_1 in
  Z[1/M][t] + injectivity => q(t)(theta_v) nonzero p-adic integer,
  nu finite, G1'-num window nonempty; R65.2 SECOND CORRECTION
  (coset is u_mu's not beta_J's), G1''-num compatibility tuple;
  R65.3 ultrametric no factor of t; R65.4 product-formula budget
  sufficient (dV*S <= (rTot-dV)*rInfty, explicit witness);
  R65.5 GAP65 = perturbed (16.11) coefficient system.
  T65.0-T65.8, 20-stage forward/reverse, chain65_real 65 steps,
  M84/M85, Z238-Z241, 103-node ledger. r STILL an axiom;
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round65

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
open GoldbachATG.TwoReductions

/- ---------- 65.9 numeric ledger ---------- -/
theorem round65_frontier : frontierSize65 status65 = 51 := progress65_frontier
theorem round65_proved : provedCount65 status65 = 52 := progress65_proved
theorem round65_closure : closureNum65 status65 = 50 := progress65_closure
theorem round65_history : history65.length = 60 := progress65_history
theorem round65_partition : provedCount65 status65 + frontierSize65 status65 = claims65.length :=
  progress65_partition
theorem round65_closure_flat : closureNum64 status64 ≤ closureNum65 status65 :=
  progress65_closure_flat
theorem round65_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress65_dmin
theorem round65_k_stays : openEdges65.length = 5 := k_stays65
theorem round65_k_unchanged : openEdges65.length = openEdges49.length := k_unchanged65
theorem round65_reading : forward65.length = 20 ∧ reverse65.length = 20 :=
  ⟨forward65_steps, reverse65_steps⟩

/- Theorems 65.0-65.8 -/
theorem round65_thm0_lineshift :
    linePin65a.old − linePin65a.current = linePin65a.shift ∧
    linePin65b.old − linePin65b.current = linePin65b.shift := line_shift65
theorem round65_thm1_window (p : PadicFit65) (hq : p.qUnit = true)
    (hi : p.inj = true) : window_condition65 p := window_nonempty65 p hq hi
theorem round65_thm1_witness : window_condition65 padicWitness65 := padic_witness65
theorem round65_thm1_integral (p : PadicFit65) (h : p.qUnit = true) :
    padic_integral65 p := pNotDivM_gives_integral65 p h
theorem round65_thm2_correction (c : CosetOwner65) (h : coset_owner_is_uMu65 c)
    (hb : c.betaOwner = Owner65.fv) : beta_is_fv_coefficient65 c := correction65 c h hb
theorem round65_thm2_free : free_parameters65
    { xiFree := true, uMuFree := true, fvFree := true, betaCoset := false } := free_params_witness65
theorem round65_thm3_ultrametric (p : PowerFit65) (t : Nat) (h : padicBound65 p) :
    padicBound65 { Q := p.Q, nu := p.nu, beta := p.beta, t := t } :=
  padicBound_ignores_t65 p t h
theorem round65_thm3_termbudget : budget_absorbs_t65
    { t := 10, gapG := 3, poly := 5, allowed := 200 } := budget_witness65
theorem round65_thm4_budget : budget_sufficient65 productWitness65 := product_witness65
theorem round65_thm4_noobstruction (p : ProductFit65)
    (h : product_formula_balance65 p) (hc : p.coveringOK = true) (hr : p.dV ≤ p.rho) :
    budget_sufficient65 p := no_product_formula_obstruction65 p h hc hr
theorem round65_thm5_gap : GAP65 → GAP65 := gap65_is_open_no_claim
theorem round65_thm6_M84 : M84_Law := M84_holds
theorem round65_thm7_M85 : M85_Law := M85_holds
theorem round65_chain : forward65.length = 20 ∧ reverse65.length = 20 ∧
    (realReach65_semantic = 2 ∧ realReach65_objects = 12 ∧
     realGap65 = 0 ∧ ForwardReach65_model = 6 ∧
     realReach65_semantic < BackwardNeed52) ∧ honestyProp56 :=
  ⟨forward65_steps, reverse65_steps, reach_record65, honesty56⟩
theorem round65_Z238 : Z238_LineShiftWindow := Z238_holds
theorem round65_Z239 : Z239_SecondCorrection := Z239_holds
theorem round65_Z240 : Z240_NonObstructions := Z240_holds
theorem round65_Z241 : Z241_Honest := Z241_holds
theorem round65_frontier_compiles : Frontier65 := frontier65_compiles
theorem round65_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round65_still_irreducible : ReadElimination34 → Result2 :=
  frontier61_still_irreducible
theorem round65_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round65
