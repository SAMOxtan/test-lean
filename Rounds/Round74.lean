/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  CONTINUING THE PROOF (Study #74). NOT a step-count
  expansion. Directly attacks two named obstructions:
  coefficient-bearing tropical multiplicativity with
  explicit cancellation safety, and the seven-step
  himpl route compressed into ONE compiled conditional.
  8 windows / 169 verbatim lines from 5 PRIMARY texts
  printed in this session (dr74/close_reading.md); NO
  derived docs opened for reasoning; all-English report
  dr74/result.md; Chinese (1)-(7) summary separately.
  Local corpus only, NO web search this round; the 8
  methodological inputs of Study 73 inherited as
  [inference] license, not re-queried.
  Primary anchor SAC:696-698 verbatim: "Indeed in a
  product the lexicographically first minimizing exponent
  of each factor gives, at their sum, the unique
  minimizing pair with that sum. Thus valuations add
  under multiplication. Each calculation uses only
  finitely many indeterminates."
  REAL core-Lean theorems: min71_le_left74,
  min71_le_right74, map_wval_append74,
  wval_cons_nonempty74, wval_app74, map_wval_add74,
  wval_map_add74, wmap_ne_nil74, wmul_ne_nil74,
  wval_mul74 (coefficient-bearing min-plus Gauss
  multiplicativity PROVED UNCONDITIONALLY, generalizing
  tvalExp_mul_general72 where val(a_e)=0), pairs74,
  cancelSafe74, unique_min_pair_of_cancel_safe74,
  gauss_add_under_mul74 (SAC:698 Nat shadow),
  chartModel74, chart_single_model74,
  chart_degB_uniform_bound74, UniformityChain74,
  uniformity_chain74, himpl_route_shadow74,
  geometric_family_route74.
  K73.1 the ten certificate fields licensed by ONE
  geometric hypothesis; this round supplies a compiled
  CONDITIONAL for the seven-step himpl route and closes
  the coefficient-bearing multiplicativity gap up to
  an explicit computable cancellation-safety predicate.
  HONEST: cancellation safety NOT proved for the actual
  Frobenius chart; himpl NOT proved; U67 OPEN; GAP69
  OPEN; Result1/Result2 OPEN; conjecture NOT refuted;
  NO proof claimed; r axiom; corpus granted; Nat
  shadows NOT analytic theorems; certificate fields
  and himpl remain [inference]; CI proves consistency
  only. k=5 unchanged; openGates74=3; OPPORTUNISTIC
  by the ledger rule with genuine theorem-level advance.
  T74.1-T74.8, M103/M104, Z274-Z277, chain74_real 74
  anchored have-steps, 112-node ledger.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round74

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
open GoldbachATG.TwoReductions

/- ---------- 74.9 numeric ledger ---------- -/
theorem round74_frontier : frontierSize74 status74 = 51 := progress74_frontier
theorem round74_proved : provedCount74 status74 = 61 := progress74_proved
theorem round74_closure : closureNum74 status74 = 54 := progress74_closure
theorem round74_history : history74.length = 69 := progress74_history
theorem round74_partition : provedCount74 status74 + frontierSize74 status74 = claims74.length :=
  progress74_partition
theorem round74_closure_flat : closureNum73 status73 = closureNum74 status74 := progress74_closure_flat
theorem round74_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress74_dmin
theorem round74_k_stays : openEdges74.length = 5 := k_stays74
theorem round74_reading : forward74.length = 9 ∧ reverse74.length = 9 :=
  ⟨forward74_steps, reverse74_steps⟩
/- Theorems 74.1-74.8 -/
theorem round74_thm1 (t : Nat) (p : Nat × Nat) (ps Q : List (Nat × Nat))
    (hQ : Q ≠ []) :
    wval74 t (wmul74 (p :: ps) Q) = wval74 t (p :: ps) + wval74 t Q :=
  theorem74_1 t p ps Q hQ
theorem round74_thm2 (f : Nat -> Nat) (base : List Nat)
    (hc : UniformityChain74 f base) : exists C, forall j, f j <= C :=
  theorem74_2 f base hc
theorem round74_thm3 : chartOf71 7 = chartModel74 0 7 := theorem74_3
theorem round74_thm4 : forward74.length = 9 /\ reverse74.length = 9 := theorem74_4
theorem round74_thm5 : coreAdvanceProp74 := theorem74_5
theorem round74_thm6 : M103_Law := theorem74_6
theorem round74_thm7 : M104_Law := theorem74_7
theorem round74_thm8 : distanceProp74 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem74_8
theorem round74_Z274 : Z274_Multiplicativity := Z274_holds
theorem round74_Z275 : Z275_Route := Z275_holds
theorem round74_Z276 : Z276_Chain := Z276_holds
theorem round74_Z277 : Z277_Frontier := Z277_holds
theorem round74_frontier_compiles : Frontier74 := frontier74_compiles
theorem round74_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round74_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round74_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round74
