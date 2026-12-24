/-
  Round103.lean — Deep Study 103 (Study #103, round file #91).

  TWENTY-THIRD method: HYPOTHESIS MUTATION AND GALOIS COMPOSITION LAWS
  (HMGCL). Mutates the hypotheses of Study 102's adjunction102 (discard
  hbound, hm, hC in turn), tests by computation before any proof, proves
  TWO removable and ONE necessary with a kernel-checked counterexample,
  obtains the strengthened adjunction103 with only e <= C, and builds
  unit / counit / monotone_l / monotone_u / triangle identities /
  closure and kernel operators on it. 6 web_search calls (18 targeted
  queries; no direct-conjecture-related keyword, no news) + 6 full-text
  fetch attempts (6 succeeded); fine-read IN FULL with exact statements,
  NOT abstracts; all-English dr103/result.md and dr103/fine_reading.md;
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

import GoldbachATG.Gate103
import Rounds.Round102
namespace GoldbachATG.Rounds.Round103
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

/- ---------- 103.5 numeric ledger ---------- -/
theorem round103_frontier : frontierSize103 status103 = 51 := progress103_frontier
theorem round103_proved : provedCount103 status103 = 90 := progress103_proved
theorem round103_closure : closureNum103 status103 = 63 := progress103_closure
theorem round103_history : history103.length = 98 := progress103_history
theorem round103_partition : provedCount103 status103 + frontierSize103 status103 = claims103.length :=
  progress103_partition
theorem round103_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress102_dmin
theorem round103_k_stays : openEdges103.length = 5 := k_stays103
theorem round103_reading : forward103.length = 19 /\ reverse104.length = 19 :=
  ⟨forward103_steps, reverse104_steps⟩
theorem round103_no_expansion : forward103.length = forward102.length := no_expansion103
/- Theorems 103.1-103.8 -/
theorem round103_thm1 : forall (e B C : Nat), maxM102 e B C <= C + 1 := theorem103_1
theorem round103_thm2 : forall (e B C m : Nat),
    cap102 e B C m = true <-> leastCgen102 e B m <= C := theorem103_2
theorem round103_thm3 : forall (e B C m : Nat), e <= C ->
    (leastCgen102 e B m <= C <-> m <= maxM102 e B C) := theorem103_3
theorem round103_thm4 :
    (forall (e B C m : Nat), e <= C ->
      (leastCgen102 e B m <= C <-> m <= maxM102 e B C)) /\
    ¬ (forall (e B C m : Nat),
        leastCgen102 e B m <= C <-> m <= maxM102 e B C) := theorem103_4
theorem round103_thm5 : forall (e B : Nat),
    Mono103 (leastCgen102 e B) /\ Mono103 (maxM102 e B) := theorem103_5
theorem round103_thm6 : forall (e B m : Nat),
    m <= maxM102 e B (leastCgen102 e B m) := theorem103_6
theorem round103_thm7 : forall (e B : Nat),
    (forall m, cl103 e B (cl103 e B m) = cl103 e B m) /\
    (forall C, ker103 e B (ker103 e B C) = ker103 e B C) := theorem103_7
theorem round103_thm8 : M161_Law /\ M162_Law /\ distanceProp103 /\
    stepLedger71.length = 3000 /\
    forward103.length = 19 /\ reverse104.length = 19 /\
    coreAdvanceProp103 := theorem103_8
theorem round103_Z390 : Z390_HypothesisMutation := Z390_holds
theorem round103_Z391 : Z391_StrengthenedAdjunction := Z391_holds
theorem round103_Z392 : Z392_CompositionLaws := Z392_holds
theorem round103_Z393 : Z393_Frontier := Z393_holds
theorem round103_frontier_compiles : Frontier103 := frontier103_compiles
theorem round103_probe :
    (cap102 0 0 7 3 = true /\ leastCgen102 0 0 3 = 3 /\ maxM102 0 0 7 = 7) /\
    (cap102 0 0 2 5 = false /\ maxM102 0 0 2 = 2 /\ leastCgen102 0 0 5 = 5) /\
    (cap102 1 2 0 0 = false /\ maxM102 1 2 0 = 0 /\ leastCgen102 1 2 0 = 1) :=
  probe103_mutation
theorem round103_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round103_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round103_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round103
