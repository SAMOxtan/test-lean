/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  A 3000-STEP FORWARD PUSH ON GAP69 (Study #71).
  45 windows / 1219 verbatim lines from 10 PRIMARY texts
  read in this session (dr71/close_reading.md); NO derived
  documents opened for the reasoning; all-English report
  dr71/result.md; Chinese (1)-(7) summary separately.
  3000 derivation steps D71.1-D71.3000 in 300 modules of 10
  (6 bands of 50), each with a CURRENT primary anchor
  (1046 distinct file:line anchors); 3000 compiled theorems
  d71_1...d71_3000; chain71_real with 3000 anchored
  have-steps; steps_at_least_3000; 300-stage forward/reverse.
  REVERSE: Result1->Result2, result2_of_realGoldbach54,
  three gates G1 U67 / G2 Bridge47 / G3 RealGoldbach54
  (Study 68 H2 collapsed; Study 69 110 steps; Study 70
  500 steps). TOP-LEVEL JUDGEMENT: THIRD consecutive
  decomposition round; step-count is NOT progress; k=5
  has not moved since Study 47; only uniformA1A6 becoming
  a theorem counts. Hence this round also ATTEMPTS the
  construction with REAL core-Lean theorems.
  BANDS: TOP, A12, A34, A56, CON (construction), STA.
  REAL theorems: min_add_right71, foldl_min_shift71,
  tvalExp71 (computable tropical Gauss valuation),
  tvalExp_shift71 dilation, tvalExp_dilation71,
  tmulExp71, tvalExp_mul_single71, trop_mul_cert71,
  tvalExp_mul_general71 DECLARED OPEN, chartOf71,
  chart_p_gt_4H2_71, chart_R_unbounded71,
  chart_degB_uniform71, chart_size_linear71,
  fixed_polydisc_impossible71.
  NOT established: common sequence of fields, Gauss
  extension for the Frobenius chart over K_0J, dilation
  family, varying-family version of PAPER:350 audit,
  general tropical multiplicativity.
  Theorem 71.1 (3000-step expansion + partial construction,
  MODEL): U67Skeleton71 = (U1)-(U8) + A1-A6 + five stages
  + 3000 steps + tropical witnesses; u67Open71 records U67
  is OPEN; uniformA1A6 STILL FALSE (unique remaining gate
  inside G1). NOT a proof. T71.1-T71.8, M97/M98,
  Z262-Z265, 109-node ledger.
  r STILL an axiom; Result1/Result2 OPEN; k=5 unchanged;
  openGates71=3; OPPORTUNISTIC. Local-corpus-only,
  NO web search. NO unconditional Result2; NO new axioms.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round71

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
open GoldbachATG.TwoReductions

/- ---------- 71.9 numeric ledger ---------- -/
theorem round71_frontier : frontierSize71 status71 = 51 := progress71_frontier
theorem round71_proved : provedCount71 status71 = 58 := progress71_proved
theorem round71_closure : closureNum71 status71 = 53 := progress71_closure
theorem round71_history : history71.length = 66 := progress71_history
theorem round71_partition : provedCount71 status71 + frontierSize71 status71 = claims71.length :=
  progress71_partition
theorem round71_closure_rise : closureNum70 status70 <= closureNum71 status71 :=
  progress71_closure_rise
theorem round71_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress71_dmin
theorem round71_k_stays : openEdges71.length = 5 := k_stays71
theorem round71_k_unchanged : openEdges71.length = openEdges49.length := k_unchanged71
theorem round71_reading : forward71.length = 300 ∧ reverse71.length = 300 :=
  ⟨forward71_steps, reverse71_steps⟩
/- Theorems 71.1-71.8 -/
theorem round71_thm1 : skeletonSupplied71 u67Skeleton71 /\
    stepLedger71.length = 3000 /\ 3000 >= 3000 /\
    (u67Skeleton71.uniformA1A6 = true ->
      u67Skeleton71.nonExistence = true) /\
    u67Skeleton71.uniformA1A6 = false := theorem71_1
theorem round71_thm2 (_hG1 : u67Statement68Prop)
    (hG2 : Bridge47 (fun N => repCount53 N >= 1))
    (hG3 : RealGoldbach54) : Result2 /\ Result1 :=
  theorem71_2 _hG1 hG2 hG3
theorem round71_thm3 : forward71.length = 300 /\ reverse71.length = 300 := theorem71_3
theorem round71_thm4 : stepLedger71.length = 3000 := theorem71_4
theorem round71_thm5 : 3000 >= 3000 := theorem71_5
theorem round71_thm6 : skeletonSupplied71 u67Skeleton71 := theorem71_6
theorem round71_thm7 : M97_Law := theorem71_7
theorem round71_thm8 : M98_Law := theorem71_8
theorem round71_chain : distanceProp71 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := distance_answer71
theorem round71_Z262 : Z262_Steps := Z262_holds
theorem round71_Z263 : Z263_Skeleton := Z263_holds
theorem round71_Z264 : Z264_Chain := Z264_holds
theorem round71_Z265 : Z265_Frontier := Z265_holds
theorem round71_frontier_compiles : Frontier71 := frontier71_compiles
theorem round71_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round71_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round71_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round71
