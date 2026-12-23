/-
  Round94.lean — Deep Study 94 (Study #94, round file #82).

  CONTROLLED DESCENT / SATURATION-INDEX CALIBRATION
  (Study #94). FOURTEENTH method (no fixed grooves,
  NO taking things for granted): 81 expressibility;
  82 quantifier shape; 83 Padoa on FORMULAS;
  84 derivation+cross-check; 85 constant chain;
  86 dependency-graph necessity+reading audit;
  87 proof-mining/Herbrand-unwinding/majorant
  composition; 88 oscillation/fluctuation budget/
  learnability; 89 Padoa two-model family+tiling
  dual; 90 finite-eps-net+Dickson linearization+
  polynomial envelope; 91 finite measure-algebra
  signature/Padoa pair; 92 transference-margin
  inversion+explicit crossing index; 93 order-
  sensitive demand-driven selection-function
  synthesis; 94 = CONTROLLED DESCENT / SATURATION-
  INDEX CALIBRATION: Study 93's open second branch
  is taken — the EXPLICIT DEGREE BOUND ON
  GENERATORS of the finite composition chain,
  with net-independence (T5 flavor) obtained as
  a corollary. NEW objects: descBool94,
  descChain94, ctlBool94, ctlBool_reflect94,
  desc_len_le_head94 (THE DESCENT LEMMA),
  desc_ctl_len94, descent_saturation_sharp94,
  no_illegal_bound94, sat94 (explicit saturation
  index), rep94/chain94/totalLen94 (the attaining
  decomposition), chain94_total94,
  chain94_all_desc94, chain94_ctl94,
  sat94_mono_g94/t/k, Net94/Cert94/mkCert94/
  certOkBool94, net_independent94, genControl94
  (= Study 93's explicit depth bound 294),
  genDegree94, genCertificate94, demo_sat94
  = 945. NOT Step93/composeSel93, NOT the
  five-chain calculus itself, NOT the crossing
  index, NOT the finite measure-algebra signature.
  6 web_search calls (18 targeted queries; NO
  direct-conjecture-related keyword, NO news,
  papers/lecture notes/reference pages only) +
  20 full-text fetch attempts (18 succeeded, 2
  FAILED: MathOverflow 339050/revisions robots,
  Kassel Macaulay.pdf unsupported); fine-read IN
  FULL with exact statements (dr94/fine_reading.md),
  NOT abstracts. All-English dr94/result.md;
  Chinese (1)-(7) summary separate; TWO output
  products.
  VERBATIM: S172 (arXiv 1007.2989v1 FULL FETCH)
  "**We bring a new idea by considering a richer
  space: disjoint unions of powers of N**";
  "**we decompose a bad sequence over N^k into
  (a small number of) disjoint, interleaved,
  sequences over N^{k-1}**"; "**we show that
  our upper bounds are optimal**". S173 (arXiv
  1503.03325v1 FULL FETCH) "**The combinatorics
  is based on the finite pigeon hole principle
  and results in a certain descent lemma**";
  "**we don't make use of the axiom of choice
  at all**"; "**we can restrict induction to
  quantifier-free formulas**". S176 (CMU Hertz
  FULL FETCH) "**the passage from a function
  that works for sequences in k variables to a
  function which works for sequences in k+1
  variables is uniform**". S178 (arXiv
  1609.07509v2 FULL FETCH, Section 5)
  "**Notation 5.14. g(b,d)=d(1+b)^d**";
  "**B(i+1)=B(i)(1+b)**"; "**Thus the final
  bound on the degree of f-tilde is
  B(d)=d(1+b)^d=g(b,d)**"; "**regardless of
  the choices made during pseudodivision**".
  S179 (arXiv 1905.07517v2 FULL FETCH)
  "**Theorem 30 ... the degree of the reduced
  Gröbner basis of M is bounded by
  max{1+deg(Q),l}**"; "**Theorem 31
  (Dubé (1990))**". S180 (Kohlenbach-Neri-Wei
  FULL FETCH) "**Theorem 1.1 (Uniformity
  principle)**". S181 (BRICS-RS-03-21 FULL
  FETCH) "**whose subrecursive complexity can
  be estimated in terms of the proof principles
  used**"; "**there are no general mathematical
  reasons why even ineffectively such a strong
  uniformity should hold**". S182 (arXiv
  1710.09502v1 FULL FETCH) "**Our main results
  are barriers to these methods**". S186
  (SAJL FULL FETCH) "**we do not use any
  instance of the axiom of choice**". S187
  (Simpson SGSLogic FULL FETCH) "**the Hilbert
  Basis Theorem ... [is] not finitistically
  reducible**"; "**for each specific positive
  integer d, the Hilbert Basis Theorem for
  K[x_1,...,x_d] is finitistically reducible**"
  — CRITICAL HONESTY CHECK. S190 (ESSLLI FULL
  FETCH) "**terminate in how many steps
  exactly?**". S191 (arXiv 1909.01667v3 FULL
  FETCH) "**A control function is a mapping
  g : N -> N**".
  THEOREM 94.A: DESCENT LEMMA + CONTROLLED
  SATURATION BOUND + OPTIMALITY (upper = lower)
  by REAL quantifier-free induction, NO choice.
  THEOREM 94.B: sat94 is ATTAINED by a real
  descending controlled decomposition chain
  (chain94_total94, chain94_all_desc94,
  chain94_ctl94), monotone in g, k, t by REAL
  inductions. THEOREM 94.C: THE EXPLICIT DEGREE
  BOUND ON GENERATORS of the finite composition
  chain, NET-INDEPENDENT (T5 flavor),
  calibrated by Study 93's depth bound 294,
  genCertificate94, demo_sat94 = 945.
  HONEST: Nat/List/Prop shadows, NOT analytic
  generators of the ATG polynomial ideal; sat94
  IS primitive recursive in (g,k,t) but that
  does NOT effect the five ANALYTIC
  effectivizations; a barrier is NOT an
  impossibility theorem (S182); NO numerical
  N_0; NO unconditional Result2; NO proof of
  the conjecture; (T8) remains cited corpus
  axiom; r has no primality predicate; NO new
  axioms; NO Classical.choice; CI proves
  consistency only; NO ETA/probability;
  OPPORTUNISTIC (k=5) and chi FLAT at 61
  (100*81/132=61), reported as flat.
  openGates94_conditional=1, openGates94=3,
  k=5; T94.1-T94.8, M143/M144, Z354-Z357,
  chain94_real 94 steps, 132-node ledger; NO
  pure expansion forward94.length =
  forward93.length = 19.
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
import GoldbachATG.Gate91
import GoldbachATG.Gate92
import GoldbachATG.Gate93
import GoldbachATG.Gate94
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round94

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
open GoldbachATG.Gate91
open GoldbachATG.Gate92
open GoldbachATG.Gate93
open GoldbachATG.Gate94
open GoldbachATG.TwoReductions

/- ---------- 94.5 numeric ledger ---------- -/
theorem round94_frontier : frontierSize94 status94 = 51 := progress94_frontier
theorem round94_proved : provedCount94 status94 = 81 := progress94_proved
theorem round94_closure : closureNum94 status94 = 61 := progress94_closure
theorem round94_history : history94.length = 89 := progress94_history
theorem round94_partition : provedCount94 status94 + frontierSize94 status94 = claims94.length :=
  progress94_partition
theorem round94_closure_flat : closureNum93 status93 = closureNum94 status94 :=
  progress94_closure_flat
theorem round94_dmin : dMinSHA = 2 /\ dMinATG = 3 /\ dMinLEO = 3 /\
    dMinRank = 1 /\ dMinLEO_T = 2 := progress94_dmin
theorem round94_k_stays : openEdges94.length = 5 := k_stays94
theorem round94_reading : forward94.length = 19 /\ reverse95.length = 19 :=
  ⟨forward94_steps, reverse95_steps⟩
theorem round94_no_expansion : forward94.length = forward93.length := no_expansion94
/- Theorems 94.1-94.8 -/
theorem round94_thm1 : forall (l : List Nat), descBool94 l = true ->
    l.length <= head094 l + 1 := theorem94_1
theorem round94_thm2 : forall (l : List Nat) (B : Nat), descBool94 l = true ->
    ctlBool94 l B = true -> l.length <= B + 1 := theorem94_2
theorem round94_thm3 : forall g k t, totalLen94 (chain94 g k t) = sat94 g k t := theorem94_3
theorem round94_thm4 : forall g k t,
    (chain94 g k t).all (fun b => descBool94 b) = true /\
    (chain94 g k t).all (fun b => ctlBool94 b (B93 g (t + k))) = true := theorem94_4
theorem round94_thm5 : forall g1 g2 k t, g1 <= g2 ->
    sat94 g1 k t <= sat94 g2 k t := theorem94_5
theorem round94_thm6 : certOkBool94 (mkCert94 genControl94 3 0) = true /\
    totalLen94 (chain94 genControl94 3 0) = genDegree94 /\
    sat94 2 3 0 = 945 := theorem94_6
theorem round94_thm7 : forall (n1 n2 : Net94) (k t : Nat),
    n1.control = n2.control -> sat94 n1.control k t = sat94 n2.control k t := theorem94_7
theorem round94_thm8 : M143_Law /\ M144_Law /\ distanceProp94 /\
    stepLedger71.length = 3000 /\ u67HypothesisList68.length = 8 := theorem94_8
theorem round94_Z354 : Z354_Descent := Z354_holds
theorem round94_Z355 : Z355_Decomposition := Z355_holds
theorem round94_Z356 : Z356_Certificate := Z356_holds
theorem round94_Z357 : Z357_Frontier := Z357_holds
theorem round94_frontier_compiles : Frontier94 := frontier94_compiles
theorem round94_descent_saturation :
    (forall l : List Nat, descBool94 l = true -> l.length <= head094 l + 1) /\
    (forall (l : List Nat) (B : Nat), descBool94 l = true ->
      ctlBool94 l B = true -> l.length <= B + 1) :=
  ⟨(descent_saturation94).1, (descent_saturation94).2.1⟩
theorem round94_decomposition (g k t : Nat) :
    totalLen94 (chain94 g k t) = sat94 g k t := (decomposition94 g k t).1
theorem round94_contraction (hp : GoldbachPacking) : ¬ BadHypothesis := contraction61 hp
theorem round94_still_irreducible : ReadElimination34 -> Result2 :=
  frontier61_still_irreducible
theorem round94_headline (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round94
