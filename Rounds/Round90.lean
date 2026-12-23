/-
  Round90.lean — Deep Study 90 (Study #90, round file #78).

  QUANTITATIVE COMPACTNESS / FINITE-eps-NET + CONTROLLED-BAD-
  SEQUENCE LENGTH THEOREM -> EXPLICIT UNIFORM POLYNOMIAL
  ENVELOPE (Study #90). TENTH method (no fixed grooves):
  81 expressibility; 82 quantifier shape; 83 Padoa on
  FORMULAS; 84 derivation+cross-check; 85 constant chain;
  86 dependency-graph necessity+reading audit; 87 proof-
  mining/Herbrand unwinding/majorant composition; 88
  oscillation/fluctuation budget/learnability; 89 Padoa
  two-model family on wf86 + tiling/location dual;
  90 = FINITE-eps-NET WITNESS CONTROL + DICKSON
  LINEARIZATION / CONTROLLED DESCENT LENGTH THEOREM +
  DEGREE-INDEXED POLYNOMIAL ENVELOPE (NEW objects). 3
  web_search calls (9 targeted queries) + 10 full-text fetch
  attempts (8 succeeded, 2 FAILED: ScienceDirect
  S0168007211001825 and S0304397525004840 robots-forbidden);
  NO direct conjecture-related keyword, NO news,
  papers/lecture notes/reference pages only; fine-read
  sources fetched IN FULL (dr90/fine_reading.md), NOT
  abstracts. All-English dr90/result.md; Chinese (1)-(7)
  summary separate; TWO output products. Study 89's mandate:
  NO Padoa twin family / no-four-imply-fifth / slot
  independence / tiling lemma / location-bound equivalence
  repeat; with a genuinely new method derive an explicit
  poly-constant uniform bound OR effectivize the (T9)
  threshold OR build a REAL Padoa pair for (T8)(iii).
  THE FIRST BRANCH IS TAKEN AT THE SHADOW LEVEL.
  VERBATIM: PAPER:473 "**then extracting explicit J_A(C),
  gives N0 ... not parameter tuning**"; "**the assertions
  apply along any unbounded sequence of the indicated
  parameters**"; PAPER:418 "**(T5)'s compactness/finite
  intersection gives one F_v**"; S67/S72 "**give no
  explicit quantitative information at all**"; Gate87
  "**Five slots = verbatim PAPER:473 order**", iter87.
  S97 (TCS PDF FULL FETCH) "**A wqo is a quasi-order where
  all infinite sequences are good, or, equivalently, all
  bad sequences are finite**"; "**Dickson's Lemma**";
  "**bad sequences in a wqo are finite but could be
  arbitrarily large**"; "**We study the length functions of
  controlled bad sequences**"; "**linearize bad sequences
  ... into a decreasing one over a well-order**";
  Definition 2 "**g is the control function for x**".
  S98 (Arzela-Ascoli notes FULL FETCH) "**F has a finite
  eps-net for all eps>0**"; "**1 + max{||f1||_infty,...}**".
  S99 (zbMATH FULL FETCH) "**actually extracting the
  explicit bound on n**". S100 (Lingenic FULL FETCH) "**A
  classical proof of a forall exists statement supplies no
  witness, but it does supply a bound**"; "**forall over a
  bounded set exists ==> effective bound**"; "**Bound
  depends on parameters only through majorants**".
  S101 (LIPIcs FULL FETCH) "**Every such controlled bad
  sequence has a maximum length that is given by a length
  theorem**". S102 (Kohlenbach FULL FETCH) "**if certain
  local boundedness conditions are satisfied**"; "**only
  need metric bounds but no compactness**". S103 (ACM DL
  FULL FETCH) "**focus on the extraction of bounds**".
  S104 (Evanalysis FULL FETCH) "**若兩因子有限 ε-網大小為
  m,n,其笛卡兒積是至多 mn 點的 ε-網**"; "**證明沒有暗中假設**".
  THEOREM 90.A: Pointwise90, MonoSecond90, Controlled90,
  Uniform90, ControlBound90, netBound90, netBound_spec90,
  netBound_mono90, netBound_of_control90, NetRep90,
  uniform_transfer90, uniform_transfer_net90 ==> EXPLICIT
  uniform bound (max over finite net) from the control
  datum; P90 countermodel + no_uniform_from_pointwise90
  prove the control datum NECESSARY. THEOREM 90.B: Desc90,
  desc_rank90 (REAL induction), desc_length90 (n <= B+1),
  no_long_desc90 ==> NO controlled bad sequence of length
  B+2 (linearized one-dimensional case ONLY, NOT the full
  fast-growing-hierarchy classification). THEOREM 90.C:
  polyEnv90 = iter87 (fun x => x*(n+1)) d c, polyEnv_zero90,
  polyEnv_succ90, polyEnv_mono_n90, polyEnv_mono_c90,
  polyEnv_step90, polyEnv_mono_deg90, polyEnv_add90,
  uniform_poly90, PolyUniform90 ==> EXPLICIT poly-constant
  uniform bound with COMPUTED degree d and constant C for
  all n <= B; NO pow lemma assumed.
  HONEST: (T8) remains cited corpus axiom; r has no
  primality predicate; NO numerical N_0; NO unconditional
  Result2; NO proof of the conjecture; the five ANALYTIC
  effectivizations are NOT effected here; the finite net
  and the control bound are DATA (S98 "by Heine-Borel" NOT
  used, S102 "no compactness", S99 "actually extracting
  the explicit bound on n"); Nat/Prop shadows NOT analytic
  constants; P90 countermodel NOT a refutation of analytic
  uniformity; NO new axioms; NO Classical.choice;
  OPPORTUNISTIC (k=5) but chi RISES 59 -> 60
  (100*77/128), reported as a rise. openGates90_conditional
  = 1, openGates90 = 3, k = 5; NO pure expansion
  forward90.length = forward89.length = 19; T90.1-T90.8
  M135/M136 Z338-Z341 chain90_real 90 steps 128-node ledger.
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
import GoldbachATG.Gate88
import GoldbachATG.Gate89
import GoldbachATG.Gate90
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round90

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
open GoldbachATG.TwoReductions

/- ---------- 90.7 numeric ledger ---------- -/
theorem round90_frontier : frontierSize90 status90 = 51 := progress90_frontier
theorem round90_proved : provedCount90 status90 = 77 := progress90_proved
theorem round90_closure : closureNum90 status90 = 60 := progress90_closure
theorem round90_history : history90.length = 85 := progress90_history
theorem round90_partition : provedCount90 status90 + frontierSize90 status90 = claims90.length :=
  progress90_partition
theorem round90_closure_rises : closureNum89 status89 < closureNum90 status90 :=
  progress90_closure_rises
theorem round90_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress90_dmin
theorem round90_k_stays : openEdges90.length = 5 := k_stays90
theorem round90_reading : forward90.length = 19 /\ reverse90.length = 19 :=
  ⟨forward90_steps, reverse90_steps⟩
theorem round90_no_expansion : forward90.length = forward89.length := no_expansion90
/- Theorems 90.1-90.8 -/
theorem round90_thm1 (P c B) (hmono : MonoSecond90 P)
    (hp : Controlled90 P c) (hctl : ControlBound90 c B) : Uniform90 P B :=
  theorem90_1 P c B hmono hp hctl
theorem round90_thm2 (c k i) (hi : i <= k) : c i <= netBound90 c k :=
  theorem90_2 c k i hi
theorem round90_thm3 (P c k) (hmono : MonoSecond90 P)
    (hp : Controlled90 P c) (hnet : NetRep90 c k) :
    Uniform90 P (netBound90 c k) :=
  theorem90_3 P c k hmono hp hnet
theorem round90_thm4 (c B n) (hctl : ControlBound90 c B)
    (hd : Desc90 c n) : n <= B + 1 := theorem90_4 c B n hctl hd
theorem round90_thm5 (c B) (hctl : ControlBound90 c B) :
    ¬ Desc90 c (B + 2) := theorem90_5 c B hctl
theorem round90_thm6 (d c n m) (hnm : n <= m) :
    polyEnv90 d c n <= polyEnv90 d c m := theorem90_6 d c n m hnm
theorem round90_thm7 (P c d C B) (hmono : MonoSecond90 P)
    (hp : Controlled90 P c)
    (hdom : forall n, n <= B -> c n <= polyEnv90 d C n) :
    forall n, n <= B -> P n (polyEnv90 d C B) :=
  theorem90_7 P c d C B hmono hp hdom
theorem round90_thm8 : M135_Law /\ M136_Law /\ distanceProp90 /\
    stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 := theorem90_8
theorem round90_Z338 : Z338_Net := Z338_holds
theorem round90_Z339 : Z339_Length := Z339_holds
theorem round90_Z340 : Z340_Poly := Z340_holds
theorem round90_Z341 : Z341_Frontier := Z341_holds
theorem round90_frontier_compiles : Frontier90 := frontier90_compiles
theorem round90_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round90_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round90_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round90
