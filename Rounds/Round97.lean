/-
  Round97.lean — Deep Study 97 (Study #97, round file #85).

  SEVENTEENTH method: FINITE MINIMAX DETERMINIZATION OF THE CONTRADICTION
  PREFIX (FMD). 6 web_search calls (18 targeted queries; no direct-
  conjecture-related keyword, no news) + 9 full-text fetch attempts
  (7 succeeded, 2 FAILED); fine-read IN FULL, NOT abstracts; all-English
  dr97/result.md; Chinese (1)-(7) summary; TWO output products.
  NO new axioms, NO Classical.choice.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round97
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
open GoldbachATG.TwoReductions
/- ---------- 97.6 numeric ledger ---------- -/
theorem round97_frontier : frontierSize97 status97 = 51 := progress97_frontier
theorem round97_proved : provedCount97 status97 = 84 := progress97_proved
theorem round97_closure : closureNum97 status97 = 62 := progress97_closure
theorem round97_history : history97.length = 92 := progress97_history
theorem round97_partition : provedCount97 status97 + frontierSize97 status97 = claims97.length :=
  progress97_partition
theorem round97_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress97_dmin
theorem round97_k_stays : openEdges97.length = 5 := k_stays97
theorem round97_reading : forward97.length = 19 /\ reverse98.length = 19 :=
  ⟨forward97_steps, reverse98_steps⟩
theorem round97_no_expansion : forward97.length = forward96.length := no_expansion97
/- Theorems 97.1-97.8 -/
theorem round97_thm1 : forall (l : List Nat) (x : Nat), x ∈ l -> x <= maxl97 l := theorem97_1
theorem round97_thm2 : forall (top : Nat) (l : List Nat) (x : Nat),
    x ∈ l -> minl97 top l <= x := theorem97_2
theorem round97_thm3 : forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (pairs : List (Nat × Nat)),
      pairs.all (fun p => phi p.1 p.2) = true ->
      pairs.all (fun p => phi p.1 (maxl97 (List.map (fun q : Nat × Nat => q.2) pairs))) = true :=
  theorem97_3
theorem round97_thm4 : forall (phi : Nat -> Nat -> Bool), MonotoneC97 phi ->
    forall (pairs : List (Nat × Nat)) (top : Nat),
      pairs.all (fun p => phi p.1 p.2) = true ->
      maxl97 (List.map (fun q : Nat × Nat => q.2) pairs) <= top ->
      pairs.all (fun p => phi p.1 top) = true := theorem97_4
theorem round97_thm5 : forall (phi : Nat -> Bool) (k c : Nat),
    c <= k -> phi c = true -> 0 < label97 phi k := theorem97_5
theorem round97_thm6 : forall (f : Nat -> Nat),
    (forall a b, a <= b -> f a <= f b) ->
    forall (k x y : Nat), x <= y -> iter97 f k x <= iter97 f k y := theorem97_6
theorem round97_thm7 : M149_Law /\ M150_Law /\ distanceProp97 /\
    stepLedger71.length = 3000 /\
    forward97.length = 19 /\ reverse98.length = 19 := theorem97_7
theorem round97_thm8 : coreAdvanceProp97 /\ reachProp97 /\
    openGates97_conditional = 1 /\ distanceProp97 := theorem97_8
theorem round97_Z366 : Z366_FiniteDual := Z366_holds
theorem round97_Z367 : Z367_Percolation := Z367_holds
theorem round97_Z368 : Z368_Minimax := Z368_holds
theorem round97_Z369 : Z369_Frontier := Z369_holds
theorem round97_frontier_compiles : Frontier97 := frontier97_compiles
theorem round97_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round97_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round97_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round97
