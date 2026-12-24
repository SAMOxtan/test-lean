/-
  Round99.lean — Deep Study 99 (Study #99, round file #87).

  NINETEENTH method: BOUNDED WITNESSING VIA INITIAL-SEGMENT
  COMPACTNESS (BWISC). 6 web_search calls (18 targeted queries; no
  direct-conjecture-related keyword, no news) + 12 full-text fetch
  attempts (12 succeeded, one OCR-degraded); fine-read IN FULL with
  exact statements, NOT abstracts; all-English dr99/result.md;
  Chinese (1)-(7) summary; TWO output products.
  NO new axioms, NO Classical.choice. CI: real Lean 4.37.1 toolchain,
  `lake build` on the whole corpus.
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

import GoldbachATG.Gate99
import Rounds.Round98
namespace GoldbachATG.Rounds.Round99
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
open GoldbachATG.Gate99

/- ---------- 99.5 numeric ledger ---------- -/
theorem round99_frontier : frontierSize99 status99 = 51 := progress99_frontier
theorem round99_proved : provedCount99 status99 = 86 := progress99_proved
theorem round99_closure : closureNum99 status99 = 62 := progress99_closure
theorem round99_history : history99.length = 94 := progress99_history
theorem round99_partition : provedCount99 status99 + frontierSize99 status99 = claims99.length :=
  progress99_partition
theorem round99_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress99_dmin
theorem round99_k_stays : openEdges99.length = 5 := k_stays99
theorem round99_reading : forward99.length = 19 /\ reverse100.length = 19 :=
  ⟨forward99_steps, reverse100_steps⟩
theorem round99_no_expansion : forward99.length = forward98.length := no_expansion99
/- Theorems 99.1-99.8 -/
theorem round99_thm1 : forall (phi : Nat -> Nat -> Bool) (u v : Nat),
    AtgBounded99 phi u v -> ParikhOk99 phi u 1 v := theorem99_1
theorem round99_thm2 : forall (phi : Nat -> Nat -> Bool) (v x : Nat),
    (∃ y, y <= v ∧ phi x y = true) ->
      phi x (witness99 phi v x) = true ∧ witness99 phi v x <= v := theorem99_2
theorem round99_thm3 : forall (phi : Nat -> Nat -> Bool) (u v : Nat),
    AtgBounded99 phi u v ->
      (table99 phi v u).all (fun p => phi p.1 p.2) = true := theorem99_3
theorem round99_thm4 : forall (phi : Nat -> Nat -> Bool) (u v : Nat),
    AtgBounded99 phi u v ->
      maxl97 (List.map (fun q : Nat × Nat => q.2) (table99 phi v u)) <= v := theorem99_4
theorem round99_thm5 : forall (phi : Nat -> Nat -> Bool) (hmono : MonotoneC97 phi)
    (u v : Nat), AtgBounded99 phi u v ->
      (table99 phi v u).all (fun p => phi p.1 v) = true := theorem99_5
theorem round99_thm6 : forall (phi : Nat -> Nat -> Bool) (u v n : Nat),
    AtgBounded99 phi u v -> 1 <= n -> ¬ BadPrefix99 phi u n v := theorem99_6
theorem round99_thm7 : M153_Law /\ M154_Law /\ distanceProp99 /\
    stepLedger71.length = 3000 /\
    forward99.length = 19 /\ reverse100.length = 19 := theorem99_7
theorem round99_thm8 : coreAdvanceProp99 /\ reachProp99 /\
    openGates99_conditional = 1 /\ distanceProp99 := theorem99_8
theorem round99_Z374 : Z374_ParikhWitnessing := Z374_holds
theorem round99_Z375 : Z375_InitialSegment := Z375_holds
theorem round99_Z376 : Z376_UniformClosure := Z376_holds
theorem round99_Z377 : Z377_Frontier := Z377_holds
theorem round99_frontier_compiles : Frontier99 := frontier99_compiles
theorem round99_atg_chain : forall (phi : Nat -> Nat -> Bool) (hmono : MonotoneC97 phi)
    (u v : Nat), AtgBounded99 phi u v ->
      ParikhOk99 phi u 1 v ∧
      collectBound99 phi v u <= v ∧
      (table98 (skelOf99 (table99 phi v u))).all (fun p => phi p.1 v) = true ∧
      maxl97 (List.map (fun q : Nat × Nat => q.2) (table99 phi v u)) <= v :=
  fun phi hmono u v h => atg_chain99 phi hmono u v h
theorem round99_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round99_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round99_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round99
