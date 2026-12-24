/-
  Round109.lean — Deep Study 109 (Study #109, round file #97).

  TWENTY-NINTH method: CERTIFICATE REFLECTION AND ORDER-CHECKING
  DUALITY (CROCD). FOURTH change of the KIND of question: from "which
  objects compose, and in what order" to "what does it COST to CHECK a
  derivation, and is the ORDER a property of the PROOF or of its
  ENCODING?" 6 web_search calls (12 targeted queries; no direct-
  conjecture-related keyword, no news) + 14 full-text fetches (13
  succeeded, 1 failed — recorded honestly), all fine-read from BODIES
  not abstracts; ATG paper details re-read verbatim (4162-4166,
  3855-3858, 3959-3960, 4142-4153, 4040-4049). All-English
  dr109/result.md and dr109/fine_reading.md; Chinese (1)-(7) summary;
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
namespace GoldbachATG.Rounds.Round109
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

/- ---------- 109.5 numeric ledger ---------- -/
theorem round109_frontier : frontierSize109 status109 = 51 := progress109_frontier
theorem round109_proved : provedCount109 status109 = 96 := progress109_proved
theorem round109_closure : closureNum109 status109 = 65 := progress109_closure
theorem round109_history : history109.length = 104 := progress109_history
theorem round109_partition : provedCount109 status109 + frontierSize109 status109 = claims109.length :=
  progress109_partition
theorem round109_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress108_dmin
theorem round109_k_stays : openEdges109.length = 5 := k_stays109
theorem round109_reading : forward109.length = 19 /\ reverse110.length = 19 :=
  ⟨forward109_steps, reverse110_steps⟩
theorem round109_no_expansion : forward109.length = forward108.length := no_expansion109
/- Theorems 109.1-109.8 -/
theorem round109_thm1 : forall (s : List Bool) (i : Nat),
    pop109 (set109 s i) <= pop109 s + 1 := theorem109_1
theorem round109_thm2 : forall (L : List Rule109), certOK109 L = true ->
    4 <= L.length /\ 20 <= checkCost109 L := theorem109_2
theorem round109_thm3 : forall (L : List Rule109), certOK109 L = true ->
    Conclusion109 := theorem109_3
theorem round109_thm4 : Duality109 /\ allWeakOK109 = true /\
    perms109.length = 24 := theorem109_4
theorem round109_thm5 : reflection109P /\ nonidentifiability109P /\ probe109P :=
  theorem109_5
theorem round109_thm6 : Headline109 /\ coreAdvanceProp109 := theorem109_6
theorem round109_thm7 : M173_Law /\ M174_Law /\ distanceProp109 /\
    stepLedger71.length = 3000 /\ forward109.length = 19 /\
    reverse110.length = 19 /\ coreAdvanceProp109 /\
    (forall (L : List Rule109), certOK109 (weak109 L) = true -> Conclusion109) :=
  theorem109_7
theorem round109_thm8 :
    typedOK109 ⟨canon109, tableA109⟩ = true /\
    typedOK109 ⟨canon109, tableB109⟩ = true /\
    (⟨canon109, tableA109⟩ : TypedCert109) ≠
      (⟨canon109, tableB109⟩ : TypedCert109) /\
    certOK109 canon109 = true := theorem109_8
theorem round109_Z414 : Z414_CertificateCalculus := Z414_holds
theorem round109_Z415 : Z415_SoundnessAndCost := Z415_holds
theorem round109_Z416 : Z416_WeakeningDuality := Z416_holds
theorem round109_Z417 : Z417_InverseProblemFrontier := Z417_holds
theorem round109_frontier_compiles : Frontier109 := frontier109_compiles
theorem round109_probe : probe109P := probe109
theorem round109_soundness : forall (L : List Rule109),
    certOK109 L = true -> Conclusion109 := soundness109
theorem round109_length : forall (L : List Rule109),
    certOK109 L = true -> 4 <= L.length := cert_length109
theorem round109_cost : forall (L : List Rule109),
    certOK109 L = true -> 20 <= checkCost109 L := minCost109
theorem round109_duality : Duality109 := duality109
theorem round109_headline : Headline109 := headline109
theorem round109_reflection : reflection109P := reflection_tradeoff109
theorem round109_nonident : nonidentifiability109P := nonidentifiability109
theorem round109_confluence : allWeakOK109 = true /\ depOKcount109 = 1 :=
  ⟨weak_confluence109, depOKcount109_val⟩
theorem round109_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round109_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round109_headline_open (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round109
