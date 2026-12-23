/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  THE CORPUS EXPONENT DICTIONARY, THE OVERLOADED CONSTANT
  c, AND AN EXPLICIT EFFECTIVE (B0,C2) RECIPE (Study #78).
  Method changes AGAIN (do NOT think in fixed grooves):
  instead of compiling another proof inequality chain, this
  round EXECUTES Study 77's declared open item (link r,N to
  J; determine the constants) by close-reading the Section
  17 parameter dictionary, and audits a NOMENCLATURE HAZARD
  (the letter c) that every previous round used loosely.
  11 windows / 255 verbatim lines from 3 PRIMARY texts
  printed in THIS session (dr78/close_reading.md);
  all-English dr78/result.md; Chinese (1)-(7) summary
  separate; NO derived doc opened for reasoning; PAPER
  notice block filtered; local corpus only, NO web search,
  NO conjecture-related keyword.
  KEY ANCHORS: ATG:4217 "Set s = J^epsilon for a fixed
  epsilon>0"; ATG:4218 "There are at most s^5 outputs";
  ATG:4224 "(17.2) ... eta^2 = s^-50/N"; ATG:4230-4231
  "The number of steps and the logarithms of the dimensions
  are bounded by fixed polynomials in the parameter J";
  ATG:4236 degree r+2 / 2^{(r+1)N} paths; ATG:4260
  "There is a constant c>0 depending only on M"; ATG:4262
  "(17.3) ... nD >= N/s"; ATG:4268 "g = s^-52";
  ATG:4270 "any fixed 0<c<1"; ATG:4358 "(17.6) w-L >>
  eta^2 nD >= s^-51"; ATG:4392 "w - s^-52"; ATG:4508
  "integer polynomials ... at every assignment"; ATG:4511
  "O((r+1)(N+1)). Neither Laurent parameter enters this
  family"; ATG:4050 "for a small fixed c>0"; ATG:4064
  "log Q <= poly"; ATG:4077 "QJC bits"; ATG:4165
  "2^{-QJC + Q*poly*(1+t)^{O(1)}}".
  SELF-CORRECTION: Study 77 declared "r,N NOT linked to J,
  so c,d,e remain undetermined"; that came from reading
  only ATG:4502-4511 in isolation. ATG:4217-4218 give
  r <= s^5 = J^{5eps}; ATG:4230-4231 give N <= J^{n0};
  coefficient-log O((r+1)(N+1)) <= J^{5eps+n0+O(1)}, so
  lambda = 5eps+n0+1 (Nat shadow, O(1) slack absorbed)
  is a CORPUS CONSTANT. DERIVED SAFETY MARGIN: eta^2=s^-50/N
  times nD>=N/s gives s^-51, so (17.6)'s 51 is 50+1 and
  g=s^-52 = s^-51/s is the saving divided by ONE power of
  s; c'=52eps is tied to the SAME eps as r and eta^2.
  EXPLICIT RECIPE: B0=57eps+n0+2, C2(B)=kB+q0+p0+2;
  effective_recipe78 proves gap_wins78, exponentBudget76,
  dominanceShadow76 AND no_common_C77 simultaneously, so
  the Study 77 quantifier order survives specialization.
  NOMENCLATURE: four distinct constants named c (Lemma
  17.1's small c in (0,1), Lemma 16.6's small fixed c,
  Study 77's loss exponent, Study 76's coefficient of B);
  no_identification78 proves small ones <1 and exponent
  ones >=1, so identifying them is a TYPE error.
  FLATTENING: 2JC reads superpolynomially (Study 77's
  internal-consistency verdict) while QJC reads as the
  PRODUCT Q J^C by ATG:4165 telescoping;
  flattening_not_uniform78 proves the readings differ.
  HONEST: exact O(1) constants inside poly NOT recovered;
  ONE corpus polynomial family per place/per J NOT verified;
  2JC verdict NOT a typeset recovery; himpl NOT proved;
  U67 OPEN; GAP69 OPEN; Result1/Result2 OPEN; conjecture
  NOT refuted; NO proof claimed; r axiom; corpus granted;
  Nat shadows NOT analytic theorems; certificate fields
  and himpl remain [inference]; CI proves consistency
  only; k=5 unchanged; openGates78=3; OPPORTUNISTIC by
  the ledger rule with genuine self-correction, nomenclature
  audit and effective recipe.
  T78.1-T78.8, M111/M112, Z290-Z293, chain78_real 78
  anchored have-steps, 116-node ledger.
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
import GoldbachATG.Gate77
import GoldbachATG.Gate78
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round78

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
open GoldbachATG.TwoReductions

/- ---------- 78.9 numeric ledger ---------- -/
theorem round78_frontier : frontierSize78 status78 = 51 := progress78_frontier
theorem round78_proved : provedCount78 status78 = 65 := progress78_proved
theorem round78_closure : closureNum78 status78 = 56 := progress78_closure
theorem round78_history : history78.length = 73 := progress78_history
theorem round78_partition : provedCount78 status78 + frontierSize78 status78 = claims78.length :=
  progress78_partition
theorem round78_closure_rise : closureNum77 status77 < closureNum78 status78 :=
  progress78_closure_rise
theorem round78_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress78_dmin
theorem round78_k_stays : openEdges78.length = 5 := k_stays78
theorem round78_reading : forward78.length = 13 /\ reverse78.length = 13 :=
  ⟨forward78_steps, reverse78_steps⟩
/- Theorems 78.1-78.8 -/
theorem round78_thm1 (eps : Nat) : expEta78 eps + expS78 eps = expSaving78 eps :=
  theorem78_1 eps
theorem round78_thm2 (eps : Nat) : expGap78 eps = expSaving78 eps + expS78 eps :=
  theorem78_2 eps
theorem round78_thm3 (eps n0 : Nat) : expLoss78 eps n0 + expGap78 eps < b0_78 eps n0 :=
  theorem78_3 eps n0
theorem round78_thm4 : forward78.length = 13 /\ reverse78.length = 13 := theorem78_4
theorem round78_thm5 : coreAdvanceProp78 := theorem78_5
theorem round78_thm6 : M111_Law := theorem78_6
theorem round78_thm7 : M112_Law := theorem78_7
theorem round78_thm8 : distanceProp78 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem78_8
theorem round78_Z290 : Z290_Dictionary := Z290_holds
theorem round78_Z291 : Z291_Margin := Z291_holds
theorem round78_Z292 : Z292_Chain := Z292_holds
theorem round78_Z293 : Z293_Frontier := Z293_holds
theorem round78_frontier_compiles : Frontier78 := frontier78_compiles
theorem round78_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round78_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round78_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round78
