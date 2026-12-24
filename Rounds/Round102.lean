/-
  Round102.lean — Deep Study 102 (Study #102, round file #90).

  TWENTY-SECOND method: PARAMETRIC SHADOW ADJUNCTION (PSA). The hidden
  exponent m of (1+t)^{O(1)} is UNFROZEN; a sharp sandwich for the least
  precision exponent, the exact B=0 closed form, the recovery of 101's
  optimum as m=1, and a FINITE adjunction law built from Study 99's
  downward scan are all proved. Probe-first (probe102 REJECTS the naive
  linear guess), NOT assumed. 6 web_search calls (18 targeted queries;
  no direct-conjecture-related keyword, no news) + 6 full-text fetch
  attempts (6 succeeded); fine-read IN FULL with exact statements, NOT
  abstracts; all-English dr102/result.md and dr102/fine_reading.md;
  Chinese (1)-(7) summary; TWO output products. NO new axioms, NO
  Classical.choice.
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

import GoldbachATG.Gate102
import Rounds.Round101
namespace GoldbachATG.Rounds.Round102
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
open GoldbachATG.Gate102

/- ---------- 102.5 numeric ledger ---------- -/
theorem round102_frontier : frontierSize102 status102 = 51 := progress102_frontier
theorem round102_proved : provedCount102 status102 = 89 := progress102_proved
theorem round102_closure : closureNum102 status102 = 63 := progress102_closure
theorem round102_history : history102.length = 97 := progress102_history
theorem round102_partition : provedCount102 status102 + frontierSize102 status102 = claims102.length :=
  progress102_partition
theorem round102_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress102_dmin
theorem round102_k_stays : openEdges102.length = 5 := k_stays102
theorem round102_reading : forward102.length = 19 /\ reverse103.length = 19 :=
  ⟨forward102_steps, reverse103_steps⟩
theorem round102_no_expansion : forward102.length = forward101.length := no_expansion102
/- Theorems 102.1-102.8 -/
theorem round102_thm1 : forall (B m : Nat),
    termPow102 baseJ100 B m <= powJ85 baseJ100 (m * (B + 1)) /\
    powJ85 baseJ100 (m * B) <= termPow102 baseJ100 B m := theorem102_1
theorem round102_thm2 : forall (e B m : Nat),
    e + m * B <= leastCgen102 e B m /\
    leastCgen102 e B m <= e + m * (B + 1) := theorem102_2
theorem round102_thm3 : forall (e m : Nat), leastCgen102 e 0 m = e + m := theorem102_3
theorem round102_thm4 : forall (e B : Nat),
    leastCgen102 e B 1 = minC101 e B := theorem102_4
theorem round102_thm5 : forall (e B C m : Nat), e <= C -> m <= C + 1 ->
    (cap102 e B C m = true <-> m <= maxM102 e B C) := theorem102_5
theorem round102_thm6 : forall (e B C m : Nat), e <= C -> m <= C + 1 ->
    C < e + m * (B + 1) + 1 ->
    (leastCgen102 e B m <= C <-> m <= maxM102 e B C) := theorem102_6
theorem round102_thm7 : M159_Law /\ M160_Law /\ distanceProp102 /\
    stepLedger71.length = 3000 /\
    forward102.length = 19 /\ reverse103.length = 19 := theorem102_7
theorem round102_thm8 : coreAdvanceProp102 /\ reachProp102 /\
    openGates102_conditional = 1 /\ distanceProp102 := theorem102_8
theorem round102_Z386 : Z386_ParametricShadow := Z386_holds
theorem round102_Z387 : Z387_Sandwich := Z387_holds
theorem round102_Z388 : Z388_Adjunction := Z388_holds
theorem round102_Z389 : Z389_Frontier := Z389_holds
theorem round102_frontier_compiles : Frontier102 := frontier102_compiles
theorem round102_probe :
    cap102 0 2 5 2 = true /\ cap102 0 2 4 2 = false /\
    cap102 0 0 2 2 = true /\ cap102 0 0 1 2 = false /\
    cap102 1 2 6 2 = true /\ cap102 1 2 5 2 = false /\
    cap102 0 2 6 2 = true := probe102
theorem round102_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round102_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round102_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round102
