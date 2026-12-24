/-
  Round106.lean — Deep Study 106 (Study #106, round file #94).

  TWENTY-SIXTH method: NO-COUNTEREXAMPLE LIFTING AND UNIFORMITY
  METATHEOREM (NCLUM). Reflection on "each round's breakthrough is
  too small": changes the OBJECT LEVEL from "one more structure inside
  the finite shadow" to "the quantifier prefix itself as a typed
  object". 6 web_search calls (12 targeted queries; no
  direct-conjecture-related keyword, no news) + 8 full-text fetches
  (8 succeeded), all fine-read from BODIES not abstracts; ATG paper
  details re-read verbatim. All-English dr106/result.md and
  dr106/fine_reading.md; Chinese (1)-(7) summary; TWO output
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

import GoldbachATG.Gate106
import Rounds.Round105
namespace GoldbachATG.Rounds.Round106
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

/- ---------- 106.5 numeric ledger ---------- -/
theorem round106_frontier : frontierSize106 status106 = 51 := progress106_frontier
theorem round106_proved : provedCount106 status106 = 93 := progress106_proved
theorem round106_closure : closureNum106 status106 = 64 := progress106_closure
theorem round106_history : history106.length = 101 := progress106_history
theorem round106_partition : provedCount106 status106 + frontierSize106 status106 = claims106.length :=
  progress106_partition
theorem round106_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress105_dmin
theorem round106_k_stays : openEdges106.length = 5 := k_stays106
theorem round106_reading : forward106.length = 19 /\ reverse107.length = 19 :=
  ⟨forward106_steps, reverse107_steps⟩
theorem round106_no_expansion : forward106.length = forward105.length := no_expansion106
/- Theorems 106.1-106.8 -/
theorem round106_thm1 :
    forall (ok : Nat -> Nat -> Nat -> Bool) (cert J0 : Nat -> Nat),
      Uniform106 ok cert J0 -> forall (g : Nat -> Nat) (k : Nat),
      (forall B, B <= k -> J0 B <= g (lift106 (cert 0) g k)) ->
      forall B, B <= k ->
        ok B (lift106 (cert 0) g k) (g (lift106 (cert 0) g k)) = true :=
  theorem106_1
theorem round106_thm2 : forall w g k, w <= lift106 w g k := theorem106_2
theorem round106_thm3 : forall w g k k', k <= k' -> lift106 w g k <= lift106 w g k' :=
  theorem106_3
theorem round106_thm4 :
    (forall B, exists C, C <= certShadow106 B /\
      forall J, J0Shadow106 B <= J -> okShadow106 B C J = true) /\
    (forall B C C' J, J0Shadow106 B <= J -> C <= C' ->
      okShadow106 B C J = true -> okShadow106 B C' J = true) /\
    ¬ (forall B, certShadow106 B = certShadow106 0) := theorem106_4
theorem round106_thm5 : forall K,
    ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106 := theorem106_5
theorem round106_thm6 :
    (¬ (forall B, B <= 2 ->
      okNoA3_106 B (lift106 (certNoA3_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certNoA3_106 0) (fun _ => 0) 2)) = true)) /\
    (¬ (forall B, B <= 2 ->
      okNoA2_106 B (lift106 (certFlat_106 0) (fun _ => 1) 2)
        ((fun _ => 1) (lift106 (certFlat_106 0) (fun _ => 1) 2)) = true)) /\
    (¬ (forall B, B <= 2 ->
      okNoA1_106 B (lift106 (certFlat_106 0) (fun _ => 0) 2)
        ((fun _ => 0) (lift106 (certFlat_106 0) (fun _ => 0) 2)) = true)) :=
  theorem106_6
theorem round106_thm7 : forall n k,
    binomTail106 n k <= (k + 1) * pow2_106 n := theorem106_7
theorem round106_thm8 : M167_Law /\ M168_Law /\ distanceProp106 /\
    stepLedger71.length = 3000 /\
    forward106.length = 19 /\ reverse107.length = 19 /\
    coreAdvanceProp106 /\
    ((forall (ok : Nat -> Nat -> Nat -> Bool) (cert J0 : Nat -> Nat),
      Uniform106 ok cert J0 ->
      forall (g : Nat -> Nat) (k : Nat),
      (forall B, B <= k -> J0 B <= g (lift106 (cert 0) g k)) ->
      forall B, B <= k ->
        ok B (lift106 (cert 0) g k) (g (lift106 (cert 0) g k)) = true) /\
    (forall K, ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106) /\
    Uniform106 okAbs106 certAbs106 J0Abs106 /\
    ¬ Uniform106 okShadow106 certShadow106 J0Shadow106) := theorem106_8
theorem round106_Z402 : Z402_NCILifting := Z402_holds
theorem round106_Z403 : Z403_AxiomMinimality := Z403_holds
theorem round106_Z404 : Z404_SingleGap := Z404_holds
theorem round106_Z405 : Z405_AnalyticCertificatesFrontier := Z405_holds
theorem round106_frontier_compiles : Frontier106 := frontier106_compiles
theorem round106_probe_functional :
    lift106 0 (fun _ => 0) 2 = 0 /\ lift106 1 (fun _ => 0) 2 = 4 /\
    lift106 3 (fun _ => 1) 2 = 16 /\ pow2_106 3 = 8 :=
  probe106_functional
theorem round106_probe_entropy :
    binomTail106 2 1 = 3 /\ pow2_106 2 = 4 /\
    ¬ (binomTail106 2 1 <= pow2_106 2 - 2) /\
    binomTail106 3 1 = 4 /\ pow2_106 3 = 8 :=
  probe106_entropy
theorem round106_single_gap : ¬ Uniform106 okShadow106 certShadow106 J0Shadow106 :=
  shadow_gap_isolate106.2.2.2
theorem round106_no_const : forall K,
    ¬ Uniform106 okShadow106 (certConst106 K) J0Shadow106 := no_const_cert106
theorem round106_window :
    ¬ (forall B, okShadow106 B (lift106 (certShadow106 0) (fun _ => 0) 1) 2 = true) :=
  finite_window_necessary106
theorem round106_cover : coverOK106 0 5 1 1 = false /\ coverOK106 1 5 1 1 = true :=
  ⟨by decide, by decide⟩
theorem round106_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round106_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round106_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round106
