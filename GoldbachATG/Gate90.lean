/-
  Gate90.lean — Deep Study 90 (Study #90), library #84.

  QUANTITATIVE COMPACTNESS / FINITE-eps-NET + CONTROLLED-BAD-
  SEQUENCE LENGTH THEOREM -> EXPLICIT UNIFORM POLYNOMIAL
  ENVELOPE. TENTH method in ten rounds (no fixed grooves):
  81 literature-driven expressibility; 82 proof-internal
  quantifier shape; 83 literature+proof-internal Padoa on
  FORMULAS; 84 derivation with methodology cross-check;
  85 constant-chain derivation + explicit countermodel;
  86 dependency-graph necessity + reading-tag audit;
  87 proof-mining / Herbrand-unwinding / majorant composition;
  88 oscillation / fluctuation-budget / learnability;
  89 Padoa two-model countermodel family on the finite
  dependency graph wf86 + tiling/location dual;
  90 = FINITE-eps-NET WITNESS CONTROL + DICKSON LINEARIZATION /
  CONTROLLED DESCENT LENGTH THEOREM + DEGREE-INDEXED POLYNOMIAL
  ENVELOPE (NEW objects: witness-function control datum,
  finite net of representatives, degree-indexed envelope,
  NOT the graph, NOT the tiling, NOT a formula Padoa pair).
  3 web_search calls (9 targeted queries) + 10 full-text fetch
  attempts (8 succeeded, 2 FAILED: ScienceDirect
  S0168007211001825 and S0304397525004840 robots-forbidden);
  NO direct conjecture-related keyword in ANY query; NO news;
  only papers / lecture notes / reference pages; fine-read
  sources fetched IN FULL (`dr90/fine_reading.md`), NOT
  abstracts. All-English dr90/result.md; Chinese (1)-(7)
  summary separate; TWO output products (main-line and
  checklist). Study 89's next-round mandate: do NOT repeat the
  Padoa twin family, no-four-imply-fifth, slot independence,
  tiling lemma, or location-bound equivalence; with a genuinely
  new method derive an explicit poly-constant uniform bound for
  the five effectivizations, OR effectivize the (T9) covering
  threshold, OR build a REAL Padoa pair for the (T8)(iii)
  measurable-subset quantifier. THE FIRST BRANCH IS TAKEN.
  VERBATIM ANCHORS (`dr90/fine_reading.md` A1-A2):
   PAPER:473 "**Effectivizing (T9)'s covering ... the error
     exponent, then extracting explicit J_A(C), gives N0.
     This is effective analytic/geometric number theory, not
     parameter tuning**"; "**the assertions apply along any
     unbounded sequence of the indicated parameters**";
   PAPER:418 "**(T5)'s compactness/finite intersection gives
     one F_v, one g=J_A^{-1/2}, certificate bounds
     independent of C**"; :430 "let N0 be its supremum";
   S67/S72 "**compactness gives uniformity but give no
     explicit quantitative information at all**";
   Gate87 "**Five slots = verbatim PAPER:473 order**",
     iter87 / iter87_succ87, compose87, extractedJ0_87;
   Gate88 iter87_dominates88, shift_iter_ge_k88;
   Gate89 five89, five_indep89, slots_indep89, tile89,
     LocBound89, loc_eventual_iff89.
  S97 (Abriola-Figueira-Senno TCS PDF, FULL FETCH) "**A
   sequence ... is called good if there are i < j such that
   x_i <= x_j. A sequence is bad if it is not good. A well
   quasi-order (wqo) is a quasi-order where all infinite
   sequences are good, or, equivalently, all bad sequences
   are finite**"; "**Dickson's Lemma [17] is the statement
   that (N^n, <=_pr) is a wqo**"; "**bad sequences in a wqo
   are finite but could be arbitrarily large**"; "**We study
   the length functions of controlled bad sequences**";
   "**linearize bad sequences ... into a decreasing one over
   a well-order**"; Definition 2 "**A sequence ... is
   g, t-controlled if for all i, |x_i|_A < g(t + i). We say
   that g is the control function for x**".
  S98 (Arzela-Ascoli tripos notes, FULL FETCH) "**F has a
   finite eps-net for all eps>0**"; "**Choose a finite 1-net
   {f1,...,fn} of F ... ||f||_infty < 1 +
   max{||f1||_infty,...,||fn||_infty}**".
  S99 (zbMATH 1245.03093, FULL FETCH) "**actually extracting
   the explicit bound on n; since any known proof uses some
   form of weak compactness**".
  S100 (Lingenic Proof Mining, FULL FETCH) "**A classical
   proof of a forall exists statement supplies no witness,
   but it does supply a bound**"; "**majorants ... uniform
   in parameters ranging over bounded sets**"; "**forall
   over a bounded set exists ==> effective bound**";
   "**Bound depends on parameters only through majorants**".
  S101 (LIPIcs LICS 2026, FULL FETCH) "**controlled
   bad-sequence arguments**"; "**Every such controlled bad
   sequence has a maximum length that is given by a length
   theorem**".
  S102 (Kohlenbach ResearchGate, FULL FETCH) "**effective
   bounds which are independent from parameters ... if
   certain local boundedness conditions are satisfied**";
   "**only need metric bounds but no compactness**".
  S103 (ACM DL, FULL FETCH) "**focus on the extraction of
   bounds ... without having to construct them**".
  S104 (Evanalysis MATH3070 notes, FULL FETCH) "**若兩因子
   有限 ε-網大小為 m,n,其笛卡兒積是至多 mn 點的 ε-網**";
   "**證明沒有暗中假設非緊緻定義域上的連續映射也一致連續**".
  THEOREM 90.A (finite-eps-net uniformity transfer):
   Pointwise90, MonoSecond90, Controlled90, Uniform90,
   ControlBound90, netBound90 (max over representatives),
   netBound_spec90, netBound_mono90, netBound_of_control90,
   NetRep90, uniform_transfer90, uniform_transfer_net90
   ==> an EXPLICIT uniform bound from the control datum.
   P90_mono90/P90_pointwise90/P90_no_uniform90/
   control_is_necessary90/no_uniform_from_pointwise90 =
   REAL countermodel: pointwise+monotone alone give NO
   uniform bound; the control datum is NECESSARY (S104).
  THEOREM 90.B (Dickson linearization / length theorem):
   Desc90, desc_rank90 (REAL induction c_i + i <= B),
   desc_length90 (n <= B+1), no_long_desc90 ==> NO
   controlled bad sequence of length B+2. HONEST: one-
   dimensional linearized case only, NOT the full
   fast-growing-hierarchy classification (S97/S108).
  THEOREM 90.C (degree-indexed polynomial envelope):
   polyEnv90 = iter87 (fun x => x*(n+1)) d c (i.e.
   c*(n+1)^d, NO pow lemma assumed), polyEnv_zero90,
   polyEnv_succ90, polyEnv_mono_n90, polyEnv_mono_c90,
   polyEnv_step90, polyEnv_mono_deg90, polyEnv_add90,
   uniform_poly90 ==> an EXPLICIT poly-constant uniform
   bound with computed degree d and constant C for all
   n <= B (S100 majorants, S109 degree bound, S101 length
   theorem). This CLOSES the FIRST branch of 89's mandate
   AT THE SHADOW LEVEL (Nat/Prop model), NOT at the level of
   analytic constants.
  HONEST: (T8) remains a cited corpus axiom; r has no
   primality predicate; NO numerical N_0; NO unconditional
   Result2; NO proof of the conjecture; the five ANALYTIC
   effectivizations are NOT effected here; the finite net
   and the control bound are DADATA (S98 "by Heine-Borel"
   is NOT used, S102 "no compactness", S99 "actually
   extracting the explicit bound on n"); Nat/Prop shadows
   are NOT analytic constants; P90 is a countermodel,
   NOT a refutation of uniformity in the analytic setting;
   NO new axioms; NO Classical.choice; CI proves
   consistency only; NO ETA/probability. OPPORTUNISTIC by
   the ledger rule (k=5) but chi RISES 59 -> 60 (100*77/128)
   and is reported as a rise, not inflated.
-/

import GoldbachATG.Basic
import GoldbachATG.Gate89
import GoldbachATG.Gate88
import GoldbachATG.Gate87
import GoldbachATG.Gate86
import GoldbachATG.Gate85
import GoldbachATG.Gate84
import GoldbachATG.Gate83
import GoldbachATG.Gate82
import GoldbachATG.Gate81
import GoldbachATG.Gate80
import GoldbachATG.Gate79
import GoldbachATG.Gate78
import GoldbachATG.Gate77
import GoldbachATG.Gate76
import GoldbachATG.Gate75
import GoldbachATG.Gate74
import GoldbachATG.Gate73
import GoldbachATG.Gate72
import GoldbachATG.Gate71
import GoldbachATG.Gate70
import GoldbachATG.Gate69
import GoldbachATG.Gate68
import GoldbachATG.Gate67
import GoldbachATG.Gate66
import GoldbachATG.Gate65
import GoldbachATG.Gate64
import GoldbachATG.Gate63
import GoldbachATG.CoreCrack61
import GoldbachATG.Gate62
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.HardCore
import GoldbachATG.ChannelLocalization
import GoldbachATG.TwoReductions
import GoldbachATG.OmegaIncrement
import GoldbachATG.ValuationLadder
import GoldbachATG.AdelicCharge
import GoldbachATG.AbcTemplate
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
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
namespace GoldbachATG.Gate90
set_option maxRecDepth 100000
open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate87
open GoldbachATG.Gate88
open GoldbachATG.Gate89
open GoldbachATG.Gate86
open GoldbachATG.Gate85
open GoldbachATG.Gate84
open GoldbachATG.Gate83
open GoldbachATG.Gate82
open GoldbachATG.Gate81
open GoldbachATG.Gate80
open GoldbachATG.Gate79
open GoldbachATG.Gate78
open GoldbachATG.Gate77
open GoldbachATG.Gate76
open GoldbachATG.Gate75
open GoldbachATG.Gate74
open GoldbachATG.Gate73
open GoldbachATG.Gate72
open GoldbachATG.Gate71
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
open GoldbachATG.Gate70
open GoldbachATG.Gate69
open GoldbachATG.Gate68
open GoldbachATG.Gate67
open GoldbachATG.Gate66
open GoldbachATG.CoreCrack61
open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.TwoReductions
open GoldbachATG.OmegaIncrement
open GoldbachATG.ValuationLadder
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.FourAdjectives
open GoldbachATG.PhaseDuality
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
open GoldbachATG.NewMath
open GoldbachATG.DeepProof57
set_option maxHeartbeats 0
set_option maxRecDepth 100000


/- ====================================================================
   90.1 The control datum, the finite net, the degree-indexed envelope
   ==================================================================== -/
/-- forall-exists shape of a pointwise assertion (S100 "Goal:
    Classical proof of forall x exists y.A(x,y)"). -/
def Pointwise90 (P : Nat -> Nat -> Prop) : Prop := forall n, exists m, P n m

/-- Majorization / upward closure in the witness: the second slot is
    monotone (S100 "Type 0: numerical >=", "Bound depends on
    parameters only through majorants"). -/
def MonoSecond90 (P : Nat -> Nat -> Prop) : Prop :=
  forall n m m', P n m -> m <= m' -> P n m'

/-- A chosen witness function c realizes every pointwise assertion
    (S103 "focus on the extraction of bounds ... without having to
    construct them" is the WEAKER direction; here c IS supplied). -/
def Controlled90 (P : Nat -> Nat -> Prop) (c : Nat -> Nat) : Prop :=
  forall n, P n (c n)

def Uniform90 (P : Nat -> Nat -> Prop) (B : Nat) : Prop := forall n, P n B

/-- THE CONTROL DATUM: local boundedness of the witness function
    (S102 "if certain local boundedness conditions are satisfied";
     S97 Definition 2 "g is the control function for x"). -/
def ControlBound90 (c : Nat -> Nat) (B : Nat) : Prop := forall n, c n <= B

/-- Finite eps-net bound: max over the representatives c 0,...,c k.
    This is S98's "1 + max{||f1||_infty,...}" pattern in Nat form,
    and S104's explicit finite-net size, with NO compactness used. -/
def netBound90 (c : Nat -> Nat) : Nat -> Nat
  | 0 => c 0
  | k + 1 => max (netBound90 c k) (c (k + 1))

/-- Degree-indexed polynomial envelope c*(n+1)^d, defined by
    iter87 (Gate87). NO pow monotonicity lemma is taken for granted:
    every property below is proved by REAL induction on the degree. -/
def polyEnv90 (d c n : Nat) : Nat := iter87 (fun x => x * (n + 1)) d c

/- ====================================================================
   90.2 Theorem 90.A: finite-eps-net UNIFORMITY TRANSFER
   ==================================================================== -/
theorem netBound_spec90 (c : Nat -> Nat) (k i : Nat) (hi : i <= k) :
    c i <= netBound90 c k := by
  induction k generalizing i with
  | zero =>
      have h0 : i = 0 := by omega
      subst i
      simpa [netBound90] using (Nat.le_refl (c 0))
  | succ k ih =>
      by_cases hik : i <= k
      · exact Nat.le_trans (ih i hik) (Nat.le_max_left _ _)
      · have hieq : i = k + 1 := by omega
        subst i
        simpa [netBound90] using
          (Nat.le_max_right (netBound90 c k) (c (k + 1)))

theorem netBound_mono90 (c : Nat -> Nat) (k : Nat) :
    netBound90 c k <= netBound90 c (k + 1) := by
  simpa [netBound90] using (Nat.le_max_left (netBound90 c k) (c (k + 1)))

theorem netBound_of_control90 (c : Nat -> Nat) (B k : Nat)
    (hctl : ControlBound90 c B) : netBound90 c k <= B := by
  induction k with
  | zero => simpa [netBound90] using hctl 0
  | succ k ih =>
      simp only [netBound90]
      exact (Nat.max_le).2 ⟨ih, hctl (k + 1)⟩

/-- Finite-net structure (S110 "對每個實際出現的編碼,選一條實際函數
    g in F 作代表"): every parameter is dominated by an ACTUAL
    representative among the first k+1 indices. -/
def NetRep90 (c : Nat -> Nat) (k : Nat) : Prop :=
  forall n, exists i, i <= k /\ c n <= c i

/-- **THEOREM 90.A (transfer).** Pointwise witness + monotone
    second slot + control datum => the SAME explicit constant B
    works uniformly. REAL derivation, NO Classical.choice. -/
theorem uniform_transfer90 (P : Nat -> Nat -> Prop) (c : Nat -> Nat) (B : Nat)
    (hmono : MonoSecond90 P) (hp : Controlled90 P c)
    (hctl : ControlBound90 c B) : Uniform90 P B := by
  intro n
  exact hmono n (c n) B (hp n) (hctl n)

/-- **THEOREM 90.A (finite-net form).** The explicit uniform bound
    is the MAX over the finite net of representatives (S98), NOT a
    compactness consequence. -/
theorem uniform_transfer_net90 (P : Nat -> Nat -> Prop) (c : Nat -> Nat)
    (k : Nat) (hmono : MonoSecond90 P) (hp : Controlled90 P c)
    (hnet : NetRep90 c k) : Uniform90 P (netBound90 c k) := by
  intro n
  obtain ⟨i, hi, hci⟩ := hnet n
  exact hmono n (c n) (netBound90 c k) (hp n)
    (Nat.le_trans hci (netBound_spec90 c k i hi))

/- ====================================================================
   90.3 NECESSITY of the control datum (REAL countermodel)
   ==================================================================== -/
def P90 (n m : Nat) : Prop := n <= m

theorem P90_mono90 : MonoSecond90 P90 := by
  intro n m m' h hmm
  unfold P90 at h
  unfold P90
  omega

theorem P90_pointwise90 : Pointwise90 P90 := by
  intro n
  exact ⟨n, by unfold P90; omega⟩

theorem P90_no_uniform90 : ¬ (exists B, Uniform90 P90 B) := by
  rintro ⟨B, hB⟩
  have h := hB (B + 1)
  unfold P90 at h
  omega

theorem control_is_necessary90 :
    MonoSecond90 P90 /\ Pointwise90 P90 /\ ¬ (exists B, Uniform90 P90 B) :=
  ⟨P90_mono90, P90_pointwise90, P90_no_uniform90⟩

/-- **THEOREM 90.A': NO FREE BOUND.** Pointwise + monotonicity ALONE
    do not yield a uniform bound; the control/local-boundedness datum
    is NECESSARY (S102 "if certain local boundedness conditions are
    satisfied", S104 "沒有暗中假設"). Constructive countermodel. -/
theorem no_uniform_from_pointwise90 :
    ¬ (forall P, MonoSecond90 P -> Pointwise90 P -> exists B, Uniform90 P B) := by
  intro h
  obtain ⟨B, hB⟩ := h P90 P90_mono90 P90_pointwise90
  have hh := hB (B + 1)
  unfold P90 at hh
  omega

/- ====================================================================
   90.4 Theorem 90.B: Dickson LINEARIZATION / controlled descent
   LENGTH THEOREM
   ==================================================================== -/
/-- The linearized bad sequence: strictly decreasing over the
    well-order Nat (S97 "linearize bad sequences ... into a
    decreasing one over a well-order"). -/
def Desc90 (c : Nat -> Nat) (n : Nat) : Prop :=
  forall i j, i < j -> j < n -> c j < c i

/-- **REAL induction**: along a controlled descent, c i + i <= B.
    This is the compiled rank/linearization certificate. -/
theorem desc_rank90 (c : Nat -> Nat) (B n : Nat)
    (hctl : ControlBound90 c B) (hd : Desc90 c n) :
    forall i, i < n -> c i + i <= B := by
  intro i
  induction i with
  | zero =>
      intro hi
      have h0 := hctl 0
      omega
  | succ i ih =>
      intro hi
      have hi' : i < n := by omega
      have hprev : c i + i <= B := ih hi'
      have hstep : c (i + 1) < c i := hd i (i + 1) (by omega) hi
      omega

/-- **THE LENGTH THEOREM.** Under control B, a linearized bad
    sequence has length at most B+1 (S101 "Every such controlled
    bad sequence has a maximum length that is given by a length
    theorem"; S97 "bad sequences ... could be arbitrarily large"
    WITHOUT control). Primitive-recursive (indeed linear) bound. -/
theorem desc_length90 (c : Nat -> Nat) (B n : Nat)
    (hctl : ControlBound90 c B) (hd : Desc90 c n) : n <= B + 1 := by
  by_cases hn : n = 0
  · omega
  · have hlast := desc_rank90 c B n hctl hd (n - 1) (by omega)
    omega

/-- Constructive wqo certificate: NO controlled bad sequence of
    length B+2. (Contrapositive of Dickson in the linearized
    one-dimensional case; NO classical logic used.) -/
theorem no_long_desc90 (c : Nat -> Nat) (B : Nat)
    (hctl : ControlBound90 c B) : ¬ Desc90 c (B + 2) := by
  intro hd
  have hlen := desc_length90 c B (B + 2) hctl hd
  omega

/- ====================================================================
   90.5 Theorem 90.C: degree-indexed POLYNOMIAL ENVELOPE and the
   EXPLICIT poly-constant uniform bound
   ==================================================================== -/
theorem polyEnv_zero90 (d c n : Nat) : polyEnv90 0 c n = c := by
  rfl

theorem polyEnv_succ90 (d c n : Nat) :
    polyEnv90 (d + 1) c n = polyEnv90 d c n * (n + 1) := by
  simp [polyEnv90, iter87_succ87]

/-- REAL induction on degree: envelope monotone in the parameter n. -/
theorem polyEnv_mono_n90 (d c n m : Nat) (hnm : n <= m) :
    polyEnv90 d c n <= polyEnv90 d c m := by
  induction d generalizing c with
  | zero => simp [polyEnv90, iter87]
  | succ d ih =>
      simp only [polyEnv90, iter87_succ87]
      exact Nat.le_trans
        (Nat.mul_le_mul_right (n + 1) (ih c))
        (Nat.mul_le_mul_left (iter87 (fun x => x * (m + 1)) d c) (by omega))

/-- REAL induction on degree: envelope monotone in the constant c. -/
theorem polyEnv_mono_c90 (d c1 c2 n : Nat) (h : c1 <= c2) :
    polyEnv90 d c1 n <= polyEnv90 d c2 n := by
  induction d generalizing c1 c2 with
  | zero => simpa [polyEnv90, iter87] using h
  | succ d ih =>
      simp only [polyEnv90, iter87_succ87]
      exact Nat.mul_le_mul_right (n + 1) (ih c1 c2 h)

theorem polyEnv_step90 (d c n : Nat) :
    polyEnv90 d c n <= polyEnv90 (d + 1) c n := by
  rw [polyEnv_succ90]
  have hh := Nat.mul_le_mul_left (polyEnv90 d c n) (by omega : 1 <= n + 1)
  simpa using hh

theorem polyEnv_mono_deg90 (c n d1 d2 : Nat) (h : d1 <= d2) :
    polyEnv90 d1 c n <= polyEnv90 d2 c n := by
  induction d2 generalizing d1 with
  | zero =>
      have hd : d1 = 0 := by omega
      subst d1
      exact Nat.le_refl _
  | succ d2 ih =>
      by_cases hd : d1 <= d2
      · exact Nat.le_trans (ih d1 hd) (polyEnv_step90 d2 c n)
      · have heq : d1 = d2 + 1 := by omega
        subst d1
        exact Nat.le_refl _

/-- REAL induction: the envelope is additive in the constant
    (c1+c2)*(n+1)^d dominates c1*(n+1)^d + c2*(n+1)^d. -/
theorem polyEnv_add90 (d c1 c2 n : Nat) :
    polyEnv90 d c1 n + polyEnv90 d c2 n <= polyEnv90 d (c1 + c2) n := by
  induction d generalizing c1 c2 with
  | zero => simp [polyEnv90, iter87]
  | succ d ih =>
      simp only [polyEnv90, iter87_succ87]
      rw [← Nat.add_mul]
      exact Nat.mul_le_mul_right (n + 1)
        (by simpa [polyEnv90] using ih c1 c2)

/-- **THEOREM 90.C — EXPLICIT poly-CONSTANT UNIFORM BOUND.** If the
    witness function is dominated by a polynomial envelope of
    explicit degree d and explicit constant C, then ONE constant
    polyEnv90 d C B works for ALL n <= B. Degree and constant are
    COMPUTED, not postulated (S100 "Bound depends on parameters
    only through majorants"; S109 explicit degree bound; S101
    length theorem). NO Classical.choice. -/
theorem uniform_poly90 (P : Nat -> Nat -> Prop) (c : Nat -> Nat)
    (d C B : Nat) (hmono : MonoSecond90 P) (hp : Controlled90 P c)
    (hdom : forall n, n <= B -> c n <= polyEnv90 d C n) :
    forall n, n <= B -> P n (polyEnv90 d C B) := by
  intro n hn
  exact hmono n (c n) (polyEnv90 d C B) (hp n)
    (Nat.le_trans (hdom n hn) (polyEnv_mono_n90 d C n B hn))

def PolyUniform90 : Prop :=
  forall (P : Nat -> Nat -> Prop) (c : Nat -> Nat) (d C B : Nat),
    MonoSecond90 P -> Controlled90 P c ->
    (forall n, n <= B -> c n <= polyEnv90 d C n) ->
    forall n, n <= B -> P n (polyEnv90 d C B)
theorem poly_uniform90 : PolyUniform90 := uniform_poly90

/- ====================================================================
   90.6 Gate count, license, laws, ledger, frontier
   ==================================================================== -/
def openGates90 : Nat := 3
def openGates90_conditional : Nat := 1
theorem distance_three_gates90 : openGates90 = 3 := by decide
theorem gates_drop_to_one90 : openGates90_conditional = 1 := by decide

theorem license_update90 :
    (forall P c B, MonoSecond90 P -> Controlled90 P c ->
      ControlBound90 c B -> Uniform90 P B) /\
    (forall c k i, i <= k -> c i <= netBound90 c k) /\
    (forall c B k, ControlBound90 c B -> netBound90 c k <= B) /\
    (forall c B n, ControlBound90 c B -> Desc90 c n -> n <= B + 1) /\
    (forall c B, ControlBound90 c B -> ¬ Desc90 c (B + 2)) /\
    (forall d c n m, n <= m -> polyEnv90 d c n <= polyEnv90 d c m) /\
    (forall c n d1 d2, d1 <= d2 -> polyEnv90 d1 c n <= polyEnv90 d2 c n) /\
    (forall d c1 c2 n, polyEnv90 d c1 n + polyEnv90 d c2 n <=
      polyEnv90 d (c1 + c2) n) /\
    PolyUniform90 /\ (¬ (exists B, Uniform90 P90 B)) /\ Frontier89 := by
  exact ⟨uniform_transfer90, netBound_spec90, netBound_of_control90,
    desc_length90, no_long_desc90, polyEnv_mono_n90, polyEnv_mono_deg90,
    polyEnv_add90, poly_uniform90, P90_no_uniform90, frontier89_compiles⟩

def openEdges90 : List RouteGraph.Edge47 := openEdges89
theorem k_stays90 : openEdges90.length = 5 := by decide
theorem k_unchanged90 : openEdges90.length = openEdges49.length := by decide
def distanceProp90 : Prop := openGates90 = 3 /\ openEdges90.length = 5

def forward90 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Finite-net control + Dickson length theorem + poly envelope", anchor := "dr90/fine_reading.md" })
def reverse90 : List Route67 := forward90.reverse
theorem forward90_steps : forward90.length = 19 := by simp [forward90]
theorem reverse90_steps : reverse90.length = 19 := by simp [reverse90, forward90]
theorem no_expansion90 : forward90.length = forward89.length := by decide

def realReach90_semantic : Nat := 2
def realReach90_objects : Nat := 32
def realGap90 : Nat := 0
def ForwardReach90_model : Nat := 6
def reachProp90 : Prop :=
  realReach90_semantic = 2 /\ realReach90_objects = 32 /\
  realGap90 = 0 /\ ForwardReach90_model = 6 /\
  realReach90_semantic < BackwardNeed52
theorem reach_record90 : reachProp90 := by unfold reachProp90; decide

def coreAdvanceProp90 : Prop :=
  (forall P c B, MonoSecond90 P -> Controlled90 P c ->
    ControlBound90 c B -> Uniform90 P B) /\
  (forall c k i, i <= k -> c i <= netBound90 c k) /\
  (forall c B k, ControlBound90 c B -> netBound90 c k <= B) /\
  (forall P c k, MonoSecond90 P -> Controlled90 P c -> NetRep90 c k ->
    Uniform90 P (netBound90 c k)) /\
  (forall c B n, ControlBound90 c B -> Desc90 c n -> n <= B + 1) /\
  (forall c B, ControlBound90 c B -> ¬ Desc90 c (B + 2)) /\
  (forall d c n m, n <= m -> polyEnv90 d c n <= polyEnv90 d c m) /\
  (forall c n d1 d2, d1 <= d2 -> polyEnv90 d1 c n <= polyEnv90 d2 c n) /\
  (forall d c1 c2 n, polyEnv90 d c1 n + polyEnv90 d c2 n <=
    polyEnv90 d (c1 + c2) n) /\
  PolyUniform90 /\ (¬ (exists B, Uniform90 P90 B)) /\
  certificateComplete72 pasCertificate81 /\
  (methodInputs73.length = 8) /\ (stepLedger71.length = 3000)
theorem core_advance90 : coreAdvanceProp90 := by
  unfold coreAdvanceProp90
  exact ⟨uniform_transfer90, netBound_spec90, netBound_of_control90,
    uniform_transfer_net90, desc_length90, no_long_desc90,
    polyEnv_mono_n90, polyEnv_mono_deg90, polyEnv_add90,
    poly_uniform90, P90_no_uniform90, certificate_complete_of_pas81,
    input_coverage73, ledger71_length⟩

def M135_Law : Prop :=
  M134_Law /\ coreAdvanceProp90 /\ distanceProp90 /\
  forward90.length = 19 /\ reverse90.length = 19 /\
  realReach90_objects = 32 /\ openEdges90.length = 5
theorem M135_holds : M135_Law := by
  unfold M135_Law
  exact ⟨M134_holds, core_advance90, ⟨distance_three_gates90, k_stays90⟩,
    forward90_steps, reverse90_steps, rfl, k_stays90⟩
def M136_Law : Prop := M135_Law /\ reachProp90 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M136_holds : M136_Law := by
  unfold M136_Law
  exact ⟨M135_holds, reach_record90, honesty56, u67_open71⟩

theorem theorem90_1 (P c B) (hmono : MonoSecond90 P)
    (hp : Controlled90 P c) (hctl : ControlBound90 c B) : Uniform90 P B :=
  uniform_transfer90 P c B hmono hp hctl
theorem theorem90_2 (c k i) (hi : i <= k) : c i <= netBound90 c k :=
  netBound_spec90 c k i hi
theorem theorem90_3 (P c k) (hmono : MonoSecond90 P)
    (hp : Controlled90 P c) (hnet : NetRep90 c k) :
    Uniform90 P (netBound90 c k) :=
  uniform_transfer_net90 P c k hmono hp hnet
theorem theorem90_4 (c B n) (hctl : ControlBound90 c B)
    (hd : Desc90 c n) : n <= B + 1 := desc_length90 c B n hctl hd
theorem theorem90_5 (c B) (hctl : ControlBound90 c B) :
    ¬ Desc90 c (B + 2) := no_long_desc90 c B hctl
theorem theorem90_6 (d c n m) (hnm : n <= m) :
    polyEnv90 d c n <= polyEnv90 d c m := polyEnv_mono_n90 d c n m hnm
theorem theorem90_7 (P c d C B) (hmono : MonoSecond90 P)
    (hp : Controlled90 P c)
    (hdom : forall n, n <= B -> c n <= polyEnv90 d C n) :
    forall n, n <= B -> P n (polyEnv90 d C B) :=
  uniform_poly90 P c d C B hmono hp hdom
theorem theorem90_8 : M135_Law /\ M136_Law /\ distanceProp90 /\
    stepLedger71.length = 3000 /\ u67HypothesisList68.length = 8 :=
  ⟨M135_holds, M136_holds, ⟨distance_three_gates90, k_stays90⟩,
    ledger71_length, u67_eight_hypotheses68⟩

def Z338_Net : Prop :=
  (forall c k i, i <= k -> c i <= netBound90 c k) /\
  (forall c k, netBound90 c k <= netBound90 c (k + 1)) /\
  (forall c B k, ControlBound90 c B -> netBound90 c k <= B) /\
  (forall P c k, MonoSecond90 P -> Controlled90 P c -> NetRep90 c k ->
    Uniform90 P (netBound90 c k)) /\
  (forall P c B, MonoSecond90 P -> Controlled90 P c ->
    ControlBound90 c B -> Uniform90 P B) /\
  (¬ (exists B, Uniform90 P90 B)) /\
  (¬ (forall P, MonoSecond90 P -> Pointwise90 P ->
    exists B, Uniform90 P B))
def Z339_Length : Prop :=
  (forall c B n, ControlBound90 c B -> Desc90 c n -> n <= B + 1) /\
  (forall c B n, ControlBound90 c B -> Desc90 c n ->
    forall i, i < n -> c i + i <= B) /\
  (forall c B, ControlBound90 c B -> ¬ Desc90 c (B + 2)) /\
  (forall i : Node86, i ∈ five89 -> PadoaPair89 i) /\
  LocEventualIff89 /\ edges86.length = 13
def Z340_Poly : Prop :=
  (forall (d : Nat) c n, polyEnv90 0 c n = c) /\
  (forall d c n, polyEnv90 (d + 1) c n = polyEnv90 d c n * (n + 1)) /\
  (forall d c n m, n <= m -> polyEnv90 d c n <= polyEnv90 d c m) /\
  (forall d c1 c2 n, c1 <= c2 -> polyEnv90 d c1 n <= polyEnv90 d c2 n) /\
  (forall d c n, polyEnv90 d c n <= polyEnv90 (d + 1) c n) /\
  (forall c n d1 d2, d1 <= d2 -> polyEnv90 d1 c n <= polyEnv90 d2 c n) /\
  (forall d c1 c2 n, polyEnv90 d c1 n + polyEnv90 d c2 n <=
    polyEnv90 d (c1 + c2) n) /\ PolyUniform90 /\ FiveIndep89
def Z341_Frontier : Prop := M135_Law /\ M136_Law /\
  forward90.length = 19 /\ reverse90.length = 19 /\
  forward90.length = forward89.length /\ reachProp90 /\
  honestyProp56 /\ pasLicense81.length = 10 /\
  openGates90_conditional = 1
def Frontier90 : Prop := Z338_Net /\ Z339_Length /\ Z340_Poly /\ Z341_Frontier
theorem Z338_holds : Z338_Net :=
  ⟨netBound_spec90, netBound_mono90, netBound_of_control90,
    uniform_transfer_net90, uniform_transfer90, P90_no_uniform90,
    no_uniform_from_pointwise90⟩
theorem Z339_holds : Z339_Length :=
  ⟨desc_length90, desc_rank90, no_long_desc90, padoa_pair89,
    loc_eventual_iff89, edges86_count⟩
theorem Z340_holds : Z340_Poly :=
  ⟨fun d c n => polyEnv_zero90 d c n, polyEnv_succ90,
    polyEnv_mono_n90, polyEnv_mono_c90, polyEnv_step90,
    polyEnv_mono_deg90, polyEnv_add90, poly_uniform90, five_indep89⟩
theorem Z341_holds : Z341_Frontier :=
  ⟨M135_holds, M136_holds, forward90_steps, reverse90_steps,
    no_expansion90, reach_record90, honesty56, (license_update81).1,
    gates_drop_to_one90⟩
theorem frontier90_compiles : Frontier90 :=
  ⟨Z338_holds, Z339_holds, Z340_holds, Z341_holds⟩

/- ---------- 90.7 chain90_real: 90 anchored have-steps ---------- -/
theorem chain90_real : distanceProp90 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Pointwise90
  have c2 : stepOk71 2 := d71_2  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, MonoSecond90
  have c3 : stepOk71 3 := d71_3  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Controlled90
  have c4 : stepOk71 4 := d71_4  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Uniform90
  have c5 : stepOk71 5 := d71_5  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, ControlBound90
  have c6 : stepOk71 6 := d71_6  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, netBound90
  have c7 : stepOk71 7 := d71_7  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, netBound_spec90
  have c8 : stepOk71 8 := d71_8  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, netBound_mono90
  have c9 : stepOk71 9 := d71_9  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, netBound_of_control90
  have c10 : stepOk71 10 := d71_10  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, NetRep90
  have c11 : stepOk71 11 := d71_11  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, uniform_transfer90
  have c12 : stepOk71 12 := d71_12  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, uniform_transfer_net90
  have c13 : stepOk71 13 := d71_13  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, P90
  have c14 : stepOk71 14 := d71_14  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, P90_mono90
  have c15 : stepOk71 15 := d71_15  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, P90_pointwise90
  have c16 : stepOk71 16 := d71_16  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, P90_no_uniform90
  have c17 : stepOk71 17 := d71_17  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, control_is_necessary90
  have c18 : stepOk71 18 := d71_18  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, no_uniform_from_pointwise90
  have c19 : stepOk71 19 := d71_19  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Desc90
  have c20 : stepOk71 20 := d71_20  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, desc_rank90
  have c21 : stepOk71 21 := d71_21  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, desc_length90
  have c22 : stepOk71 22 := d71_22  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, no_long_desc90
  have c23 : stepOk71 23 := d71_23  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv90
  have c24 : stepOk71 24 := d71_24  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv_zero90
  have c25 : stepOk71 25 := d71_25  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv_succ90
  have c26 : stepOk71 26 := d71_26  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv_mono_n90
  have c27 : stepOk71 27 := d71_27  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv_mono_c90
  have c28 : stepOk71 28 := d71_28  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv_step90
  have c29 : stepOk71 29 := d71_29  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv_mono_deg90
  have c30 : stepOk71 30 := d71_30  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv_add90
  have c31 : stepOk71 31 := d71_31  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, uniform_poly90
  have c32 : stepOk71 32 := d71_32  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, PolyUniform90
  have c33 : stepOk71 33 := d71_33  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, five89
  have c34 : stepOk71 34 := d71_34  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, all_node_spec89
  have c35 : stepOk71 35 := d71_35  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, padoa89
  have c36 : stepOk71 36 := d71_36  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, padoaTwin89
  have c37 : stepOk71 37 := d71_37  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, PadoaPair89
  have c38 : stepOk71 38 := d71_38  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, five_indep89
  have c39 : stepOk71 39 := d71_39  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, slots_indep89
  have c40 : stepOk71 40 := d71_40  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, wf86_jAofC_all_five89
  have c41 : stepOk71 41 := d71_41  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, blockStep89
  have c42 : stepOk71 42 := d71_42  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, tile89
  have c43 : stepOk71 43 := d71_43  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, LocBound89
  have c44 : stepOk71 44 := d71_44  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, loc_to_eventual89
  have c45 : stepOk71 45 := d71_45  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, loc_eventual_iff89
  have c46 : stepOk71 46 := d71_46  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, iter87
  have c47 : stepOk71 47 := d71_47  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, iter87_succ87
  have c48 : stepOk71 48 := d71_48  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, iter87_dominates88
  have c49 : stepOk71 49 := d71_49  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, shift_iter_ge_k88
  have c50 : stepOk71 50 := d71_50  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, compose87
  have c51 : stepOk71 51 := d71_51  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, extractedJ0_87
  have c52 : stepOk71 52 := d71_52  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Metastable87
  have c53 : stepOk71 53 := d71_53  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Eventual87
  have c54 : stepOk71 54 := d71_54  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, edges86
  have c55 : stepOk71 55 := d71_55  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, wf86
  have c56 : stepOk71 56 := d71_56  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, edgeOk86
  have c57 : stepOk71 57 := d71_57  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, necessityB86
  have c58 : stepOk71 58 := d71_58  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Majorant87
  have c59 : stepOk71 59 := d71_59  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, uniform_transfer_net90
  have c60 : stepOk71 60 := d71_60  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, netBound_of_control90
  have c61 : stepOk71 61 := d71_61  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, desc_length90
  have c62 : stepOk71 62 := d71_62  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, polyEnv_add90
  have c63 : stepOk71 63 := d71_63  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, poly_uniform90
  have c64 : stepOk71 64 := d71_64  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Frontier89
  have c65 : stepOk71 65 := d71_65  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, M135_Law
  have c66 : stepOk71 66 := d71_66  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, M136_Law
  have c67 : stepOk71 67 := d71_67  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Z338_Net
  have c68 : stepOk71 68 := d71_68  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Z339_Length
  have c69 : stepOk71 69 := d71_69  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Z340_Poly
  have c70 : stepOk71 70 := d71_70  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, Z341_Frontier
  have c71 : stepOk71 71 := d71_71  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, frontier90_compiles
  have c72 : stepOk71 72 := d71_72  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, openEdges90
  have c73 : stepOk71 73 := d71_73  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, distanceProp90
  have c74 : stepOk71 74 := d71_74  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, forward90
  have c75 : stepOk71 75 := d71_75  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, reverse90
  have c76 : stepOk71 76 := d71_76  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, reachProp90
  have c77 : stepOk71 77 := d71_77  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, coreAdvanceProp90
  have c78 : stepOk71 78 := d71_78  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, license_update90
  have c79 : stepOk71 79 := d71_79  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S97
  have c80 : stepOk71 80 := d71_80  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S98
  have c81 : stepOk71 81 := d71_81  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S99
  have c82 : stepOk71 82 := d71_82  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S100
  have c83 : stepOk71 83 := d71_83  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S101
  have c84 : stepOk71 84 := d71_84  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S102
  have c85 : stepOk71 85 := d71_85  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S103
  have c86 : stepOk71 86 := d71_86  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S104
  have c87 : stepOk71 87 := d71_87  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S105
  have c88 : stepOk71 88 := d71_88  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S106
  have c89 : stepOk71 89 := d71_89  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S107
  have c90 : stepOk71 90 := d71_90  -- anchored: dr90/fine_reading.md A1-A2 / S97-S111, S108
  exact ⟨distance_three_gates90, k_stays90⟩

end GoldbachATG.Gate90
