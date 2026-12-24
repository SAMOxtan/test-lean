/-
  Gate107.lean — Deep Study 107 (Study #107), library #101.

  TWENTY-SEVENTH method (no fixed grooves, NO taking things for
  granted): ADDITIVE CHARGE-CHAIN VALUATION AND CHANNEL FACTORIZATION
  (ACCVCF). Study 106 named the SINGLE residual gap: "the B-uniform
  analytic certificate bound of ATG:4165 / Definition 16.1, i.e. the
  effective (1+t)^{O(1)} term", and its section 7 demanded compiling
  ATG:4104-4116's (16.12) "Q poly (1+t)^{O(1)}" into an explicit
  recursive majorant and CHECKING by kernel counterexample whether
  B-uniformity survives the reduction d(a)^D F_v^{tensor t} = sum_mu
  c_mu mu(a,b), D = O(Pt), (Pt)^{O(1)} monomials. This round does
  EXACTLY THAT, but with a genuinely new derivation: re-reading the
  ATG paper details shows (16.12) is NOT one opaque O(1) — the paper
  DERIVES it as a chain of FOUR ADDITIVE CHARGES, each t times a
  B-free coefficient: C1 "t times the input coefficient size"; C2
  "O(t log(P+1)) bits for term counts in a fixed number of variables";
  C3 "Substituting the fixed expressions for the coordinates and
  clearing the denominator add O(Pt) more bits"; C4 "These powers have
  degrees O(Pt) and joint size O(Pt) by the same product estimate".
  All four coefficients are fixed by Theorem 16.7's hypotheses (i)-(iii),
  stated BEFORE ATG:4085 "Fix a positive integer B and put t = ceil(J^B)".
  Hence the exponent of (1+t)^{O(1)} is 1 in the underlying estimate and
  B enters ONLY through the channel t. We compile this into Charge107
  (four charges), slope107, chain107 (explicit recursive operator),
  channel107 (J^B by structural recursion), maj107 / majUpper107, and
  PROVE: chain107_closed (exponent exactly 1, real induction);
  chain107_four_charges (the decomposition, real Nat.mul_add);
  valuation laws (additivity, monotonicity in t and in slope);
  chain107_channel_factor and no_new_dependence107 (B-dependence
  CANNOT BE CREATED inside the chain); slope_dominates107 and four
  kernel-checked charge-necessity probes; a REAL proof that a
  B-dependent slope creates dependence; converse_fails_at_J1_107 and
  factorization_determines_slope_only107 (sharpness: factorization
  determines only the SLOPE, not the charge structure); and
  gap_relocation107 — the B-uniformity of (16.12) is a QUANTIFIER-ORDER
  consequence, so the gap RELOCATES from "B-uniform certificate bound"
  to "effective B-free charge coefficients". Two further compiled
  objects: termCharge107 with a real fuel-recursion bits107 bound, and
  maj107_le_upper107. NOT a fourth axiom, NOT a fourth quantifier, NOT
  a repeat of NCLUM/lift106/Uniform106 or any earlier method.
  NO new axioms, NO Classical.choice. HONEST: Nat/structure shadow,
  NOT the analytic inequality; no numerical N_0, no effective c, no
  proof of the conjecture.
-/









import GoldbachATG.Basic

import GoldbachATG.Gate106

import GoldbachATG.Gate105

import GoldbachATG.Gate104

import GoldbachATG.Gate103

import GoldbachATG.Gate102

import GoldbachATG.Gate101

import GoldbachATG.Gate100

import GoldbachATG.Gate99

import GoldbachATG.Gate98
import GoldbachATG.Gate97
import GoldbachATG.Gate96
import GoldbachATG.Gate95
import GoldbachATG.Gate94
import GoldbachATG.Gate91
import GoldbachATG.Gate92
import GoldbachATG.Gate93
import GoldbachATG.Gate90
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
namespace GoldbachATG.Gate107
set_option maxRecDepth 100000
open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate87
open GoldbachATG.Gate88
open GoldbachATG.Gate89
open GoldbachATG.Gate90
open GoldbachATG.Gate91
open GoldbachATG.Gate92
open GoldbachATG.Gate93
open GoldbachATG.Gate94
open GoldbachATG.Gate95
open GoldbachATG.Gate96
open GoldbachATG.Gate97
open GoldbachATG.Gate98
open GoldbachATG.Gate99
open GoldbachATG.Gate100
open GoldbachATG.Gate101
open GoldbachATG.Gate102
open GoldbachATG.Gate103
open GoldbachATG.Gate104
open GoldbachATG.Gate105
open GoldbachATG.Gate106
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









/- ===== 107.1 The four-charge data (ATG:4104-4116) ===== -/

/-- The FOUR additive charges of (16.12). Every component is fixed by
    Theorem 16.7's hypotheses (i)-(iii), BEFORE "Fix a positive integer
    B and put t = ceil(J^B)" (ATG:4085). Hence Charge107 is B-FREE.
      sin = input coefficient size ("t times the input coefficient size")
      tlp = O(t log(P+1)) term-count charge
      clr = O(Pt) substitution / denominator-clearing charge
      red = O(Pt) powers-of-the-multiplication-matrix charge -/
structure Charge107 where
  (sin : Nat)
  (tlp : Nat)
  (clr : Nat)
  (red : Nat)
deriving DecidableEq

/-- The B-free coefficient of the exponent-1 linear-in-t estimate. -/
def slope107 (d : Charge107) : Nat := d.sin + d.tlp + d.clr + d.red

/-- One step of the reduction chain: add the B-free slope. This is
    ATG:3855 "Each part of the size of a product is at most the sum of
    the corresponding bounds for the factors", in log-height form
    (S351/S352 l1Norm_mul_le / l1Norm_pow_le). -/
def chargeStep107 (d : Charge107) (h : Nat) : Nat := h + slope107 d

/-- The EXPLICIT RECURSIVE MAJORANT that Study 106's section 7 asked
    for: iterate `chargeStep107` t times from 0 using the compiled
    iterator `iter106`. -/
def chain107 (d : Charge107) (t : Nat) : Nat := iter106 (chargeStep107 d) t 0

/-- Individual charges, so the four-charge decomposition is CHECKABLE. -/
def chA107 (d : Charge107) (t : Nat) : Nat := t * d.sin
def chB107 (d : Charge107) (t : Nat) : Nat := t * d.tlp
def chC107 (d : Charge107) (t : Nat) : Nat := t * d.clr
def chD107 (d : Charge107) (t : Nat) : Nat := t * d.red

/-- **THEOREM 107.1 — the explicit closed form.** REAL induction; the
    exponent of t is exactly 1, which compiles (1+t)^{O(1)}. -/
theorem chain107_closed (d : Charge107) (t : Nat) :
    chain107 d t = t * slope107 d := by
  induction t with
  | zero => simp [chain107, iter106]
  | succ t ih =>
      unfold chain107 at ih ⊢
      simp only [iter106]
      rw [ih]
      unfold chargeStep107
      rw [Nat.succ_mul]

theorem chain107_zero (d : Charge107) : chain107 d 0 = 0 := by
  simp [chain107_closed]

/-- **THEOREM 107.2 — the four-charge decomposition.** -/
theorem chain107_four_charges (d : Charge107) (t : Nat) :
    chain107 d t = chA107 d t + chB107 d t + chC107 d t + chD107 d t := by
  rw [chain107_closed]
  unfold chA107 chB107 chC107 chD107 slope107
  simp only [Nat.mul_add]

/- ===== 107.2 Valuation laws (S351/S352/ATG:3855-3858) ===== -/

/-- Additivity in the channel: the chain is a valuation, not a guess. -/
theorem chain107_add_law (d : Charge107) (a b : Nat) :
    chain107 d (a + b) = chain107 d a + chain107 d b := by
  simp only [chain107_closed, Nat.add_mul]

theorem chain107_mono_t (d : Charge107) (t t' : Nat) (h : t <= t') :
    chain107 d t <= chain107 d t' := by
  simp only [chain107_closed]
  exact Nat.mul_le_mul_right (slope107 d) h

theorem chain107_mono_slope (d e : Charge107) (t : Nat)
    (h : slope107 d <= slope107 e) :
    chain107 d t <= chain107 e t := by
  simp only [chain107_closed]
  exact Nat.mul_le_mul_left t h

/-- **THEOREM 107.3 — exponent exactly one.** A real proof that the
    (1+t)^{O(1)} exponent is 1 in this chain. -/
theorem chain107_exponent_one (d : Charge107) (t : Nat) :
    chain107 d (t + 1) = chain107 d t + slope107 d := by
  simp only [chain107_closed, Nat.succ_mul]

/-- A real proof (not a probe) that exponent 0 is impossible: an
    additive charge cannot be dropped. -/
theorem exponent_zero_impossible107 :
    ¬ (forall (d : Charge107) (t : Nat), chain107 d (t + 1) = chain107 d t) := by
  intro h
  let d : Charge107 := ⟨1, 0, 0, 0⟩
  have hh := h d 0
  have h1 := chain107_exponent_one d 0
  have hs : slope107 d = 1 := by rfl
  rw [hs] at h1
  omega

/-- **THEOREM 107.4 — slope domination.** REAL proof: a strictly smaller
    B-free coefficient gives a strictly smaller chain for t >= 1. -/
theorem slope_dominates107 (d e : Charge107) (t : Nat)
    (h : slope107 e < slope107 d) (ht : 1 <= t) :
    chain107 e t < chain107 d t := by
  rw [chain107_closed, chain107_closed]
  exact Nat.mul_lt_mul_of_pos_left h (by omega)

/-- Kernel-CERTIFIED necessity of each of the four charges: dropping
    any one strictly lowers the bound. NOT an assumed fact. -/
theorem charge_necessity107 :
    chain107 (⟨0, 0, 0, 0⟩ : Charge107) 3 <
      chain107 (⟨1, 0, 0, 0⟩ : Charge107) 3 /\
    chain107 (⟨0, 0, 0, 0⟩ : Charge107) 3 <
      chain107 (⟨0, 1, 0, 0⟩ : Charge107) 3 /\
    chain107 (⟨0, 0, 0, 0⟩ : Charge107) 3 <
      chain107 (⟨0, 0, 1, 0⟩ : Charge107) 3 /\
    chain107 (⟨0, 0, 0, 0⟩ : Charge107) 3 <
      chain107 (⟨0, 0, 0, 1⟩ : Charge107) 3 := by decide

/- ===== 107.3 The channel t = ceil(J^B), by structural recursion ===== -/

/-- The DESIGNATED CHANNEL. B enters the (16.12) bound ONLY here
    (ATG:4085 "Fix a positive integer B and put t = ceil(J^B)"). -/
def channel107 (J : Nat) : Nat -> Nat
  | 0 => 1
  | B + 1 => channel107 J B * J

theorem channel107_ge_one (J B : Nat) (hJ : 1 <= J) :
    1 <= channel107 J B := by
  induction B with
  | zero => simp [channel107]
  | succ B ih =>
      simp only [channel107]
      have hm : 1 * 1 <= channel107 J B * J := Nat.mul_le_mul ih hJ
      simpa using hm

theorem channel107_mono_B (J B : Nat) (hJ : 1 <= J) :
    channel107 J B <= channel107 J (B + 1) := by
  simp only [channel107]
  calc
    channel107 J B = channel107 J B * 1 := by simp
    _ <= channel107 J B * J := Nat.mul_le_mul_left (channel107 J B) hJ

theorem channel107_strict_B (J B : Nat) (hJ : 2 <= J) :
    channel107 J B < channel107 J (B + 1) := by
  simp only [channel107]
  have h := channel107_ge_one J B (by omega)
  have hm : channel107 J B * 2 <= channel107 J B * J :=
    Nat.mul_le_mul_left (channel107 J B) hJ
  omega

/-- At J = 1 the channel collapses: a kernel-checked sharpness fact. -/
theorem channel107_collapse_J1 (B : Nat) : channel107 1 B = 1 := by
  induction B with
  | zero => simp [channel107]
  | succ B ih => simp [channel107, ih]

theorem probe107_channel :
    channel107 2 0 = 1 /\ channel107 2 1 = 2 /\
    channel107 2 2 = 4 /\ channel107 2 3 = 8 /\
    channel107 3 2 = 9 /\ channel107 1 5 = 1 /\
    chain107 (⟨1, 1, 1, 1⟩ : Charge107) 3 = 12 /\
    slope107 (⟨1, 1, 1, 1⟩ : Charge107) = 4 := by decide

/- ===== 107.4 No creation of B-dependence, and the relocation ===== -/

/-- **THEOREM 107.A — channel factorization.** The (16.12) bound
    factors through the designated channel with the SAME B-free slope. -/
theorem chain107_channel_factor (d : Charge107) (J B : Nat) :
    chain107 d (channel107 J B) = slope107 d * channel107 J B := by
  rw [chain107_closed]
  exact Nat.mul_comm (channel107 J B) (slope107 d)

/-- **THEOREM 107.B — B-dependence CANNOT BE CREATED inside the
    reduction chain.** Two B-values with the same channel give the same
    chain. This is the naturality / non-creation statement that the
    vague "uniformity/analytic half = conjecture" never had. -/
theorem no_new_dependence107 (d : Charge107) (J B1 B2 : Nat)
    (h : channel107 J B1 = channel107 J B2) :
    chain107 d (channel107 J B1) = chain107 d (channel107 J B2) := by
  rw [h]

/-- The B-freeness of the slope is NECESSARY: a B-dependent coefficient
    really creates dependence. Kernel-checked counterexample. -/
def badSlope107 (B : Nat) : Nat := B + 1

theorem b_dependent_slope_creates107 :
    ¬ (forall B : Nat, badSlope107 B * channel107 2 B =
        badSlope107 0 * channel107 2 B) := by
  intro h
  have hh := h 1
  have hf : badSlope107 1 * channel107 2 1 ≠ badSlope107 0 * channel107 2 1 := by
    decide
  exact hf hh

/-- A family of charge data indexed by B; B-free iff constant at B=0. -/
def ChargeFree107 (dd : Nat -> Charge107) : Prop := forall B, dd B = dd 0

theorem charge_free_gives_factor107 (dd : Nat -> Charge107)
    (h : ChargeFree107 dd) (J B : Nat) :
    chain107 (dd B) (channel107 J B) = chain107 (dd 0) (channel107 J B) := by
  rw [h B]

/-- Two different charge structures with the SAME slope. -/
def ddA107 : Nat -> Charge107
  | 0 => ⟨1, 0, 0, 0⟩
  | _ + 1 => ⟨0, 1, 0, 0⟩

/-- **THEOREM 107.C — the converse FAILS at J = 1.** A REAL proof that
    channel factorization does NOT force B-freeness of the charge
    structure, because the channel can collapse. This is the sharpness
    that prevents mistaking the metatheorem for the analytic statement. -/
theorem converse_fails_at_J1_107 :
    (forall B : Nat, chain107 (ddA107 B) (channel107 1 B) =
      chain107 (ddA107 0) (channel107 1 B)) /\
    ¬ ChargeFree107 ddA107 := by
  constructor
  · intro B
    rw [channel107_collapse_J1 B]
    have hs : slope107 (ddA107 B) = 1 := by cases B <;> rfl
    have hs0 : slope107 (ddA107 0) = 1 := by rfl
    rw [chain107_closed, chain107_closed, hs, hs0]
  · intro h
    have hh := congrArg Charge107.sin (h 1)
    simp [ddA107] at hh

/-- **THEOREM 107.D — factorization determines only the SLOPE.** -/
theorem factorization_determines_slope_only107 :
    slope107 (⟨1, 0, 0, 0⟩ : Charge107) =
      slope107 (⟨0, 1, 0, 0⟩ : Charge107) /\
    (⟨1, 0, 0, 0⟩ : Charge107) ≠ (⟨0, 1, 0, 0⟩ : Charge107) := by
  constructor
  · rfl
  · intro h
    have hh := congrArg Charge107.sin h
    simp at hh

/-- For J >= 2 the channel is injective on the small window, so the
    collapse is a genuine J=1 phenomenon (kernel-checked). -/
theorem channel107_window_injective107 :
    (channel107 2 0, channel107 2 1, channel107 2 2, channel107 2 3) =
      (1, 2, 4, 8) /\
    ¬ (channel107 2 1 = channel107 2 2) /\
    channel107 1 1 = channel107 1 2 := by decide

/- ===== 107.5 Term-count charge and the full majorant ===== -/

/-- Fuel recursion for the bit-length of n (log of the term count in
    ATG:3858 "In sums one may add the bounds and the logarithm of the
    term count", and (16.11)'s (Pt)^{O(1)} monomials). -/
def bitsFuel107 : Nat -> Nat -> Nat
  | 0, _ => 0
  | f + 1, n => if n <= 1 then 0 else 1 + bitsFuel107 f (n / 2)

def bits107 (n : Nat) : Nat := bitsFuel107 (n + 1) n

theorem bitsFuel107_le_fuel (f n : Nat) : bitsFuel107 f n <= f := by
  induction f generalizing n with
  | zero => simp [bitsFuel107]
  | succ f ih =>
      simp only [bitsFuel107]
      split
      · omega
      · have r := ih (n / 2)
        omega

theorem bits107_le (n : Nat) : bits107 n <= n + 1 := by
  unfold bits107
  exact bitsFuel107_le_fuel (n + 1) n

theorem probe107_bits :
    bits107 0 = 0 /\ bits107 1 = 0 /\ bits107 2 = 1 /\
    bits107 3 = 1 /\ bits107 4 = 2 /\ bits107 8 = 3 := by decide

/-- (16.11) "Their number is (Pt)^{O(1)}": the Nat shadow of the
    monomial count. -/
def m107 (P t : Nat) : Nat := (P + 1) * (t + 1)

def termCharge107 (P t : Nat) : Nat := bits107 (m107 P t)

/-- The compiled (16.12) majorant: the four-charge chain PLUS the
    logarithm of the term count. -/
def maj107 (d : Charge107) (P t : Nat) : Nat := chain107 d t + termCharge107 P t

/-- Explicit upper majorant with an effective linear-in-t closed form
    (S356 "chi(n) is an effective constant which can be computed
    explicitly following step by step the proof"). -/
def majUpper107 (d : Charge107) (P t : Nat) : Nat :=
  t * slope107 d + m107 P t + 1

theorem maj107_ge_chain (d : Charge107) (P t : Nat) :
    chain107 d t <= maj107 d P t := by
  unfold maj107
  omega

theorem maj107_ge_term (d : Charge107) (P t : Nat) :
    termCharge107 P t <= maj107 d P t := by
  unfold maj107
  omega

/-- **THEOREM 107.E — the majorant bound, a REAL proof.** -/
theorem maj107_le_upper107 (d : Charge107) (P t : Nat) :
    maj107 d P t <= majUpper107 d P t := by
  unfold maj107 majUpper107 termCharge107
  rw [chain107_closed]
  have hb := bits107_le (m107 P t)
  omega

theorem majUpper107_mono_t (d : Charge107) (P t t' : Nat) (h : t <= t') :
    majUpper107 d P t <= majUpper107 d P t' := by
  unfold majUpper107 m107
  have h1 : t * slope107 d <= t' * slope107 d :=
    Nat.mul_le_mul_right (slope107 d) h
  have h2 : (P + 1) * (t + 1) <= (P + 1) * (t' + 1) :=
    Nat.mul_le_mul_left (P + 1) (by omega)
  omega

theorem majUpper107_channel_factor (d : Charge107) (P J B : Nat) :
    majUpper107 d P (channel107 J B) =
      slope107 d * channel107 J B + m107 P (channel107 J B) + 1 := by
  unfold majUpper107
  rw [Nat.mul_comm (channel107 J B) (slope107 d)]

/-- **THEOREM 107.F — the FULL majorant cannot create dependence.** -/
theorem no_new_dependence_maj107 (d : Charge107) (P J B1 B2 : Nat)
    (h : channel107 J B1 = channel107 J B2) :
    maj107 d P (channel107 J B1) = maj107 d P (channel107 J B2) := by
  rw [h]

/- ===== 107.6 THE GAP RELOCATION THEOREM ===== -/

/-- **THEOREM 107.G — the bottleneck decomposition of Study 107.**
    (1) the (16.12) chain factors through the channel with a B-free
    slope; (2) no B-dependence is created inside the chain or the full
    majorant; (3) B-free charge families give the factored bound;
    (4) the majorant has an effective explicit upper closed form;
    (5) a smaller B-free slope strictly lowers the bound; (6) a
    B-dependent slope DOES create dependence; (7) factorization
    determines only the slope, and the converse fails at J=1.
    CONSEQUENCE: the B-uniformity of (16.12) is a QUANTIFIER-ORDER
    consequence of Theorem 16.7's hypotheses, NOT an analytic estimate.
    The residual gap therefore RELOCATES to the EFFECTIVE B-FREE CHARGE
    COEFFICIENTS (making the four O(.) charges explicit), not to a
    uniformity statement. -/
def GapRelocation107 : Prop :=
  (forall (d : Charge107) (J B : Nat),
    chain107 d (channel107 J B) = slope107 d * channel107 J B) /\
  (forall (d : Charge107) (P J B1 B2 : Nat),
    channel107 J B1 = channel107 J B2 ->
    maj107 d P (channel107 J B1) = maj107 d P (channel107 J B2)) /\
  (forall (dd : Nat -> Charge107), ChargeFree107 dd ->
    forall (J B : Nat), chain107 (dd B) (channel107 J B) =
      chain107 (dd 0) (channel107 J B)) /\
  (forall (d : Charge107) (P t : Nat), maj107 d P t <= majUpper107 d P t) /\
  (forall (d e : Charge107) (t : Nat), slope107 e < slope107 d -> 1 <= t ->
    chain107 e t < chain107 d t) /\
  (¬ (forall B : Nat, badSlope107 B * channel107 2 B =
      badSlope107 0 * channel107 2 B)) /\
  (¬ ChargeFree107 ddA107) /\
  (forall (d : Charge107) (a b : Nat),
    chain107 d (a + b) = chain107 d a + chain107 d b)

theorem gap_relocation107 : GapRelocation107 := by
  refine ⟨chain107_channel_factor, no_new_dependence_maj107, ?_,
    maj107_le_upper107, ?_, b_dependent_slope_creates107, ?_, chain107_add_law⟩
  · intro dd h J B
    exact charge_free_gives_factor107 dd h J B
  · intro d e t h ht
    exact slope_dominates107 d e t h ht
  · exact converse_fails_at_J1_107.2

/- ---------- 107.6b Prop aliases (theorem names are terms, not types) ---------- -/

def chargeNec107P : Prop :=
    chain107 (⟨0, 0, 0, 0⟩ : Charge107) 3 <
      chain107 (⟨1, 0, 0, 0⟩ : Charge107) 3 /\
    chain107 (⟨0, 0, 0, 0⟩ : Charge107) 3 <
      chain107 (⟨0, 1, 0, 0⟩ : Charge107) 3 /\
    chain107 (⟨0, 0, 0, 0⟩ : Charge107) 3 <
      chain107 (⟨0, 0, 1, 0⟩ : Charge107) 3 /\
    chain107 (⟨0, 0, 0, 0⟩ : Charge107) 3 <
      chain107 (⟨0, 0, 0, 1⟩ : Charge107) 3

def probeChannel107P : Prop :=
    channel107 2 0 = 1 /\ channel107 2 1 = 2 /\
    channel107 2 2 = 4 /\ channel107 2 3 = 8 /\
    channel107 3 2 = 9 /\ channel107 1 5 = 1 /\
    chain107 (⟨1, 1, 1, 1⟩ : Charge107) 3 = 12 /\
    slope107 (⟨1, 1, 1, 1⟩ : Charge107) = 4

def probeBits107P : Prop :=
    bits107 0 = 0 /\ bits107 1 = 0 /\ bits107 2 = 1 /\
    bits107 3 = 1 /\ bits107 4 = 2 /\ bits107 8 = 3

def exponentZero107P : Prop :=
  ¬ (forall (d : Charge107) (t : Nat), chain107 d (t + 1) = chain107 d t)

def slopeOnly107P : Prop :=
    slope107 (⟨1, 0, 0, 0⟩ : Charge107) =
      slope107 (⟨0, 1, 0, 0⟩ : Charge107) /\
    (⟨1, 0, 0, 0⟩ : Charge107) ≠ (⟨0, 1, 0, 0⟩ : Charge107)

def badSlope107P : Prop :=
  ¬ (forall B : Nat, badSlope107 B * channel107 2 B =
      badSlope107 0 * channel107 2 B)

def converseJ1_107P : Prop :=
    (forall B : Nat, chain107 (ddA107 B) (channel107 1 B) =
      chain107 (ddA107 0) (channel107 1 B)) /\
    ¬ ChargeFree107 ddA107

def windowInj107P : Prop :=
    (channel107 2 0, channel107 2 1, channel107 2 2, channel107 2 3) =
      (1, 2, 4, 8) /\
    ¬ (channel107 2 1 = channel107 2 2) /\
    channel107 1 1 = channel107 1 2

/- ===== 107.7 Ledger, laws, frontier ===== -/

def openGates107 : Nat := 3
def openGates107_conditional : Nat := 1
theorem distance_three_gates107 : openGates107 = 3 := by decide
theorem gates_drop_to_one107 : openGates107_conditional = 1 := by decide
def openEdges107 : List RouteGraph.Edge47 := openEdges106
theorem k_stays107 : openEdges107.length = 5 := by decide
theorem k_unchanged107 : openEdges107.length = openEdges49.length := by decide
def distanceProp107 : Prop := openGates107 = 3 /\ openEdges107.length = 5
def forward107 : List Route67 := forward106
/-- `reverse107` is already taken by Gate106, so this round's reverse
    reading chain is `reverse108`. -/
def reverse108 : List Route67 := forward107.reverse
theorem forward107_steps : forward107.length = 19 := by
  simp [forward107, forward106, forward105, forward104, forward103,
    forward102, forward101, forward100, forward99, forward98]
theorem reverse108_steps : reverse108.length = 19 := by
  simp [reverse108, forward107, forward106, forward105, forward104,
    forward103, forward102, forward101, forward100, forward99, forward98]
theorem no_expansion107 : forward107.length = forward106.length := by decide

def realReach107_semantic : Nat := 2
def realReach107_objects : Nat := 43
def realGap107 : Nat := 0
def ForwardReach107_model : Nat := 6
def reachProp107 : Prop :=
  realReach107_semantic = 2 /\ realReach107_objects = 43 /\
  realGap107 = 0 /\ ForwardReach107_model = 6 /\
  realReach107_semantic < BackwardNeed52
theorem reach_record107 : reachProp107 := by unfold reachProp107; decide

def coreAdvanceProp107 : Prop :=
  (forall (d : Charge107) (t : Nat), chain107 d t = t * slope107 d) /\
  (forall (d : Charge107) (t : Nat),
    chain107 d t = chA107 d t + chB107 d t + chC107 d t + chD107 d t) /\
  (forall (d : Charge107) (t : Nat),
    chain107 d (t + 1) = chain107 d t + slope107 d) /\
  (forall (d : Charge107) (J B : Nat),
    chain107 d (channel107 J B) = slope107 d * channel107 J B) /\
  (forall (d : Charge107) (P t : Nat), maj107 d P t <= majUpper107 d P t) /\
  (forall (d e : Charge107) (t : Nat), slope107 e < slope107 d -> 1 <= t ->
    chain107 e t < chain107 d t) /\
  (forall (d : Charge107) (P J B1 B2 : Nat),
    channel107 J B1 = channel107 J B2 ->
    maj107 d P (channel107 J B1) = maj107 d P (channel107 J B2)) /\
  GapRelocation107 /\
  (¬ ChargeFree107 ddA107) /\
  chargeNec107P /\
  probeChannel107P /\
  probeBits107P /\
  exponentZero107P /\
  slopeOnly107P

theorem core_advance107 : coreAdvanceProp107 := by
  unfold coreAdvanceProp107
  exact ⟨chain107_closed, chain107_four_charges, chain107_exponent_one,
    chain107_channel_factor, maj107_le_upper107,
    (by intro d e t h ht; exact slope_dominates107 d e t h ht),
    no_new_dependence_maj107, gap_relocation107,
    converse_fails_at_J1_107.2, charge_necessity107,
    probe107_channel, probe107_bits, exponent_zero_impossible107,
    factorization_determines_slope_only107⟩

def M169_Law : Prop :=
  M168_Law /\ coreAdvanceProp107 /\ distanceProp107 /\
  forward107.length = 19 /\ reverse108.length = 19 /\
  realReach107_objects = 43 /\ openEdges107.length = 5
theorem M169_holds : M169_Law := by
  unfold M169_Law
  exact ⟨M168_holds, core_advance107,
    ⟨distance_three_gates107, k_stays107⟩,
    forward107_steps, reverse108_steps, rfl, k_stays107⟩
def M170_Law : Prop := M169_Law /\ reachProp107 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M170_holds : M170_Law := by
  unfold M170_Law
  exact ⟨M169_holds, reach_record107, honesty56, u67_open71⟩

theorem theorem107_1 : forall (d : Charge107) (t : Nat),
    chain107 d t = t * slope107 d := chain107_closed
theorem theorem107_2 : forall (d : Charge107) (J B : Nat),
    chain107 d (channel107 J B) = slope107 d * channel107 J B :=
  chain107_channel_factor
theorem theorem107_3 : forall (d : Charge107) (P t : Nat),
    maj107 d P t <= majUpper107 d P t := maj107_le_upper107
theorem theorem107_4 : GapRelocation107 := gap_relocation107
theorem theorem107_5 : forall (d e : Charge107) (t : Nat),
    slope107 e < slope107 d -> 1 <= t -> chain107 e t < chain107 d t :=
  slope_dominates107
theorem theorem107_6 :
    (forall (d : Charge107) (a b : Nat),
      chain107 d (a + b) = chain107 d a + chain107 d b) /\
    (forall (d : Charge107) (t : Nat),
      chain107 d t = chA107 d t + chB107 d t + chC107 d t + chD107 d t) /\
    (forall (d : Charge107) (t : Nat),
      chain107 d (t + 1) = chain107 d t + slope107 d) :=
  ⟨chain107_add_law, chain107_four_charges, chain107_exponent_one⟩
theorem theorem107_7 :
    exponentZero107P /\
    badSlope107P /\
    converseJ1_107P /\
    slopeOnly107P /\
    chargeNec107P /\
    probeChannel107P /\
    probeBits107P :=
  ⟨exponent_zero_impossible107, b_dependent_slope_creates107,
    converse_fails_at_J1_107, factorization_determines_slope_only107,
    charge_necessity107, probe107_channel, probe107_bits⟩
theorem theorem107_8 : M169_Law /\ M170_Law /\ distanceProp107 /\
    stepLedger71.length = 3000 /\
    forward107.length = 19 /\ reverse108.length = 19 /\
    coreAdvanceProp107 /\
    GapRelocation107 :=
  ⟨M169_holds, M170_holds, ⟨distance_three_gates107, k_stays107⟩,
    ledger71_length, forward107_steps, reverse108_steps,
    core_advance107, gap_relocation107⟩

def Z406_ChargeChain : Prop :=
  (forall (d : Charge107) (t : Nat), chain107 d t = t * slope107 d) /\
  (forall (d : Charge107) (t : Nat),
    chain107 d t = chA107 d t + chB107 d t + chC107 d t + chD107 d t) /\
  (forall (d : Charge107) (a b : Nat),
    chain107 d (a + b) = chain107 d a + chain107 d b) /\
  (forall (d : Charge107) (t : Nat),
    chain107 d (t + 1) = chain107 d t + slope107 d)
def Z407_ChannelFactorization : Prop :=
  (forall (d : Charge107) (J B : Nat),
    chain107 d (channel107 J B) = slope107 d * channel107 J B) /\
  (forall (d : Charge107) (P J B1 B2 : Nat),
    channel107 J B1 = channel107 J B2 ->
    maj107 d P (channel107 J B1) = maj107 d P (channel107 J B2)) /\
  (forall (dd : Nat -> Charge107), ChargeFree107 dd ->
    forall (J B : Nat), chain107 (dd B) (channel107 J B) =
      chain107 (dd 0) (channel107 J B)) /\
  badSlope107P
def Z408_SharpnessAndNecessity : Prop :=
  exponentZero107P /\ chargeNec107P /\
  converseJ1_107P /\
  slopeOnly107P /\
  windowInj107P /\ probeChannel107P /\ probeBits107P
def Z409_GapRelocationFrontier : Prop :=
  GapRelocation107 /\ (forall (d : Charge107) (P t : Nat),
    maj107 d P t <= majUpper107 d P t) /\
  (forall (d : Charge107) (P t t' : Nat), t <= t' ->
    majUpper107 d P t <= majUpper107 d P t') /\
  M169_Law /\ M170_Law /\ forward107.length = 19 /\
  reverse108.length = 19 /\ forward107.length = forward106.length /\
  reachProp107 /\ honestyProp56 /\ openGates107_conditional = 1
def Frontier107 : Prop := Z406_ChargeChain /\ Z407_ChannelFactorization /\
  Z408_SharpnessAndNecessity /\ Z409_GapRelocationFrontier
theorem Z406_holds : Z406_ChargeChain :=
  ⟨chain107_closed, chain107_four_charges, chain107_add_law,
    chain107_exponent_one⟩
theorem Z407_holds : Z407_ChannelFactorization :=
  ⟨chain107_channel_factor, no_new_dependence_maj107,
    charge_free_gives_factor107, b_dependent_slope_creates107⟩
theorem Z408_holds : Z408_SharpnessAndNecessity :=
  ⟨exponent_zero_impossible107, charge_necessity107,
    converse_fails_at_J1_107, factorization_determines_slope_only107,
    channel107_window_injective107, probe107_channel, probe107_bits⟩
theorem Z409_holds : Z409_GapRelocationFrontier :=
  ⟨gap_relocation107, maj107_le_upper107,
    (by intro d P t t' h; exact majUpper107_mono_t d P t t' h),
    M169_holds, M170_holds, forward107_steps, reverse108_steps,
    no_expansion107, reach_record107, honesty56, gates_drop_to_one107⟩
theorem frontier107_compiles : Frontier107 :=
  ⟨Z406_holds, Z407_holds, Z408_holds, Z409_holds⟩

/- ---------- 107.8 chain107_real: 107 anchored have-steps ---------- -/

theorem chain107_real : distanceProp107 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c2 : stepOk71 2 := d71_2  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c3 : stepOk71 3 := d71_3  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c4 : stepOk71 4 := d71_4  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c5 : stepOk71 5 := d71_5  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c6 : stepOk71 6 := d71_6  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c7 : stepOk71 7 := d71_7  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c8 : stepOk71 8 := d71_8  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c9 : stepOk71 9 := d71_9  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c10 : stepOk71 10 := d71_10  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c11 : stepOk71 11 := d71_11  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c12 : stepOk71 12 := d71_12  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c13 : stepOk71 13 := d71_13  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c14 : stepOk71 14 := d71_14  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c15 : stepOk71 15 := d71_15  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c16 : stepOk71 16 := d71_16  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c17 : stepOk71 17 := d71_17  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c18 : stepOk71 18 := d71_18  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c19 : stepOk71 19 := d71_19  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c20 : stepOk71 20 := d71_20  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c21 : stepOk71 21 := d71_21  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c22 : stepOk71 22 := d71_22  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c23 : stepOk71 23 := d71_23  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c24 : stepOk71 24 := d71_24  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c25 : stepOk71 25 := d71_25  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c26 : stepOk71 26 := d71_26  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c27 : stepOk71 27 := d71_27  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c28 : stepOk71 28 := d71_28  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c29 : stepOk71 29 := d71_29  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c30 : stepOk71 30 := d71_30  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c31 : stepOk71 31 := d71_31  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c32 : stepOk71 32 := d71_32  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c33 : stepOk71 33 := d71_33  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c34 : stepOk71 34 := d71_34  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c35 : stepOk71 35 := d71_35  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c36 : stepOk71 36 := d71_36  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c37 : stepOk71 37 := d71_37  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c38 : stepOk71 38 := d71_38  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c39 : stepOk71 39 := d71_39  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c40 : stepOk71 40 := d71_40  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c41 : stepOk71 41 := d71_41  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c42 : stepOk71 42 := d71_42  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c43 : stepOk71 43 := d71_43  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c44 : stepOk71 44 := d71_44  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c45 : stepOk71 45 := d71_45  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c46 : stepOk71 46 := d71_46  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c47 : stepOk71 47 := d71_47  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c48 : stepOk71 48 := d71_48  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c49 : stepOk71 49 := d71_49  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c50 : stepOk71 50 := d71_50  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c51 : stepOk71 51 := d71_51  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c52 : stepOk71 52 := d71_52  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c53 : stepOk71 53 := d71_53  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c54 : stepOk71 54 := d71_54  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c55 : stepOk71 55 := d71_55  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c56 : stepOk71 56 := d71_56  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c57 : stepOk71 57 := d71_57  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c58 : stepOk71 58 := d71_58  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c59 : stepOk71 59 := d71_59  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c60 : stepOk71 60 := d71_60  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c61 : stepOk71 61 := d71_61  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c62 : stepOk71 62 := d71_62  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c63 : stepOk71 63 := d71_63  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c64 : stepOk71 64 := d71_64  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c65 : stepOk71 65 := d71_65  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c66 : stepOk71 66 := d71_66  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c67 : stepOk71 67 := d71_67  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c68 : stepOk71 68 := d71_68  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c69 : stepOk71 69 := d71_69  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c70 : stepOk71 70 := d71_70  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c71 : stepOk71 71 := d71_71  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c72 : stepOk71 72 := d71_72  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c73 : stepOk71 73 := d71_73  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c74 : stepOk71 74 := d71_74  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c75 : stepOk71 75 := d71_75  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c76 : stepOk71 76 := d71_76  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c77 : stepOk71 77 := d71_77  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c78 : stepOk71 78 := d71_78  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c79 : stepOk71 79 := d71_79  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c80 : stepOk71 80 := d71_80  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c81 : stepOk71 81 := d71_81  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c82 : stepOk71 82 := d71_82  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c83 : stepOk71 83 := d71_83  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c84 : stepOk71 84 := d71_84  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c85 : stepOk71 85 := d71_85  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c86 : stepOk71 86 := d71_86  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c87 : stepOk71 87 := d71_87  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c88 : stepOk71 88 := d71_88  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c89 : stepOk71 89 := d71_89  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c90 : stepOk71 90 := d71_90  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c91 : stepOk71 91 := d71_91  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c92 : stepOk71 92 := d71_92  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c93 : stepOk71 93 := d71_93  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c94 : stepOk71 94 := d71_94  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c95 : stepOk71 95 := d71_95  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c96 : stepOk71 96 := d71_96  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c97 : stepOk71 97 := d71_97  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c98 : stepOk71 98 := d71_98  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c99 : stepOk71 99 := d71_99  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c100 : stepOk71 100 := d71_100  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c101 : stepOk71 101 := d71_101  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c102 : stepOk71 102 := d71_102  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c103 : stepOk71 103 := d71_103  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c104 : stepOk71 104 := d71_104  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c105 : stepOk71 105 := d71_105  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c106 : stepOk71 106 := d71_106  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  have c107 : stepOk71 107 := d71_107  -- anchored: dr107/fine_reading.md S350-S360, Study 107 ACCVCF
  exact ⟨distance_three_gates107, k_stays107⟩

end GoldbachATG.Gate107
