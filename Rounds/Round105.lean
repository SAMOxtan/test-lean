/-
  Round105.lean — Deep Study 105 (Study #105, round file #93).

  TWENTY-FIFTH method: BASE-CHANGE TRANSPORT AND UNIFORMITY /
  NON-INVARIANCE DICHOTOMY (BCTUD). Unfreezes the base J (not the
  capacity axis suggested in 104, not the third marginal adjoint
  in e): transports the iterated m-fold certificate to every J >= 2,
  proves the J-UNIFORM upper bound / sandwich / adjunctions /
  transpose / independent checker, and CERTIFIES by kernel-checked
  counterexample that the optimal least capacity and BOTH marginals
  are J-DEPENDENT. 6 web_search calls (18 targeted queries; no
  direct-conjecture-related keyword, no news) + 6 full-text fetch
  attempts (6 succeeded); fine-read IN FULL with exact statements,
  NOT abstracts; all-English dr105/result.md and
  dr105/fine_reading.md; Chinese (1)-(7) summary; TWO output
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
import GoldbachATG.Gate103
import Rounds.Round102
import GoldbachATG.Gate104
import Rounds.Round103

import GoldbachATG.Gate105
import Rounds.Round104
namespace GoldbachATG.Rounds.Round105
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
open GoldbachATG.Gate103
open GoldbachATG.Gate104
open GoldbachATG.Gate105

/- ---------- 105.5 numeric ledger ---------- -/
theorem round105_frontier : frontierSize105 status105 = 51 := progress105_frontier
theorem round105_proved : provedCount105 status105 = 92 := progress105_proved
theorem round105_closure : closureNum105 status105 = 64 := progress105_closure
theorem round105_history : history105.length = 100 := progress105_history
theorem round105_partition : provedCount105 status105 + frontierSize105 status105 = claims105.length :=
  progress105_partition
theorem round105_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress104_dmin
theorem round105_k_stays : openEdges105.length = 5 := k_stays105
theorem round105_reading : forward105.length = 19 /\ reverse106.length = 19 :=
  ⟨forward105_steps, reverse106_steps⟩
theorem round105_no_expansion : forward105.length = forward104.length := no_expansion105
/- Theorems 105.1-105.8 -/
theorem round105_thm1 : forall (e B C m : Nat),
    capJ105 2 e B C m = cap102 e B C m := theorem105_1
theorem round105_thm2 : forall (J e B m : Nat), 2 <= J ->
    capJ105 J e B (e + m * (B + 1)) m = true := theorem105_2
theorem round105_thm3 : forall (J e B m : Nat), 2 <= J ->
    e + m * B <= leastCJ105 J e B m /\
    leastCJ105 J e B m <= e + m * (B + 1) := theorem105_3
theorem round105_thm4 :
    (¬ (forall (J e B m : Nat), capJ105 J e B (e + m * (B + 1)) m = true)) /\
    (¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        leastCJ105 J 0 1 2 = leastCJ105 J' 0 1 2)) := theorem105_4
theorem round105_thm5 : forall (J e B C m : Nat), 2 <= J -> e <= C -> 1 <= B ->
    (capJ105 J e B C m = true <-> m <= maxMJ105 J e B C) := theorem105_5
theorem round105_thm6 : forall (J e B C m : Nat), 2 <= J -> e <= C ->
    1 <= B -> 1 <= m -> e + m <= C ->
    (m <= maxMJ105 J e B C <-> B <= maxBJ105 J e C m) := theorem105_6
theorem round105_thm7 :
    (forall (J e B C : Nat),
      bmaxPhi104 (fun C m => capJ105 J e B C m) C (C + 1) = maxMJ105 J e B C) /\
    (forall (J e C m : Nat),
      bmaxPhi104 (fun C B => capJ105 J e B C m) C (C + 1) = maxBJ105 J e C m) := theorem105_7
theorem round105_thm8 : M165_Law /\ M166_Law /\ distanceProp105 /\
    stepLedger71.length = 3000 /\
    forward105.length = 19 /\ reverse106.length = 19 /\
    coreAdvanceProp105 /\
    ((¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        maxMJ105 J 0 1 6 = maxMJ105 J' 0 1 6)) /\
     (¬ (forall (J J' : Nat), 2 <= J -> 2 <= J' ->
        maxBJ105 J 0 3 2 = maxBJ105 J' 0 3 2))) := theorem105_8
theorem round105_Z398 : Z398_BaseChangeTransport := Z398_holds
theorem round105_Z399 : Z399_UniformityDichotomy := Z399_holds
theorem round105_Z400 : Z400_TransportedAdjunction := Z400_holds
theorem round105_Z401 : Z401_UniformCheckerFrontier := Z401_holds
theorem round105_frontier_compiles : Frontier105 := frontier105_compiles
theorem round105_probe_base2 :
    capJ105 2 0 1 4 2 = true /\ cap102 0 1 4 2 = true /\
    capJ105 3 0 1 3 2 = true /\ capJ105 3 0 1 2 2 = false :=
  probe105_base2
theorem round105_probe_noninvariance :
    leastCJ105 2 0 1 2 = 4 /\ leastCJ105 3 0 1 2 = 3 /\
    ¬ (leastCJ105 2 0 1 2 = leastCJ105 3 0 1 2) :=
  probe105_noninvariance
theorem round105_probe_linear :
    maxBJ105 3 0 5 2 = 2 /\ ¬ (maxBJ105 3 0 5 2 = 5 - 0 - 2) :=
  probe105_reject_linear_J
theorem round105_probe_hJ :
    capJ105 1 0 0 1 1 = false /\ capJ105 2 0 0 1 1 = true :=
  probe105_hJ_necessary
theorem round105_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round105_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round105_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round105
