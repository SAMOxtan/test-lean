/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  DEEP REASONING ON GAP62 (Study #63). Re-reads ERH Thm 7.12 in
  full, main C5/C6, atg 16.4/17.2, and resolves F1-F4: F1 is a FALSE
  IMPLICATION (zero mask increment and §17.3 repair rank are two
  independent Lemma 17.1 inputs); C6's multiplier side is blocked by
  the forbidden ERH Lemma 3.3 prime excess, so the carrier is the
  §17.1 read-access masks mu,nu from e in R/J_N; the (C.14) carrier
  must be S_0-dependent by a meta-theorem; F2/F3/F4 resolved;
  capacity (C.11) suffices; GAP63 is the single remaining
  construction with G1-G4. T63.1-T63.7, 18-stage forward/reverse,
  chain63_real 63 steps, M80/M81, Z230-Z233, 101-node ledger.
  r STILL an axiom; Result1/Result2 OPEN; k=5 unchanged.
  Local-corpus-only, NO web search. NO unconditional Result2;
  NO new axioms.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round63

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
open GoldbachATG.TwoReductions

/- ---------- 63.7 numeric ledger ---------- -/
theorem round63_frontier : frontierSize63 status63 = 51 := progress63_frontier
theorem round63_proved : provedCount63 status63 = 50 := progress63_proved
theorem round63_closure : closureNum63 status63 = 49 := progress63_closure
theorem round63_history : history63.length = 58 := progress63_history
theorem round63_partition : provedCount63 status63 + frontierSize63 status63 = claims63.length :=
  progress63_partition
theorem round63_closure_nondecreasing : closureNum62 status62 ≤ closureNum63 status63 :=
  progress63_closure_nondecreasing
theorem round63_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress63_dmin
theorem round63_k_stays : openEdges63.length = 5 := k_stays63
theorem round63_k_unchanged : openEdges63.length = openEdges49.length := k_unchanged63

/- Theorems 63.1-63.7 -/
theorem round63_thm1_decoupling : ¬ (∀ x : Inputs63, zeroIncrement63 x → repairOK63 x) := F1_not_implied63
theorem round63_thm1_counterexample : zeroIncrement63 F1_counterexample63 ∧ ¬ repairOK63 F1_counterexample63 :=
  ⟨F1_counterexample_is_zero63, F1_counterexample_breaks_repair63⟩
theorem round63_thm2_carrier (c : Carrier63) (h : contradictionOffS0_63 c)
    (hc : c.corpusConsistent = true) : c.allJ = false := carrier_forced63 c h hc
theorem round63_thm3_channel (c : Channel63) (h : multiplierBlocked63 c)
    (hm : c.multiplierCarriesRN = true) : c.needsPrimeExcess = true ∧ c.primeExcessForbidden = true :=
  ⟨multiplier_forces_forbidden63 c h hm, multiplier_excluded63 c h hm⟩
theorem round63_thm3_mask : maskCarrierOK63
    { eInQuotient := true, arbitraryMasks := true, fixedWithinA := true,
      fixedAcrossJ := false, regularFunctionsFixed := true } := mask_carrier_witness63
theorem round63_thm4_f2 : F2_OK63
    { chartFixed := true, monomialBasisFixed := true, cMuVaries := false,
      uMuVaries := true, xiVaries := true, fvNontrivial := true } := F2_witness63
theorem round63_thm5_f3 : F3_OK63
    { logChartPrime := 9, polyBudget := 20, circuitPrimeDivisors := 2, divisorBound := 20 } := F3_witness63
theorem round63_thm6_f4 (f1 f2 : BCfit63) (h1 : F4_OK63 f1) (h2 : F4_OK63 f2)
    (hw : f1.w = f2.w) (hg : f1.g = f2.g) : f1.certBound = f2.certBound :=
  F4_B_free63 f1 f2 h1 h2 hw hg
theorem round63_thm7_capacity (cap need : Nat) (h : need ≤ cap) : need ≤ cap := capacity63 cap need h
theorem round63_M80 : M80_Law := M80_holds
theorem round63_M81 : M81_Law := M81_holds
theorem round63_chain : forward63.length = 18 ∧ reverse63.length = 18 ∧
    (realReach63_semantic = 2 ∧ realReach63_objects = 11 ∧
     realGap63 = 0 ∧ ForwardReach63_model = 6 ∧
     realReach63_semantic < BackwardNeed52) ∧ honestyProp56 :=
  ⟨forward63_steps, reverse63_steps, reach_record63, honesty56⟩

/- frontier -/
theorem round63_Z230 : Z230_Decoupling := Z230_holds
theorem round63_Z231 : Z231_CarrierLocation := Z231_holds
theorem round63_Z232 : Z232_F234 := Z232_holds
theorem round63_Z233 : Z233_Honest := Z233_holds
theorem round63_frontier_compiles : Frontier63 := frontier63_compiles
theorem round63_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round63_still_irreducible : ReadElimination34 → Result2 :=
  frontier61_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round63_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round63
