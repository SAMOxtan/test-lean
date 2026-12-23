/-
  Round62.lean — Deep Study 62 (Study #62, round file #50).

  PROOF-MINING UNWINDING OF THE (T8) HERBRAND DISJUNCTION:
  BREAKING THE EFFECTIVE-N_0 EXTRACTION BOTTLENECK (Study #87).
  REFLECTION: Studies 81-86 stayed at the META level; each added
  ONE ledger node, chi FLAT, k=5. ROOT CAUSE: (T8) was a BLACK BOX
  and the corpus axioms QUOTATION OBJECTS. SEVENTH method (no fixed
  grooves) = PROOF-MINING / HERBRAND-UNWINDING / MAJORANT
  COMPOSITION on the LOGICAL SHAPE of the axioms. 6 web_search calls
  (18 targeted queries) + 9 successful FULL-TEXT fetches (2 failed);
  NO direct conjecture-related keyword, NO news, papers/lecture
  notes/reference/API docs only; fine-read sources fetched IN FULL
  (dr87/fine_reading.md), NOT abstracts. All-English dr87/result.md;
  Chinese (1)-(7) summary separate; TWO output products.
  DECISIVE VERBATIM: ATG:3760-3766 Definition 16.1 "**P(Phi(z'))
  <= u for every complex assignment z'**" PURELY UNIVERSAL; S56
  FULL FETCH "**automatically satisfied if the additional axioms
  are all purely universal**" ==> monotone functional
  interpretation applies to ATG; majorants ARE PAPER:473's five
  effectivizations. S55 FLINT FULL FETCH "**2n-1 coefficients of
  at most 2b + log_2 n bits**" = ATG:4110-4116's bit-size lemma.
  S51 FULL FETCH exists-UB^X "**tame ... does not add to the
  complexity of extractable uniform bounds**"; S48 "**forall eps>0
  forall g:N->N exists P <= Phi(eps,g,b) ...**"; S49 "**effective
  bounds which depend only on very sparse local bounds**"; S52
  "**< epsilon_0 ... realize the Herbrand normal form A^H**";
  S53 "**low polynomial complexity, fully modular**"; S57
  "**N <= g-tilde^(ceil(1/eps))(0)**" ==> extracted J_A(C) is an
  ITERATE, NOT a free exponent.
  THEOREM 87.A: gTilde87/iter87/iter87_mono_k87 (REAL induction),
  Metastable87/Eventual87, eventual_to_metastable87,
  metastable_long_window87; HONEST no converse (S48 no computable
  rate of convergence; S52 (gamma)/(delta)).
  THEOREM 87.B: Majorant87 (FIVE slots), compose87,
  compose87_monotone87/compose87_extensive87 (REAL derivations),
  extractedJ0_87 = iter87 (gTilde87 (compose87 M)) K 0 ==>
  SUFFICIENCY reversing 86's necessity.
  THEOREM 87.C: Fail87, fail_absent_at_shape87 (from
  jA_shape_works86 + bits_pow_one86), HerbrandWitness87,
  **unwind87**, **necessity_and_sufficiency87** ==> (T8) READ as
  Herbrand disjunction with FINITE witness; PAPER:473's
  "extracting explicit J_A(C)" compiled as an ITERATED MAJORANT.
  HONEST: (T8) remains cited corpus axiom; r has no primality
  predicate; NO numerical N_0; NO unconditional Result2;
  CONSTRUCTIVE EXTRACTION PATH inside corpus, NOT a proof of the
  conjecture; NO new axioms; NO Classical.choice; OPPORTUNISTIC
  but BREAKS the effective-N_0 extraction bottleneck.
  openGates87_conditional=1, openGates87=3, k=5; NO pure expansion
  forward87.length=forward86.length=19; T87.1-T87.8 M129/M130
  Z326-Z329 chain87_real 87 steps 125-node ledger.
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
import GoldbachATG.Gate83
import GoldbachATG.Gate84
import GoldbachATG.Gate85
import GoldbachATG.Gate86
import GoldbachATG.Gate87
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round87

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
open GoldbachATG.TwoReductions

/- ---------- 87.7 numeric ledger ---------- -/
theorem round87_frontier : frontierSize87 status87 = 51 := progress87_frontier
theorem round87_proved : provedCount87 status87 = 74 := progress87_proved
theorem round87_closure : closureNum87 status87 = 59 := progress87_closure
theorem round87_history : history87.length = 82 := progress87_history
theorem round87_partition : provedCount87 status87 + frontierSize87 status87 = claims87.length :=
  progress87_partition
theorem round87_closure_rises : closureNum86 status86 < closureNum87 status87 :=
  progress87_closure_rises
theorem round87_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress87_dmin
theorem round87_k_stays : openEdges87.length = 5 := k_stays87
theorem round87_reading : forward87.length = 19 /\ reverse87.length = 19 :=
  ⟨forward87_steps, reverse87_steps⟩
theorem round87_no_expansion : forward87.length = forward86.length := no_expansion87
/- Theorems 87.1-87.8 -/
theorem round87_thm1 (f : Nat -> Nat) (hf : Extensive87 f) (k l x : Nat)
    (h : k <= l) : iter87 f k x <= iter87 f l x := theorem87_1 f hf k l x h
theorem round87_thm2 (G : Nat -> Bool) : Eventual87 G -> Metastable87 G :=
  theorem87_2 G
theorem round87_thm3 (M : Majorant87) (hM : AllExtensive87 M) :
    Extensive87 (compose87 M) := theorem87_3 M hM
theorem round87_thm4 (M : Majorant87) (hM : AllMonotone87 M) :
    Monotone87 (compose87 M) := theorem87_4 M hM
theorem round87_thm5 : distanceProp87 := theorem87_5
theorem round87_thm6 (g : Nat -> Nat) (K B e : Nat) :
    2 <= extractedJ0_87 idMajorant87 g K -> HerbrandWitness87 idMajorant87 g K B e :=
  theorem87_6 g K B e
theorem round87_thm7 : coreAdvanceProp87 := theorem87_7
theorem round87_thm8 : M129_Law /\ M130_Law /\ distanceProp87 /\
    stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem87_8
theorem round87_Z326 : Z326_Unwinding := Z326_holds
theorem round87_Z327 : Z327_HerbrandWitness := Z327_holds
theorem round87_Z328 : Z328_NecessitySufficiency := Z328_holds
theorem round87_Z329 : Z329_Frontier := Z329_holds
theorem round87_frontier_compiles : Frontier87 := frontier87_compiles
theorem round87_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round87_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round87_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round87
