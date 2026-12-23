/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  THE ENCODING OBLIGATION IS TWO-HALF, AND EFFECTIVE c
  IS DOMINANCE, NOT CONSTANCY (Study #82). Method change
  AGAIN (no fixed grooves): PROOF-INTERNAL, NO web search,
  local PRIMARY texts only; verbatim quantifier-shape
  analysis (dr82/fine_reading.md V1-V7); all-English
  dr82/result.md; Chinese (1)-(7) summary separate; TWO
  output products.
  NON-ASSUMPTION: the Study-81 notice rewrite SHIFTED the
  paper's body line numbers; current tags chart PAPER:344,
  prime choice PAPER:350-351, polydisc PAPER:356,
  radius-free PAPER:358; old tags NOT reused.
  THE EXCLUSION IS NOT A SINGLE DENEF-PAS SENTENCE:
  ATG:4065 "There is no sequence of tensors T over K" -
  T is over the NUMBER FIELD K, with archimedean (i,
  ATG:4066), finite-p (ii, ATG:4068) and complex (iii,
  ATG:4076-4077) parts. S2 Lemma 3.5 is for
  NON-ARCHIMEDEAN LOCAL fields, so it cannot apply to the
  whole exclusion. Study 81's "ONE formula Phi" is a
  SCHEMA with value-group parameters. ALTERNATION IS NOT
  THE OBSTRUCTION: ATG:4074 forall C exists J0(C) forall J,
  and Lemma 3.5 admits ARBITRARY sentences.
  THEOREM 82.A (two-half decomposition): (L) LOCAL HALF,
  the only half with p (ATG:4089 sole dependence,
  ATG:4097 ultrametric max / includes p=2, (16.11)/(16.12))
  IS a single L_Denef-Pas sentence with cross section,
  quantifier-free form with g_i in Z[x] (S2 Thm 3.7),
  cell datum independent of K (Def 3.2); Lemma 3.5 applies.
  (A) ARCHIMEDEAN HALF needs NO threshold: ATG:4033
  normalized Lebesgue measure, ATG:4037-4039 bound depends
  only on measure, ATG:4147-4149 uniformly bounded inverse
  Vandermonde, ATG:4152 lambda>=1/2, PAPER:358 "(16.9)
  depends only on lambda, D_1, not on radii"; Remez
  constant depends only on (n,d,lambda), (8n)^d; d!=0 on
  Pi is quantifier-free ord/ac absorbed by Thm 3.7.
  (B) GLOBAL GLUE needs NO threshold: ATG:3839-3842 lower
  tw-O(1), upper tw-47tg/100+poly+O(log t) with polynomial
  independent of B; closed exponent budget Studies 78-79.
  ==> encoding obligation discharged IN STRUCTURE, not by
  formalizing the analytic theorem; truth of (L) in
  T_{H,ac,0} is the ORIGINAL himpl field.
  THEOREM 82.B (effective c + DOMINANCE): bad primes divide
  g_i in Z[x]; verbatim (16.12) coefficient height poly(J)
  for fixed B => c_J <= 2^{poly(J_A)} EFFECTIVE, from the
  text not compactness (bad_prime_le_height82 via
  Nat.le_of_dvd, max_preserves_height82, twice_height82).
  PAPER:350 "Bertrand/PNT gives a prime in [X,2X]" with
  ARBITRARY X, PAPER:351 (4.4) log p=O(poly(J_A)):
  X_J := max{|M|,4H^2,(C_K e^{C_1 m})^d,c_J}+1 gives
  p_J >= c_J with log p_J UNCHANGED. ==> c need NOT be
  constant; it must be DOMINATED by p_J. Refines Study 81.
  THEOREM 82.C: assembly with uniformA1A6_of_pas81 gives
  u67Statement68Prop from the explicit himpl field; G1
  discharged, 2 gates remain CONDITIONALLY;
  openGates82=3 unconditionally; k=5.
  HONEST: two-half decomposition is a compiled STRUCTURAL
  MODEL of sort structure, NOT a formalization of analytic
  statements; no numerical c computed; c is an explicit
  HYPOTHESIS package; himpl explicit field; NO proof
  smuggled; Nat/Bool/graph shadows NOT analytic theorems;
  forward82/reverse82 MODEL; corpus statements remain cited
  axioms, CI proves consistency only; Result1/Result2 OPEN;
  conjecture NOT refuted; NO proof claimed; OPPORTUNISTIC
  by the ledger rule but this closes the encoding obligation
  structurally and dissolves the effective-c obligation.
  T82.1-T82.8, M119/M120, Z306-Z309, chain82_real 82
  anchored have-steps, 120-node ledger.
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
import GoldbachATG.Gate80
import GoldbachATG.Gate81
import GoldbachATG.Gate82
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round82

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
open GoldbachATG.TwoReductions

/- ---------- 82.7 numeric ledger ---------- -/
theorem round82_frontier : frontierSize82 status82 = 51 := progress82_frontier
theorem round82_proved : provedCount82 status82 = 69 := progress82_proved
theorem round82_closure : closureNum82 status82 = 57 := progress82_closure
theorem round82_history : history82.length = 77 := progress82_history
theorem round82_partition : provedCount82 status82 + frontierSize82 status82 = claims82.length :=
  progress82_partition
theorem round82_closure_flat : closureNum81 status81 = closureNum82 status82 :=
  progress82_closure_flat
theorem round82_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress82_dmin
theorem round82_k_stays : openEdges82.length = 5 := k_stays82
theorem round82_reading : forward82.length = 17 /\ reverse82.length = 17 :=
  ⟨forward82_steps, reverse82_steps⟩
/- Theorems 82.1-82.8 -/
theorem round82_thm1 : exclusionShape82.singleDenefPasSentence = false := theorem82_1
theorem round82_thm2 (n p h : Nat) (hnpos : 0 < n) (hn : HeightBound82 n h)
    (hpn : p ∣ n) : p <= 2 ^ h := theorem82_2 n p h hnpos hn hpn
theorem round82_thm3 (X h : Nat) (hX : HeightBound82 X h) :
    HeightBound82 (2 * X) (h + 1) := theorem82_3 X h hX
theorem round82_thm4 (h : TwoHalfAssembly82) : u67Statement68Prop := theorem82_4 h
theorem round82_thm5 : coreAdvanceProp82 := theorem82_5
theorem round82_thm6 : M119_Law := theorem82_6
theorem round82_thm7 : M120_Law := theorem82_7
theorem round82_thm8 : distanceProp82 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem82_8
theorem round82_Z306 : Z306_Shape := Z306_holds
theorem round82_Z307 : Z307_TwoHalf := Z307_holds
theorem round82_Z308 : Z308_Dominance := Z308_holds
theorem round82_Z309 : Z309_Frontier := Z309_holds
theorem round82_frontier_compiles : Frontier82 := frontier82_compiles
theorem round82_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round82_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round82_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round82
