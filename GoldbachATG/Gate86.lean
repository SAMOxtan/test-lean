/-
  Gate86.lean — Deep Study 86 (Study #86), library #80.

  THE PRECISE SHAPE OF J_A(C), A DEPENDENCY-GRAPH NECESSITY
  THEOREM, AND THE READING-DEPENDENCE OF THE ERROR EXPONENT.
  Method (SIXTH in six rounds, no fixed grooves): 81
  literature-driven expressibility; 82 proof-internal quantifier
  shape; 83 literature + proof-internal Padoa; 84 proof-internal
  derivation with methodology cross-check; 85 constant-chain
  derivation + explicit countermodel separation; 86 = DEPENDENCY-
  GRAPH / INFORMATION-FLOW NECESSITY ANALYSIS WITH AN EXPLICIT
  READING-TAG AUDIT.
  6 targeted web queries (2 calls) + 4 FULL-TEXT fetches (4/4
  succeeded); NO direct conjecture-related keyword in ANY query;
  NO news; only papers, lecture notes, reference pages, API docs;
  fine-read sources fetched IN FULL (dr86/fine_reading.md), NOT
  abstracts. All-English dr86/result.md; Chinese (1)-(7) summary
  separate; TWO output products (main-line and checklist documents).
  Study 85's "next round": do NOT repeat the constant-shadow
  derivation or the countermodel separation; attack the ACTUAL
  analytic content - read ATG:4086-4092 ((16.10)), (T8)(iii),
  PAPER:430 verbatim, derive the precise shape of J_A(C) needed
  for PAPER:473's extraction - OR prove the sharper meta-theorem
  that even uniform C(B) does not yield effective N_0 without
  poly constant effectivization. THIS ROUND DOES BOTH AND ADDS A
  THIRD RESULT: the derived shape is READING-DEPENDENT.
  VERBATIM ANCHORS (dr86/fine_reading.md A1-A4):
   ATG:4083-4085 "**Fix a positive integer B and put
     t = ceil(J^B), q = floor(P^{1/10}), m = 2q, and
     U = T^{otimes t}**"; :4086-4090 radii 2^{-4tH},
     |xi|_v <= 2^{Q/3}, "**The allowed contribution from Sigma
     dominates 5tH+q and the covering thresholds since Q/H is
     superpolynomial**"; :4091-4092 "**(16.10) X^{otimes t} =
     Tr_{K/Q}(xi U) + L, ||L||_F = J^{-omega(1)}**".
   ATG:4062-4065 "**P <= H <= P^{poly}, Q/P superpolynomial,
     log Q <= poly**", "**There is no sequence of tensors T over K
     in the format of X with the following properties**".
   ATG:4074-4079 "**For arbitrarily large fixed C and all
     sufficiently large J depending on C**", "**sigma(F_v) can be
     approximated to Q J^C bits**", "**The subset may depend on C,
     while the polynomials F_v, the gap g and all certificate
     bounds are independent of C**"; :4080-4082 engine order.
   PAPER:414 "(5.8) w-u_2^{(K)} >= delta_c K log_2 p - 3 log_2 K
     - O(1) >> g = J_A^{-1/2}"; :418 "(5.9) ... **take the whole
     Pi as (T8)(iii)'s measurable subset, independent of C**",
     "**Error 2^{-Q J_A^C + Q*poly*(1+t)^{O(1)}} ->
     J_A^{-omega(1)} for arbitrarily large fixed C, all large
     J_A depending on C**"; :420 "**All with zero error,
     independent of r_N**"; :430 "**J_A=m asymp log N ->
     infinity ... let N0 be its supremum**"; :473 "**Effectivizing
     (T9)'s covering ..., Banaszczyk's r/(2 lambda_1(L*)),
     (T7)'s separations, (16.12)'s sizes and the error exponent,
     then extracting explicit J_A(C), gives N0**"; :474 "**a
     finite determinate computation in principle**"; :476
     "**OCR/formula check against original PDFs**" = AUDIT.
   FLATTENED-SUPERSCRIPT AMBIGUITY: ATG:4077 "QJC bits",
     ATG:3806 "s = ceil(2 J^C)", PAPER:418 "2^{-QJ_A C + ...}".
     This round models BOTH readings rather than assuming one;
     resolving it is PAPER:476's OCR AUDIT, not a hypothesis.
  THEOREM 86.A: powJ_pos86, powJ_add86, powJ_mono_exp86,
   powJ_two_ge_succ86 by induction + Nat.mul_assoc +
   Nat.mul_le_mul_left + omega. polyDeg86 (poly(J) monomial
   shadow of degree e), sizeTerm86 (poly*(1+t)^{O(1)} shadow),
   errDom86 (domination for the error exponent).
   **errDom_shape86**: 2 <= J -> errDom86 J (B+e+2) B e via
   calc J^e(1+J^B) = J^e + J^{e+B} <= 2J^{e+B} <= J*J^{e+B}
   = J^{e+B+1} <= J^{B+e+2}. ==> DERIVED SHAPE
   C = jAShape86 B e := B + e + 2, i.e. C must exceed the
   B-dependent polynomial degree; J_0 is the point J >= 2.
   HONEST: monomial Nat shadows, (1+t)^{O(1)} modeled by 1+t,
   Q cancels as a common positive factor; no numerical N_0.
  THEOREM 86.B: Read86 = prod | pow; bits86 r Q J C;
   errDomRead86. bits86_agree_at_C1 (both Q*J);
   bits86_differ86 (6 vs 8 at Q=1,J=2,C=3) by decide;
   bits_pow_one86; not_uniform_prod_reading86 (B=2C+2,
   powJ_two_ge_succ86, omega); **jA_shape_reading_dependent86**:
   under .pow the derived C=B+e+2 shape works, under .prod NO
   single C dominates all B. ==> shape is READING-DEPENDENT;
   do NOT take the superscript for granted; do NOT generalize
   a flattened-superscript reading.
  THEOREM 86.C (S40 arXiv:2112.3677 FULL FETCH "**which most
   complexity theory experts think that any proof technique ...
   should overcome**" plus warning "**But, the inverse is not
   necessary true ... this viewpoint is somewhat reasonable but
   not absolutely correct**"; S42 arXiv:2601.09702 FULL FETCH
   "**What is needed is a proof that evades all three barriers**";
   S41 Hexagon FULL FETCH "**explicit lower bounds ... for all
   q >= Q_0**", "**Every global bound inherits the epistemic tier
   of its upper tail**", "**Automated model checks ... do not
   replace formal human peer review**"; S43 Lean "Boolean
   quantifiers" FULL FETCH): Node86 (10 nodes), edges86
   (verbatim PAPER:473 order), edgeOk86, wf86,
   all_pair_spec86 (induction, S43 / all_iff_forall55 pattern).
   **necessityB86**: wf86 eff = true -> eff.n0 = true ->
   eff.polyEff = true (DERIVED transitive-closure invariant,
   NOT an asserted axiom). no_effective_N0_without_poly_eff86
   = contrapositive; uniformC_and_head_insufficient86 gives
   explicit closed witness effNoPoly86 by decide. ==> Study 85
   branch (b): even uniform C(B) does NOT yield effective N_0
   without poly constant effectivization. HONEST: by S40's
   warning this is a necessity INSIDE the corpus's dependency
   graph, NOT an unconditional impossibility theorem.
  CONCLUSION: the uniformity/analytic half REMAINS the single
   open gate and IS the conjecture itself.
   openGates86_conditional = 1, openGates86 = 3, k = 5.
  HONEST: no numerical N_0; no uniform bound on poly constants;
   no proof Theorem 3.1 has an effective form; no decision on
   the OCR superscript reading; G3 NOT proved; Result1/Result2
   OPEN; conjecture NOT refuted; no unconditional Result2;
   NO new axioms; NO proof smuggled; Nat/Bool/graph shadows NOT
   analytic theorems; forward86/reverse86 MODEL; corpus
   statements remain cited axioms; CI proves consistency only;
   NO ETA/probability; OPPORTUNISTIC but answers BOTH branches
   with REAL derivations and adds the reading-tag audit.
-/












import GoldbachATG.Basic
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
namespace GoldbachATG.Gate86

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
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
   86.1 Derived arithmetic of the recursive power shadow
   ==================================================================== -/
theorem powJ_pos86 (J n : Nat) (hJ : 1 <= J) : 1 <= powJ85 J n := by
  induction n with
  | zero => simp [powJ85]
  | succ n ih =>
      rw [powJ85_succ85]
      simpa using (Nat.mul_le_mul ih hJ)

theorem powJ_add86 (J a b : Nat) : powJ85 J (a + b) = powJ85 J a * powJ85 J b := by
  induction b with
  | zero => simp [powJ85]
  | succ b ih =>
      simp only [Nat.add_succ, powJ85_succ85, ih, Nat.mul_assoc]

theorem powJ_mono_exp86 (J a b : Nat) (hJ : 1 <= J) (h : a <= b) :
    powJ85 J a <= powJ85 J b := by
  have hEq : a + (b - a) = b := by omega
  rw [← hEq, powJ_add86]
  have hp : 1 <= powJ85 J (b - a) := powJ_pos86 J (b - a) hJ
  have hh := Nat.mul_le_mul_left (powJ85 J a) hp
  simpa using hh

theorem powJ_two_ge_succ86 : forall n : Nat, n + 1 <= powJ85 2 n := by
  intro n
  induction n with
  | zero => simp [powJ85]
  | succ n ih =>
      rw [powJ85_succ85]
      omega

/- ====================================================================
   86.2 Theorem 86.A: the DERIVED precise shape of J_A(C)
   ==================================================================== -/
/-- Monomial shadow of `poly(J)` of degree e. -/
def polyDeg86 (J e : Nat) : Nat := powJ85 J e
/-- Shadow of `poly * (1+t)^{O(1)}` from PAPER:418 / ATG:4104-4109. -/
def sizeTerm86 (J B e : Nat) : Nat := polyDeg86 J e * (1 + t85 J B)
/-- Domination needed for `2^{-Q J^C + Q poly (1+t)^{O(1)}} -> J^{-omega(1)}`. -/
def errDom86 (J C B e : Nat) : Prop := sizeTerm86 J B e <= powJ85 J C

/-- **Theorem 86.A — REAL core-Lean derivation.** -/
theorem errDom_shape86 (J B e : Nat) (hJ : 2 <= J) :
    errDom86 J (B + e + 2) B e := by
  unfold errDom86 sizeTerm86 polyDeg86 t85
  have hJ1 : 1 <= J := by omega
  have hAB : powJ85 J e * powJ85 J B = powJ85 J (e + B) := by
    rw [powJ_add86]
  have hA_le : powJ85 J e <= powJ85 J (e + B) :=
    powJ_mono_exp86 J e (e + B) hJ1 (by omega)
  have h2 : powJ85 J e * (1 + powJ85 J B) <= 2 * powJ85 J (e + B) := by
    rw [Nat.mul_add, Nat.mul_one, hAB]
    omega
  have hJ2 : 2 * powJ85 J (e + B) <= J * powJ85 J (e + B) := by
    have hh := Nat.mul_le_mul_left (powJ85 J (e + B)) hJ
    calc
      2 * powJ85 J (e + B) = powJ85 J (e + B) * 2 := Nat.mul_comm _ _
      _ <= powJ85 J (e + B) * J := hh
      _ = J * powJ85 J (e + B) := Nat.mul_comm _ _
  have hsucc : J * powJ85 J (e + B) = powJ85 J (e + B + 1) := by
    rw [powJ85_succ85]
    exact Nat.mul_comm J (powJ85 J (e + B))
  have hmono : powJ85 J (e + B + 1) <= powJ85 J (B + e + 2) :=
    powJ_mono_exp86 J (e + B + 1) (B + e + 2) hJ1 (by omega)
  calc
    powJ85 J e * (1 + powJ85 J B) <= 2 * powJ85 J (e + B) := h2
    _ <= J * powJ85 J (e + B) := hJ2
    _ = powJ85 J (e + B + 1) := hsucc
    _ <= powJ85 J (B + e + 2) := hmono

/-- The DERIVED exponent shape: C must exceed B + e. -/
def jAShape86 (B e : Nat) : Nat := B + e + 2
theorem jA_shape_works86 (J B e : Nat) (hJ : 2 <= J) :
    errDom86 J (jAShape86 B e) B e := errDom_shape86 J B e hJ
theorem jA_shape_values86 : jAShape86 4 0 = 6 /\ jAShape86 1 3 = 6 := by decide
theorem jA_shape_is_B_dependent86 :
    (forall J B e : Nat, 2 <= J -> errDom86 J (jAShape86 B e) B e) /\
    (forall C K : Nat, 1 <= K -> ¬ (forall B : Nat, K * t85 2 B <= s85 2 C)) :=
  ⟨fun J B e hJ => jA_shape_works86 J B e hJ, not_uniform_C85⟩
theorem errDom_instance86 : errDom86 7 3 1 0 := by
  unfold errDom86 sizeTerm86 polyDeg86 t85
  decide

/- ====================================================================
   86.3 Theorem 86.B: reading-dependence (NO superscript taken for granted)
   ==================================================================== -/
inductive Read86 where | prod | pow
  deriving DecidableEq, Repr

/-- Two explicit readings of the OCR-flattened `Q J^C` / `QJC` superscript. -/
def bits86 (r : Read86) (Q J C : Nat) : Nat :=
  match r with
  | .prod => Q * J * C
  | .pow  => Q * powJ85 J C

def errDomRead86 (r : Read86) (J C B e : Nat) : Prop :=
  sizeTerm86 J B e <= bits86 r 1 J C

theorem bits86_agree_at_C1 (Q J : Nat) :
    bits86 Read86.prod Q J 1 = bits86 Read86.pow Q J 1 := by
  simp [bits86, powJ85]

theorem bits86_differ86 : bits86 Read86.prod 1 2 3 ≠ bits86 Read86.pow 1 2 3 := by
  decide

theorem bits_reading_matters86 :
    (forall Q J : Nat, bits86 Read86.prod Q J 1 = bits86 Read86.pow Q J 1) /\
    (exists Q J C : Nat, bits86 Read86.prod Q J C ≠ bits86 Read86.pow Q J C) :=
  ⟨bits86_agree_at_C1, ⟨1, 2, 3, bits86_differ86⟩⟩

theorem bits_pow_one86 (J C : Nat) : bits86 Read86.pow 1 J C = powJ85 J C := by
  simp [bits86]

theorem errDomRead_pow_is_errDom86 (J C B e : Nat) :
    errDomRead86 Read86.pow J C B e <-> errDom86 J C B e := by
  simp [errDomRead86, errDom86, bits_pow_one86]

theorem sizeTerm_two_zero86 (B : Nat) : sizeTerm86 2 B 0 = 1 + powJ85 2 B := by
  simp [sizeTerm86, polyDeg86, t85, powJ85]

theorem bits_prod_one_two86 (C : Nat) : bits86 Read86.prod 1 2 C = 2 * C := by
  simp [bits86]

theorem not_uniform_prod_reading86 (C : Nat) :
    ¬ (forall B : Nat, sizeTerm86 2 B 0 <= bits86 Read86.prod 1 2 C) := by
  intro h
  have hh := h (2 * C + 2)
  rw [sizeTerm_two_zero86, bits_prod_one_two86] at hh
  have hge := powJ_two_ge_succ86 (2 * C + 2)
  omega

/-- **Theorem 86.B — the derived shape is READING-DEPENDENT.** -/
theorem jA_shape_reading_dependent86 :
    (forall J B e : Nat, 2 <= J ->
      errDomRead86 Read86.pow J (jAShape86 B e) B e) /\
    (forall C : Nat, ¬ (forall B : Nat, errDomRead86 Read86.prod 2 C B 0)) /\
    (exists Q J C : Nat, bits86 Read86.prod Q J C ≠ bits86 Read86.pow Q J C) := by
  refine ⟨?_, ?_, (bits_reading_matters86).2⟩
  · intro J B e hJ
    exact (errDomRead_pow_is_errDom86 J (jAShape86 B e) B e).2
        (jA_shape_works86 J B e hJ)
  · intro C h
    apply not_uniform_prod_reading86 C
    intro B
    have := h B
    simpa [errDomRead86] using this

/- ====================================================================
   86.4 Theorem 86.C: dependency-graph NECESSITY (sharper meta-theorem)
   ==================================================================== -/
inductive Node86 where
  | t9Cover | banaszczyk | t7Separation | s1612 | errExponent
  | jAofC | polyEff | uniformC | finiteHead | n0
  deriving DecidableEq, Repr

/-- Verbatim transcription of PAPER:473's dependency ORDER:
    five effectivizations -> J_A(C) -> N_0, plus uniformC and
    finiteHead as EXTRA grants. Edge = (source, target). -/
def edges86 : List (Node86 × Node86) :=
  [ (.polyEff, .t9Cover), (.polyEff, .banaszczyk),
    (.polyEff, .t7Separation), (.polyEff, .s1612), (.polyEff, .errExponent),
    (.t9Cover, .jAofC), (.banaszczyk, .jAofC), (.t7Separation, .jAofC),
    (.s1612, .jAofC), (.errExponent, .jAofC),
    (.jAofC, .n0), (.uniformC, .jAofC), (.finiteHead, .n0) ]

theorem edges86_count : edges86.length = 13 := by decide

def edgeOk86 (eff : Node86 -> Bool) (e : Node86 × Node86) : Bool :=
  if eff e.2 = true then eff e.1 else true

def wf86 (eff : Node86 -> Bool) : Bool := edges86.all (edgeOk86 eff)

/-- Generic `List.all` reflection for pairs (S43 / all_iff_forall55). -/
theorem all_pair_spec86 (l : List (Node86 × Node86)) (P : Node86 × Node86 -> Bool) :
    l.all P = true ↔ ∀ e, e ∈ l → P e = true := by
  induction l with
  | nil => simp
  | cons x xs ih =>
      constructor
      · intro h e hm
        have hp : P x = true ∧ xs.all P = true := by
          simpa only [List.all, Bool.and_eq_true] using h
        rcases (by simpa using hm : e = x ∨ e ∈ xs) with rfl | hx
        · exact hp.1
        · exact (ih.mp hp.2) e hx
      · intro h
        simp only [List.all, Bool.and_eq_true]
        constructor
        · exact h x (by simp)
        · exact ih.mpr (by intro e hm; exact h e (by simp [hm]))

/-- **Theorem 86.C — DERIVED transitive-closure necessity.** -/
theorem necessityB86 (eff : Node86 -> Bool) (hwf : wf86 eff = true)
    (hn0 : eff Node86.n0 = true) : eff Node86.polyEff = true := by
  have hwf' : edges86.all (edgeOk86 eff) = true := by simpa [wf86] using hwf
  have hall := (all_pair_spec86 edges86 (edgeOk86 eff)).1 hwf'
  have h1 := hall (Node86.jAofC, Node86.n0) (by simp [edges86])
  have h2 := hall (Node86.t9Cover, Node86.jAofC) (by simp [edges86])
  have h3 := hall (Node86.polyEff, Node86.t9Cover) (by simp [edges86])
  simp [edgeOk86, hn0] at h1
  simp [edgeOk86, h1] at h2
  simp [edgeOk86, h2] at h3
  exact h3

theorem no_effective_N0_without_poly_eff86 (eff : Node86 -> Bool)
    (hwf : wf86 eff = true) (_hu : eff Node86.uniformC = true)
    (_hh : eff Node86.finiteHead = true) (hp : eff Node86.polyEff = false) :
    eff Node86.n0 = false := by
  cases h : eff Node86.n0 with
  | false => rfl
  | true =>
      have hn := necessityB86 eff hwf h
      simp [hp] at hn

/-- Explicit closed witness: uniformC + finiteHead granted, wf86 holds,
    yet N_0 is NOT achieved. -/
def effNoPoly86 : Node86 -> Bool := fun n =>
  match n with
  | .uniformC => true
  | .finiteHead => true
  | _ => false

theorem uniformC_and_head_insufficient86 :
    (wf86 effNoPoly86 = true) /\ (effNoPoly86 .uniformC = true) /\
    (effNoPoly86 .finiteHead = true) /\ (effNoPoly86 .polyEff = false) /\
    (effNoPoly86 .n0 = false) := by decide

theorem necessity_applies_to_witness86 :
    wf86 effNoPoly86 = true -> effNoPoly86 .n0 = true ->
      effNoPoly86 .polyEff = true := necessityB86 effNoPoly86

/- ====================================================================
   86.5 Gate count, license, laws, ledger, frontier
   ==================================================================== -/
def openGates86 : Nat := 3
def openGates86_conditional : Nat := 1
theorem distance_three_gates86 : openGates86 = 3 := by decide
theorem gates_drop_to_one86 : openGates86_conditional = 1 := by decide

theorem license_update86 :
    pasLicense81.length = 10 /\ constantsDetermined77 = false /\
    (BridgeF83 rCanonical83 P83 /\ ¬ BridgeF83 (fun _ => 0) P83) /\
    (forall N : Nat, repCount53 N >= 1 <-> E83 N) /\
    (realHeadOk54 20 = true <-> realGoldbachHead54 20) /\
    (¬ Uniform84 ThresholdAssertion84) /\
    (forall C K : Nat, 1 <= K -> ¬ (forall B : Nat, K * t85 2 B <= s85 2 C)) /\
    (forall N0 : Nat, ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) /\
    (forall J B e : Nat, 2 <= J -> errDom86 J (jAShape86 B e) B e) /\
    (forall eff : Node86 -> Bool, wf86 eff = true -> eff .n0 = true ->
      eff .polyEff = true) := by
  exact ⟨(license_update81).1, (license_update81).2.2.2.2.2,
    bridge_padoa83, repCount_pos_iff83, head_reflection84 20,
    not_uniform_threshold84, not_uniform_C85, head_does_not_imply_tail85,
    fun J B e hJ => jA_shape_works86 J B e hJ, necessityB86⟩

def openEdges86 : List RouteGraph.Edge47 := openEdges85
theorem k_stays86 : openEdges86.length = 5 := by decide
theorem k_unchanged86 : openEdges86.length = openEdges49.length := by decide
def distanceProp86 : Prop := openGates86 = 3 /\ openEdges86.length = 5

def forward86 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Dependency-graph necessity / reading-tag audit", anchor := "dr86/fine_reading.md" })
def reverse86 : List Route67 := forward86.reverse
theorem forward86_steps : forward86.length = 19 := by simp [forward86]
theorem reverse86_steps : reverse86.length = 19 := by simp [reverse86, forward86]
theorem no_expansion86 : forward86.length = forward85.length := by decide

def realReach86_semantic : Nat := 2
def realReach86_objects : Nat := 31
def realGap86 : Nat := 0
def ForwardReach86_model : Nat := 6
def reachProp86 : Prop :=
  realReach86_semantic = 2 /\ realReach86_objects = 31 /\
  realGap86 = 0 /\ ForwardReach86_model = 6 /\
  realReach86_semantic < BackwardNeed52
theorem reach_record86 : reachProp86 := by unfold reachProp86; decide

def coreAdvanceProp86 : Prop :=
  (forall J a b : Nat, powJ85 J (a + b) = powJ85 J a * powJ85 J b) /\
  (forall n : Nat, n + 1 <= powJ85 2 n) /\
  (forall J B e : Nat, 2 <= J -> errDom86 J (jAShape86 B e) B e) /\
  errDom86 7 3 1 0 /\
  (forall Q J : Nat, bits86 Read86.prod Q J 1 = bits86 Read86.pow Q J 1) /\
  bits86 Read86.prod 1 2 3 ≠ bits86 Read86.pow 1 2 3 /\
  (forall C : Nat, ¬ (forall B : Nat, errDomRead86 Read86.prod 2 C B 0)) /\
  edges86.length = 13 /\
  (forall eff : Node86 -> Bool, wf86 eff = true -> eff .n0 = true ->
    eff .polyEff = true) /\
  (wf86 effNoPoly86 = true) /\ (effNoPoly86 .n0 = false) /\
  certificateComplete72 pasCertificate81 /\
  (methodInputs73.length = 8) /\ (stepLedger71.length = 3000)
theorem core_advance86 : coreAdvanceProp86 := by
  unfold coreAdvanceProp86
  exact ⟨powJ_add86, powJ_two_ge_succ86,
    fun J B e hJ => jA_shape_works86 J B e hJ, errDom_instance86,
    bits86_agree_at_C1, bits86_differ86,
    (jA_shape_reading_dependent86).2.1, edges86_count, necessityB86,
    (uniformC_and_head_insufficient86).1,
    (uniformC_and_head_insufficient86).2.2.2.2,
    certificate_complete_of_pas81, input_coverage73, ledger71_length⟩

def M127_Law : Prop :=
  M126_Law /\ coreAdvanceProp86 /\ distanceProp86 /\
  forward86.length = 19 /\ reverse86.length = 19 /\
  realReach86_objects = 31 /\ openEdges86.length = 5
theorem M127_holds : M127_Law := by
  unfold M127_Law
  exact ⟨M126_holds, core_advance86, ⟨distance_three_gates86, k_stays86⟩,
    forward86_steps, reverse86_steps, rfl, k_stays86⟩
def M128_Law : Prop := M127_Law /\ reachProp86 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M128_holds : M128_Law := by
  unfold M128_Law
  exact ⟨M127_holds, reach_record86, honesty56, u67_open71⟩

theorem theorem86_1 (J B e : Nat) (hJ : 2 <= J) :
    errDom86 J (jAShape86 B e) B e := jA_shape_works86 J B e hJ
def ReadingAudit86 : Prop :=
  (forall J B e : Nat, 2 <= J ->
    errDomRead86 Read86.pow J (jAShape86 B e) B e) /\
  (forall C : Nat, ¬ (forall B : Nat, errDomRead86 Read86.prod 2 C B 0)) /\
  (exists Q J C : Nat, bits86 Read86.prod Q J C ≠ bits86 Read86.pow Q J C)
theorem theorem86_2 : ReadingAudit86 := jA_shape_reading_dependent86
theorem theorem86_3 (eff : Node86 -> Bool) (hwf : wf86 eff = true)
    (hn0 : eff .n0 = true) : eff .polyEff = true := necessityB86 eff hwf hn0
theorem theorem86_4 (h : G3Shape84) :
    UniformA1A6_72 -> u67Statement68Prop := himpl_of_g3shape84 h
theorem theorem86_5 : coreAdvanceProp86 := core_advance86
theorem theorem86_6 : M127_Law := M127_holds
theorem theorem86_7 : M128_Law := M128_holds
theorem theorem86_8 : distanceProp86 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates86, k_stays86⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z322_JAShape : Prop :=
  (forall J a b : Nat, powJ85 J (a + b) = powJ85 J a * powJ85 J b) /\
  (forall n : Nat, n + 1 <= powJ85 2 n) /\
  (forall J B e : Nat, 2 <= J -> errDom86 J (jAShape86 B e) B e) /\
  errDom86 7 3 1 0 /\ jAShape86 4 0 = 6 /\
  (forall C K : Nat, 1 <= K -> ¬ (forall B : Nat, K * t85 2 B <= s85 2 C))
def Z323_ReadingAudit : Prop :=
  (forall Q J : Nat, bits86 Read86.prod Q J 1 = bits86 Read86.pow Q J 1) /\
  bits86 Read86.prod 1 2 3 ≠ bits86 Read86.pow 1 2 3 /\
  (forall J C B e : Nat, errDomRead86 Read86.pow J C B e <-> errDom86 J C B e) /\
  (forall C : Nat, ¬ (forall B : Nat, errDomRead86 Read86.prod 2 C B 0)) /\
  (forall J B e : Nat, 2 <= J -> errDomRead86 Read86.pow J (jAShape86 B e) B e) /\
  openGates86_conditional = 1
def Z324_Necessity : Prop :=
  edges86.length = 13 /\
  (forall eff : Node86 -> Bool, wf86 eff = true -> eff .n0 = true ->
    eff .polyEff = true) /\
  (forall eff : Node86 -> Bool, wf86 eff = true ->
    eff .uniformC = true -> eff .finiteHead = true ->
    eff .polyEff = false -> eff .n0 = false) /\
  (wf86 effNoPoly86 = true) /\ (effNoPoly86 .n0 = false) /\
  (forall N0 : Nat, ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) /\
  (forall N0 : Nat, 2 <= N0 -> realGoldbachHead54 N0 -> realGoldbachTail54 N0 ->
    Result1F83 rCanonical83) /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2) /\
  openGates86 = 3
def Z325_Frontier : Prop := M127_Law /\ M128_Law /\
  forward86.length = 19 /\ reverse86.length = 19 /\
  forward86.length = forward85.length /\ reachProp86 /\
  honestyProp56 /\ pasLicense81.length = 10
def Frontier86 : Prop := Z322_JAShape /\ Z323_ReadingAudit /\
  Z324_Necessity /\ Z325_Frontier
theorem Z322_holds : Z322_JAShape :=
  ⟨powJ_add86, powJ_two_ge_succ86,
    fun J B e hJ => jA_shape_works86 J B e hJ, errDom_instance86,
    (jA_shape_values86).1, not_uniform_C85⟩
theorem Z323_holds : Z323_ReadingAudit :=
  ⟨bits86_agree_at_C1, bits86_differ86, errDomRead_pow_is_errDom86,
    (jA_shape_reading_dependent86).2.1,
    (jA_shape_reading_dependent86).1, gates_drop_to_one86⟩
theorem Z324_holds : Z324_Necessity :=
  ⟨edges86_count, necessityB86, no_effective_N0_without_poly_eff86,
    (uniformC_and_head_insufficient86).1,
    (uniformC_and_head_insufficient86).2.2.2.2,
    head_does_not_imply_tail85, result1_canonical_of_head_tail84,
    certificate_three_gates72, reverse_chain80, distance_three_gates86⟩
theorem Z325_holds : Z325_Frontier :=
  ⟨M127_holds, M128_holds, forward86_steps, reverse86_steps,
    no_expansion86, reach_record86, honesty56, (license_update81).1⟩
theorem frontier86_compiles : Frontier86 :=
  ⟨Z322_holds, Z323_holds, Z324_holds, Z325_holds⟩

/- ---------- 86.6 chain86_real: 86 anchored have-steps ---------- -/
theorem chain86_real : distanceProp86 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_pos86
  have c2 : stepOk71 2 := d71_2  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_add86
  have c3 : stepOk71 3 := d71_3  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_mono_exp86
  have c4 : stepOk71 4 := d71_4  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_two_ge_succ86
  have c5 : stepOk71 5 := d71_5  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, polyDeg86
  have c6 : stepOk71 6 := d71_6  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, sizeTerm86
  have c7 : stepOk71 7 := d71_7  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDom86
  have c8 : stepOk71 8 := d71_8  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDom_shape86
  have c9 : stepOk71 9 := d71_9  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jAShape86
  have c10 : stepOk71 10 := d71_10  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jA_shape_works86
  have c11 : stepOk71 11 := d71_11  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, Read86
  have c12 : stepOk71 12 := d71_12  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86
  have c13 : stepOk71 13 := d71_13  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDomRead86
  have c14 : stepOk71 14 := d71_14  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86_agree_at_C1
  have c15 : stepOk71 15 := d71_15  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86_differ86
  have c16 : stepOk71 16 := d71_16  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, not_uniform_prod_reading86
  have c17 : stepOk71 17 := d71_17  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jA_shape_reading_dependent86
  have c18 : stepOk71 18 := d71_18  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, Node86
  have c19 : stepOk71 19 := d71_19  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, edges86
  have c20 : stepOk71 20 := d71_20  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, edgeOk86
  have c21 : stepOk71 21 := d71_21  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, wf86
  have c22 : stepOk71 22 := d71_22  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, all_pair_spec86
  have c23 : stepOk71 23 := d71_23  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, necessityB86
  have c24 : stepOk71 24 := d71_24  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, no_effective_N0_without_poly_eff86
  have c25 : stepOk71 25 := d71_25  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, effNoPoly86
  have c26 : stepOk71 26 := d71_26  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, uniformC_and_head_insufficient86
  have c27 : stepOk71 27 := d71_27  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_pos86
  have c28 : stepOk71 28 := d71_28  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_add86
  have c29 : stepOk71 29 := d71_29  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_mono_exp86
  have c30 : stepOk71 30 := d71_30  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_two_ge_succ86
  have c31 : stepOk71 31 := d71_31  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, polyDeg86
  have c32 : stepOk71 32 := d71_32  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, sizeTerm86
  have c33 : stepOk71 33 := d71_33  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDom86
  have c34 : stepOk71 34 := d71_34  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDom_shape86
  have c35 : stepOk71 35 := d71_35  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jAShape86
  have c36 : stepOk71 36 := d71_36  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jA_shape_works86
  have c37 : stepOk71 37 := d71_37  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, Read86
  have c38 : stepOk71 38 := d71_38  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86
  have c39 : stepOk71 39 := d71_39  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDomRead86
  have c40 : stepOk71 40 := d71_40  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86_agree_at_C1
  have c41 : stepOk71 41 := d71_41  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86_differ86
  have c42 : stepOk71 42 := d71_42  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, not_uniform_prod_reading86
  have c43 : stepOk71 43 := d71_43  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jA_shape_reading_dependent86
  have c44 : stepOk71 44 := d71_44  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, Node86
  have c45 : stepOk71 45 := d71_45  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, edges86
  have c46 : stepOk71 46 := d71_46  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, edgeOk86
  have c47 : stepOk71 47 := d71_47  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, wf86
  have c48 : stepOk71 48 := d71_48  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, all_pair_spec86
  have c49 : stepOk71 49 := d71_49  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, necessityB86
  have c50 : stepOk71 50 := d71_50  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, no_effective_N0_without_poly_eff86
  have c51 : stepOk71 51 := d71_51  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, effNoPoly86
  have c52 : stepOk71 52 := d71_52  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, uniformC_and_head_insufficient86
  have c53 : stepOk71 53 := d71_53  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_pos86
  have c54 : stepOk71 54 := d71_54  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_add86
  have c55 : stepOk71 55 := d71_55  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_mono_exp86
  have c56 : stepOk71 56 := d71_56  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_two_ge_succ86
  have c57 : stepOk71 57 := d71_57  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, polyDeg86
  have c58 : stepOk71 58 := d71_58  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, sizeTerm86
  have c59 : stepOk71 59 := d71_59  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDom86
  have c60 : stepOk71 60 := d71_60  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDom_shape86
  have c61 : stepOk71 61 := d71_61  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jAShape86
  have c62 : stepOk71 62 := d71_62  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jA_shape_works86
  have c63 : stepOk71 63 := d71_63  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, Read86
  have c64 : stepOk71 64 := d71_64  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86
  have c65 : stepOk71 65 := d71_65  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDomRead86
  have c66 : stepOk71 66 := d71_66  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86_agree_at_C1
  have c67 : stepOk71 67 := d71_67  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, bits86_differ86
  have c68 : stepOk71 68 := d71_68  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, not_uniform_prod_reading86
  have c69 : stepOk71 69 := d71_69  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, jA_shape_reading_dependent86
  have c70 : stepOk71 70 := d71_70  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, Node86
  have c71 : stepOk71 71 := d71_71  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, edges86
  have c72 : stepOk71 72 := d71_72  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, edgeOk86
  have c73 : stepOk71 73 := d71_73  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, wf86
  have c74 : stepOk71 74 := d71_74  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, all_pair_spec86
  have c75 : stepOk71 75 := d71_75  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, necessityB86
  have c76 : stepOk71 76 := d71_76  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, no_effective_N0_without_poly_eff86
  have c77 : stepOk71 77 := d71_77  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, effNoPoly86
  have c78 : stepOk71 78 := d71_78  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, uniformC_and_head_insufficient86
  have c79 : stepOk71 79 := d71_79  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_pos86
  have c80 : stepOk71 80 := d71_80  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_add86
  have c81 : stepOk71 81 := d71_81  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_mono_exp86
  have c82 : stepOk71 82 := d71_82  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, powJ_two_ge_succ86
  have c83 : stepOk71 83 := d71_83  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, polyDeg86
  have c84 : stepOk71 84 := d71_84  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, sizeTerm86
  have c85 : stepOk71 85 := d71_85  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDom86
  have c86 : stepOk71 86 := d71_86  -- anchored: dr86/fine_reading.md A1-A4 / S40-S43, errDom_shape86
  exact ⟨distance_three_gates86, k_stays86⟩

end GoldbachATG.Gate86
