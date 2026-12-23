/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  CLOSE-READING THE PAPERS, NOT THEIR TITLES (Study #75).
  SOURCE-AUDIT ROUND. 15 full-text fetches (18 calls) of the actual
  papers/notes/docs surfaced in Study 73; exact hypotheses,
  conclusions, constants, proof skeletons and limitations
  extracted per source into dr75/result.md; NO derived doc
  opened for the reasoning in the derivation section;
  local anchor table dr74/close_reading.md kept; NO
  conjecture-related keyword used. 2 full texts persisted
  and their sections extracted with a tool.
  HONEST FETCH LEDGER: 15 close-read in full; MathOverflow
  231661 BLOCKED by robots.txt; Cambridge Height Functions
  PDF FETCH-FAILED; alphaxiv 2611.34664 ABSTRACT-LEVEL only.
  CORRECTION: Study 73 licensed ten certificate fields from
  eight inputs by [inference]; close reading shows the
  licence was too generous in four places and too vague in
  three. RefinedLicense75 records the exact extra hypotheses.
  **THE BORROWED LEMMA**: Witt-vector Lemma 2.3 already
  contains the exact argument SAC:696-698 needs ("Choose
  the minimal indices achieving the maxima ... achieved ONLY
  by the pair ... Since beta is multiplicative"); Lemma 2.4
  gives the generator change / t'-Gauss seminorm. So the
  cancellation-safety argument is BORROWED, not invented:
  Theorem 75.1 sac698_via_witt75 reuses
  gauss_add_under_mul74 as the max/min dual of Lemma 2.3.
  Theorem 75.2 license_downgrade75: 2 exact / 4 analogy /
  2 blocked / 2 unverified certificate fields; Theorem 75.3
  audit_summary75 (15 entries, 12 exactTransfer verdicts).
  Specific corrections: Regev Thm 1 is lambda_1 lambda_n <= n,
  NOT mu lambda_1 <= n/2; the improved constant
  (0.1275+o(1)) n keeps an o(1) that (16.12) cannot drop;
  Yomdin Thm 1.3 needs omega_d(Z)>0; TauCeti requires r a
  UNIT of Gamma0 (spectral path is ANALOGY); the Siegel-lemma
  "surprising example" is ONE example while the same paper
  proves a Delta_K power is NECESSARY, so that licence is
  BLOCKED and adelicHeight_smul_of_mul_eq_one (C*A=1) is the
  real basis; Ben Yaacov Thm 9 gives ONE tensor product of
  TWO extensions, NOT commonSequenceOfFields (commonUltrafilter
  appears in NO paper); Prop 2.14 needs weak bound b as INPUT;
  compactness gives existence only.
  HONEST: this is a CORRECTION round, no forward claim on
  U67; himpl NOT proved; GeometricFamily73 is a research
  programme not a near-theorem; U67 OPEN; GAP69 OPEN;
  Result1/Result2 OPEN; conjecture NOT refuted; NO proof
  claimed; r axiom; corpus granted; Nat shadows NOT analytic
  theorems; certificate fields and himpl remain [inference];
  CI proves consistency only; k=5 unchanged; openGates75=3;
  OPPORTUNISTIC by the ledger rule. T75.1-T75.8, M105/M106,
  Z278-Z281, chain75_real 75 anchored have-steps,
  113-node ledger. NO unconditional Result2; NO new axioms.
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
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round75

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
open GoldbachATG.TwoReductions

/- ---------- 75.9 numeric ledger ---------- -/
theorem round75_frontier : frontierSize75 status75 = 51 := progress75_frontier
theorem round75_proved : provedCount75 status75 = 62 := progress75_proved
theorem round75_closure : closureNum75 status75 = 54 := progress75_closure
theorem round75_history : history75.length = 70 := progress75_history
theorem round75_partition : provedCount75 status75 + frontierSize75 status75 = claims75.length :=
  progress75_partition
theorem round75_closure_flat : closureNum74 status74 = closureNum75 status75 := progress75_closure_flat
theorem round75_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progress75_dmin
theorem round75_k_stays : openEdges75.length = 5 := k_stays75
theorem round75_reading : forward75.length = 10 ∧ reverse75.length = 10 :=
  ⟨forward75_steps, reverse75_steps⟩
/- Theorems 75.1-75.8 -/
theorem round75_thm1 (t : Nat) (p : Nat × Nat) (ps Q : List (Nat × Nat))
    (hQ : Q ≠ []) (hcs : cancelSafe74 t (p :: ps) Q = true) :
    wval74 t (wmul74 (p :: ps) Q) = wval74 t (p :: ps) + wval74 t Q /\
    ((pairs74 (p :: ps) Q).filter
      (fun z => t * (z.1.1 + z.2.1) + (z.1.2 + z.2.2) =
        wval74 t (wmul74 (p :: ps) Q))).length = 1 :=
  theorem75_1 t p ps Q hQ hcs
theorem round75_thm2 : fieldVerdicts75.length = 10 /\
    refinedLicense75.commonUltrafilter = false /\
    refinedLicense75.weakBoundGiven = false := theorem75_2
theorem round75_thm3 : auditEntries75.length = 15 /\
    (auditEntries75.filter (fun e => e.verdict = Transfer75.exactTransfer)).length = 12 :=
  theorem75_3
theorem round75_thm4 : forward75.length = 10 /\ reverse75.length = 10 := theorem75_4
theorem round75_thm5 : coreAdvanceProp75 := theorem75_5
theorem round75_thm6 : M105_Law := theorem75_6
theorem round75_thm7 : M106_Law := theorem75_7
theorem round75_thm8 : distanceProp75 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem75_8
theorem round75_Z278 : Z278_Audit := Z278_holds
theorem round75_Z279 : Z279_License := Z279_holds
theorem round75_Z280 : Z280_Chain := Z280_holds
theorem round75_Z281 : Z281_Frontier := Z281_holds
theorem round75_frontier_compiles : Frontier75 := frontier75_compiles
theorem round75_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round75_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round75_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round75
