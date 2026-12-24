/-
  Round104.lean — Deep Study 104 (Study #104, round file #92).

  TWENTY-FOURTH method: BIAXIAL TRANSPOSE AND INDEPENDENT CHECKER
  (BTAIC). Changes the object from one adjoint to the relation itself:
  constructs the second marginal adjoint maxB104 by bounded
  maximization on the B axis, proves the TRANSPOSE rectangle law
  exchanging the m- and B-marginals, and proves an independently written
  upward primitive recursion agrees with the compiled downward early-exit
  scan for ALL inputs. Two necessary-hypothesis counterexamples are
  kernel-checked. 6 web_search calls (18 targeted queries; no
  direct-conjecture-related keyword, no news) + 6 full-text fetch
  attempts (6 succeeded); fine-read IN FULL with exact statements, NOT
  abstracts; all-English dr104/result.md and dr104/fine_reading.md;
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

import GoldbachATG.Gate104
import Rounds.Round103
namespace GoldbachATG.Rounds.Round104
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

/- ---------- 104.5 numeric ledger ---------- -/
theorem round104_frontier : frontierSize104 status104 = 51 := progress104_frontier
theorem round104_proved : provedCount104 status104 = 91 := progress104_proved
theorem round104_closure : closureNum104 status104 = 64 := progress104_closure
theorem round104_history : history104.length = 99 := progress104_history
theorem round104_partition : provedCount104 status104 + frontierSize104 status104 = claims104.length :=
  progress104_partition
theorem round104_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress103_dmin
theorem round104_k_stays : openEdges104.length = 5 := k_stays104
theorem round104_reading : forward104.length = 19 /\ reverse105.length = 19 :=
  ⟨forward104_steps, reverse105_steps⟩
theorem round104_no_expansion : forward104.length = forward103.length := no_expansion104
/- Theorems 104.1-104.8 -/
theorem round104_thm1 : forall (e C m : Nat), maxB104 e C m <= C + 1 := theorem104_1
theorem round104_thm2 : forall (B B' m : Nat), B <= B' ->
    termPow102 baseJ100 B m <= termPow102 baseJ100 B' m := theorem104_2
theorem round104_thm3 : forall (e B C m : Nat), e <= C -> 1 <= m ->
    e + m <= C -> (cap102 e B C m = true <-> B <= maxB104 e C m) := theorem104_3
theorem round104_thm4 : forall (e B C m : Nat), e <= C -> 1 <= m ->
    e + m <= C -> (m <= maxM102 e B C <-> B <= maxB104 e C m) := theorem104_4
theorem round104_thm5 : forall (phi : Nat -> Nat -> Bool) (x n : Nat),
    bmaxPhi104 phi x n = firstHit99 phi x (n + 1) := theorem104_5
theorem round104_thm6 :
    (¬ (forall (e B C m : Nat), C < B -> cap102 e B C m = false)) /\
    (¬ (forall (e C m : Nat), cap102 e (maxB104 e C m) C m = true)) := theorem104_6
theorem round104_thm7 : forall (phi : Nat -> Nat -> Bool) (x n : Nat),
    bmaxPhi104 phi x n = firstHit99 phi x (n + 1) /\
    bmaxPhi104 phi x n <= n := theorem104_7
theorem round104_thm8 : M163_Law /\ M164_Law /\ distanceProp104 /\
    stepLedger71.length = 3000 /\
    forward104.length = 19 /\ reverse105.length = 19 /\
    coreAdvanceProp104 := theorem104_8
theorem round104_Z394 : Z394_BiaxialAdjoint := Z394_holds
theorem round104_Z395 : Z395_Transpose := Z395_holds
theorem round104_Z396 : Z396_IndependentChecker := Z396_holds
theorem round104_Z397 : Z397_Frontier := Z397_holds
theorem round104_frontier_compiles : Frontier104 := frontier104_compiles
theorem round104_probe_transpose :
    maxB104 0 5 3 = 1 /\ maxM102 0 1 5 = 3 /\ cap102 0 1 5 3 = true :=
  probe104_transpose
theorem round104_probe_linear :
    maxB104 0 5 2 = 2 /\ ¬ (maxB104 0 5 2 = 5 - 0 - 2) :=
  probe104_reject_linear
theorem round104_probe_no_witness :
    cap102 0 0 2 5 = false /\ maxB104 0 2 5 = 0 := probe104_no_witness
theorem round104_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round104_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round104_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round104
