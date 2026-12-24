/-
  Round101.lean — Deep Study 101 (Study #101, round file #89).

  TWENTY-FIRST method: OPTIMAL THRESHOLD CLOSED FORM (OTCF). Inverse of
  Study 100's own honest separation: the exact optimum is DERIVED as
  minC101 e B = e+B+1 for EVERY J >= 2, so the shape gap is exactly ONE
  on the whole family, vOpt101 e u = u+e+1 is the LEAST uniform bound,
  and Study 99's "least witness" annotation is CORRECTED by a compiled
  theorem (witness99 returns the MAX) plus a genuinely constructed
  least-witness search solved in closed form. Probe-first, NOT assumed.
  6 web_search calls (18 targeted queries; no direct-conjecture-related
  keyword, no news) + 6 full-text fetch attempts (6 succeeded); fine-read
  IN FULL with exact statements, NOT abstracts; all-English
  dr101/result.md and dr101/fine_reading.md; Chinese (1)-(7) summary;
  TWO output products. NO new axioms, NO Classical.choice.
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

import GoldbachATG.Gate101
import Rounds.Round100
namespace GoldbachATG.Rounds.Round101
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
open GoldbachATG.Gate101

/- ---------- 101.5 numeric ledger ---------- -/
theorem round101_frontier : frontierSize101 status101 = 51 := progress101_frontier
theorem round101_proved : provedCount101 status101 = 88 := progress101_proved
theorem round101_closure : closureNum101 status101 = 63 := progress101_closure
theorem round101_history : history101.length = 96 := progress101_history
theorem round101_partition : provedCount101 status101 + frontierSize101 status101 = claims101.length :=
  progress101_partition
theorem round101_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress101_dmin
theorem round101_k_stays : openEdges101.length = 5 := k_stays101
theorem round101_reading : forward101.length = 19 /\ reverse102.length = 19 :=
  ⟨forward101_steps, reverse102_steps⟩
theorem round101_no_expansion : forward101.length = forward100.length := no_expansion101
/- Theorems 101.1-101.8 -/
theorem round101_thm1 : forall (J B e : Nat), 2 <= J ->
    errDom86 J (minC101 e B) B e /\ ¬ errDom86 J (e + B) B e := theorem101_1
theorem round101_thm2 : forall (e B : Nat), jAShape86 B e = minC101 e B + 1 := theorem101_2
theorem round101_thm3 : forall (e B C : Nat),
    certPhi100 e B C = true -> minC101 e B <= C := theorem101_3
theorem round101_thm4 : forall (e u : Nat),
    AtgBounded99 (certPhi100 e) u (vOpt101 e u) /\
    (1 <= u -> ¬ AtgBounded99 (certPhi100 e) u (vOpt101 e u - 1)) := theorem101_4
theorem round101_thm5 : forall (e u : Nat),
    ParikhOk99 (certPhi100 e) u 1 (vOpt101 e u) /\
    collectBound99 (certPhi100 e) (vOpt101 e u) u <= vOpt101 e u /\
    (table98 (skelOf99 (concreteTableOpt101 e u))).all
      (fun p => certPhi100 e p.1 (vOpt101 e u)) = true /\
    maxl97 (List.map (fun q : Nat × Nat => q.2) (concreteTableOpt101 e u)) <= vOpt101 e u :=
  theorem101_5
theorem round101_thm6 : forall (e B : Nat), leastC101 e B = minC101 e B /\
    (forall v, minC101 e B <= v -> witness99 (certPhi100 e) v B = v) := theorem101_6
theorem round101_thm7 : M157_Law /\ M158_Law /\ distanceProp101 /\
    stepLedger71.length = 3000 /\
    forward101.length = 19 /\ reverse102.length = 19 := theorem101_7
theorem round101_thm8 : coreAdvanceProp101 /\ reachProp101 /\
    openGates101_conditional = 1 /\ distanceProp101 := theorem101_8
theorem round101_Z382 : Z382_ClosedForm := Z382_holds
theorem round101_Z383 : Z383_OptimalUniform := Z383_holds
theorem round101_Z384 : Z384_SelfCorrection := Z384_holds
theorem round101_Z385 : Z385_Frontier := Z385_holds
theorem round101_frontier_compiles : Frontier101 := frontier101_compiles
theorem round101_optimal_chain : forall (e u : Nat),
    ParikhOk99 (certPhi100 e) u 1 (vOpt101 e u) /\
    collectBound99 (certPhi100 e) (vOpt101 e u) u <= vOpt101 e u /\
    (table98 (skelOf99 (concreteTableOpt101 e u))).all
      (fun p => certPhi100 e p.1 (vOpt101 e u)) = true /\
    maxl97 (List.map (fun q : Nat × Nat => q.2) (concreteTableOpt101 e u)) <= vOpt101 e u :=
  optimal_chain101
theorem round101_probe :
    certPhi100 0 0 1 = true /\ certPhi100 0 0 0 = false /\
    certPhi100 1 2 4 = true /\ certPhi100 1 2 3 = false /\
    certPhi100 3 4 8 = true /\ certPhi100 3 4 7 = false := probe101
theorem round101_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round101_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round101_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round101
