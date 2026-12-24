/-
  Round107.lean — Deep Study 107 (Study #107, round file #95).

  TWENTY-SEVENTH method: ADDITIVE CHARGE-CHAIN VALUATION AND CHANNEL
  FACTORIZATION (ACCVCF). Attacks Study 106's SINGLE named residual gap
  directly, as its section 7 instructed: compiles ATG:4104-4116's
  (16.12) "Q poly (1+t)^{O(1)}" into an explicit recursive majorant
  and CHECKS by kernel counterexample whether B-uniformity survives
  the reduction (16.11). New derivation: (16.12) is FOUR additive
  charges t times B-free coefficients, all fixed before ATG:4085's
  "Fix a positive integer B and put t = ceil(J^B)", so the exponent is
  1 and B enters ONLY through the channel. 6 web_search calls (12
  targeted queries; no direct-conjecture-related keyword, no news) +
  11 full-text fetches (8+ succeeded, 3 failures recorded), fine-read
  from BODIES not abstracts; ATG paper details re-read verbatim.
  All-English dr107/result.md and dr107/fine_reading.md; Chinese
  (1)-(7) summary; TWO output products. NO new axioms, NO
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
import GoldbachATG.Gate105
import Rounds.Round104
import GoldbachATG.Gate106
import Rounds.Round105

import GoldbachATG.Gate107
import Rounds.Round106
namespace GoldbachATG.Rounds.Round107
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

/- ---------- 107.5 numeric ledger ---------- -/
theorem round107_frontier : frontierSize107 status107 = 51 := progress107_frontier
theorem round107_proved : provedCount107 status107 = 94 := progress107_proved
theorem round107_closure : closureNum107 status107 = 64 := progress107_closure
theorem round107_history : history107.length = 102 := progress107_history
theorem round107_partition : provedCount107 status107 + frontierSize107 status107 = claims107.length :=
  progress107_partition
theorem round107_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress106_dmin
theorem round107_k_stays : openEdges107.length = 5 := k_stays107
theorem round107_reading : forward107.length = 19 /\ reverse108.length = 19 :=
  ⟨forward107_steps, reverse108_steps⟩
theorem round107_no_expansion : forward107.length = forward106.length := no_expansion107
/- Theorems 107.1-107.8 -/
theorem round107_thm1 : forall (d : Charge107) (t : Nat),
    chain107 d t = t * slope107 d := theorem107_1
theorem round107_thm2 : forall (d : Charge107) (J B : Nat),
    chain107 d (channel107 J B) = slope107 d * channel107 J B := theorem107_2
theorem round107_thm3 : forall (d : Charge107) (P t : Nat),
    maj107 d P t <= majUpper107 d P t := theorem107_3
theorem round107_thm4 : GapRelocation107 := theorem107_4
theorem round107_thm5 : forall (d e : Charge107) (t : Nat),
    slope107 e < slope107 d -> 1 <= t -> chain107 e t < chain107 d t :=
  theorem107_5
theorem round107_thm6 :
    (forall (d : Charge107) (a b : Nat),
      chain107 d (a + b) = chain107 d a + chain107 d b) /\
    (forall (d : Charge107) (t : Nat),
      chain107 d t = chA107 d t + chB107 d t + chC107 d t + chD107 d t) /\
    (forall (d : Charge107) (t : Nat),
      chain107 d (t + 1) = chain107 d t + slope107 d) := theorem107_6
theorem round107_thm7 :
    exponentZero107P /\ badSlope107P /\
    converseJ1_107P /\ slopeOnly107P /\
    chargeNec107P /\ probeChannel107P /\ probeBits107P := theorem107_7
theorem round107_thm8 : M169_Law /\ M170_Law /\ distanceProp107 /\
    stepLedger71.length = 3000 /\
    forward107.length = 19 /\ reverse108.length = 19 /\
    coreAdvanceProp107 /\ GapRelocation107 := theorem107_8
theorem round107_Z406 : Z406_ChargeChain := Z406_holds
theorem round107_Z407 : Z407_ChannelFactorization := Z407_holds
theorem round107_Z408 : Z408_SharpnessAndNecessity := Z408_holds
theorem round107_Z409 : Z409_GapRelocationFrontier := Z409_holds
theorem round107_frontier_compiles : Frontier107 := frontier107_compiles
theorem round107_probe_channel :
    channel107 2 0 = 1 /\ channel107 2 1 = 2 /\
    channel107 2 2 = 4 /\ channel107 2 3 = 8 /\
    channel107 3 2 = 9 /\ channel107 1 5 = 1 /\
    chain107 (⟨1, 1, 1, 1⟩ : Charge107) 3 = 12 /\
    slope107 (⟨1, 1, 1, 1⟩ : Charge107) = 4 := probe107_channel
theorem round107_probe_bits :
    bits107 0 = 0 /\ bits107 1 = 0 /\ bits107 2 = 1 /\
    bits107 3 = 1 /\ bits107 4 = 2 /\ bits107 8 = 3 := probe107_bits
theorem round107_gap : GapRelocation107 := gap_relocation107
theorem round107_no_new_dep (d : Charge107) (P J B1 B2 : Nat)
    (h : channel107 J B1 = channel107 J B2) :
    maj107 d P (channel107 J B1) = maj107 d P (channel107 J B2) :=
  no_new_dependence_maj107 d P J B1 B2 h
theorem round107_sharp : converseJ1_107P := converse_fails_at_J1_107
theorem round107_upper_mono (d : Charge107) (P t t' : Nat) (h : t <= t') :
    majUpper107 d P t <= majUpper107 d P t' := majUpper107_mono_t d P t t' h
theorem round107_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round107_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round107_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round107
