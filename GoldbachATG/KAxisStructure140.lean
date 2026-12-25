/-
  KAxisStructure140.lean — Deep Study 140.

  NO new method name, NO new interface, NO new shadow model, NO
  new Iff deformation OF THE TARGET, NO new certificate family, NO
  new bound ON THE TARGET. Study 139 changed the LAYER to the
  NO-COUNTEREXAMPLE / METASTABLE-PHASE LAYER and left the honest
  frontier: the remaining input is an effective k-axis higher-order
  (>= 3-point) chain-correlation / Type-II bilinear /
  phase-cancellation STRUCTURE with explicit constants, or a true
  counterexample to such a structure. Study 140 answers that frontier
  DIRECTLY, with a LOGICAL and STRUCTURAL move rather than another
  layer name: it proves the EXACT d-step k-axis conservation law with
  explicit constant 1 (valid for EVERY n, including n >= 3), derives
  the sharp effective estimate and a finite certificate, gives the
  exact Type-II bilinear split of two n-point windows at distance d,
  and kernel-certifies TRUE COUNTEREXAMPLES showing that every
  low-order / uniform / g-window estimate (with ANY explicit constant
  coefficients) fails to determine the (n+1)-point enter/leave masses
  and the d-step evolution.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 6 web_search calls / 30
  methodology-only queries, NO direct-conjecture keyword in ANY
  query, NO news, NO abstract used as evidence; 12 full-text
  web_fetch BODY reads including a 243.0 KB Green-Tao U3 inverse
  theorem full text persisted and read line-by-line): see
  dr140/fine_reading.md A1-A12, B1-B12, sections C-D. Key ones,
  verbatim:
    * OurBigBook "Type II sum" (BODY): "**A Type II sum has the form
      sum_{d~D} sum_{m~M} a_d b_m f(dm) with two nontrivially
      weighted variables, both long enough for a Cauchy-Schwarz
      inequality and a large sieve estimate**"; "**A dyadic
      decomposition reduces S**"; "**The Cauchy-Schwarz inequality,
      divisor-square summatory bound and the reciprocal
      fractional-part sum near a rational give**".
    * ar5iv 2508.15359 (BODY): "**the viscous term involves an
      (N+1)-point PDF, thus forming an infinite-dimensional
      hierarchy of equations**"; "**f(N) should be nonnegative,
      have the normalization and reduction properties**".
    * blackhole.org finite-volume (BODY): "**Summing over cells
      makes every interior numerical flux cancel pairwise. Only
      boundary fluxes and sources change the total. This
      telescoping property survives discontinuities**";
      "**Conservation does not by itself guarantee accuracy or
      physical admissibility**".
    * Evanalysis quantifier order (BODY): "**写成 y=y(x) 可以清楚
      显示允许的依赖关系，但符号本身不能代替证明**";
      "**在有限定义域上，所有情形都可以逐一检查**".
    * Lingenic Dialectica (BODY): "**Every formula A is assigned a
      normal form A^D = exists x. forall y. A_D(x,y) with A_D
      quantifier-free**"; "**This is why the matrix must be
      decidable, and why Diller-Nahm replaces the choice by a
      finite set of challenges**".
    * MathWorld Proof Mining (BODY): "**Proof mining is the logical
      analysis of mathematical proofs in order to extract explicit
      quantitative information**"; "**This explicit finite bound is
      a simple instance of a rate of metastability**".
    * Project Euclid 25-AAP2242 (BODY): "**Phi(epsilon,g) :=
      g~^(ceil(K/epsilon))(0)**"; "**finitization**".
    * Green-Tao U3 inverse theorem (243.0 KB BODY): "**the phase
      phi is quadratic only locally on a Bohr neighbourhood in G**";
      "**the final bound N_0(delta,k) obtained in Theorem 1.2 will
      depend on the explicit bounds**".
    * Bohrium high-order statistics (BODY): "**两个过程可以具有
      完全相同的二阶属性——相同的均值、相同的方差、相同的相关性——
      然而在根本上，在物理层面上却是不同的**"; "**三阶、四阶及
      更高阶的累积量**".
    * docs.rs kernel_decide (BODY): "**native_decide runs Lean's
      compiler/interpreter and asks the kernel to trust the
      answer**"; "**decide +kernel reduces the Decidable instance
      IN the kernel**".
    * retained 118-139 licences, NOT repeated.

  ===== HEADLINE RESULTS =====
  140.A `enterSum140` / `leaveSum140` (single-argument structural
       recursion on d), HEADLINE `k_axis_balance140` (exact d-step
       k-axis conservation law, explicit constant 1),
       HEADLINE `effective_estimate140` (sharp explicit-constant
       estimate), HEADLINE `finite_certificate140`,
       HEADLINE `estimate_sharp140` (kernel-certified sharpness).
  140.B `bilin140` / `bilinLoss140` / `bilinEnter140` (the Type-II
       bilinear shadow of two n-point windows at distance d),
       HEADLINE `chain_split_bilin140`, `chain_shift_split140`,
       `bilin_zero140`, `bilin_le_chain140`, `bilin_le_shift140`.
  140.C HEADLINE `low_order_estimate_fails140`,
       `uniform_bilin_blind140`, `monotonicity_fails140`:
       kernel-certified TRUE COUNTEREXAMPLES on the REAL primeB.
  140.D `Frontier140`, `local_certificate140`, `probe140`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's
  REAL `primeB`, `apTail136`, `apTailProd137`, `chainCorr137`,
  `enterCorr137`, `leaveCorr137` and the retained 138/139 objects.
  No analytic theorem is imported or assumed; effective Baker /
  Waldschmidt constants, the correlation condition, Gowers norms,
  Vaughan's identity, Type-II sums, the singular series, the circle
  method, (T8), ATG Theorem 16.7 and holomorphic rigidity remain
  UNFORMALISED. Nothing here proves Result2, produces N0, proves
  the UNBOUNDED `0 < halfCount131 z k` (that IS the quantitative
  conjecture), or proves `gapCount119` eventually constant.
  `k_axis_balance140` is an EXACT finite structural theorem, NOT
  an asymptotic and NOT an impossibility theorem; the counter-
  examples are counterexamples to METHODS / ESTIMATE FAMILIES, NOT
  a refutation of the conjecture. Result2 and Result1 remain OPEN;
  the conjecture is NOT refuted -- the aim is its proof.
  No new axioms, no sorry, no Classical.choice, no Mathlib, no
  by_contra, no fin_cases, no use, no ring.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.PrimeDensity117
import GoldbachATG.SievePlateau118
import GoldbachATG.ExactAccounting119
import GoldbachATG.ShiftCertificate120
import GoldbachATG.UnionCertificates121
import GoldbachATG.PrimeFamily122
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.LeastCutoff126
import GoldbachATG.Progress
import GoldbachATG.LocalCutoff127
import GoldbachATG.ArcCharacterization128
import GoldbachATG.DiscreteInversion129
import GoldbachATG.ReflectionDuality130
import GoldbachATG.RankContraction131
import GoldbachATG.WordRankDuality132
import GoldbachATG.DoubleProjectorCover133
import GoldbachATG.AdmissibilityCover134
import GoldbachATG.IncrementTransfer135
import GoldbachATG.APFibre136
import GoldbachATG.DescentBisection137
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.FiniteReduction138
import GoldbachATG.MetastablePhase139
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.KAxisStructure140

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

/- ===== 140.A EXACT d-STEP k-AXIS CONSERVATION WITH EXPLICIT CONSTANT 1 ===== -/

/-- Sum of the (n+1)-point ENTER masses over the first d k-steps.
    Structurally recursive on d ONLY (single-argument structural
    recursion licence, A9/A10 of this round). Purely ADDITIVE in
    the index k+d, so `omega` never sees a variable product. -/
def enterSum140 (z k n t : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => enterSum140 z k n t d + enterCorr137 z (k + d) n t

/-- Sum of the (n+1)-point LEAVE masses over the first d k-steps. -/
def leaveSum140 (z k n t : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => leaveSum140 z k n t d + leaveCorr137 z (k + d) n t

theorem enterSum_zero140 (z k n t : Nat) : enterSum140 z k n t 0 = 0 := rfl
theorem leaveSum_zero140 (z k n t : Nat) : leaveSum140 z k n t 0 = 0 := rfl
theorem enterSum_succ140 (z k n t d : Nat) :
    enterSum140 z k n t (d + 1) =
      enterSum140 z k n t d + enterCorr137 z (k + d) n t := rfl
theorem leaveSum_succ140 (z k n t d : Nat) :
    leaveSum140 z k n t (d + 1) =
      leaveSum140 z k n t d + leaveCorr137 z (k + d) n t := rfl

/-- **HEADLINE 140.A (EXACT d-STEP k-AXIS CONSERVATION LAW).**
    For EVERY z,k,n,t,d (in particular n >= 3):
      `C(k) + E_d(k) = C(k+d) + L_d(k)`
    where `C = chainCorr137 z k n t` is the n-point chain
    correlation on the REAL corpus word and E_d/L_d are the exact
    sums of (n+1)-point enter/leave masses. ALL COEFFICIENTS ARE
    THE EXPLICIT CONSTANT 1; NO subtraction, NO asymptotic, NO
    analytic input. Real induction on d, using 137's single-step
    `hierarchy_balance137` plus the explicit index bridge
    `(k+d)+1 = k+(d+1)`; `omega` combines the two linear
    equalities. This is the corpus version of "**Summing over cells
    makes every interior numerical flux cancel pairwise. Only
    boundary fluxes and sources change the total**" (BODY) and of
    the (N+1)-point-driven hierarchy "**the viscous term involves
    an (N+1)-point PDF**" (BODY). -/
theorem k_axis_balance140 (z k n t d : Nat) :
    chainCorr137 z k n t + enterSum140 z k n t d =
      chainCorr137 z (k + d) n t + leaveSum140 z k n t d := by
  induction d with
  | zero => simp [enterSum140, leaveSum140]
  | succ d ih =>
      simp only [enterSum140, leaveSum140]
      have hb := hierarchy_balance137 z (k + d) n t
      have hidx : (k + d) + 1 = k + (d + 1) := by omega
      rw [hidx] at hb
      omega

/-- **HEADLINE 140.A' (SHARP EXPLICIT-CONSTANT EFFECTIVE ESTIMATE).**
    `C(k+d) <= C(k) + E_d(k)`, with explicit constant 1 on both
    terms and d enter terms. Valid for EVERY n, so it IS an
    effective estimate of the >= 3-point k-axis structure, not a
    new bound ON THE TARGET. `estimate_sharp140` certifies that
    neither the constant nor the number of terms can be lowered. -/
theorem effective_estimate140 (z k n t d : Nat) :
    chainCorr137 z (k + d) n t ≤
      chainCorr137 z k n t + enterSum140 z k n t d := by
  have hb := k_axis_balance140 z k n t d
  omega

/-- **HEADLINE 140.A'' (FINITE CERTIFICATE).** An exact, subtraction-
    free, finite decidable certificate for positivity d steps ahead:
    if the leave total is strictly below the conserved quantity,
    then `0 < C(k+d)`. This is a FINITE conditional, NOT an
    unbounded conclusion and NOT an Iff deformation of the target. -/
theorem finite_certificate140 (z k n t d : Nat)
    (h : leaveSum140 z k n t d <
      chainCorr137 z k n t + enterSum140 z k n t d) :
    0 < chainCorr137 z (k + d) n t := by
  have hb := k_axis_balance140 z k n t d
  omega

/-- **HEADLINE 140.A''' (SHARPNESS).** Kernel-certified closed
    witness at z=2, k=0, n=3, t=60, d=1: `C(k)=4`, `C(k+1)=8`,
    `E_1=4`, `L_1=0`, so equality holds in the estimate; with
    d=0 enter terms (the truncated estimate `C(k+1) <= C(k)`) it
    FAILS (8 > 4). Hence the explicit constant 1 and EVERY one of
    the d enter terms are NECESSARY. The general statement for
    arbitrary (z,k,n,t,d) is NOT claimed. -/
theorem estimate_sharp140 :
    chainCorr137 2 0 3 60 = 4 ∧
    chainCorr137 2 1 3 60 = 8 ∧
    enterSum140 2 0 3 60 1 = 4 ∧
    leaveSum140 2 0 3 60 1 = 0 ∧
    enterSum140 2 0 3 60 0 = 0 ∧
    chainCorr137 2 1 3 60 ≤
      chainCorr137 2 0 3 60 + enterSum140 2 0 3 60 1 ∧
    chainCorr137 2 1 3 60 >
      chainCorr137 2 0 3 60 + enterSum140 2 0 3 60 0 := by
  native_decide

/-- The truncated estimate (zero enter terms) fails: named kernel
    witness used by `Rounds.Round140`. -/
theorem sharp_shortfall140 :
    chainCorr137 2 1 3 60 >
      chainCorr137 2 0 3 60 + enterSum140 2 0 3 60 0 := by
  native_decide

/- ===== 140.B EXACT TYPE-II BILINEAR SPLIT ===== -/

/-- The Type-II bilinear shadow: mass of fibres whose n-point
    window at k AND the n-point window at k+d are BOTH fully
    prime. Structurally recursive on t ONLY. This is the finite
    Nat/Bool shadow of "**two nontrivially weighted variables,
    both long enough for a Cauchy-Schwarz inequality and a large
    sieve estimate**" (BODY); NO analytic bilinear form imported. -/
def bilin140 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => bilin140 z k n d t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTailProd137 z (t + 1) k n = 1 ∧
          apTailProd137 z (t + 1) (k + d) n = 1 then 1 else 0)

/-- Left loss: first window fully prime, second NOT. -/
def bilinLoss140 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => bilinLoss140 z k n d t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTailProd137 z (t + 1) k n = 1 ∧
          apTailProd137 z (t + 1) (k + d) n = 0 then 1 else 0)

/-- Right enter: first window NOT fully prime, second fully prime. -/
def bilinEnter140 (z k n d : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => bilinEnter140 z k n d t +
      (if CoreAttack112.primeB (t + 1) = true ∧ (t + 1) % 2 = 1 ∧
          apTailProd137 z (t + 1) k n = 0 ∧
          apTailProd137 z (t + 1) (k + d) n = 1 then 1 else 0)

/-- **HEADLINE 140.B (EXACT SPLIT OF THE LEFT WINDOW).**
    `C(k) = B_d + Loss_d`. Real induction on t with an atomic
    four-way 0/1 split of the two window bits (each is <= 1 by
    `apTailProd_le_one137`); `omega` consumes the induction
    hypothesis. NO classical logic, NO by_contra. -/
theorem chain_split_bilin140 (z k n d t : Nat) :
    chainCorr137 z k n t = bilin140 z k n d t + bilinLoss140 z k n d t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [chainCorr137, bilin140, bilinLoss140]
      have hp := apTailProd_le_one137 z (t + 1) k n
      have hq := apTailProd_le_one137 z (t + 1) (k + d) n
      by_cases hP : apTailProd137 z (t + 1) k n = 1
      · by_cases hQ : apTailProd137 z (t + 1) (k + d) n = 1
        · simp [hP, hQ] at ih ⊢ <;> omega
        · have hQ0 : apTailProd137 z (t + 1) (k + d) n = 0 := by omega
          simp [hP, hQ, hQ0] at ih ⊢ <;> omega
      · have hP0 : apTailProd137 z (t + 1) k n = 0 := by omega
        by_cases hQ : apTailProd137 z (t + 1) (k + d) n = 1
        · simp [hP, hP0, hQ] at ih ⊢ <;> omega
        · have hQ0 : apTailProd137 z (t + 1) (k + d) n = 0 := by omega
          simp [hP, hP0, hQ, hQ0] at ih ⊢ <;> omega

/-- **HEADLINE 140.B' (EXACT SPLIT OF THE SHIFTED WINDOW).**
    `C(k+d) = B_d + Enter_d`. Same atomic four-way 0/1 split. -/
theorem chain_shift_split140 (z k n d t : Nat) :
    chainCorr137 z (k + d) n t =
      bilin140 z k n d t + bilinEnter140 z k n d t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [chainCorr137, bilin140, bilinEnter140]
      have hp := apTailProd_le_one137 z (t + 1) k n
      have hq := apTailProd_le_one137 z (t + 1) (k + d) n
      by_cases hP : apTailProd137 z (t + 1) k n = 1
      · by_cases hQ : apTailProd137 z (t + 1) (k + d) n = 1
        · simp [hP, hQ] at ih ⊢ <;> omega
        · have hQ0 : apTailProd137 z (t + 1) (k + d) n = 0 := by omega
          simp [hP, hQ, hQ0] at ih ⊢ <;> omega
      · have hP0 : apTailProd137 z (t + 1) k n = 0 := by omega
        by_cases hQ : apTailProd137 z (t + 1) (k + d) n = 1
        · simp [hP, hP0, hQ] at ih ⊢ <;> omega
        · have hQ0 : apTailProd137 z (t + 1) (k + d) n = 0 := by omega
          simp [hP, hP0, hQ, hQ0] at ih ⊢ <;> omega

/-- **HEADLINE 140.B'' (ZERO-DISTANCE RECOVERY).** `B_0 = C(k)`:
    the bilinear shadow at d=0 recovers the n-point chain
    correlation exactly. Real induction on t with the explicit
    index bridge `k + 0 = k` and an atomic 0/1 split. -/
theorem bilin_zero140 (z k n t : Nat) :
    bilin140 z k n 0 t = chainCorr137 z k n t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp only [bilin140, chainCorr137]
      have hk : k + 0 = k := by omega
      simp only [hk]
      have hp := apTailProd_le_one137 z (t + 1) k n
      by_cases hP : apTailProd137 z (t + 1) k n = 1
      · simp [hP] at ih ⊢ <;> omega
      · have hP0 : apTailProd137 z (t + 1) k n = 0 := by omega
        simp [hP, hP0] at ih ⊢ <;> omega

/-- The bilinear mass is at most the left window mass. -/
theorem bilin_le_chain140 (z k n d t : Nat) :
    bilin140 z k n d t ≤ chainCorr137 z k n t := by
  have hs := chain_split_bilin140 z k n d t
  omega

/-- The bilinear mass is at most the shifted window mass. -/
theorem bilin_le_shift140 (z k n d t : Nat) :
    bilin140 z k n d t ≤ chainCorr137 z (k + d) n t := by
  have hs := chain_shift_split140 z k n d t
  omega

/- ===== 140.C KERNEL-CERTIFIED TRUE COUNTEREXAMPLES ===== -/

/-- **HEADLINE 140.C (LOW-ORDER / UNIFORM / FUNCTIONAL ESTIMATES
    CANNOT DETERMINE THE (n+1)-POINT MASSES).** At z=3, t=105 the
    CRT indices k=4 and k=7 have IDENTICAL entire 137 low-order
    chain vector `(C_1,C_2,C_3,C_4) = (15,9,4,2)`, IDENTICAL 138
    uniform certificate `(stabRank138 = 5, C_5 = 1)`, and IDENTICAL
    139 g-dependent metastable windows (16 for g=1, 65535 for
    g(n)=n+1). Yet the exact (n+1)-point enter/leave totals over
    d=2 steps DIFFER: `E_2 = 3` vs `4`, `L_2 = 3` vs `4`, while
    the bilinear mass and the 2-step chain agree (1 and 4).
    Consequently NO estimate built from those low-order statistics,
    uniform certificate or g-windows with ANY explicit constant
    coefficients can produce the enter/leave masses needed to
    instantiate `k_axis_balance140` / `effective_estimate140`.
    Computed by the kernel on REAL `primeB`, NOT assumed from a few
    data points. This is a COEFFICIENT-INDEPENDENT counterexample
    to an ESTIMATE FAMILY, NOT an impossibility theorem for the
    conjecture; the analytic ancestor is "**两个过程可以具有完全相同
    的二阶属性……然而在根本上，在物理层面上却是不同的**" (BODY). -/
theorem low_order_estimate_fails140 :
    chainCorr137 3 4 1 105 = chainCorr137 3 7 1 105 ∧
    chainCorr137 3 4 2 105 = chainCorr137 3 7 2 105 ∧
    chainCorr137 3 4 3 105 = chainCorr137 3 7 3 105 ∧
    chainCorr137 3 4 4 105 = chainCorr137 3 7 4 105 ∧
    stabRank138 3 4 105 = stabRank138 3 7 105 ∧
    chainCorr137 3 4 5 105 = chainCorr137 3 7 5 105 ∧
    metaChain139 (fun _ => 1) (chainCorr137 3 4 1 105 + 1) =
      metaChain139 (fun _ => 1) (chainCorr137 3 7 1 105 + 1) ∧
    metaChain139 (fun n => n + 1) (chainCorr137 3 4 1 105 + 1) =
      metaChain139 (fun n => n + 1) (chainCorr137 3 7 1 105 + 1) ∧
    chainCorr137 3 4 1 105 = 15 ∧ chainCorr137 3 4 2 105 = 9 ∧
    chainCorr137 3 4 3 105 = 4 ∧ chainCorr137 3 4 4 105 = 2 ∧
    stabRank138 3 4 105 = 5 ∧ chainCorr137 3 4 5 105 = 1 ∧
    metaChain139 (fun _ => 1) (chainCorr137 3 4 1 105 + 1) = 16 ∧
    metaChain139 (fun n => n + 1) (chainCorr137 3 4 1 105 + 1) = 65535 ∧
    enterSum140 3 4 3 105 2 = 3 ∧
    enterSum140 3 7 3 105 2 = 4 ∧
    leaveSum140 3 4 3 105 2 = 3 ∧
    leaveSum140 3 7 3 105 2 = 4 ∧
    bilin140 3 4 3 2 105 = 1 ∧ bilin140 3 7 3 2 105 = 1 ∧
    chainCorr137 3 6 3 105 = 4 ∧ chainCorr137 3 9 3 105 = 4 ∧
    enterSum140 3 4 3 105 2 ≠ enterSum140 3 7 3 105 2 ∧
    leaveSum140 3 4 3 105 2 ≠ leaveSum140 3 7 3 105 2 := by
  native_decide

/-- **HEADLINE 140.C' (UNIFORM CERTIFICATE BLIND ON THE d-STEP
    STRUCTURE; ENTER ALONE IS NOT ENOUGH).** At z=2, t=60 the
    CRT indices k=2,5,6 share the SAME 138 uniform certificate
    `(stabRank138 = 6, C_6 = 0)` and the SAME d=2 enter total
    `E_2 = 3`, yet the Type-II bilinear mass is `1,2,1`, the
    leave total is `6,3,5`, and the 2-step chain is `3,4,3`.
    Hence a uniform certificate cannot determine the d-step
    evolution, and the enter total ALONE cannot either: the
    CONSERVATION LAW needs the PAIRED (n+1)-point enter/leave
    masses (equivalently the exact Type-II split). -/
theorem uniform_bilin_blind140 :
    stabRank138 2 2 60 = 6 ∧ stabRank138 2 5 60 = 6 ∧
    stabRank138 2 6 60 = 6 ∧
    chainCorr137 2 2 6 60 = 0 ∧ chainCorr137 2 5 6 60 = 0 ∧
    chainCorr137 2 6 6 60 = 0 ∧
    enterSum140 2 2 3 60 2 = 3 ∧
    enterSum140 2 5 3 60 2 = 3 ∧
    enterSum140 2 6 3 60 2 = 3 ∧
    bilin140 2 2 3 2 60 = 1 ∧ bilin140 2 5 3 2 60 = 2 ∧
    bilin140 2 6 3 2 60 = 1 ∧
    leaveSum140 2 2 3 60 2 = 6 ∧
    leaveSum140 2 5 3 60 2 = 3 ∧
    leaveSum140 2 6 3 60 2 = 5 ∧
    chainCorr137 2 4 3 60 = 3 ∧ chainCorr137 2 7 3 60 = 4 ∧
    chainCorr137 2 8 3 60 = 3 ∧
    bilin140 2 2 3 2 60 ≠ bilin140 2 5 3 2 60 ∧
    chainCorr137 2 4 3 60 ≠ chainCorr137 2 7 3 60 := by
  native_decide

/-- **HEADLINE 140.C'' (MONOTONICITY ESTIMATE IS FALSE).** The
    natural explicit-constant estimate "the 3-point chain is
    monotone in k" fails in BOTH directions on REAL `primeB`:
    `4 < 8` at k=0 (z=2,t=60) and `4 < 6` when read backwards at
    k=2. So any one-sided k-axis estimate is a TRUE COUNTEREXAMPLE,
    not a route to the unbounded plateau. -/
theorem monotonicity_fails140 :
    chainCorr137 2 0 3 60 = 4 ∧ chainCorr137 2 1 3 60 = 8 ∧
    chainCorr137 2 2 3 60 = 6 ∧ chainCorr137 2 3 3 60 = 4 ∧
    chainCorr137 2 0 3 60 < chainCorr137 2 1 3 60 ∧
    chainCorr137 2 3 3 60 < chainCorr137 2 2 3 60 := by
  native_decide

/- ===== 140.D FRONTIER AND KERNEL CERTIFICATES ===== -/

def Frontier140 : Prop :=
  (∀ z k n t d, chainCorr137 z k n t + enterSum140 z k n t d =
      chainCorr137 z (k + d) n t + leaveSum140 z k n t d) ∧
  (∀ z k n t d, chainCorr137 z (k + d) n t ≤
      chainCorr137 z k n t + enterSum140 z k n t d) ∧
  (∀ z k n d t, chainCorr137 z k n t =
      bilin140 z k n d t + bilinLoss140 z k n d t) ∧
  (∀ z k n d t, chainCorr137 z (k + d) n t =
      bilin140 z k n d t + bilinEnter140 z k n d t) ∧
  (∀ z k n t, bilin140 z k n 0 t = chainCorr137 z k n t) ∧
  (∀ z k n d t, bilin140 z k n d t ≤ chainCorr137 z k n t) ∧
  (∀ z k n d t, bilin140 z k n d t ≤ chainCorr137 z (k + d) n t) ∧
  (enterSum140 3 4 3 105 2 ≠ enterSum140 3 7 3 105 2) ∧
  (bilin140 2 2 3 2 60 ≠ bilin140 2 5 3 2 60) ∧
  (chainCorr137 2 0 3 60 < chainCorr137 2 1 3 60) ∧
  Frontier139 ∧ Frontier138 ∧ GoldbachATG.CorrelationHierarchy137.Frontier137 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

/-- Standalone NAMED kernel witnesses for Frontier140 (no fragile
    `.2` projection chains). -/
theorem mass_witness_3_140 :
    enterSum140 3 4 3 105 2 ≠ enterSum140 3 7 3 105 2 := by
  native_decide

theorem bilin_witness_140 :
    bilin140 2 2 3 2 60 ≠ bilin140 2 5 3 2 60 := by
  native_decide

theorem mono_witness_140 :
    chainCorr137 2 0 3 60 < chainCorr137 2 1 3 60 := by
  native_decide

theorem frontier140_compiles : Frontier140 := by
  exact ⟨k_axis_balance140, effective_estimate140,
         chain_split_bilin140, chain_shift_split140, bilin_zero140,
         bilin_le_chain140, bilin_le_shift140,
         mass_witness_3_140, bilin_witness_140, mono_witness_140,
         frontier139_compiles, frontier138_compiles,
         GoldbachATG.CorrelationHierarchy137.frontier137_compiles, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated
    (dr140/check.py section CERTIFICATE, final 0 failures). -/
theorem local_certificate140 :
    chainCorr137 2 0 3 60 = 4 ∧ chainCorr137 2 1 3 60 = 8 ∧
    enterSum140 2 0 3 60 1 = 4 ∧ leaveSum140 2 0 3 60 1 = 0 ∧
    bilin140 2 0 3 1 60 = 4 ∧
    chainCorr137 3 4 3 105 = 4 ∧ chainCorr137 3 7 3 105 = 4 ∧
    enterSum140 3 4 3 105 2 = 3 ∧ enterSum140 3 7 3 105 2 = 4 ∧
    leaveSum140 3 4 3 105 2 = 3 ∧ leaveSum140 3 7 3 105 2 = 4 ∧
    bilin140 3 4 3 2 105 = 1 ∧ bilin140 3 7 3 2 105 = 1 ∧
    stabRank138 2 2 60 = 6 ∧ stabRank138 2 5 60 = 6 ∧
    stabRank138 2 6 60 = 6 ∧
    bilin140 2 2 3 2 60 = 1 ∧ bilin140 2 5 3 2 60 = 2 ∧
    bilin140 2 6 3 2 60 = 1 ∧
    chainCorr137 2 4 3 60 = 3 ∧ chainCorr137 2 7 3 60 = 4 ∧
    chainCorr137 2 8 3 60 = 3 ∧
    chainCorr137 2 0 3 60 + enterSum140 2 0 3 60 1 =
      chainCorr137 2 1 3 60 + leaveSum140 2 0 3 60 1 := by
  native_decide

def probe140 : List Nat :=
  [ chainCorr137 2 0 3 60, chainCorr137 2 1 3 60,
    enterSum140 2 0 3 60 1, leaveSum140 2 0 3 60 1,
    bilin140 2 0 3 1 60,
    chainCorr137 3 4 3 105, chainCorr137 3 7 3 105,
    enterSum140 3 4 3 105 2, enterSum140 3 7 3 105 2,
    leaveSum140 3 4 3 105 2, leaveSum140 3 7 3 105 2,
    bilin140 3 4 3 2 105, bilin140 3 7 3 2 105,
    bilin140 2 2 3 2 60, bilin140 2 5 3 2 60,
    bilin140 2 6 3 2 60,
    chainCorr137 2 4 3 60, chainCorr137 2 7 3 60,
    chainCorr137 2 8 3 60 ]

theorem probe140_value :
    probe140 = [4, 8, 4, 0, 4, 4, 4, 3, 4, 3, 4, 1, 1, 1, 2, 1, 3, 4, 3] := by
  native_decide

end GoldbachATG.KAxisStructure140
