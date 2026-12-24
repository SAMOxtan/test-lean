/-
  Round100.lean — Deep Study 100 (Study #100, round file #88).

  TWENTIETH method: EXPLICIT INEQUALITY CERTIFICATE COMPILATION (EICC).
  6 web_search calls (18 targeted queries; no direct-conjecture-related
  keyword, no news) + 6 full-text fetch attempts (5 succeeded, 1 FAILED
  and recorded; one 178.8 KB full text read line-by-line); fine-read IN
  FULL with exact statements, NOT abstracts; all-English
  dr100/result.md; Chinese (1)-(7) summary; TWO output products.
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

import GoldbachATG.Gate100
import Rounds.Round99
namespace GoldbachATG.Rounds.Round100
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
open GoldbachATG.Gate100

/- ---------- 100.5 numeric ledger ---------- -/
theorem round100_frontier : frontierSize100 status100 = 51 := progress100_frontier
theorem round100_proved : provedCount100 status100 = 87 := progress100_proved
theorem round100_closure : closureNum100 status100 = 63 := progress100_closure
theorem round100_history : history100.length = 95 := progress100_history
theorem round100_partition : provedCount100 status100 + frontierSize100 status100 = claims100.length :=
  progress100_partition
theorem round100_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress100_dmin
theorem round100_k_stays : openEdges100.length = 5 := k_stays100
theorem round100_reading : forward100.length = 19 /\ reverse101.length = 19 :=
  ⟨forward100_steps, reverse101_steps⟩
theorem round100_no_expansion : forward100.length = forward99.length := no_expansion100
/- Theorems 100.1-100.8 -/
theorem round100_thm1 : forall (e B C : Nat),
    certPhi100 e B C = true <-> errDom86 baseJ100 C B e := theorem100_1
theorem round100_thm2 : forall (e : Nat), MonotoneC97 (certPhi100 e) := theorem100_2
theorem round100_thm3 : forall (e u : Nat),
    AtgBounded99 (certPhi100 e) u (v100 e u) := theorem100_3
theorem round100_thm4 : forall (e u : Nat),
    (concreteTable100 e u).all (fun p => certPhi100 e p.1 (v100 e u)) = true := theorem100_4
theorem round100_thm5 : forall (e u : Nat),
    ParikhOk99 (certPhi100 e) u 1 (v100 e u) /\
    collectBound99 (certPhi100 e) (v100 e u) u <= v100 e u /\
    (table98 (skelOf99 (concreteTable100 e u))).all
      (fun p => certPhi100 e p.1 (v100 e u)) = true /\
    maxl97 (List.map (fun q : Nat × Nat => q.2) (concreteTable100 e u)) <= v100 e u :=
  theorem100_5
theorem round100_thm6 : certPhi100 0 0 2 = true /\ certPhi100 0 2 2 = false /\
    ¬ AtgBounded99 (certPhi100 0) 2 2 := theorem100_6
theorem round100_thm7 : M155_Law /\ M156_Law /\ distanceProp100 /\
    stepLedger71.length = 3000 /\
    forward100.length = 19 /\ reverse101.length = 19 := theorem100_7
theorem round100_thm8 : coreAdvanceProp100 /\ reachProp100 /\
    openGates100_conditional = 1 /\ distanceProp100 := theorem100_8
theorem round100_Z378 : Z378_ConcreteCertificate := Z378_holds
theorem round100_Z379 : Z379_ClosedChain := Z379_holds
theorem round100_Z380 : Z380_HonestSeparation := Z380_holds
theorem round100_Z381 : Z381_Frontier := Z381_holds
theorem round100_frontier_compiles : Frontier100 := frontier100_compiles
theorem round100_concrete_chain : forall (e u : Nat),
    ParikhOk99 (certPhi100 e) u 1 (v100 e u) /\
    collectBound99 (certPhi100 e) (v100 e u) u <= v100 e u /\
    (table98 (skelOf99 (concreteTable100 e u))).all
      (fun p => certPhi100 e p.1 (v100 e u)) = true /\
    maxl97 (List.map (fun q : Nat × Nat => q.2) (concreteTable100 e u)) <= v100 e u :=
  concrete_chain100
theorem round100_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round100_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round100_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round100
