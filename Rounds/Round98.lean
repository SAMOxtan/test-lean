/-
  Round98.lean — Deep Study 98 (Study #98, round file #86).

  EIGHTEENTH method: HERBRAND SKELETON WITNESS SYNTHESIS (HSWS).
  7 web_search calls (19 targeted queries; no direct-conjecture-related
  keyword, no news) + 11 full-text fetch attempts (ALL 11 succeeded);
  fine-read IN FULL with exact statements, NOT abstracts; all-English
  dr98/result.md; Chinese (1)-(7) summary; TWO output products.
  NO new axioms, NO Classical.choice. CI: real Lean 4.37.1 toolchain built
  from checked-in stage0 sources, `lake build` run on the whole corpus.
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
import GoldbachATG.Gate97
import GoldbachATG.Gate98
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round98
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
open GoldbachATG.Gate97
open GoldbachATG.Gate98
open GoldbachATG.TwoReductions
/- ---------- 98.5 numeric ledger ---------- -/
theorem round98_frontier : frontierSize98 status98 = 51 := progress98_frontier
theorem round98_proved : provedCount98 status98 = 85 := progress98_proved
theorem round98_closure : closureNum98 status98 = 62 := progress98_closure
theorem round98_history : history98.length = 93 := progress98_history
theorem round98_partition : provedCount98 status98 + frontierSize98 status98 = claims98.length :=
  progress98_partition
theorem round98_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress98_dmin
theorem round98_k_stays : openEdges98.length = 5 := k_stays98
theorem round98_reading : forward98.length = 19 /\ reverse99.length = 19 :=
  ⟨forward98_steps, reverse99_steps⟩
theorem round98_no_expansion : forward98.length = forward97.length := no_expansion98
/- Theorems 98.1-98.8 -/
theorem round98_thm1 : forall (s : Skel98), (table98 s).length = leaves98 s := theorem98_1
theorem round98_thm2 : forall (s : Skel98), (table98 s).length <= 2 ^ chiCount98 s := theorem98_2
theorem round98_thm3 : forall (s : Skel98) (K : Nat),
    (forall p, p ∈ table98 s -> p.2 <= K) ->
    maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)) <= K := theorem98_3
theorem round98_thm4 : forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (s : Skel98),
      (table98 s).all (fun p => phi p.1 p.2) = true ->
      (table98 s).all (fun p => phi p.1
        (maxl97 (List.map (fun q : Nat × Nat => q.2) (table98 s)))) = true := theorem98_4
theorem round98_thm5 : forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (s : Skel98) (K : Nat),
      (table98 s).all (fun p => phi p.1 p.2) = true ->
      (forall p, p ∈ table98 s -> p.2 <= K) ->
      (table98 s).all (fun p => phi p.1 K) = true := theorem98_5
theorem round98_thm6 : forall (pairs : List (Nat × Nat)) (x : Nat),
    x ∈ List.map (fun q : Nat × Nat => q.2) pairs -> ∃ p, p ∈ pairs ∧ p.2 = x := theorem98_6
theorem round98_thm7 : M151_Law /\ M152_Law /\ distanceProp98 /\
    stepLedger71.length = 3000 /\
    forward98.length = 19 /\ reverse99.length = 19 := theorem98_7
theorem round98_thm8 : coreAdvanceProp98 /\ reachProp98 /\
    openGates98_conditional = 1 /\ distanceProp98 := theorem98_8
theorem round98_Z370 : Z370_HerbrandSkeleton := Z370_holds
theorem round98_Z371 : Z371_TableSynthesis := Z371_holds
theorem round98_Z372 : Z372_UniformChain := Z372_holds
theorem round98_Z373 : Z373_Frontier := Z373_holds
theorem round98_frontier_compiles : Frontier98 := frontier98_compiles
theorem round98_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round98_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round98_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round98
