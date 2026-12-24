/-
  Round108.lean — Deep Study 108 (Study #108, round file #96).

  TWENTY-EIGHTH method: CROSS-STUDY JOINING AND END-TO-END CHAIN
  SYNTHESIS (CSJECS). Reflection on "each round's breakthrough is too
  small" continues: changes the KIND of question a third time — instead
  of creating ONE MORE object, asks whether objects from DIFFERENT
  STUDIES join into one end-to-end chain. 6 web_search calls (12
  targeted queries; no direct-conjecture-related keyword, no news) +
  14 full-text fetches (12 succeeded, 2 failed — recorded honestly),
  all fine-read from BODIES not abstracts; ATG paper details re-read
  verbatim (4142-4153, 4040-4049, 4154-4166, 3839-3842, 4104-4116).
  All-English dr108/result.md and dr108/fine_reading.md; Chinese (1)-(7)
  summary; TWO output products. NO new axioms, NO Classical.choice.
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
import GoldbachATG.Gate106
import Rounds.Round105
import GoldbachATG.Gate107
import Rounds.Round106

import GoldbachATG.Gate108
import Rounds.Round107
namespace GoldbachATG.Rounds.Round108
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
open GoldbachATG.Gate106
open GoldbachATG.Gate107
open GoldbachATG.Gate108

/- ---------- 108.5 numeric ledger ---------- -/
theorem round108_frontier : frontierSize108 status108 = 51 := progress108_frontier
theorem round108_proved : provedCount108 status108 = 95 := progress108_proved
theorem round108_closure : closureNum108 status108 = 65 := progress108_closure
theorem round108_history : history108.length = 103 := progress108_history
theorem round108_partition : provedCount108 status108 + frontierSize108 status108 = claims108.length :=
  progress108_partition
theorem round108_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress107_dmin
theorem round108_k_stays : openEdges108.length = 5 := k_stays108
theorem round108_reading : forward108.length = 19 /\ reverse109.length = 19 :=
  ⟨forward108_steps, reverse109_steps⟩
theorem round108_no_expansion : forward108.length = forward107.length := no_expansion108
/- Theorems 108.1-108.8 -/
theorem round108_thm1 : forall (L : List Cost108),
    (joinList108 L).expo = maxExpo108 L := theorem108_1
theorem round108_thm2 : forall (d : Charge107) (P cert0 poly : Nat),
    (joined108 d P cert0 poly).expo = 1 := theorem108_2
theorem round108_thm3 : forall (d : Charge107) (P cert0 poly : Nat),
    Uniform106 (ok108 d P cert0 poly) (cert108 d P cert0 poly) (J0108 poly) :=
  theorem108_3
theorem round108_thm4 : reverse108P /\ probe108P /\ expoShortcut108P := theorem108_4
theorem round108_thm5 : forall (t g poly : Nat), 3 <= g ->
    threshold108 poly <= t -> squeezeOK108 t g poly = true := theorem108_5
theorem round108_thm6 : GapTable108 /\ Headline108 := theorem108_6
theorem round108_thm7 : M171_Law /\ M172_Law /\ distanceProp108 /\
    stepLedger71.length = 3000 /\ forward108.length = 19 /\
    reverse109.length = 19 /\ coreAdvanceProp108 /\
    (forall (d : Charge107) (P cert0 poly J : Nat) (hJ : 1 <= J)
      (g : Nat -> Nat) (k : Nat),
      (forall Bexp, Bexp <= k ->
        J0108 poly Bexp <= g (lift106 (cert108 d P cert0 poly 0) g k)) ->
      (forall Bexp, Bexp <= k ->
        ok108 d P cert0 poly Bexp
          (lift106 (cert108 d P cert0 poly 0) g k)
          (g (lift106 (cert108 d P cert0 poly 0) g k)) = true)) := theorem108_7
theorem round108_thm8 :
    ((forall L, L ∈ gaps108 -> lawful108 L = false) /\
    (forall L, L ∈ gaps108 ->
      (joinList108 L).coef < (joined108 ⟨1, 2, 3, 4⟩ 2 3 1).coef)) /\
    lawful108 (pipeline108 ⟨1, 2, 3, 4⟩ 2 3 1) = true /\
    evalCost108 (joined108 ⟨1, 2, 3, 4⟩ 2 3 1) (channel107 2 0) =
      evalCost108 (joined108 ⟨1, 2, 3, 4⟩ 2 3 1) (channel107 2 0) := theorem108_8
theorem round108_Z410 : Z410_JoiningAlgebra := Z410_holds
theorem round108_Z411 : Z411_ExponentPreservation := Z411_holds
theorem round108_Z412 : Z412_OrderAndInhabitation := Z412_holds
theorem round108_Z413 : Z413_EndToEndFrontier := Z413_holds
theorem round108_frontier_compiles : Frontier108 := frontier108_compiles
theorem round108_probe : probe108P := probe108
theorem round108_shortcut : expoShortcut108P := expo_shortcut108
theorem round108_faithful (d : Charge107) (P cert0 poly : Nat) :
    faithful108 (pipeline108 d P cert0 poly) d P cert0 poly = true :=
  pipeline108_faithful d P cert0 poly
theorem round108_gaptable : GapTable108 := gap_table108
theorem round108_headline : Headline108 := headline108
theorem round108_end_to_end (d : Charge107) (P cert0 poly J : Nat) (hJ : 1 <= J)
    (g : Nat -> Nat) (k : Nat)
    (hg : forall Bexp, Bexp <= k ->
      J0108 poly Bexp <= g (lift106 (cert108 d P cert0 poly 0) g k)) :
    (forall Bexp, Bexp <= k ->
      ok108 d P cert0 poly Bexp
        (lift106 (cert108 d P cert0 poly 0) g k)
        (g (lift106 (cert108 d P cert0 poly 0) g k)) = true) /\
    (joined108 d P cert0 poly).expo = 1 := by
  have h := end_to_end108 d P cert0 poly J hJ g k hg
  exact ⟨h.1, h.2.2.2.1⟩
theorem round108_uniform : Uniform106 (ok108 ⟨1, 2, 3, 4⟩ 2 3 1)
    (cert108 ⟨1, 2, 3, 4⟩ 2 3 1) (J0108 1) := uniform108 ⟨1, 2, 3, 4⟩ 2 3 1
theorem round108_threshold : squeezeOK108 11 3 1 = true /\
    squeezeOK108 1 3 1 = false := ⟨by decide, by decide⟩
theorem round108_gaps :
    (forall L, L ∈ gaps108 -> lawful108 L = false) /\
    (forall L, L ∈ gaps108 ->
      (joinList108 L).coef < (joined108 ⟨1, 2, 3, 4⟩ 2 3 1).coef) := gaps_break108
theorem round108_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round108_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round108_headline_open (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round108
