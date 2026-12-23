/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  UNIFORM BOUNDS, NOT ONE POLYNOMIAL FAMILY: A FINITE-
  CONJUNCTION THEOREM AND THE CLOSED LOSS BUDGET (Study
  #79). Method changes AGAIN (do NOT think in fixed
  grooves): instead of a statement decomposition (76),
  a compiled inequality chain (77), or an exponent
  dictionary (78), this round ATTEMPTS TO FALSIFY its
  own previous claim (Study 77's "definitional
  uniformity: ONE polynomial family per place/per J");
  finding it over-stated, it replaces it with the exact
  uniform-BOUND requirement, then proves a genuine
  finite-conjunction / finite-maximum theorem by
  INDUCTION OVER LISTS (not decide). 12 windows / 218
  verbatim lines from 3 PRIMARY texts printed in THIS
  session (dr79/close_reading.md); all-English
  dr79/result.md; Chinese (1)-(7) summary separate;
  NO derived doc opened for reasoning; PAPER notice
  block filtered; local corpus only, NO web search,
  NO conjecture-related keyword.
  KEY ANCHORS: ATG:3685 "Write poly for a quantity
  bounded by a polynomial in J"; ATG:3762
  "P(Phi(z'))<=u for every complex assignment z'";
  ATG:3763-3766 degrees/coefficient norms bounded by
  poly, "These size bounds are uniform over all
  certificates in one application. The bound on
  parameter sizes concerns the given assignment z
  alone"; ATG:3790 "log m <= tg/100+poly+O(log t)";
  ATG:3832 "Every evaluation still uses the same
  polynomial families" (LOCAL to Lemma 16.2's proof);
  ATG:3841 "tw-47tg/100+poly+O(log t), with the
  polynomial independent of B"; ATG:4037-4038 "The set
  of complex points where the smaller certificate bound
  holds may depend on the desired precision";
  ATG:4079 "The subset may depend on C, while the
  polynomials Fv, the gap g and all certificate bounds
  are independent of C"; ATG:4160 "The logarithm of the
  total number of terms is poly+O(log t) since
  |Sigma|<=r, log r<=poly, and log P<=poly";
  ATG:4168-4170 "The bounds independent of C include
  those on degrees, coefficient norms and sizes ...
  Thus the certificate bounds in Lemma 16.2 are
  independent of B"; ATG:4508/4511 degree 2r+2,
  O((r+1)(N+1)), "Neither Laurent parameter enters
  this family".
  SELF-CORRECTION BY ATTEMPTED FALSIFICATION: Study 77
  concluded ONE polynomial family per application and
  Study 78's next item was to verify ONE family per
  place/per J. The verbatim text says otherwise: Def
  16.1's certificate is a PAIR (Phi,z) attached to ONE
  tensor; what is uniform are SCALAR size bounds and the
  single bound u=w-g, NOT Phi. Phi and the subset are
  explicitly allowed to vary by ATG:4037-4038, 4079,
  4058-4060; ATG:3832 is LOCAL.
  uniform_bound_not_one_family79 proves two distinct
  family tags can share one bound, so "uniform bound"
  does NOT imply "one family". CORRECTED REQUIREMENT
  UniformBound79: one scalar u + uniform scalar size
  bounds; subset and Phi may vary.
  FINITE-CONJUNCTION THEOREM (REAL induction):
  listMax79, listMax_mem79, listMax_bound79,
  finite_conjunction79 reduce uniformity to ONE
  inequality on the maximum. logCount79(p,B)=p+B
  shadows "poly+O(log t)" with O(log t)=O(B log J).
  UNIFORM CAP vs GROWING BUDGET: uniform_vs_growing79
  proves a uniform cap DOES admit a common witness
  while no_common_C77 forbids one for a growing
  budget; hence Study 76/78's negative theorems must
  NOT be read as "uniformity is impossible".
  CLOSED LOSS BUDGET: O(log t) with t=ceil(J^B) is
  logarithmic in J, J-exponent 0 (expOLogT79 B = 0);
  loss_budget_closed79 and budget_closed_at_B079 show
  the ENTIRE loss exponent is lambda=5eps+n0+1,
  independent of B; with effective_recipe78 the whole
  exponent budget of the himpl proof skeleton is
  explicit and closed.
  HONEST: closes the EXPONENT budget only; himpl NOT
  proved; corrected uniform-bound requirement NOT
  verified for the corpus family; analytic family per
  place/per J NOT constructed; exact O(1) constants
  inside poly NOT recovered; 2JC verdict NOT a typeset
  recovery; U67 OPEN; GAP69 OPEN; Result1/Result2 OPEN;
  conjecture NOT refuted; NO proof claimed; r axiom;
  corpus granted; Nat shadows NOT analytic theorems;
  certificate fields and himpl remain [inference];
  CI proves consistency only; k=5 unchanged;
  openGates79=3; OPPORTUNISTIC by the ledger rule with
  genuine falsification-driven self-correction,
  induction theorem and closed exponent budget.
  T79.1-T79.8, M113/M114, Z294-Z297, chain79_real 79
  anchored have-steps, 117-node ledger.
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
import GoldbachATG.Gate79
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round79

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
open GoldbachATG.TwoReductions

/- ---------- 79.9 numeric ledger ---------- -/
theorem round79_frontier : frontierSize79 status79 = 51 := progress79_frontier
theorem round79_proved : provedCount79 status79 = 66 := progress79_proved
theorem round79_closure : closureNum79 status79 = 56 := progress79_closure
theorem round79_history : history79.length = 74 := progress79_history
theorem round79_partition : provedCount79 status79 + frontierSize79 status79 = claims79.length :=
  progress79_partition
theorem round79_closure_flat : closureNum78 status78 = closureNum79 status79 :=
  progress79_closure_flat
theorem round79_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress79_dmin
theorem round79_k_stays : openEdges79.length = 5 := k_stays79
theorem round79_reading : forward79.length = 14 /\ reverse79.length = 14 :=
  ⟨forward79_steps, reverse79_steps⟩
/- Theorems 79.1-79.8 -/
theorem round79_thm1 (u : Nat) (l : List Nat)
    (h : forall a, a ∈ l -> a <= u) : listMax79 l <= u /\ (forall a, a ∈ l -> a <= listMax79 l) :=
  theorem79_1 u l h
theorem round79_thm2 :
    (exists a b : FamilyTag79, a != b /\ boundOfTag79 a = boundOfTag79 b) := theorem79_2
theorem round79_thm3 (eps n0 B : Nat) :
    expLoss78 eps n0 + expOLogT79 B = expLoss78 eps n0 := theorem79_3 eps n0 B
theorem round79_thm4 : forward79.length = 14 /\ reverse79.length = 14 := theorem79_4
theorem round79_thm5 : coreAdvanceProp79 := theorem79_5
theorem round79_thm6 : M113_Law := theorem79_6
theorem round79_thm7 : M114_Law := theorem79_7
theorem round79_thm8 : distanceProp79 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem79_8
theorem round79_Z294 : Z294_Ledger := Z294_holds
theorem round79_Z295 : Z295_Correction := Z295_holds
theorem round79_Z296 : Z296_Chain := Z296_holds
theorem round79_Z297 : Z297_Frontier := Z297_holds
theorem round79_frontier_compiles : Frontier79 := frontier79_compiles
theorem round79_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round79_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round79_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round79
