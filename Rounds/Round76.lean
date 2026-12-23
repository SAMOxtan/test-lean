/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  OPENING THE HIMPL BLACK BOX; SELF-CORRECTION, NOT A
  STEP-COUNT EXPANSION (Study #76). Every round since
  Study 73 carried himpl as an opaque parameter; this
  round reads ATG:4062-4079 verbatim and decomposes it
  into (i)(ii)(iii). 8 windows / 205 verbatim lines from
  3 PRIMARY texts printed in THIS session
  (dr76/close_reading.md); all-English dr76/result.md;
  Chinese (1)-(7) summary separate; NO derived doc
  opened for reasoning; PAPER notice block filtered;
  local corpus only, NO web search, NO conjecture keyword.
  KEY ANCHORS: ATG:4074 arbitrarily large fixed C /
  sufficiently large J depending on C; ATG:4079 "The
  subset may depend on C, while the polynomials Fv,
  the gap g and all certificate bounds are independent
  of C"; ATG:4085 t=ceil(J^B); ATG:4109 (16.12);
  ATG:4165 error exponent; ATG:4167 "For each fixed B
  choose C large enough".
  REAL compiled theorems: atg_pattern_holds76,
  no_common_subset76 (genuine separation: forall-C-exists
  does NOT imply a common C-independent object),
  common_ultrafilter_not_required76, effective_C76,
  C_linear_in_B76, dominance_shadow76,
  no_sequence_of_tensors76, himpl_from_decomposition76,
  u67_of_decomposition76, cor168_cut_route76,
  cor169_line_route76, license_update76.
  CONSEQUENCE: Study 75's two hardest hypotheses were
  commonUltrafilter and weakBoundGiven. The verbatim text
  shows commonUltrafilter is NOT required (subset may
  depend on C, so a C-independent object is STRICTLY
  STRONGER than the theorem needs), and the effective
  exponent is LINEAR in B (C >= cB+d+e+1), NOT
  ineffective. Correct hypothesis: CUniformPolynomials76.
  ROUTE CHANGE: Cor 16.8 replaces the whole-plane
  supremum by log rank across a fixed cut "without the
  flat theorem"; Cor 16.9 reduces geometry to product/sum
  rules, width normalization and a modular spectral line
  with 1 <= Delta(S) <= 3; GeometricFamily73 OVER-SPECIFIED.
  HONEST: CUniformPolynomials76 NOT proved for the real
  family; constants c,d,e NOT determined; EGA-IV MO page
  STILL robots-blocked; himpl NOT proved; U67 OPEN;
  GAP69 OPEN; Result1/Result2 OPEN; conjecture NOT
  refuted; NO proof claimed; r axiom; corpus granted;
  Nat shadows NOT analytic theorems; certificate fields
  and himpl remain [inference]; CI proves consistency
  only; k=5 unchanged; openGates76=3; OPPORTUNISTIC by
  the ledger rule with genuine correction + route change.
  T76.1-T76.8, M107/M108, Z282-Z285, chain76_real 76
  anchored have-steps, 114-node ledger.
  NO unconditional Result2; NO new axioms.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round76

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
open GoldbachATG.TwoReductions

/- ---------- 76.9 numeric ledger ---------- -/
theorem round76_frontier : frontierSize76 status76 = 51 := progress76_frontier
theorem round76_proved : provedCount76 status76 = 63 := progress76_proved
theorem round76_closure : closureNum76 status76 = 55 := progress76_closure
theorem round76_history : history76.length = 71 := progress76_history
theorem round76_partition : provedCount76 status76 + frontierSize76 status76 = claims76.length :=
  progress76_partition
theorem round76_closure_rise : closureNum75 status75 < closureNum76 status76 :=
  progress76_closure_rise
theorem round76_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress76_dmin
theorem round76_k_stays : openEdges76.length = 5 := k_stays76
theorem round76_reading : forward76.length = 11 /\ reverse76.length = 11 :=
  ⟨forward76_steps, reverse76_steps⟩
/- Theorems 76.1-76.8 -/
theorem round76_thm1 : (forall C, exists J, subset76 C J) /\
    (not (exists J, forall C, subset76 C J)) := theorem76_1
theorem round76_thm2 (c d e B : Nat) :
    exponentBudget76 c d e B (c * B + d + e + 1) = true := theorem76_2 c d e B
theorem round76_thm3 (Q J c d e B : Nat) (hQ : Q > 0) (hJ : 2 <= J) :
    dominanceShadow76 Q J (c * B + d + e + 1) c d e B = true :=
  theorem76_3 Q J c d e B hQ hJ
theorem round76_thm4 : forward76.length = 11 /\ reverse76.length = 11 := theorem76_4
theorem round76_thm5 : coreAdvanceProp76 := theorem76_5
theorem round76_thm6 : M107_Law := theorem76_6
theorem round76_thm7 : M108_Law := theorem76_7
theorem round76_thm8 : distanceProp76 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem76_8
theorem round76_Z282 : Z282_Pattern := Z282_holds
theorem round76_Z283 : Z283_Separation := Z283_holds
theorem round76_Z284 : Z284_Chain := Z284_holds
theorem round76_Z285 : Z285_Frontier := Z285_holds
theorem round76_frontier_compiles : Frontier76 := frontier76_compiles
theorem round76_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round76_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round76_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round76
