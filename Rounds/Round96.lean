/-
  Round96.lean — Deep Study 96 (Study #96, round file #84).

  SIXTEENTH method: SUBMODULAR SMITH-HODGE UNIFICATION (SSHU).
  6 web_search calls (18 targeted queries; no direct-conjecture-
  related keyword, no news) + 12 full-text fetch attempts
  (10 succeeded, 2 FAILED); fine-read IN FULL, NOT abstracts;
  all-English dr96/result.md; Chinese (1)-(7) summary; TWO output
  products. NO new axioms, NO Classical.choice.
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
import GoldbachATG.Gate67
import GoldbachATG.Gate68
import GoldbachATG.Gate69
import GoldbachATG.Gate70
import GoldbachATG.Gate71
import GoldbachATG.Gate72
import GoldbachATG.Gate73
import GoldbachATG.Gate74
import GoldbachATG.Gate75
import GoldbachATG.Gate76
import GoldbachATG.Gate77
import GoldbachATG.Gate78
import GoldbachATG.Gate79
import GoldbachATG.Gate80
import GoldbachATG.Gate81
import GoldbachATG.Gate82
import GoldbachATG.Gate83
import GoldbachATG.Gate84
import GoldbachATG.Gate85
import GoldbachATG.Gate86
import GoldbachATG.Gate87
import GoldbachATG.Gate88
import GoldbachATG.Gate89
import GoldbachATG.Gate90
import GoldbachATG.Gate91
import GoldbachATG.Gate92
import GoldbachATG.Gate93
import GoldbachATG.Gate94
import GoldbachATG.Gate95
import GoldbachATG.Gate96
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round96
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
open GoldbachATG.Gate67
open GoldbachATG.Gate68
open GoldbachATG.Gate69
open GoldbachATG.Gate70
open GoldbachATG.Gate71
open GoldbachATG.Gate72
open GoldbachATG.Gate73
open GoldbachATG.Gate74
open GoldbachATG.Gate75
open GoldbachATG.Gate76
open GoldbachATG.Gate77
open GoldbachATG.Gate78
open GoldbachATG.Gate79
open GoldbachATG.Gate80
open GoldbachATG.Gate81
open GoldbachATG.Gate82
open GoldbachATG.Gate83
open GoldbachATG.Gate84
open GoldbachATG.Gate85
open GoldbachATG.Gate86
open GoldbachATG.Gate87
open GoldbachATG.Gate88
open GoldbachATG.Gate89
open GoldbachATG.Gate90
open GoldbachATG.Gate91
open GoldbachATG.Gate92
open GoldbachATG.Gate93
open GoldbachATG.Gate94
open GoldbachATG.Gate95
open GoldbachATG.Gate96
open GoldbachATG.TwoReductions
/- ---------- 96.5 numeric ledger ---------- -/
theorem round96_frontier : frontierSize96 status96 = 51 := progress96_frontier
theorem round96_proved : provedCount96 status96 = 83 := progress96_proved
theorem round96_closure : closureNum96 status96 = 61 := progress96_closure
theorem round96_history : history96.length = 91 := progress96_history
theorem round96_partition : provedCount96 status96 + frontierSize96 status96 = claims96.length :=
  progress96_partition
theorem round96_closure_flat : closureNum95 status95 = closureNum96 status96 :=
  progress96_closure_flat
theorem round96_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress96_dmin
theorem round96_k_stays : openEdges96.length = 5 := k_stays96
theorem round96_reading : forward96.length = 19 /\ reverse97.length = 19 :=
  ⟨forward96_steps, reverse97_steps⟩
theorem round96_no_expansion : forward96.length = forward95.length := no_expansion96
/- Theorems 96.1-96.8 -/
theorem round96_thm1 : forall (l : List Nat) (x : Nat),
    x <= join96 l x ∧ join96 l x <= join96 (l ++ l) x := theorem96_1
theorem round96_thm2 : forall (s : List Nat) (k : Nat),
    prefix96 s k <= sum96 s ∧ prefix96 s k <= prefix96 s (k+1) := theorem96_2
theorem round96_thm3 : forall (D : AdelicDatum96) (x : Nat),
    x <= phi96 D x ∧ phi96 D x <= phi96 D (phi96 D x) := theorem96_3
theorem round96_thm4 : forall (u : Unified96),
    (unifiedConds96 u).all (fun b => b) = true ->
      (eff96Slots.filter (fun b => b)).length = 5 /\
      ((unifiedConds96 u).filter (fun b => b)).length = 5 := theorem96_4
theorem round96_thm5 : forall (D : AdelicDatum96),
    cKShadow96 D <= (D.d + 1) * (D.logDisc + 1) := theorem96_5
theorem round96_thm6 :
    ([eff95.t9Covering, eff95.banaszczyk, eff95.t7Separations,
      eff95.size1612, eff95.errorExponent].filter (fun b => b)).length <
    (eff96Slots.filter (fun b => b)).length := theorem96_6
theorem round96_thm7 : M147_Law /\ M148_Law /\ distanceProp96 /\
    (eff96Slots.filter (fun b => b)).length = 5 /\ stepLedger71.length = 3000 :=
  theorem96_7
theorem round96_thm8 : coreAdvanceProp96 /\ reachProp96 /\
    openGates96_conditional = 1 :=
  ⟨core_advance96, reach_record96, gates_drop_to_one96⟩
theorem round96_Z362 : Z362_Submodular := Z362_holds
theorem round96_Z363 : Z363_SmithHodge := Z363_holds
theorem round96_Z364 : Z364_Uniformity := Z364_holds
theorem round96_Z365 : Z365_Frontier := Z365_holds
theorem round96_frontier_compiles : Frontier96 := frontier96_compiles
theorem round96_five_true : eff96Slots.all (fun b => b) = true := eff96_all_true96
theorem round96_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round96_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round96_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round96
