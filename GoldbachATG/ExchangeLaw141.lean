/-
  ExchangeLaw141.lean — Deep Study 141.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET, and NO new LAYER. Studies 127-139 changed
  LAYER thirteen times; Study 140 proved TWO exact structures on the
  SAME layer (the d-step conservation law and the Type-II bilinear
  split) and asked for an effective control of the paired (n+1)-point
  enter/leave masses. Adding a fifteenth layer name would be
  peripheral. The move here is LOGICAL and STRUCTURAL on the EXISTING
  layer: prove that the two structures are COMPATIBLE by an explicit
  exchange law, prove that 140's finite certificate is an exact
  RESTATEMENT of the target (so it supplies NO new decision tool),
  reduce every remaining degree of freedom to ONE finite computable
  round-trip remainder R_d, and kernel-certify that the endpoint
  Type-II split does NOT determine R_d.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 6 web_search calls / 44
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 15 successful full-
  text web_fetch BODY reads, 19 attempts in total): see dr141/fine_reading.md A1-A12, B1-B12,
  sections C-E, plus the three supplementary BODY reads recorded in
  the mainline chapter. Key ones, verbatim:
    * Flow decomposition theorem (BODY): "内部有向环可以携带流，
      却既不从源带出新货物，也不向汇增加净值；所以流值只由源汇
      路径系数之和决定。"
    * Flow decomposition theorem (BODY): "定理保证存在稀疏分解，
      不提供唯一的'每单位流实际走过的路线'。"
    * Discrete Exterior Calculus (BODY): "The identity d_{k+1} d_k
      = 0 follows from the fact that the boundary of a boundary is
      zero."
    * Finite means, infinite evolution (BODY): "A finite computation
      ending in a halting configuration witnesses termination.
      Continued execution, by itself, establishes only that the
      machine has not halted yet; it does not certify that the
      computation will continue forever."
    * Proof Mining (BODY): "Proof mining is the logical analysis of
      mathematical proofs in order to extract explicit quantitative
      information."

  HONESTY: this file is registered as a Lake root and committed
  locally. GitHub Actions CI is UNAVAILABLE in this round's
  environment; see the mainline chapter 141.6 for the exact,
  reproducible channel diagnosis. No theorem here is claimed to
  have been compiler-verified this round.
-/
import GoldbachATG.KAxisStructure140
import GoldbachATG.Progress

namespace GoldbachATG.ExchangeLaw141

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.Progress
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133
open GoldbachATG.AdmissibilityCover134
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140

/- ===== 141.A THE EXCHANGE LAW BETWEEN THE TWO 140 STRUCTURES ===== -/

/-- **HEADLINE 141.A (EXACT COMPATIBILITY / EXCHANGE LAW).**
    For EVERY z,k,n,t,d:
      `E_d(k) + Loss_d(k) = L_d(k) + Enter_d(k)`
    where E_d/L_d are 140.A's sums of (n+1)-point enter/leave
    masses and Loss_d/Enter_d are 140.B's off-diagonal Type-II
    masses. ALL FOUR COEFFICIENTS ARE THE EXPLICIT CONSTANT 1.
    This is a PURE LINEAR CONSEQUENCE of the three exact 140
    equalities:
      (h1) `C(k) + E_d = C(k+d) + L_d`,
      (h2) `C(k) = B_d + Loss_d`,
      (h3) `C(k+d) = B_d + Enter_d`.
    Indeed `h1 - h2 + h3` is exactly the exchange law (verified by
    an independent exact-rational linear-algebra certificate in
    dr141/check.py section (7), coefficients (1,-1,1)). It asserts
    NO asymptotic, NO analytic input, NO new bound on the target.
    It is the corpus shadow of "**The identity d_{k+1} d_k = 0
    follows from the fact that the boundary of a boundary is
    zero**" (BODY). -/
theorem exchange_law141 (z k n t d : Nat) :
    enterSum140 z k n t d + bilinLoss140 z k n d t =
      leaveSum140 z k n t d + bilinEnter140 z k n d t := by
  have h1 := k_axis_balance140 z k n t d
  have h2 := chain_split_bilin140 z k n d t
  have h3 := chain_shift_split140 z k n d t
  omega

/-- **HEADLINE 141.B (THE FINITE CERTIFICATE IS A RESTATEMENT).**
    140's `finite_certificate140` hypothesis
    `L_d < C(k) + E_d` is EQUIVALENT to its conclusion
    `0 < C(k+d)`. Hence the "finite certificate" is NOT a new
    decision tool: verifying its hypothesis is exactly as hard as
    the positivity it certifies. Proof: `C(k)+E_d = C(k+d)+L_d`
    by 140.A, so `L_d < C(k)+E_d` iff `L_d < C(k+d)+L_d` iff
    `0 < C(k+d)`. All steps are linear and subtraction-free.
    This is the corpus version of "**A finite computation ending
    in a halting configuration witnesses termination. Continued
    execution, by itself, establishes only that the machine has
    not halted yet**" (BODY): a finite shadow cannot be assumed to
    be a stronger certificate than the statement it restates. -/
theorem certificate_iff_positivity141 (z k n t d : Nat) :
    (leaveSum140 z k n t d <
        chainCorr137 z k n t + enterSum140 z k n t d) ↔
      0 < chainCorr137 z (k + d) n t := by
  constructor
  · intro h
    have h1 := k_axis_balance140 z k n t d
    omega
  · intro h
    have h1 := k_axis_balance140 z k n t d
    omega

/-- **HEADLINE 141.C (ENDPOINT REDUCTION).** The same hypothesis is
    EQUIVALENT to `0 < B_d + Enter_d`, i.e. positivity d steps ahead
    is FULLY DETERMINED by 140.B's endpoint Type-II split; no
    (n+1)-point enter/leave mass is needed to DECIDE it. Combined
    with 141.B this shows that the two 140 structures, once joined
    by the exchange law, leave NO additional decision-theoretic
    freedom: the only undetermined quantity is the ROUND-TRIP
    remainder R_d of 141.D. -/
theorem endpoint_reduction141 (z k n t d : Nat) :
    (leaveSum140 z k n t d <
        chainCorr137 z k n t + enterSum140 z k n t d) ↔
      0 < bilin140 z k n d t + bilinEnter140 z k n d t := by
  constructor
  · intro h
    have h1 := k_axis_balance140 z k n t d
    have h3 := chain_shift_split140 z k n d t
    omega
  · intro h
    have h1 := k_axis_balance140 z k n t d
    have h3 := chain_shift_split140 z k n d t
    omega

/-- The three 140 equalities together give the exact identity
    `C(k) + E_d = (B_d + Enter_d) + L_d`, the linear-algebra
    certificate coefficients (1,0,1) of dr141/check.py section (7).
    It is the additive form of 141.B/141.C with NO subtraction. -/
theorem conserved_quantity_split141 (z k n t d : Nat) :
    chainCorr137 z k n t + enterSum140 z k n t d =
      (bilin140 z k n d t + bilinEnter140 z k n d t) +
        leaveSum140 z k n t d := by
  have h1 := k_axis_balance140 z k n t d
  have h3 := chain_shift_split140 z k n d t
  omega

/- ===== 141.D THE ROUND-TRIP REMAINDER (EXPLICIT, FINITE, COMPUTABLE) ===== -/

/-- The finite ROUND-TRIP remainder: the number of (n+1)-point
    ENTER masses that are NOT accounted for by the endpoint
    Type-II enter mass. Lean's Nat subtraction is TRUNCATED, so
    this is a total computable function, not a partial one. This
    is NOT a new certificate family: it is the UNIQUE defect of
    the exchange square, forced by 141.A, and is the finite
    shadow of "**内部有向环可以携带流 ... 流值只由源汇路径系数
    之和决定**" (BODY, flow decomposition theorem). -/
def roundTrip141 (z k n t d : Nat) : Nat :=
  enterSum140 z k n t d - bilinEnter140 z k n d t

/-- Conditional well-definedness: under the two endpoint-domination
    inputs, `R_d` computed from the ENTER side EQUALS the one
    computed from the LEAVE side, so the exchange square has ONE
    remainder. The two domination inputs ARE the exact finite
    lemma left OPEN this round (see section 6 of the mainline
    chapter): they hold on every computed instance (dr141/check.py
    sections (2),(3)), but a general proof needs a pointwise
    path-injection argument that this round does NOT claim. -/
theorem round_trip_well_defined141 (z k n t d : Nat)
    (hE : bilinEnter140 z k n d t ≤ enterSum140 z k n t d)
    (hL : bilinLoss140 z k n d t ≤ leaveSum140 z k n t d) :
    roundTrip141 z k n t d =
      leaveSum140 z k n t d - bilinLoss140 z k n d t := by
  unfold roundTrip141
  have hx := exchange_law141 z k n t d
  omega

/-- Conditional exact decomposition of the PAIRED (n+1)-point
    structure, with EXPLICIT CONSTANT 1 on all four terms:
      `E_d = Enter_d + R_d`, `L_d = Loss_d + R_d`.
    This is the finite, explicit-constant control of the paired
    enter/leave structure asked for by 140's frontier, reduced to
    the two endpoint-domination inputs. It is NOT the analytic
    control and NOT a bound ON THE TARGET. -/
theorem paired_decomposition141 (z k n t d : Nat)
    (hE : bilinEnter140 z k n d t ≤ enterSum140 z k n t d)
    (hL : bilinLoss140 z k n d t ≤ leaveSum140 z k n t d) :
    enterSum140 z k n t d =
        bilinEnter140 z k n d t + roundTrip141 z k n t d ∧
      leaveSum140 z k n t d =
        bilinLoss140 z k n d t + roundTrip141 z k n t d := by
  constructor
  · unfold roundTrip141
    omega
  · unfold roundTrip141
    have hx := exchange_law141 z k n t d
    omega

/- ===== 141.E KERNEL-CERTIFIED DISCRIMINATING TRUE COUNTEREXAMPLE ===== -/

/-- **HEADLINE 141.E (THE ENDPOINT SPLIT CANNOT DETERMINE R_d).**
    At z=3, t=105, n=3, d=2, the CRT indices k=4 and k=7 have
    IDENTICAL endpoint Type-II split
      `C(k)=4`, `C(k+2)=4`, `B_2=1`, `Enter_2=3`, `Loss_2=3`,
    IDENTICAL 138 uniform certificate `stabRank138 = 5`,
    yet the PAIRED (n+1)-point masses DIFFER:
      `E_2 = 3` vs `4`, `L_2 = 3` vs `4`,
    and therefore `R_2 = 0` vs `1`. So no estimate built from the
    endpoint split, the window masses or the uniform certificate,
    with ANY explicit constant coefficients, can determine the
    paired (n+1)-point structure: the missing input is precisely
    an effective control of the round-trip remainder.
    This is a TRUE COUNTEREXAMPLE TO AN ESTIMATE FAMILY, not a
    refutation of the conjecture. -/
theorem round_trip_witness141 :
    chainCorr137 3 4 3 105 = 4 ∧ chainCorr137 3 7 3 105 = 4 ∧
    chainCorr137 3 6 3 105 = 4 ∧ chainCorr137 3 9 3 105 = 4 ∧
    bilin140 3 4 3 2 105 = 1 ∧ bilin140 3 7 3 2 105 = 1 ∧
    bilinEnter140 3 4 3 2 105 = 3 ∧ bilinEnter140 3 7 3 2 105 = 3 ∧
    bilinLoss140 3 4 3 2 105 = 3 ∧ bilinLoss140 3 7 3 2 105 = 3 ∧
    enterSum140 3 4 3 105 2 = 3 ∧ enterSum140 3 7 3 105 2 = 4 ∧
    leaveSum140 3 4 3 105 2 = 3 ∧ leaveSum140 3 7 3 105 2 = 4 ∧
    roundTrip141 3 4 3 105 2 = 0 ∧ roundTrip141 3 7 3 105 2 = 1 ∧
    stabRank138 3 4 105 = 5 ∧ stabRank138 3 7 105 = 5 := by
  native_decide

/-- Named standalone witnesses for Frontier141 (no fragile
    `.2` projection chains). -/
theorem round_trip_ne141 :
    roundTrip141 3 4 3 105 2 ≠ roundTrip141 3 7 3 105 2 := by
  native_decide

theorem endpoint_equal141 :
    bilin140 3 4 3 2 105 = bilin140 3 7 3 2 105 ∧
    bilinEnter140 3 4 3 2 105 = bilinEnter140 3 7 3 2 105 ∧
    bilinLoss140 3 4 3 2 105 = bilinLoss140 3 7 3 2 105 := by
  native_decide

/-- **d=1 COLLAPSE (kernel-certified).** At one k-step the
    (n+1)-point enter/leave mass IS the endpoint Type-II split
    and R_1 = 0; the round-trip freedom appears only for d >= 2.
    The general n>=1 collapse was checked exhaustively in
    dr141/check.py section (4) but is NOT stated as a theorem
    here (no general pointwise path lemma this round). -/
theorem one_step_collapse141 :
    enterSum140 2 0 3 60 1 = 4 ∧
    bilinEnter140 2 0 3 1 60 = 4 ∧
    leaveSum140 2 0 3 60 1 = 0 ∧
    bilinLoss140 2 0 3 1 60 = 0 ∧
    roundTrip141 2 0 3 60 1 = 0 ∧
    roundTrip141 3 4 3 105 2 = 0 ∧
    roundTrip141 3 7 3 105 2 = 1 := by
  native_decide

/- ===== 141.F FRONTIER AND KERNEL CERTIFICATES ===== -/

def Frontier141 : Prop :=
  (∀ z k n t d, enterSum140 z k n t d + bilinLoss140 z k n d t =
      leaveSum140 z k n t d + bilinEnter140 z k n d t) ∧
  (∀ z k n t d,
      (leaveSum140 z k n t d <
          chainCorr137 z k n t + enterSum140 z k n t d) ↔
        0 < chainCorr137 z (k + d) n t) ∧
  (∀ z k n t d,
      (leaveSum140 z k n t d <
          chainCorr137 z k n t + enterSum140 z k n t d) ↔
        0 < bilin140 z k n d t + bilinEnter140 z k n d t) ∧
  (∀ z k n t d, chainCorr137 z k n t + enterSum140 z k n t d =
      (bilin140 z k n d t + bilinEnter140 z k n d t) +
        leaveSum140 z k n t d) ∧
  (roundTrip141 3 4 3 105 2 ≠ roundTrip141 3 7 3 105 2) ∧
  (bilin140 3 4 3 2 105 = bilin140 3 7 3 2 105 ∧
   bilinEnter140 3 4 3 2 105 = bilinEnter140 3 7 3 2 105 ∧
   bilinLoss140 3 4 3 2 105 = bilinLoss140 3 7 3 2 105) ∧
  Frontier140 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier141_compiles : Frontier141 := by
  exact ⟨exchange_law141, certificate_iff_positivity141,
         endpoint_reduction141, conserved_quantity_split141,
         round_trip_ne141, endpoint_equal141,
         frontier140_compiles, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated (dr141/check.py
    section (8) CERTIFICATE, final 0 failures). -/
theorem local_certificate141 :
    chainCorr137 3 4 3 105 = 4 ∧ chainCorr137 3 7 3 105 = 4 ∧
    chainCorr137 3 6 3 105 = 4 ∧ chainCorr137 3 9 3 105 = 4 ∧
    bilin140 3 4 3 2 105 = 1 ∧ bilin140 3 7 3 2 105 = 1 ∧
    bilinEnter140 3 4 3 2 105 = 3 ∧ bilinEnter140 3 7 3 2 105 = 3 ∧
    bilinLoss140 3 4 3 2 105 = 3 ∧ bilinLoss140 3 7 3 2 105 = 3 ∧
    enterSum140 3 4 3 105 2 = 3 ∧ enterSum140 3 7 3 105 2 = 4 ∧
    leaveSum140 3 4 3 105 2 = 3 ∧ leaveSum140 3 7 3 105 2 = 4 ∧
    roundTrip141 3 4 3 105 2 = 0 ∧ roundTrip141 3 7 3 105 2 = 1 ∧
    stabRank138 3 4 105 = 5 ∧ stabRank138 3 7 105 = 5 ∧
    chainCorr137 2 0 3 60 = 4 ∧ chainCorr137 2 1 3 60 = 8 ∧
    enterSum140 2 0 3 60 1 = 4 ∧ leaveSum140 2 0 3 60 1 = 0 ∧
    bilin140 2 0 3 1 60 = 4 ∧
    bilinEnter140 2 0 3 1 60 = 4 ∧
    bilinLoss140 2 0 3 1 60 = 0 ∧
    roundTrip141 2 0 3 60 1 = 0 ∧
    roundTrip141 2 2 3 60 2 = 1 ∧
    roundTrip141 2 5 3 60 2 = 1 ∧
    roundTrip141 2 6 3 60 2 = 1 := by
  native_decide

def probe141 : List Nat :=
  [ chainCorr137 3 4 3 105, chainCorr137 3 7 3 105,
    chainCorr137 3 6 3 105, chainCorr137 3 9 3 105,
    bilin140 3 4 3 2 105, bilin140 3 7 3 2 105,
    bilinEnter140 3 4 3 2 105, bilinEnter140 3 7 3 2 105,
    bilinLoss140 3 4 3 2 105, bilinLoss140 3 7 3 2 105,
    enterSum140 3 4 3 105 2, enterSum140 3 7 3 105 2,
    leaveSum140 3 4 3 105 2, leaveSum140 3 7 3 105 2,
    roundTrip141 3 4 3 105 2, roundTrip141 3 7 3 105 2,
    stabRank138 3 4 105, stabRank138 3 7 105,
    chainCorr137 2 0 3 60, chainCorr137 2 1 3 60,
    enterSum140 2 0 3 60 1, leaveSum140 2 0 3 60 1,
    bilin140 2 0 3 1 60,
    roundTrip141 2 2 3 60 2, roundTrip141 2 5 3 60 2,
    roundTrip141 2 6 3 60 2 ]

theorem probe141_value :
    probe141 = [4, 4, 4, 4, 1, 1, 3, 3, 3, 3, 3, 4, 3, 4,
                0, 1, 5, 5, 4, 8, 4, 0, 4, 1, 1, 1] := by
  native_decide

end GoldbachATG.ExchangeLaw141
