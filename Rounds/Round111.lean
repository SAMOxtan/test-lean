/-
  Round111.lean — Deep Study 111 (Study #111, round file #99).

  THIRTY-FIRST method: TRANSITIVE TRUST CLOSURE AND
  DEPENDENCY-GRAPH PROPAGATION (TTC-DGP). Changes the OBJECT OF STUDY,
  not the question kind: trust propagates along a finite dependency
  graph. 6 web_search calls (12 targeted queries; no direct-conjecture
  keyword, no news) + 6 full-text fetches (5 OK, 1 blocked, recorded
  honestly) + real curl checks of the external catalogue. All-English
  dr111/result.md and dr111/fine_reading.md; Chinese (1)-(7) summary;
  TWO output products; NO new axioms, NO Classical.choice, NO List.bind.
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
import GoldbachATG.Gate109
import Rounds.Round108
import GoldbachATG.Gate110
import Rounds.Round109

import GoldbachATG.Gate111
import Rounds.Round110
namespace GoldbachATG.Rounds.Round111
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
open GoldbachATG.Gate109
open GoldbachATG.Gate110
open GoldbachATG.Gate111

/- ---------- 111.5 numeric ledger ---------- -/
theorem round111_frontier : frontierSize111 status111 = 51 := progress111_frontier
theorem round111_proved : provedCount111 status111 = 98 := progress111_proved
theorem round111_closure : closureNum111 status111 = 65 := progress111_closure
theorem round111_history : history111.length = 106 := progress111_history
theorem round111_partition : provedCount111 status111 + frontierSize111 status111 = claims111.length :=
  progress111_partition
theorem round111_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress110_dmin
theorem round111_k_stays : openEdges111.length = 5 := k_stays111
theorem round111_reading : forward111.length = 19 /\ reverse112.length = 19 :=
  ⟨forward111_steps, reverse112_steps⟩
theorem round111_no_expansion : forward111.length = forward110.length := no_expansion111
/- Theorems 111.1-111.8 -/
theorem round111_thm1 : forall (s t : List Bool) (h : sub110 s t = true),
    sub110 (F111 env111 s) (F111 env111 t) = true := theorem111_1
theorem round111_thm2 : forall (x : List Bool), x.length = env111.length ->
    sub110 (F111 env111 x) x = true -> sub110 closure111 x = true := theorem111_2
theorem round111_thm3 : forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> flatConjuncts111 c t := theorem111_3
theorem round111_thm4 : flatClosureGap111P /\ closureCertGap111P /\ fidelity111P :=
  theorem111_4
theorem round111_thm5 : Headline111 /\ coreAdvanceProp111 := theorem111_5
theorem round111_thm6 : M177_Law /\ M178_Law /\ distanceProp111 /\
    stepLedger71.length = 3000 /\ forward111.length = 19 /\
    reverse112.length = 19 /\ coreAdvanceProp111 /\
    (forall (c : Config110) (t : Target111), verifyClosure111 c t = true ->
      verifyClosure111 (upgradeK110 c) t = true) := theorem111_6
theorem round111_thm7 : probe111P /\ flatClosureGap111P /\
    F111 env111 closure111 = closure111 /\
    (forall (E : List Node111) (s x : List Bool),
      sub110 s x = true -> sub110 (F111 E x) x = true ->
      forall k, sub110 (iter111 E s k) x = true) /\
    (forall (s t : List Bool), sub110 s t = true -> clean111 t = true ->
      clean111 s = true) := theorem111_7
theorem round111_thm8 : theorem111_8 := theorem111_8_proof
theorem round111_Z422 : Z422_TransitiveClosure := Z422_holds
theorem round111_Z423 : Z423_AxiomPropagation := Z423_holds
theorem round111_Z424 : Z424_FidelitySurvives := Z424_holds
theorem round111_Z425 : Z425_FrontierLedger := Z425_holds
theorem round111_frontier_compiles : Frontier111 := frontier111_compiles
theorem round111_probe : probe111P := probe111
theorem round111_gap : flatClosureGap111P := flat_to_closure_gap111
theorem round111_soundness : forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> flatConjuncts111 c t := closure_implies_flat111
theorem round111_upgrade : forall (c : Config110) (t : Target111),
    verifyClosure111 c t = true -> verifyClosure111 (upgradeK110 c) t = true :=
  verifyClosure111_upgradeK
theorem round111_least : forall (x : List Bool), x.length = env111.length ->
    sub110 (F111 env111 x) x = true -> sub110 closure111 x = true :=
  closure111_least
theorem round111_antitone : forall (s t : List Bool), sub110 s t = true ->
    clean111 t = true -> clean111 s = true := clean111_antitone
theorem round111_fidelity : fidelity111P := fidelity_still_blind111
theorem round111_headline : Headline111 := headline111
theorem round111_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round111_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round111_headline_open (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round111
