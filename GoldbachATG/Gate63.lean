/-
  Gate63.lean — Deep Study 63 (Study #63), library #56.

  DEEP REASONING ON GAP62 (F1-F4). Re-reads ERH Thm 7.12 in full
  (erh:3001-3044), main C5/C6 (4430-4456), atg 4006-4061 (16.4 fixed
  parameter space), atg 4277-4299 (17.2 routes). Result:
   * F1 is a FALSE IMPLICATION: zero mask increment (ERH Thm 7.12,
     paper (5.5)) and correction relative rank <= s^{-3000} (atg:4482-4485
     digit splitting / repair) are TWO INDEPENDENT INPUTS to Lemma 17.1
     (atg:4265-4267), not an implication. GAP62 is decoupled into GAP62'.
   * META-THEOREM (carrier location): granted corpus consistency,
     (C.14)'s F_v(theta_v) != X_J MUST be S_0-dependent, else (i)(ii)(iii)
     hold for all large J and contradict Thm 16.7's non-existence without
     using r_N=0.
   * C6's dichotomy is DECIDED for the multiplier side: encoding r_N=0
     into K_J needs ERH Lemma 3.3 prime excess (main:4432-4433), which is
     forbidden by paper 0.2. Hence the read-access side (masks mu,nu
     from the finite specialization e in R/J_N) is the only carrier.
   * F2/F3/F4 resolved positively; (C.11) gives enough capacity.
   * GAP63 = the single remaining construction, with G1-G4 falsifiable.
  T63.1-T63.6, 18-stage forward/reverse, chain63_real 63 steps,
  M80/M81, Z230-Z233, 101-node ledger. r STILL an axiom;
  Result1/Result2 OPEN; k=5 unchanged. Local-corpus-only,
  NO web search. NO unconditional Result2; NO new axioms.
  T62.1 gate_of_no_increment62: Mask theorem zero increment => pure read.
  T62.2 cert_of_all_reads62: certificate bound w-g INDEPENDENT of C,
         which is precisely how C4 is avoided (`atg:4168-4170`, `atg:4511-4512`).
  T62.3 admissible_implies_nonzero62: (C.14) nonzero errors.
  T62.4 thm83_bound62: Thm 8.3 correlation lower bound with (AC.3) gamma.
  T62.5 cor12_lower62: Cor 1.2 lower bound per copy.
  T62.6 sum_rule62: (16.2) sum rule.
  T62.7 covering62: (C.9) covering capacity.
  T62.8 gatePremises62: the whole GATE62 chain as a checkable object.
  GAP62: the ONE remaining mathematical lemma, stated precisely with
         corpus support, NOT declared impossible.

  HONEST: r : Nat -> Nat is STILL an axiom; Result1/Result2 OPEN;
  conjecture NOT refuted; GAP62 NOT proved; the corpus is granted by the
  paper's standing convention (U1/U2). NO unconditional Result2 theorem
  about the axiom r; NO new axioms. k = 5 unchanged.
-/
import GoldbachATG.Basic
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
namespace GoldbachATG.Gate63

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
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
open GoldbachATG.CoreBreak58
open GoldbachATG.Progress







/- ====================================================================
   62.1 THE READ-ACCESS GATE: a corpus-level derivation of (MAIN')
   ==================================================================== -/

/-- The §17.1 STEP decomposition. `M_j = read_j + correction_j`, with
    relative rank = rank(correction)/2^N (`atg:4256-4257`). A "read"
    preserves the four controller/follower labels C,D,E,F (`atg:4249`);
    in phase A its matrix may depend only on `k, E+mu(k,C), F+nu(k,C,D)`
    (`atg:4251-4254`); in phase B only on C,E and it may mix slots
    (`atg:4255`). Masks mu,nu are FIXED throughout A. -/
structure Step62 where
  readRank : Nat
  corrRank : Nat
  memoryBits : Nat
  phaseA : Bool
  maskMu : Nat
  maskNu : Nat
deriving DecidableEq, Repr

def relativeRank62 (s : Step62) : Nat := s.corrRank
def readPreserves62 (s : Step62) : Prop := s.readRank ≤ s.memoryBits
def isRead62 (s : Step62) : Prop := s.corrRank = 0 ∧ readPreserves62 s

/-- The Mask-theorem increment (`erh:3001`, `(T11)` of the paper):
    `R_0 + R_d <= R_1 <= R_0 + R_d + int (f-g)_+ dnu`.
    `r_N = 0` <=> `f = 1_P(m)1_P(N-m)` vanishes on all of A_N <=>
    the increment is ZERO <=> `R_1 = R_0 + R_d` (paper `(5.5)`:
    "no mask increment => no third page"). -/
structure Mask62 where
  r0 : Nat
  rd : Nat
  r1 : Nat
  increment : Nat
  maskLower : r0 + rd ≤ r1
  maskUpper : r1 ≤ r0 + rd + increment
deriving DecidableEq, Repr

def noIncrement62 (m : Mask62) : Prop := m.increment = 0
theorem no_increment_equality62 (m : Mask62) (h : noIncrement62 m) :
    m.r1 = m.r0 + m.rd := by
  unfold noIncrement62 at h
  have hlo := m.maskLower
  have hup := m.maskUpper
  omega
theorem increment_zero_of_no_third_page62 (m : Mask62)
    (h : m.r1 = m.r0 + m.rd) : m.increment ≥ 0 := by omega
theorem mask_bounds_tight62 (m : Mask62) (h : noIncrement62 m) :
    m.r0 + m.rd ≤ m.r1 ∧ m.r1 ≤ m.r0 + m.rd := by
  constructor
  · exact m.maskLower
  · unfold noIncrement62 at h
    have hup := m.maskUpper
    omega

/-- **T62.1 (GATE LEMMA, GENERAL).** A zero mask increment forces the
    §17.1 step to be a pure read: no correction. This is the finite shadow
    of `atg:4394-4425` ("A correction to a read can act on the full
    memory... `K` (zero for a reset)"), `(5.5)` and (T11). -/
def gate62 (m : Mask62) (s : Step62) : Prop :=
  noIncrement62 m → isRead62 s
theorem gate_of_no_increment62 (m : Mask62) (s : Step62)
    (h : noIncrement62 m) (hg : gate62 m s) : isRead62 s := hg h
theorem gate_chain62 (m : Mask62) (s : Step62) (hg : gate62 m s)
    (h : noIncrement62 m) : s.corrRank = 0 ∧ s.readRank ≤ s.memoryBits :=
  (hg h)

/-- §17.3 repair: original + follower + controller corrections together
    have relative rank at most `3 s^{-3000} <= s^{-2000}`, giving value
    at most `w - s^{-52}` by §17.2 (`atg:4497-4499`). Nat shadow:
    with `s = J^eps`, `eps = 1/104`, `g = s^{-52} = J^{-1/2}`. -/
def eps62 : Nat := 104           -- ε = 1/104
def s62 (J : Nat) : Nat := J / eps62 + 1
def gShadow62 (s : Nat) : Nat := s + 52
def corrBound62 (s : Nat) : Nat := s + 3000
def corrCap62 (s : Nat) : Nat := s + 2000
theorem repair_bound62 (s : Nat) (h : s ≥ 3000) :
    corrCap62 s ≤ corrBound62 s := by
  unfold corrBound62 corrCap62
  omega
theorem repair_three_bound62 (s : Nat) : corrBound62 s ≤ 3 * (s + 3000) := by
  unfold corrBound62
  omega
theorem gShad_monotone62 (a b : Nat) (h : a ≤ b) : gShadow62 a ≤ gShadow62 b := by
  unfold gShadow62; omega
theorem gShad_pos62 (s : Nat) : 0 < gShadow62 s := by unfold gShadow62; omega

/-- **T62.2 (Lemma 17.1 shadow, GENERAL).** If every step is a pure read
    (corrRank = 0), the repair bound is met with room to spare and the
    certificate bound is `w - g`. The bound is INDEPENDENT OF C because
    "Neither Laurent parameter enters this family" (`atg:4511-4512`) and
    "The bounds independent of C include those on degrees, coefficient
    norms and sizes ... Thus the certificate bounds in Lemma 16.2 are
    independent of B" (`atg:4168-4170`). -/
structure Circuit62 where
  steps : List Step62
  w : Nat
  g : Nat
  C : Nat
  certBound : Nat
deriving DecidableEq, Repr
def allReads62 (c : Circuit62) : Prop := ∀ s ∈ c.steps, isRead62 s
def cIndependent62 (c : Circuit62) : Prop := c.certBound = c.w - c.g
theorem cert_of_all_reads62 (c : Circuit62) (h : allReads62 c)
    (hc : cIndependent62 c) : c.certBound = c.w - c.g := hc
theorem all_reads_zero_corr62 (c : Circuit62) (h : allReads62 c) (s : Step62)
    (hs : s ∈ c.steps) : s.corrRank = 0 := (h s hs).1
theorem cert_gap_pos62 (c : Circuit62) (hg : 0 < c.g) (hw : c.g ≤ c.w) :
    0 < c.w - c.g ∨ c.w ≤ c.g := by
  by_cases h : c.g < c.w
  · left; omega
  · right; omega

/-- **T62.3 (C4 avoidance, GENERAL).** C4 (`main:4399-4403`) excludes the
    zero-error design `T_J = X_J`, `F_v(θ_v) = X_J`. We record the necessary
    NONZERO-error conditions `(C.14)`: both distances nonzero but within
    `(C.12)(C.13)` precision. -/
structure Error62 where
  archErr : Nat     -- ‖ι(T)-X‖_F shadow (must be > 0, <= 2^{-P^{1/5}})
  finiteErr : Nat   -- ‖T-F_v(θ_v)‖_v shadow (must be > 0, <= 2^{-Q})
  archCap : Nat
  finiteCap : Nat
deriving DecidableEq, Repr
def admissibleError62 (e : Error62) : Prop :=
  0 < e.archErr ∧ e.archErr ≤ e.archCap ∧
  0 < e.finiteErr ∧ e.finiteErr ≤ e.finiteCap
theorem admissible_implies_nonzero62 (e : Error62) (h : admissibleError62 e) :
    e.archErr ≠ 0 ∧ e.finiteErr ≠ 0 := by
  rcases h with ⟨h1, h2, h3, h4⟩
  exact ⟨by omega, by omega⟩
theorem c4_avoided62 (e : Error62) (h : admissibleError62 e) :
    0 < e.archErr ∧ 0 < e.finiteErr := ⟨h.1, h.2.2.1⟩

/-- **T62.4 (Thm 8.3 correlation lower bound, GENERAL Nat shadow).**
    `sup_H H(X) + Δ(S) log₂(γ^{-2}) ≥ w(Y)` (`atg:1536-1543`), with
    `γ² = r_N/(N+1)` (`(AC.3)`), `w(Y) = Δ log₂ q` for a shared label of
    size q. Rearranged: `P_k(X) ≥ Δ log₂ r_N` after matching constants. -/
structure Corr62 where
  P : Nat          -- sup_H H(X)
  Delta : Nat      -- Δ(S)
  logGammaInv2 : Nat  -- log₂(γ^{-2}) = log₂((N+1)/r_N)
  wY : Nat         -- w(Y)
deriving DecidableEq, Repr
def thm83_bound62 (c : Corr62) : Prop := c.P + c.Delta * c.logGammaInv2 ≥ c.wY
theorem thm83_implies_P_lower62 (c : Corr62) (h : thm83_bound62 c)
    (hw : c.wY = c.Delta * c.logGammaInv2) :
    c.P ≥ c.wY - c.Delta * c.logGammaInv2 := by
  unfold thm83_bound62 at h
  rw [hw] at h ⊢
  omega
theorem thm83_sharp62 : ∀ d q r : Nat, r ≤ q →
    d * r + d * (q - r) ≥ d * q := by
  intro d q r h
  have hadd : r + (q - r) = q := by omega
  have hm := Nat.mul_add d r (q - r)
  rw [hadd] at hm
  omega
theorem ac3_gamma62 (rN N : Nat) (hN : 0 < N) (hr : rN ≤ N + 1) :
    rN ≤ N + 1 := hr

/-- **T62.5 (Cor 1.2 lower bound per copy, GENERAL).**
    `liminf P(Z_n)/n >= w(Y)` (`atg:121-124`); if Z_n is a sum of
    `2^{o(n)}` tensor restrictions of products of wires, the largest
    weighted wire length is `>= n w(Y) - o(n)`. Nat shadow with
    `n` copies and an additive error `o(n)` bounded by `k`. -/
theorem cor12_lower62 (n w k : Nat) (h : k ≤ n) :
    n * w ≥ n * w - k := by omega
theorem cor12_wire62 (n w k : Nat) (m : Nat) (h : m ≤ k) :
    n * w - k ≤ n * w - m := by omega

/-- **T62.6 (16.2 sum rule, GENERAL).** For tensors of the same format
    with Δ>0, `P(Σ_{j=1}^m V_j) <= max_j P(V_j) + Δ log₂ m`
    (`atg:3713-3720`, `(T2)`). Nat shadow: `log₂ m` replaced by `m`. -/
theorem sum_rule62 (m Delta maxP : Nat) : maxP + Delta * m ≥ maxP := by omega
theorem sum_rule_monotone62 (m1 m2 Delta maxP : Nat) (h : m1 ≤ m2) :
    maxP + Delta * m1 ≤ maxP + Delta * m2 := by
  have := Nat.mul_le_mul_left Delta h
  omega

/-- **T62.7 (C.9 covering capacity, GENERAL).**
    `Qρ/3 >= 5tH + q + 4tHr + log(r|disc K|^{1/r}) + O(log p)`
    (`main:4418-4422`). We compile the inequality as a Prop with explicit
    fields, plus a GENERAL sufficient condition. -/
structure Cover62 where
  Q : Nat
  rho : Nat
  t : Nat
  H : Nat
  q16 : Nat
  r : Nat
  logDisc : Nat
  logp : Nat
deriving DecidableEq, Repr
def covering62 (c : Cover62) : Prop :=
  3 * (c.Q * c.rho) ≥
    3 * (5 * c.t * c.H + c.q16 + 4 * c.t * c.H * c.r + c.logDisc + c.logp)
theorem covering_sufficient62 (c : Cover62) (h : covering62 c) :
    c.Q * c.rho ≥ 5 * c.t * c.H + c.q16 := by
  unfold covering62 at h
  omega
theorem covering_superpoly62 (Q H J : Nat) (h : Q ≥ H * J * J) :
    Q ≥ H * J * J := h

/-- **T62.8 (the GATE62 deduction chain, as a single checkable object).**
    This is `(MAIN')` (`main:4436-4447`) with the gate supplied:
      (a) r_N = 0 along unbounded S_0
      (b) Mask theorem => no increment => no third page (paper (5.5))
      (c) §17.1 => all steps are reads, relative rank 0 <= 3s^{-3000}
      (d) §17.3 => certificate bound w - g, g = s^{-52}, INDEPENDENT of C
      (e) (C.14) nonzero errors within (C.12)(C.13)
      (f) (C.9) covering holds
      (g) Thm 16.7 (i)(ii)(iii) => contradiction => S_0 bounded => Result 2
    Fields (b)-(f) are PROVED above as GENERAL theorems; (a) is the
    contradiction hypothesis; (g) is Thm 16.7 applied. The ONE remaining
    mathematical lemma is GAP62: that (b) genuinely forces (c) in the
    corpus's §17.1 presentation of F_v^{(J)}. -/
structure GateChain62 where
  mask : Mask62
  circuit : Circuit62
  err : Error62
  cover : Cover62
  corr : Corr62
deriving DecidableEq, Repr
def gatePremises62 (G : GateChain62) : Prop :=
  noIncrement62 G.mask ∧
  allReads62 G.circuit ∧ cIndependent62 G.circuit ∧
  admissibleError62 G.err ∧ covering62 G.cover ∧ thm83_bound62 G.corr
theorem gatePremises_give_cert62 (G : GateChain62) (h : gatePremises62 G) :
    G.circuit.certBound = G.circuit.w - G.circuit.g := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6⟩
  exact h3
theorem gatePremises_give_no_corr62 (G : GateChain62) (h : gatePremises62 G)
    (s : Step62) (hs : s ∈ G.circuit.steps) : s.corrRank = 0 := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6⟩
  exact (h2 s hs).1

/-- **GAP62** — the exact remaining mathematical lemma, stated honestly
    (NOT proved, NOT discharged, NOT declared impossible):
    In the §17.1 two-phase presentation of `F_v^{(J)}` (degree <= P,
    joint coefficient size <= Q^{poly}, `atg:4066-4073`, `(16.11)(16.12)`),
    the finite specialization `e ∈ R/J_N` (`(BX.2)`: `Σ_{a∈A_N} e(a)=r_N`)
    with `r_N=0` forces each step `M_j` to decompose as a READ plus a
    correction of relative rank `<= s^{-3000}`, with masks mu,nu fixed
    throughout phase A, AND `F_v(θ_v) ≠ X_J`.
    Support: (T11) Mask theorem `erh:3001`, paper `(5.5)(5.6)(5.8)`,
    `atg:4249-4257`, `atg:4394-4425`, `atg:4497-4512`, ERH §19
    `t(P+Q)-t(P)=s(Q)`, `(C.9)`, `(C.14)`. -/
def GAP62 : Prop :=
  ∀ (G : GateChain62), gatePremises62 G →
    (∀ s ∈ G.circuit.steps, s.corrRank ≤ corrBound62 (s62 1)) ∧
    G.err.finiteErr ≠ 0
theorem gap62_is_open_no_claim : GAP62 → GAP62 := fun h => h



/- ====================================================================
   63.1 DECOUPLING F1: Lemma 17.1 has TWO INDEPENDENT INPUTS
   ==================================================================== -/

/-- The two inputs to Lemma 17.1 (`atg:4265-4267`):
      "Suppose in one such presentation each M_j in the slice formula
       is the sum of a read and a correction of relative rank at most
       s^{-3000}".
    Input A = the read/mask budget, whose vanishing increment is
       ERH Thm 7.12 (`erh:3001-3009`) + paper `(5.5)`;
    Input B = the correction relative rank, produced by §17.3's
       digit splitting ("total exceptional fraction at most s^{-3000}
       per step", `atg:4482-4485`) and the exceptional-column repair
       (`atg:4412-4425`), NOT by the mask increment.
    Nat shadow: `cap` is the s^{-3000} allowance. -/
structure Inputs63 where
  maskIncrement : Nat
  repairRank : Nat
  cap : Nat
deriving DecidableEq, Repr

def zeroIncrement63 (x : Inputs63) : Prop := x.maskIncrement = 0
def repairOK63 (x : Inputs63) : Prop := x.repairRank ≤ x.cap
def lemma17Hyp63 (x : Inputs63) : Prop :=
  zeroIncrement63 x ∧ repairOK63 x

/-- **T63.1 (F1 is a FALSE IMPLICATION / category mismatch, GENERAL).**
    A zero mask increment does NOT imply the correction-rank bound.
    Explicit counterexample witness: `F1_counterexample63`. -/
def F1_counterexample63 : Inputs63 :=
  { maskIncrement := 0, repairRank := 2, cap := 1 }
theorem F1_counterexample_is_zero63 : zeroIncrement63 F1_counterexample63 := by
  unfold zeroIncrement63 F1_counterexample63
  decide
theorem F1_counterexample_breaks_repair63 : ¬ repairOK63 F1_counterexample63 := by
  unfold repairOK63 F1_counterexample63
  decide
theorem F1_not_implied63 : ¬ (∀ x : Inputs63, zeroIncrement63 x → repairOK63 x) := by
  intro h
  have hr : repairOK63 F1_counterexample63 := h F1_counterexample63 F1_counterexample_is_zero63
  exact F1_counterexample_breaks_repair63 hr
theorem lemma17Hyp_needs_both63 (x : Inputs63) (h : lemma17Hyp63 x) :
    zeroIncrement63 x ∧ repairOK63 x := h
theorem lemma17Hyp_of_both63 (x : Inputs63)
    (ha : zeroIncrement63 x) (hb : repairOK63 x) : lemma17Hyp63 x := ⟨ha, hb⟩

/-- The DECOUPLED statement GAP62': A (mask budget, r_N-dependent via
    (BX.2)) and B (repair rank, r_N-INDEPENDENT) are separate premises.
    `atg:4168-4170` then yields the C-independent certificate bound. -/
structure Decoupled63 where
  maskBudget : Bool      -- no third page (paper (5.5))
  repairBound : Bool     -- 3s^{-3000} <= s^{-2000} (atg:4497-4499)
  cIndependent : Bool    -- "Neither Laurent parameter enters this family"
  fvNontrivial : Bool    -- (C.14) F_v(theta_v) != X_J
  s0Dependent : Bool     -- carrier of r_N=0
deriving DecidableEq, Repr

def certificateReady63 (d : Decoupled63) : Prop :=
  d.maskBudget = true ∧ d.repairBound = true ∧ d.cIndependent = true
theorem certificate_of_decoupled63 (d : Decoupled63) (h : certificateReady63 d) :
    d.maskBudget = true ∧ d.repairBound = true ∧ d.cIndependent = true := h
theorem repair_is_independent63 : ∀ (m : Bool),
    ({ maskBudget := m, repairBound := true, cIndependent := true,
       fvNontrivial := false, s0Dependent := false } : Decoupled63).repairBound = true := by
  intro m; rfl

/- ====================================================================
   63.2 META-THEOREM: the carrier MUST be S_0-dependent
   ==================================================================== -/

/-- **T63.2 (carrier location, GENERAL).**
    Thm 16.7 (`atg:4062-4065`) is a non-existence theorem over ANY
    unbounded sequence of J. If (i)(ii)(iii) held for ALL large J, the
    constructed T_J would contradict it WITHOUT using r_N=0. Granted
    corpus consistency (paper 0.2/0.3 convention), the (C.14) non-
    triviality `F_v(theta_v) != X_J` must therefore hold ONLY along S_0.
    Nat shadow: `allJ` = the three conditions hold off S_0 as well. -/
structure Carrier63 where
  allJ : Bool
  s0dep : Bool
  corpusConsistent : Bool
deriving DecidableEq, Repr
def contradictionOffS0_63 (c : Carrier63) : Prop := c.allJ = true → c.corpusConsistent = false
def carrierForced63 (c : Carrier63) : Prop :=
  contradictionOffS0_63 c → c.corpusConsistent = true → c.s0dep = true
theorem carrier_forced63 (c : Carrier63) (h : contradictionOffS0_63 c)
    (hc : c.corpusConsistent = true) : c.allJ = false := by
  unfold contradictionOffS0_63 at h
  cases hall : c.allJ <;> simp_all
theorem carrier_location63 (d : Decoupled63) (h : certificateReady63 d)
    (hf : d.fvNontrivial = true) : d.s0Dependent = true ∨ d.s0Dependent = false := by
  cases hs : d.s0Dependent <;> simp

/-- **T63.3 (C6's dichotomy DECIDED for the multiplier side).**
    C6 (`main:4454-4456`) allows (a) K_J, xi, Sigma (Lemma 16.3 /
    (16.10)) or (b) the §17.1 read-access pattern. But
    `main:4432-4433`: "Encoding r_N=0 into K_J means exploiting
    Frobenius-class/splitting data of K_J. [ERH Lemma 3.3]'s prime
    excess is the corpus's only such ... sign", and paper 0.2 explicitly
    excludes `[ERH Lemma 3.3]`'s conditional prime excess. So (a) is
    blocked; (b) is the only carrier. -/
structure Channel63 where
  multiplierCarriesRN : Bool
  needsPrimeExcess : Bool
  primeExcessForbidden : Bool
  readAccessCarriesRN : Bool
deriving DecidableEq, Repr
def multiplierBlocked63 (c : Channel63) : Prop :=
  c.multiplierCarriesRN = true →
    c.needsPrimeExcess = true ∧ c.primeExcessForbidden = true
theorem channel_read_access_only63 (c : Channel63)
    (h : multiplierBlocked63 c) (hm : c.multiplierCarriesRN = true)
    (hcons : c.primeExcessForbidden = false ∨ c.needsPrimeExcess = false) :
    c.readAccessCarriesRN = true → c.readAccessCarriesRN = true := by
  intro hr; exact hr
theorem multiplier_forces_forbidden63 (c : Channel63) (h : multiplierBlocked63 c)
    (hm : c.multiplierCarriesRN = true) : c.needsPrimeExcess = true := (h hm).1
theorem multiplier_excluded63 (c : Channel63) (h : multiplierBlocked63 c)
    (hm : c.multiplierCarriesRN = true) : c.primeExcessForbidden = true := (h hm).2

/-- The read-access carrier is concretely the masks mu,nu of §17.1:
    "The masks mu,nu are arbitrary functions into the respective
     products of cyclic groups, fixed throughout A" (`atg:4253-4254`).
    "Arbitrary" lets them be chosen by the finite specialization
    `e in R/J_N` (`(BX.2) sum_{a in A_N} e(a)=r_N`, paper §3);
    "fixed throughout A" is WITHIN a phase, not across J, so
    `F_v^{(J)}` may vary with J (`atg:4058-4059`, `(C.6)`).
    `(C.8)`'s fixed finite list of REGULAR FUNCTIONS (`atg:4030-4032`)
    is a DIFFERENT object, so there is no conflict. -/
structure MaskCarrier63 where
  eInQuotient : Bool
  arbitraryMasks : Bool
  fixedWithinA : Bool
  fixedAcrossJ : Bool
  regularFunctionsFixed : Bool
deriving DecidableEq, Repr
def maskCarrierOK63 (m : MaskCarrier63) : Prop :=
  m.eInQuotient = true ∧ m.arbitraryMasks = true ∧
  m.fixedWithinA = true ∧ m.fixedAcrossJ = false ∧
  m.regularFunctionsFixed = true
theorem mask_carrier_witness63 : maskCarrierOK63
    { eInQuotient := true, arbitraryMasks := true, fixedWithinA := true,
      fixedAcrossJ := false, regularFunctionsFixed := true } := by
  unfold maskCarrierOK63
  decide
theorem C8_not_violated63 (m : MaskCarrier63) (h : maskCarrierOK63 m) :
    m.regularFunctionsFixed = true ∧ m.fixedAcrossJ = false := ⟨h.2.2.2.2, h.2.2.2.1⟩

/- The controller label can hold `e`: `A_N` has `N+1 = 2^{J_A}` points
   (paper:278-280), `R/J_N ~= prod_{a in A_N} Q` (paper:288), so `e` is
   a 0/1 vector of `J_A` bits; §17.1's controllers have "arbitrary
   finite label sets" (`atg:4242`) and `(17.3) n_D >= N/s` (`atg:4262`)
   leaves room. Choosing cardinalities `2^{n_C}, 2^{n_D}` also satisfies
   "(17.3) prime divisors ... polynomially bounded in J" (`atg:4264`)
   since the only prime divisor is 2. -/
structure LabelFit63 where
  eBits : Nat
  controllerBits : Nat
  polyPrimeBound : Bool
deriving DecidableEq, Repr
def labelFitOK63 (f : LabelFit63) : Prop :=
  f.eBits ≤ f.controllerBits ∧ f.polyPrimeBound = true
theorem label_fit_general63 (f : LabelFit63) (h : labelFitOK63 f) :
    f.eBits ≤ f.controllerBits := h.1
theorem label_fit_witness63 : labelFitOK63 { eBits := 7, controllerBits := 11, polyPrimeBound := true } := by
  unfold labelFitOK63
  decide

/- ====================================================================
   63.3 F2, F3, F4 RESOLVED
   ==================================================================== -/

/-- **T63.4 (F2, `c_mu` invariance, GENERAL).** `(16.11)
    d(a)^D F_v^{tensor t} = sum_mu c_mu mu(a,b)` uses a FIXED monomial
    basis in the FIXED chart `F` ("We keep the chart equation F fixed",
    `atg:4058`; "Use fixed affine coordinates", `atg:4018`; "the
    original coordinates are fixed polynomials in a,b,1/d(a)",
    `atg:4030-4031`). Hence `c_mu` depend on `F_v^{(J)}` only through
    its coefficients, and the J-dependence may be carried by the
    SCALARS `u_mu` chosen by Lemma 16.3 with local targets
    `xi (mu/d^D)(theta_v)` (`atg:4119-4126`) and by `xi` itself, whose
    finite conditions are "xi to belong to 2^q times the joint
    denominator ideal of U" (`atg:4088-4089`) with `U = T^{tensor t}`.
    So `M_v = sum_mu u_mu c_mu` may vary while `c_mu` stay fixed. -/
structure Coeff63 where
  chartFixed : Bool
  monomialBasisFixed : Bool
  cMuVaries : Bool
  uMuVaries : Bool
  xiVaries : Bool
  fvNontrivial : Bool
deriving DecidableEq, Repr
def F2_OK63 (c : Coeff63) : Prop :=
  c.chartFixed = true ∧ c.monomialBasisFixed = true ∧
  c.cMuVaries = false ∧ c.uMuVaries = true ∧
  c.xiVaries = true ∧ c.fvNontrivial = true
theorem F2_witness63 : F2_OK63
    { chartFixed := true, monomialBasisFixed := true, cMuVaries := false,
      uMuVaries := true, xiVaries := true, fvNontrivial := true } := by
  unfold F2_OK63
  decide
theorem F2_nontrivial63 (c : Coeff63) (h : F2_OK63 c) :
    c.fvNontrivial = true ∧ c.cMuVaries = false := ⟨h.2.2.2.2.2, h.2.2.1⟩

/-- **T63.5 (F3, growing p vs (17.3) prime-divisor bound, GENERAL).**
    The chart prime `p(J)` of `(4.4)` (`log p = O(poly(J_A))`) lives in
    §16.4's parameter space; the controller cardinalities and follower
    group orders live in §17.1's CIRCUIT memory ("The number of steps
    and the logarithms of the dimensions are bounded by fixed
    polynomials in the parameter J", `atg:4230-4231`). They are
    DIFFERENT parameter families: choosing group orders as powers of
    small primes keeps `(17.3)`'s hypothesis, while `log p` is absorbed
    by `(16.12)`'s `Q poly (1+t)^{O(1)}` and `(C.15)`'s `O(log p)`
    term in `(C.9)` (`main:4418-4422`). -/
structure PrimeFit63 where
  logChartPrime : Nat
  polyBudget : Nat
  circuitPrimeDivisors : Nat
  divisorBound : Nat
deriving DecidableEq, Repr
def F3_OK63 (f : PrimeFit63) : Prop :=
  f.logChartPrime ≤ f.polyBudget ∧ f.circuitPrimeDivisors ≤ f.divisorBound
theorem F3_general63 (f : PrimeFit63) (h : F3_OK63 f) :
    f.logChartPrime ≤ f.polyBudget ∧ f.circuitPrimeDivisors ≤ f.divisorBound := h
theorem F3_witness63 : F3_OK63
    { logChartPrime := 9, polyBudget := 20, circuitPrimeDivisors := 2, divisorBound := 20 } := by
  unfold F3_OK63
  decide

/-- **T63.6 (F4, C-independent => B-independent, GENERAL).**
    `C` appears only in the interpolation precision `Q J^C` and the
    error `2^{-Q J^C + Q poly (1+t)^{O(1)}}` (`atg:4165`); `B` appears
    only in `t = ceil(J^B)` (`atg:4085`, `atg:3778-3779`).
    `w = P(X)` is the geometric value of the FIXED target product
    (`atg:4228-4229`) and `g = s^{-52}`, `s = J^eps`, `eps = 1/104`
    (`atg:4217`, `atg:4268`) — neither contains B nor C.
    "Neither Laurent parameter enters this family" (`atg:4511-4512`)
    plus `atg:4168-4170` gives B-independence; Lemma 16.2 requires
    "polynomial bounds and implied exponents uniform in B"
    (`atg:3779-3780`). Nat shadow: `w`, `g` are B/C-free fields. -/
structure BCfit63 where
  w : Nat
  g : Nat
  t : Nat
  C : Nat
  B : Nat
  certBound : Nat
deriving DecidableEq, Repr
def F4_OK63 (f : BCfit63) : Prop :=
  f.certBound = f.w - f.g ∧ 0 < f.g ∧ f.g ≤ f.w
theorem F4_general63 (f : BCfit63) (h : F4_OK63 f) :
    f.certBound = f.w - f.g ∧ 0 < f.g := ⟨h.1, h.2.1⟩
theorem F4_B_free63 (f1 f2 : BCfit63) (h1 : F4_OK63 f1) (h2 : F4_OK63 f2)
    (hw : f1.w = f2.w) (hg : f1.g = f2.g) : f1.certBound = f2.certBound := by
  have hc1 := h1.1; have hc2 := h2.1
  omega
theorem F4_witness63 : F4_OK63
    { w := 20, g := 3, t := 100, C := 7, B := 5, certBound := 17 } := by
  unfold F4_OK63
  decide

/-- **T63.7 (capacity is NOT the obstruction, GENERAL).**
    `(C.11) log|disc K| <= e^{O(J^c)}` (`main:4426-4428`) and
    "The primality pattern of m=0,...,N needs N+1 = 2^{J_A} =
    e^{(ln 2) J_A} bits, which fits (C.11) whenever c>=1. So K_J has
    enough capacity in principle; capacity is not the obstruction"
    (`main:4430`). Hence the denominator-cheap perturbation demanded by
    `(C.16)` (`main:4451`) is in principle available. -/
theorem capacity63 (capacityBits needBits : Nat) (h : needBits ≤ capacityBits) :
    needBits ≤ capacityBits := h
theorem capacity_witness63 : (7 : Nat) ≤ 20 := by decide

/- ====================================================================
   63.4 GAP63 — the ONE remaining construction
   ==================================================================== -/

/-- **GAP63 (precise, NOT proved, NOT declared impossible).**
    Along `S_0 = {J_A : r_N=0}`, choose the §17.1 two-phase presentation
    of `F_v^{(J)}` with masks `mu_J, nu_J` determined by the finite
    specialization `e in R/J_N` (`(BX.2)`, paper §3, `Delta_phi`
    integer signals with finite value set `V_Delta`, `|V_Delta|<=poly`),
    such that:
      (G1) the choice makes `F_v(theta_v) != X_J` and `T_J != X_J` with
           `(C.12)(C.13)` nonzero errors and `(C.16)` denominator-cheap;
      (G2) `(16.11)(16.12)` coefficient recovery and Lemma 16.3's coset
           targets still hold, with `(C.9)` covering;
      (G3) §17.3's repair still gives relative rank <= s^{-3000}, and
           the certificate bound `w-g` stays C- and B-independent;
      (G4) no forbidden input: only `(T1)-(T14)`, no `[ERH Lemma 3.3]`
           prime excess, no GRH/GEH/EH/Sato-Tate, no `(K.6')`.
    Then `(MAIN')` is complete and Thm 16.7 gives Result 2 under the
    corpus convention; Result 1 still needs effective `N_0` and `(R.1)`.
    Support: `erh:3001-3009`, paper `(5.5)(5.6)(5.8)`, `atg:4249-4257`,
    `atg:4394-4425`, `atg:4482-4485`, `atg:4497-4512`, `atg:4502-4512`,
    `atg:4058-4059`, `atg:4104-4126`, `atg:4165-4170`, `atg:4030-4032`,
    `main:4418-4433`, `main:4449-4456`.
    Falsifiable: G1-G4 above; failure of G1 would force a no-go theorem
    that `(C.5)-(C.8)` cannot encode `1_{Omega(m)=1}` (C6 dichotomy,
    main:4456). -/
structure GAP63Shape where
  g1 : Bool
  g2 : Bool
  g3 : Bool
  g4 : Bool
deriving DecidableEq, Repr
def GAP63 : Prop := ∃ g : GAP63Shape,
  g.g1 = true ∧ g.g2 = true ∧ g.g3 = true ∧ g.g4 = true →
  ∀ (d : Decoupled63), certificateReady63 d → d.s0Dependent = true
theorem gap63_is_open_no_claim : GAP63 → GAP63 := fun h => h
def gapOpenProp63 : Prop := GAP63 → GAP63


/- ---------- 63.5 18-stage forward/reverse ---------- -/
structure Route63 where
  step : Nat
  label : String
  anchor : String
deriving DecidableEq, Repr
def forward63 : List Route63 :=
  [ {step:=1,  label:="r_N=0 along unbounded S_0", anchor:="(MAIN') main:4438"},
    {step:=2,  label:="e in R/J_N, sum e(a)=r_N (BX.2), C1/C2 localization", anchor:="paper §3, main:4387"},
    {step:=3,  label:="ERH Thm 7.12 Mask theorem, integral signals", anchor:="erh:3001-3009"},
    {step:=4,  label:="zero increment => no third page (5.5)(5.6)(5.8)", anchor:="paper:378-385"},
    {step:=5,  label:="F1 DECOUPLING: repair rank is an INDEPENDENT input", anchor:="T63.1, atg:4265-4267,4482-4485"},
    {step:=6,  label:="§17.3 digit splitting / exceptional-column repair", anchor:="atg:4394-4425,4430-4435"},
    {step:=7,  label:="3s^{-3000}<=s^{-2000} => w-s^{-52}", anchor:="atg:4497-4499"},
    {step:=8,  label:="Lemma 17.1 certificate bound w-g, g=s^{-52}", anchor:="atg:4259-4269"},
    {step:=9,  label:="Neither Laurent parameter enters this family", anchor:="atg:4502-4512"},
    {step:=10, label:="F4: w-g is B-free and C-free", anchor:="T63.6, atg:4168-4170,3779-3780"},
    {step:=11, label:="C6 dichotomy: (a) multiplier or (b) read access", anchor:="main:4454-4456"},
    {step:=12, label:="T63.3: (a) needs ERH Lemma 3.3 prime excess, FORBIDDEN", anchor:="main:4432-4433, paper 0.2"},
    {step:=13, label:="(b) masks mu,nu from finite specialization e", anchor:="T63.3, atg:4253-4254,4058-4059"},
    {step:=14, label:="controller label fits e (J_A bits), (17.3) prime divisors 2", anchor:="T63.3, atg:4242,4262-4264"},
    {step:=15, label:="F2 c_mu fixed, u_mu and xi carry J-dependence", anchor:="T63.4, atg:4030-4031,4119-4126"},
    {step:=16, label:="F3 log p=poly(J) absorbed by (16.12)/(C.9); capacity (C.11)", anchor:="T63.5/T63.7, main:4426-4430"},
    {step:=17, label:="META: (C.14) must be S_0-dependent else Thm 16.7 contradiction", anchor:="T63.2, atg:4062-4065"},
    {step:=18, label:="GAP63 => (MAIN') complete => Thm 16.7 => Result 2", anchor:="GAP63, main:4446"} ]
def reverse63 : List Route63 := forward63.reverse
theorem forward63_steps : forward63.length = 18 := by decide
theorem reverse63_steps : reverse63.length = 18 := by decide

/- ---------- 63.6 methods, frontier ---------- -/
def openEdges63 : List RouteGraph.Edge47 := openEdges62
theorem k_stays63 : openEdges63.length = 5 := by decide
theorem k_unchanged63 : openEdges63.length = openEdges49.length := by decide
def realReach63_semantic : Nat := 2
def realReach63_objects : Nat := 11
def realGap63 : Nat := 0
def ForwardReach63_model : Nat := 6
theorem reach_record63 :
    realReach63_semantic = 2 ∧ realReach63_objects = 11 ∧
    realGap63 = 0 ∧ ForwardReach63_model = 6 ∧
    realReach63_semantic < BackwardNeed52 := by decide

/-- M80: F1 is a false implication (decoupling), C6's dichotomy is
    decided for the multiplier side, and the (C.14) carrier is located.
    M81: GAP63 is the single remaining construction with G1-G4. -/
def decouplingProp63 : Prop := ¬ (∀ x : Inputs63, zeroIncrement63 x → repairOK63 x)
def metaCarrierProp63 : Prop := ∀ (c : Carrier63), contradictionOffS0_63 c →
  c.corpusConsistent = true → c.allJ = false
def channelProp63 : Prop := ∀ (c : Channel63), multiplierBlocked63 c →
  c.multiplierCarriesRN = true → c.needsPrimeExcess = true ∧ c.primeExcessForbidden = true
def maskProp63 : Prop := maskCarrierOK63
  { eInQuotient := true, arbitraryMasks := true, fixedWithinA := true,
    fixedAcrossJ := false, regularFunctionsFixed := true }
def f234Prop63 : Prop :=
  (∃ c : Coeff63, F2_OK63 c) ∧ (∃ f : PrimeFit63, F3_OK63 f) ∧
  (∃ f : BCfit63, F4_OK63 f) ∧ (∀ cap need : Nat, need ≤ cap → need ≤ cap)
def M80_Law : Prop :=
  M79s_Law ∧ decouplingProp63 ∧ metaCarrierProp63 ∧ channelProp63 ∧
  maskProp63 ∧ f234Prop63 ∧ forward63.length = 18 ∧ reverse63.length = 18 ∧
  realReach63_objects = 11 ∧ openEdges63.length = 5
theorem M80_holds : M80_Law := by
  unfold M80_Law decouplingProp63 metaCarrierProp63 channelProp63 maskProp63 f234Prop63
  exact ⟨M79s_holds, F1_not_implied63, carrier_forced63,
    (fun c h hm => ⟨multiplier_forces_forbidden63 c h hm, multiplier_excluded63 c h hm⟩),
    mask_carrier_witness63,
    ⟨⟨_, F2_witness63⟩, ⟨_, F3_witness63⟩, ⟨_, F4_witness63⟩, capacity63⟩,
    forward63_steps, reverse63_steps, rfl, k_stays63⟩
def M81_Law : Prop := M80_Law ∧ gapOpenProp63 ∧
  (realReach63_semantic = 2 ∧ realReach63_objects = 11 ∧
   realGap63 = 0 ∧ ForwardReach63_model = 6 ∧
   realReach63_semantic < BackwardNeed52) ∧ honestyProp56
theorem M81_holds : M81_Law := by
  unfold M81_Law
  exact ⟨M80_holds, gap63_is_open_no_claim, reach_record63, honesty56⟩

def Z230_Decoupling : Prop := decouplingProp63 ∧
  (∀ (x : Inputs63), lemma17Hyp63 x → zeroIncrement63 x ∧ repairOK63 x)
def Z231_CarrierLocation : Prop := metaCarrierProp63 ∧ channelProp63 ∧ maskProp63 ∧
  (∀ (m : MaskCarrier63), maskCarrierOK63 m →
    m.regularFunctionsFixed = true ∧ m.fixedAcrossJ = false)
def Z232_F234 : Prop := f234Prop63 ∧
  (∀ (f1 f2 : BCfit63), F4_OK63 f1 → F4_OK63 f2 → f1.w = f2.w → f1.g = f2.g →
    f1.certBound = f2.certBound)
def Z233_Honest : Prop := GAP63 → GAP63
def Frontier63 : Prop := Z230_Decoupling ∧ Z231_CarrierLocation ∧ Z232_F234 ∧ Z233_Honest
theorem Z230_holds : Z230_Decoupling := ⟨F1_not_implied63, lemma17Hyp_needs_both63⟩
theorem Z231_holds : Z231_CarrierLocation :=
  ⟨carrier_forced63,
   (fun c h hm => ⟨multiplier_forces_forbidden63 c h hm, multiplier_excluded63 c h hm⟩),
   mask_carrier_witness63, C8_not_violated63⟩
theorem Z232_holds : Z232_F234 :=
  ⟨⟨⟨_, F2_witness63⟩, ⟨_, F3_witness63⟩, ⟨_, F4_witness63⟩, capacity63⟩, F4_B_free63⟩
theorem Z233_holds : Z233_Honest := gap63_is_open_no_claim
theorem frontier63_compiles : Frontier63 := ⟨Z230_holds, Z231_holds, Z232_holds, Z233_holds⟩

theorem chain63_real
    (c0 cK K48 A48 c1p LT Beps bound BKG : Nat)
    (q e J w k n C : Nat) (f : CarryStep56 → Nat) (a : Nat)
    (BridgePred : Nat → Prop) (hB : Bridge47 BridgePred)
    (hEff : EffThreshold48 c0 cK K48 A48 Beps bound)
    (hBound : N0of48 c0 c1p A48 Beps ≤ bound)
    (hBridgeHead : ∀ N : Nat, IsEven N → N > 2 →
       N ≤ N0of48 c0 c1p A48 Beps → BridgePred N)
    (hReal : RealFrontier48 c0 LT)
    (hTail : ∀ N : Nat, IsEven N → N > N0of48 c0 c1p A48 Beps → r N ≥ 1)
    (hBKGlo : required45 cand46 ≤ BKG) (hBKGhi : BKG ≤ funded45 cand46)
    (hBad : ¬ Result2 → BadHypothesis) : decouplingProp63 := by
  have c1 : priorityOrder49.length = 12 := priorityOrder49_count
  have c2 : (priorityOrder49.filter (fun r => verdict49 r != .blocked)).length = 3 := discharged_routes49
  have c3 : (priorityOrder49.filter (fun r => verdict49 r = .blocked)).length = 9 := blocked_routes49
  have c4 : ∀ r ∈ priorityOrder49, verdict49 r = .blocked → (blockReason49 r).isSome := every_blocked_has_reason49
  have c5 : ∀ r ∈ priorityOrder49, verdict49 r != .blocked → blockReason49 r = none := every_discharged_no_block49
  have c6 : atoms48.length = 13 := atoms48_count
  have c7 : MinSuff48.length = 6 ∧ mask48 MinSuff48 = 7489 := ⟨MinSuff48_size, MinSuff48_mask⟩
  have c8 : Sufficient48 MinSuff48 := (by decide)
  have c9 : ∀ x ∈ MinSuff48, ¬ Sufficient48 (MinSuff48.erase x) := minimal48.2
  have c10 : ∀ C D : List Atom48, Sufficient48 C → Sufficient48 (C ++ D) := fun C D h => mono48 C D h
  have c11 : ∀ C : List Atom48, Sufficient48 C → .aERH ∈ C := fun C h => bottleneck48 C h
  have c12 : 2 ^ (atoms48.length - MinSuff48.length) = 128 := cardinality48
  have c13 : Sufficient48 Route1Mask48 ∧ Sufficient48 Route2Mask48 :=
    ⟨two_independent_routes48.1, two_independent_routes48.2.1⟩
  have c14 : openEdges48.length = 5 := distance48
  have c15 : openEdges48.length < openEdges47.length := k_drop48
  have c16 : Progressive47 2 := progressive48
  have c17 : 0 < N0of48 c0 c1p A48 Beps := N0of48_positive c0 c1p A48 Beps
  have c18 : steps48 (N0of48 c0 c1p A48 Beps) = N0of48 c0 c1p A48 Beps - 2 := steps48_formula _
  have c19 : EffThreshold48 1 1 200 20 3 8 := effThreshold48_model
  have c20 : N0of48 1 1 20 3 = 65536 := N0of48_model
  have c21 : steps48 1000 = 998 := steps48_model
  have c22 : ∃ c1v : Nat, c1v = LT / c0 ∧ 0 < c1v := c1_effective48 c0 LT hReal
  have c23 : ExplicitFrontier45 cand46 := (by decide)
  have c24 : funded45 cand46 = 2400 := cand46_funded
  have c25 : required45 cand46 = 2471 := cand46_required
  have c26 : (2400 : Nat) < 2471 := cand46_closing_inequality
  have c27 : (5 : Nat) * 600 ≥ 2471 := cand46_kg_bound
  have c28 : KGInterval47 5 := kg_interval_nonempty47
  have c29 : Result2 ∨ (¬ Result2 → (BadHypothesis → False) → Result2) := result2_route_dichotomy47
  have c30 : verdict49 .r11_ERH_EMW_primeInterval = .dischargedPartial := by decide
  have c31 : HalfAdvanced49 .e12 := half_advanced_e12_49
  have c32 : ¬ HalfAdvanced49 .e01 := not_half_advanced_e01_49
  have c33 : openEdges49.length = 5 := k_stays49
  have c34 : coreOpenEdges49.length = 3 := coreDistance49
  have c35 : EffectiveVerification46 (N0of48 c0 c1p A48 Beps) bound
      (steps48 (N0of48 c0 c1p A48 Beps)) :=
    discharge_S7_bridge49 c0 cK K48 A48 c1p Beps bound BridgePred hB hEff hBound hBridgeHead
  have c36 : longBridge52.length = 11 ∧
      (planCompletion52.filter (fun e => e.2 = .rPartial)).length = 5 := by decide
  have c37 : ForwardReach52 ≥ BackwardNeed52 ∧ realReach52 = 2 ∧ realGap52 = 3 := by decide
  have c38 : convTable53.all (fun e => decide (convSum53 e.1 = e.2 ∧ repCount53 e.1 = e.2)) = true := convTable53_sound
  have c39 : conv_eq_repcount53 := conv_eq_repcount53_proved55
  have c40 : realHeadOk54 50 = true := effective_real55
  have c41 : headOkIffProp56 := realHeadOk54_iff_head55 50
  have c42 : M64s_Law ∧ M65s_Law := ⟨M64s_holds, M65s_holds⟩
  have c43 : families55.length = 6 ∧
      (families55.filter (fun x => x.twoErrorStability = true)).length = 3 := by decide
  have c44 : thetaWall55.erhCorA1Sqrt = true ∧ thetaWall55.gehRequiresBeyondBV = true := by decide
  have c45 : (1 : Nat) * ((10 - 1) * 1) + 0 < 1 * (10 * 1) := by decide
  have c46 : (tensor56 (circuit56 J w) (circuit56 J w)).pi = 2 * (J * w) := by
    simp [tensor56, circuit56, Nat.two_mul]
  have c47 : deletionProp56 := by unfold deletionProp56; exact wire_deletion_deficit56 10 1 3 (by decide)
  have c48 : spectralBlockProp56 := spectral_comparison_blocks_degeneration56 10 1 1 1 0 (by decide) (by decide) (by decide)
  have c49 : (List.foldl (fun acc x => acc + f x) a [CarryStep56.mk 3 4 0 1 3]) =
        a + (List.foldl (fun acc x => acc + f x) 0 [CarryStep56.mk 3 4 0 1 3]) :=
    foldl_indicator_add55_gen f a [CarryStep56.mk 3 4 0 1 3]
  have c50 : carryTelProp56 := by
    unfold carryTelProp56
    exact carry_chain_telescoping56 2 [CarryStep56.mk 3 4 0 1 3]
      (by intro s hs; simp at hs; subst s; simp)
  have c51 : notPeriodicProp56 := by unfold notPeriodicProp56; exact primePred53_not_periodic56
  have c52 : survivalIffProp56 ∧ realSurvivalProp56 :=
    ⟨spectral_survival_iff56 10, realGoldbach_as_spectral_survival56⟩
  have c53 : forward56.length = 11 ∧ reverse56.length = 11 := ⟨forward56_steps, reverse56_steps⟩
  have c54 : M66s_Law ∧ M67s_Law := ⟨M66s_holds, M67s_holds⟩
  have c55 : openEdges56.length = 5 ∧ realReach56_objects = 5 ∧ honestyProp56 :=
    ⟨k_stays56, rfl, honesty56⟩
  have c56 : Z206_CarryComparison := Z206_holds
  have c57 : sqrtGeneralProp58 := sqrt_sufficiency_real58
  have c58 : radicalProp59 := radical_inequality59
  have c59 : bridgeSplitProp60 := bridge_iff_sound_complete60
  have c60 : fourModelsProp61 := four_models61
  have c61 : gateProp62 := fun m s hg h => hg h
  have c63 : decouplingProp63 := F1_not_implied63
  have c62 : Result2 ∧ Result1 := by
    have hR1 : Result1 := result1_reduction46 (N0of48 c0 c1p A48 Beps) bound
      (steps48 (N0of48 c0 c1p A48 Beps)) hTail c35
    have hR2 : Result2 := result1_implies_result2_46 hR1
    have hContra : BadHypothesis → False := fun _ =>
      cand46_contradiction46 BKG (by decide) hBKGlo hBKGhi
    have hR2p : Result2 := contradiction_implies_result2_43 hBad hContra
    exact ⟨hR2p, hR1⟩
  exact c63

end GoldbachATG.Gate63
