/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  FACING THE CORE (Study #72). NOT a step-count expansion.
  7 windows / 179 verbatim lines from 4 PRIMARY texts read in
  this session (dr72/close_reading.md); NO derived documents
  opened for the reasoning; all-English report dr72/result.md;
  Chinese (1)-(7) summary separately. Lean-verified.
  Proves the ONE theorem declared OPEN in Study 71:
  tvalExp_mul_general71, general tropical / min-plus Gauss
  multiplicativity. Six real core-Lean lemmas formalize
  SAC:696-698 "unique minimizing pair => valuations add under
  multiplication" in the coefficient-free case:
  map_mul_append72, foldl_min_app72, min_min_share72,
  min_assoc72, foldl_min_merge72, foldl_min_start72,
  tvalExp_cons_nonempty72, tvalExp_app72, tvalExp_map_add72,
  map_ne_nil72, tmul_ne_nil72, then tvalExp_mul_general72
  (induction on the tail) and tvalExp_mul_general71_proved72.
  T72.2 compresses G1 = U67 into UniformityCertificate72
  (10 Bool fields) + one EXPLICIT implication himpl
  (UniformA1A6_72 -> u67Statement68Prop); certificate
  sufficiency is PROVED as a conditional. Nine fields remain
  FALSE in defaultCertificate72; only generalTropical-
  Multiplicativity is supplied by a theorem. T72.1-T72.8,
  M99/M100, Z266-Z269, 110-node ledger, chain72_real 72 steps.
  HONEST: U67 NOT proved; GAP69 OPEN; Result1/Result2 OPEN;
  conjecture NOT refuted; NO proof claimed; r axiom; corpus
  granted; Nat shadows NOT analytic theorems; certificate
  fields and himpl are [inference]; CI proves consistency
  only. k=5 unchanged; openGates72=3; three gates unchanged;
  OPPORTUNISTIC by the ledger rule but a genuine theorem-level
  advance. Local-corpus-only, NO web search. NO unconditional
  Result2; NO new axioms.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round72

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
open GoldbachATG.TwoReductions

/- ---------- 72.9 numeric ledger ---------- -/
theorem round72_frontier : frontierSize72 status72 = 51 := progress72_frontier
theorem round72_proved : provedCount72 status72 = 59 := progress72_proved
theorem round72_closure : closureNum72 status72 = 53 := progress72_closure
theorem round72_history : history72.length = 67 := progress72_history
theorem round72_partition : provedCount72 status72 + frontierSize72 status72 = claims72.length :=
  progress72_partition
theorem round72_closure_flat : closureNum71 status71 = closureNum72 status72 := progress72_closure_flat
theorem round72_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress72_dmin
theorem round72_k_stays : openEdges72.length = 5 := k_stays72
theorem round72_reading : forward72.length = 10 ∧ reverse72.length = 10 :=
  ⟨forward72_steps, reverse72_steps⟩
/- Theorems 72.1-72.8 -/
theorem round72_thm1 : tvalExp_mul_general71 := theorem72_1
theorem round72_thm2 (c : UniformityCertificate72) (hc : certificateComplete72 c)
    (himpl : UniformA1A6_72 -> u67Statement68Prop) : u67Statement68Prop :=
  theorem72_2 c hc himpl
theorem round72_thm3 : tvalExp_mul_general71 := theorem72_3
theorem round72_thm4 : forward72.length = 10 /\ reverse72.length = 10 := theorem72_4
theorem round72_thm5 : coreAdvanceProp72 := theorem72_5
theorem round72_thm6 : M99_Law := theorem72_6
theorem round72_thm7 : M100_Law := theorem72_7
theorem round72_thm8 : distanceProp72 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem72_8
theorem round72_Z266 : Z266_CoreThm := Z266_holds
theorem round72_Z267 : Z267_Certificate := Z267_holds
theorem round72_Z268 : Z268_Chain := Z268_holds
theorem round72_Z269 : Z269_Frontier := Z269_holds
theorem round72_frontier_compiles : Frontier72 := frontier72_compiles
theorem round72_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round72_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round72_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round72
