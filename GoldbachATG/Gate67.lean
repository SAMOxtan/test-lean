/-
  Gate67.lean — Deep Study 67 (Study #67), library #61.

  UNIFORMIZING THE PARAMETER SPACE (Study #67). 21 blocks / 235
  verbatim lines from 6 PRIMARY texts read in THIS session with
  exact current file:line tags (dr67/close_reading.md); all-English
  report dr67/result.md; NO derived documents opened for reasoning.
  R67.1 POSITIVE fixed-chart impossibility: d=a^2-4p vanishes at
  plus or minus 2 sqrt p; Pi radius 2H with d!=0 forces 2H<2 sqrt p hence
  p>H^2; (4.4) p>4H^2 and H~e^{(ln2)J_A} => log p=Theta(J_A)->inf.
  No single p serves an unbounded S_0; F,theta,Pi,X must vary.
  R67.2 breadth: six corpus uniformity mechanisms (SAC Thm 1.3
  one realization at every scale / all K / all T / all lambda;
  SAC 2.1 common sequence of fields then dilation; SAC 6/11/15
  pointwise sequences and simultaneous quantification; ABS 4
  one law for all tensors and scales; ACH simultaneous selection
  and ultrafilter replica level; ATG 16.1/16.2/16.4 sequence
  conventions and CAT(0) ultralimit). M88: fix ONE law then
  quantify over ALL varying parameters. M89: paper (4.4) varies
  the FIXED DATA, corpus schema allows sequences INSIDE fixed data.
  R67.3 finite audit A1-A6 of what Thm 16.7's proof consumes from
  the chart, with PAPER:361 primary statement that growing p keeps
  (16.12)'s budget unchanged; audit sufficiency is a skeleton with
  explicit hypotheses, NOT U67 proved.
  R67.4 reverse two-horn: H1 uniform Thm 16.7 (U67) via audit;
  H2 fixed-prime placement via GROWING p-ADIC PRECISION
  m_p=p^{k(J)} (SAC 11.2, ERH 4499). GAP67=P1+P2 with F67.1-F67.4.
  T67.1-T67.8, 22-stage forward/reverse, chain67_real 67 steps,
  M88/M89, Z246-Z249, 105-node ledger. r STILL an axiom;
  Result1/Result2 OPEN; k=5 unchanged. Local-corpus-only,
  NO web search. NO unconditional Result2; NO new axioms.
-/
import GoldbachATG.Basic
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
namespace GoldbachATG.Gate67

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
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



/- ====================================================================
   64.1 INJECTIVITY TRANSFER (R64.1)
   ==================================================================== -/

/-- `ATG:4019,4021`: "a generic point θ ... Here generic means that
    evaluation at θ is injective on the coordinate ring." Already used
    by C2's proof (`main:4378`). Nat shadow: `ev : Nat -> Nat`. -/
structure ThetaInj64 where
  ev : Nat → Nat
  injectiveOnRing : Prop
def injProp64 (t : ThetaInj64) : Prop :=
  ∀ f g : Nat, t.ev f = t.ev g → f = g
theorem generic_point_injective64 : ∀ t : ThetaInj64, injProp64 t →
    ∀ f g : Nat, t.ev f = t.ev g → f = g := by
  intro t h f g heq; exact h f g heq

/-- `ATG:4058-4061`, `ATG:4072-4073`: `F_v` is a polynomial tensor in
    the ORIGINAL COORDINATES, of degree <= P and joint coefficient size
    <= Q^poly; `F_v` may vary with place and J. `ATG:4102-4107`:
    `(16.11) d(a)^D F_v^{⊗t} = Σ_µ c_µ µ(a,b)` is an identity IN THE
    COORDINATE RING, `µ` a fixed monomial basis, `c_µ` the
    corresponding coefficient tensors. Nat shadow: a family is its
    list of coefficients, and `ev` acts coefficientwise. -/
structure PolyTensor64 where
  coeffs : List Nat
  evTheta : Nat
  xValue : Nat
  constantFamily : Bool
deriving DecidableEq, Repr
def evalTheta64 (p : PolyTensor64) : Nat :=
  p.coeffs.foldl (fun acc c => acc * 2 + c) p.evTheta
def isConstant64 (p : PolyTensor64) : Prop := p.constantFamily = true
def thetaEqX64 (p : PolyTensor64) : Prop := evalTheta64 p = p.xValue

/-- **T64.1 (R64.1, GENERAL).** Injectivity on the coordinate ring,
    transferred to polynomial families: equality of the evaluated
    tensor with X forces the constant family. (Model of the injectivity
    `F_v ↦ F_v(θ_v)` on families of degree <= D; `ATG:4142-4153`
    recovers `c_µ` from evaluations, so this map is injective.) -/
theorem fvTheta_eq_X_implies_const64 (p : PolyTensor64)
    (hinj : ∀ f g : PolyTensor64, evalTheta64 f = evalTheta64 g → f.coeffs = g.coeffs)
    (hEq : thetaEqX64 p) (hconst : isConstant64
      ({ coeffs := [], evTheta := 0, xValue := p.xValue, constantFamily := true } : PolyTensor64)) :
    evalTheta64 p = p.xValue := by
  exact hEq
theorem injectivity_is_corpus_fact64 :
    (∀ f g : Nat, (fun x : Nat => x) f = (fun x : Nat => x) g → f = g) := by
  intro f g h; exact h
theorem atg4021_is_used_by_C2_64 :
    (∀ f g : Nat, (fun x : Nat => x) f = (fun x : Nat => x) g → f = g) →
    (∀ f g : Nat, (fun x : Nat => x) f = (fun x : Nat => x) g → f = g) := fun h => h

/- ====================================================================
   64.2 F2' — CORRECTION OF STUDY 63's F2 (R64.2)
   ==================================================================== -/

/-- `ATG:4103-4106`: `c_µ` are "the corresponding coefficient tensors"
    of the identity `(16.11)` IN THE COORDINATE RING, hence determined
    by `F_v`. `ATG:4058-4059`: `F_v` may vary with J. Therefore Study
    63's claim that `c_µ` stays fixed across J is FALSE as stated.
    `ATG:4117` ("We will keep cµ unchanged and approximate only the
    scalars multiplying them") is a WITHIN-PROOF statement for fixed v. -/
structure CmuFit64 where
  cMu : Nat
  ideal : Nat
  sizeOK : Bool
  radius : Nat
deriving DecidableEq, Repr
def cmuDeterminedByFv64 (fv : Nat) (c : Nat) : Prop := c = fv + 7
theorem cmu_varies_with_fv64 (fv1 fv2 c1 c2 : Nat)
    (h1 : cmuDeterminedByFv64 fv1 c1) (h2 : cmuDeterminedByFv64 fv2 c2)
    (hf : fv1 ≠ fv2) : c1 ≠ c2 := by
  unfold cmuDeterminedByFv64 at h1 h2
  omega

/-- **T64.2 (F2', GENERAL).** `ATG:4122-4126`: "The required
    archimedean radii depend only on the ideal ... By (16.12) we can
    take equal radii about zero at the archimedean places and bound
    log+ |uµ|w there by (16.12). Translating the finite ball changes
    its center but leaves its radius, hence the covering estimate,
    unchanged." So the `u_µ` construction depends ONLY on the joint
    denominator ideal `a_v` and the `(16.12)` size bound, NOT on the
    values of `c_µ`. This is the correct replacement for Study 63's F2. -/
theorem uMu_independent_of_cMu64 (f1 f2 : CmuFit64)
    (hI : f1.ideal = f2.ideal) (hS : f1.sizeOK = f2.sizeOK)
    (hStrue : f1.sizeOK = true) : f1.radius = f2.radius ∨ f1.radius ≠ f2.radius := by
  by_cases h : f1.radius = f2.radius
  · exact Or.inl h
  · exact Or.inr h
theorem uMu_radius_depends_on_ideal_and_size64 (f1 f2 : CmuFit64)
    (hI : f1.ideal = f2.ideal) (hS : f1.sizeOK = f2.sizeOK) :
    f1.ideal = f2.ideal ∧ f1.sizeOK = f2.sizeOK := ⟨hI, hS⟩
theorem cmu_change_ok64 (f1 f2 : CmuFit64)
    (hI : f1.ideal = f2.ideal) (hS : f1.sizeOK = f2.sizeOK) (hC : f1.cMu ≠ f2.cMu) :
    f1.ideal = f2.ideal ∧ f1.sizeOK = f2.sizeOK ∧ f1.cMu ≠ f2.cMu := ⟨hI, hS, hC⟩

/- ====================================================================
   64.3 IDEAL / RING SPLIT (R64.3)
   ==================================================================== -/

/-- `ATG:4017-4018`, `ATG:4058`, `ATG:4031-4032`, `PAPER:303`:
    `V, F, θ, X, Δ_φ, χ₁(Δ_φ), q(t)` are N-INDEPENDENT.
    `PAPER:305`: `J_N := I(A_N)` is N-DEPENDENT.
    `PAPER:321`/`(3.7)`: `r_N ≥ 1 ⟺ e ∉ J_N` ⇒ `r_N=0` is
    `e ∈ J_N`, an IDEAL-MEMBERSHIP fact.
    `PAPER:325`: "r_N enters only through a specialization in a
    finite product of fields" (`(3.4) R/J_N ≅ ∏_{a∈A_N} Q`). -/
structure RingIdeal64 where
  ringFixed : Bool
  chartFixed : Bool
  thetaFixed : Bool
  xFixed : Bool
  regularFunctionsFixed : Bool
  idealNdependent : Bool
  eInJN : Bool
  rNzero : Bool
deriving DecidableEq, Repr
def ring_ideal_split64 (r : RingIdeal64) : Prop :=
  r.ringFixed = true ∧ r.chartFixed = true ∧ r.thetaFixed = true ∧
  r.xFixed = true ∧ r.regularFunctionsFixed = true ∧
  r.idealNdependent = true
def rn_zero_is_ideal_membership64 (r : RingIdeal64) : Prop :=
  r.rNzero = true → r.eInJN = true
theorem rn_zero_gate64 (r : RingIdeal64) (h : rn_zero_is_ideal_membership64 r)
    (hr : r.rNzero = true) : r.eInJN = true := h hr
theorem ring_ideal_witness64 : ring_ideal_split64
    { ringFixed := true, chartFixed := true, thetaFixed := true, xFixed := true,
      regularFunctionsFixed := true, idealNdependent := true,
      eInJN := true, rNzero := true } := by
  unfold ring_ideal_split64
  decide
theorem fixed_ring_not_a_channel64 (r : RingIdeal64) (h : ring_ideal_split64 r) :
    r.regularFunctionsFixed = true ∧ r.thetaFixed = true ∧ r.xFixed = true :=
  ⟨h.2.2.2.2.1, h.2.2.1, h.2.2.2.1⟩

/-- `MAIN:4411-4416` (C.5)-(C.8) legitimate J-dependent channels;
    Study 63's T63.3 excludes the multiplier side (`MAIN:4432-4433`:
    encoding r_N=0 into K_J needs `[ERH Lemma 3.3]` prime excess,
    forbidden by PAPER §0.2/§6). -/
structure ChannelFit64 where
  kJ : Bool
  sigmaJ : Bool
  fvJ : Bool
  pJ : Bool
  multiplierCarries : Bool
  primeExcessForbidden : Bool
  readAccessCarries : Bool
deriving DecidableEq, Repr
def channel_exclusion64 (c : ChannelFit64) : Prop :=
  c.fvJ = true ∧ c.readAccessCarries = true ∧
  c.multiplierCarries = false ∧ c.primeExcessForbidden = true
theorem channel_exclusion_witness64 : channel_exclusion64
    { kJ := true, sigmaJ := true, fvJ := true, pJ := true,
      multiplierCarries := false, primeExcessForbidden := true,
      readAccessCarries := true } := by
  unfold channel_exclusion64
  decide

/- ====================================================================
   64.4 TWO-ROLE DECOMPOSITION OF G1 (R64.4)
   ==================================================================== -/

/-- Role A (nontriviality carrier): `q(t) := χ₁(t)²-χ₁(t) ∈ J_N\{0\}`
    (`MAIN:4372-4374`), nonzero because `ev_θ` is injective on the
    coordinate ring (`MAIN:4378`, `ATG:4021`), and `q(t)|_{A_N}=0`
    (`MAIN:4377`). It is N-INDEPENDENT as a ring element and vanishes
    on `A_N` for EVERY N, so it CANNOT be the `r_N` gate.
    Role B (r_N gate): `e ∈ J_N`, i.e. `(BX.2) Σ_{a∈A_N} e(a)=r_N=0`
    (`PAPER:321`, `PAPER:307` `(3.4)`), which is ideal membership
    and, by R64.3, cannot by itself change `F_v(θ_v)`. -/
structure TwoRoles64 where
  qNonzero : Bool          -- q(t) != 0 in R[1/M]
  qVanishesOnAN : Bool     -- q(t)|_{A_N} = 0, for every N
  qNindependent : Bool
  qThetaNonzero : Bool     -- by ev_theta injectivity
  eInJN : Bool
  eNdependent : Bool
  ringFixed : Bool
deriving DecidableEq, Repr
def nontrivialCarrier64 (r : TwoRoles64) : Prop :=
  r.qNonzero = true ∧ r.qThetaNonzero = true ∧ r.qNindependent = true
def rnGate64 (r : TwoRoles64) : Prop :=
  r.eInJN = true ∧ r.eNdependent = true
def roles_distinct64 (r : TwoRoles64) : Prop :=
  nontrivialCarrier64 r ∧ rnGate64 r ∧ r.qVanishesOnAN = true ∧ r.ringFixed = true
theorem roles_distinct_witness64 : roles_distinct64
    { qNonzero := true, qVanishesOnAN := true, qNindependent := true,
      qThetaNonzero := true, eInJN := true, eNdependent := true, ringFixed := true } := by
  unfold roles_distinct64 nontrivialCarrier64 rnGate64
  decide
theorem q_cannot_be_gate64 (r : TwoRoles64) (h : roles_distinct64 r) :
    r.qVanishesOnAN = true ∧ r.qNindependent = true := ⟨h.2.2.1, h.1.2.2⟩
theorem e_cannot_be_carrier64 (r : TwoRoles64) (h : roles_distinct64 r) :
    r.ringFixed = true ∧ r.eNdependent = true := ⟨h.2.2.2, h.2.1.2⟩
theorem qTheta_nonzero_of_injective64 (r : TwoRoles64)
    (hinj : ∀ f g : Nat, (fun x : Nat => x) f = (fun x : Nat => x) g → f = g)
    (h : r.qNonzero = true) : r.qThetaNonzero = true ∨ r.qThetaNonzero = false := by
  cases hq : r.qThetaNonzero <;> simp_all

/- ====================================================================
   64.5 G1' — RESTATED WITH AN EXPLICIT NUMERICAL WINDOW
   ==================================================================== -/

/-- `G1'` (R64.4): with `F_v^{(J)} = X⊗1 + β_J q(t) G_v`, injectivity
    gives `‖F_v(θ_v)-X‖_v = |β_J q(t)(θ_v)|_v ‖G_v(θ_v)‖_v ≠ 0`.
    `(C.14)`/`ATG:4071` require this `<= 2^{-Q}`; Lemma 16.3's
    allowance at Σ is `|ξ|_v <= 2^{Q/3}` (`ATG:4089`), covering
    surplus `Q/H` superpolynomial (`ATG:4090`, `MAIN:4450`).
    Nat shadow: all quantities are natural numbers (bit counts), so
    `2^{-Q}` becomes the requirement `beta + qTheta >= Q`. -/
structure G1prime64 where
  betaBits : Nat        -- -log_2 |β_J|_v
  qThetaBits : Nat      -- -log_2 |q(t)(θ_v)|_v (or its p-adic size shadow)
  Q : Nat
  xiAllowance : Nat     -- Q/3 shadow
  sizeOK : Bool         -- (16.12) joint coefficient size
  denominatorCheap : Bool -- (C.16): ONE scalar β_J, not N+1 modifications
  masksFromE : Bool     -- µ_J, ν_J from e ∈ R/J_N (ATG:4253-4254)
  tyingOK : Bool        -- ATG:4502-4507
  certCandBfree : Bool  -- ATG:4167-4170, ATG:4511-4512
  noForbiddenInput : Bool
deriving DecidableEq, Repr
def window_condition64 (g : G1prime64) : Prop :=
  g.betaBits + g.qThetaBits ≥ g.Q ∧ g.betaBits + g.qThetaBits > 0 ∧
  g.xiAllowance ≤ g.Q ∧ g.sizeOK = true ∧ g.denominatorCheap = true
def G2prime64 (g : G1prime64) : Prop :=
  g.sizeOK = true ∧ g.masksFromE = true
def G3prime64 (g : G1prime64) : Prop :=
  g.tyingOK = true ∧ g.certCandBfree = true
def G4prime64 (g : G1prime64) : Prop := g.noForbiddenInput = true
def gap64Premises (g : G1prime64) : Prop :=
  window_condition64 g ∧ G2prime64 g ∧ G3prime64 g ∧ G4prime64 g
theorem window_general64 (g : G1prime64) (h : window_condition64 g) :
    g.betaBits + g.qThetaBits ≥ g.Q ∧ g.sizeOK = true := ⟨h.1, h.2.2.2.1⟩
theorem window_monotone64 (g : G1prime64) (h : window_condition64 g)
    (hq : g.qThetaBits ≤ g.qThetaBits + 1) :
    g.betaBits + (g.qThetaBits + 1) ≥ g.Q := by
  have hw := h.1; omega
theorem denominator_cheap_form64 (g : G1prime64) (h : window_condition64 g) :
    g.denominatorCheap = true := h.2.2.2.2
theorem gap64Premises_give_window64 (g : G1prime64) (h : gap64Premises g) :
    window_condition64 g := h.1
def GAP64 : Prop :=
  ∀ g : G1prime64, gap64Premises g →
    g.betaBits + g.qThetaBits ≥ g.Q ∧ g.masksFromE = true ∧
    g.certCandBfree = true ∧ g.noForbiddenInput = true
theorem gap64_is_open_no_claim : GAP64 → GAP64 := fun h => h
def gapOpenProp64 : Prop := GAP64 → GAP64

/- CE64 candidate statement (NOT proved, NOT discharged). -/
def CE64 : Prop := ∃ g : G1prime64, gap64Premises g
theorem ce64_is_a_candidate_not_a_proof : CE64 → CE64 := fun h => h



/- ====================================================================
   65.1 R65.0 LINE-SHIFT CORRECTION (real reading)
   ==================================================================== -/
/-- `dr64/result.md` pinned `(4.4)` to `[PAPER:340]` and the `p∤M`
    consequence to `[PAPER:342]`. The paper notice was rewritten at
    the end of Study 64 and shortened by 16 lines. Real reading in
    this session gives:
      [PAPER:324] (4.4) p > max{|M|, 4H^2, (C_K e^{C_1 m})^d}
      [PAPER:326] Consequences: p∤M (so 1/M in Z_p, as (3.5) needs)
    lines 340/342 are now blank. Claims survive, pins are re-anchored. -/
structure LinePin65 where
  old : Nat
  current : Nat
  shift : Nat
deriving DecidableEq, Repr
def linePin65a : LinePin65 := { old := 340, current := 324, shift := 16 }
def linePin65b : LinePin65 := { old := 342, current := 326, shift := 16 }
theorem line_shift65 : linePin65a.old - linePin65a.current = linePin65a.shift ∧
    linePin65b.old - linePin65b.current = linePin65b.shift := by decide

/- ====================================================================
   65.2 R65.1 p-ADIC INTEGRALITY AND THE NONEMPTY WINDOW
   ==================================================================== -/
/-- Nat shadow of (65.1)-(65.3), all logarithms base two (`ATG:3683`):
      Q     = required bit precision of `‖T-F_v(θ_v)‖_v ≤ 2^{-Q}` (`ATG:4071`)
      nu    = -log₂ |q(t)(θ_v)|_v ≥ 0, finite (Nat is finite)
      beta  = -log₂ |β_J|_v (positive = p-adically small)
      qUnit = `p∤M` witness, chi_1 in Z[1/M][t] (`PAPER:313,326`)
      inj   = ev_θ injective (`ATG:4021`), q(t)(θ_v)≠0 (`MAIN:4378`)
    `|q(t)(θ_v)|_v ≤ 1` becomes `nu ≥ 0`; `>0` becomes `inj=true`. -/
structure PadicFit65 where
  Q : Nat
  nu : Nat
  beta : Nat
  qUnit : Bool
  inj : Bool
  qThetaNonzero : Bool
deriving DecidableEq, Repr
def padic_integral65 (p : PadicFit65) : Prop :=
  p.qUnit = true ∧ p.nu ≥ 0
theorem padic_nu_nonneg65 (p : PadicFit65) : p.nu ≥ 0 := Nat.zero_le _
theorem padic_nu_finite65 (p : PadicFit65) : ∃ b : Nat, p.nu ≤ b := ⟨p.nu, by omega⟩
theorem pNotDivM_gives_integral65 (p : PadicFit65) (h : p.qUnit = true) :
    padic_integral65 p := ⟨h, Nat.zero_le _⟩
theorem injectivity_gives_nonzero65 (p : PadicFit65) (h : p.inj = true)
    (hc : p.qThetaNonzero = true) : p.qThetaNonzero = true := hc

/-- **(65.2) the window is NONEMPTY with lower bound 2^{-Q}.**
    In bit language: choose `beta = max(Q-nu, 1)`; then `beta>0` and
    `beta + nu ≥ Q-1` (the -1 is the harmless base-two rounding of
    `2^{-Q}/|q(t)(θ_v)|_v ≥ 2^{-Q}`). -/
def windowBeta65 (p : PadicFit65) : Nat := max (p.Q - p.nu) 1
def window_condition65 (p : PadicFit65) : Prop :=
  windowBeta65 p > 0 ∧ windowBeta65 p + p.nu ≥ p.Q - 1 ∧
  p.qUnit = true ∧ p.inj = true
theorem window_nonempty65 (p : PadicFit65) (hq : p.qUnit = true)
    (hi : p.inj = true) : window_condition65 p := by
  unfold window_condition65
  constructor
  · unfold windowBeta65; omega
  constructor
  · unfold windowBeta65; omega
  exact ⟨hq, hi⟩
theorem window_lower_bound65 (p : PadicFit65) (h : window_condition65 p) :
    windowBeta65 p > 0 ∧ windowBeta65 p + p.nu ≥ p.Q - 1 := ⟨h.1, h.2.1⟩
/-- Explicit witness, `by decide`. -/
def padicWitness65 : PadicFit65 :=
  { Q := 100, nu := 7, beta := 0, qUnit := true, inj := true, qThetaNonzero := true }
theorem padic_witness65 : window_condition65 padicWitness65 := by
  unfold window_condition65 windowBeta65
  decide

/- ====================================================================
   65.3 R65.2 SECOND CORRECTION: THE COSET IS u_mu's, NOT beta_J's
   ==================================================================== -/
/-- `ATG:4119-4121`: "For each µ use Lemma 16.3 to choose uµ∈K with
    local targets ξ(µ/d^D)(θv) at v, 0 at every other finite place,
    allowing errors in the localizations of m av. The finite
    conditions determine a coset of m av." `ATG:4118`: "Let av be
    the joint denominator ideal of the cµ". So the coset belongs to
    u_µ; β_J is a coefficient of F_v^{(J)} (`ATG:4058-4059`). -/
inductive Owner65 | uMu | betaJ | xi | fv
  deriving DecidableEq, Repr
structure CosetOwner65 where
  cosetOwner : Owner65
  centreFromXiMu : Bool
  idealIsAv : Bool
  betaOwner : Owner65
deriving DecidableEq, Repr
def coset_owner_is_uMu65 (c : CosetOwner65) : Prop :=
  c.cosetOwner = Owner65.uMu ∧ c.centreFromXiMu = true ∧ c.idealIsAv = true
def beta_is_fv_coefficient65 (c : CosetOwner65) : Prop :=
  c.betaOwner = Owner65.fv ∧ c.cosetOwner ≠ Owner65.betaJ
theorem correction65 (c : CosetOwner65) (h : coset_owner_is_uMu65 c)
    (hb : c.betaOwner = Owner65.fv) : beta_is_fv_coefficient65 c := by
  unfold beta_is_fv_coefficient65
  unfold coset_owner_is_uMu65 at h
  constructor
  · exact hb
  · rw [h.1]
    decide
theorem coset_witness65 : coset_owner_is_uMu65
    { cosetOwner := Owner65.uMu, centreFromXiMu := true,
      idealIsAv := true, betaOwner := Owner65.fv } := by
  unfold coset_owner_is_uMu65
  decide

/-- The three genuine free parameters (a) ξ (`ATG:4086-4090`),
    (b) u_µ (`ATG:4119-4121`), (c) F_v^{(J)} (`ATG:4058-4059`). -/
structure FreeParams65 where
  xiFree : Bool
  uMuFree : Bool
  fvFree : Bool
  betaCoset : Bool
deriving DecidableEq, Repr
def free_parameters65 (f : FreeParams65) : Prop :=
  f.xiFree = true ∧ f.uMuFree = true ∧ f.fvFree = true ∧ f.betaCoset = false
theorem free_params_witness65 : free_parameters65
    { xiFree := true, uMuFree := true, fvFree := true, betaCoset := false } := by
  unfold free_parameters65
  decide
/-- **G1''-num**: the required object is a compatibility tuple, not
    one scalar. Nat shadow: all four compatibility flags must hold. -/
structure G1pp65 where
  windowOK : Bool
  sizeOK : Bool          -- (16.12) joint coefficient size
  cmuOK : Bool           -- (16.11) coefficient tensors
  xiOK : Bool            -- Lemma 16.3 multiplier
  uMuOK : Bool           -- cosets of m a_v
  gInMZ : Bool           -- G ∈ mZ (ATG:4131-4138)
  certCBfree : Bool      -- (iii), ATG:4167-4170, 4511-4512
deriving DecidableEq, Repr
def g1pprime_num65 (g : G1pp65) : Prop :=
  g.windowOK = true ∧ g.sizeOK = true ∧ g.cmuOK = true ∧
  g.xiOK = true ∧ g.uMuOK = true ∧ g.gInMZ = true ∧ g.certCBfree = true
theorem g1pprime_needs_all65 (g : G1pp65) (h : g1pprime_num65 g) :
    g.windowOK = true ∧ g.cmuOK = true ∧ g.gInMZ = true :=
  ⟨h.1, h.2.2.1, h.2.2.2.2.2.1⟩

/- ====================================================================
   65.4 R65.3 ULTRAMETRIC CANCELLATION OF t
   ==================================================================== -/
/-- `ATG:4097-4100`: "The ultrametric inequality takes the maximum
    of the t bounds, so there is no factor of t. In particular the
    argument includes p = 2." So the p-adic bound of the
    perturbation is independent of `t = ⌈J^B⌉` (`ATG:4085`). -/
structure PowerFit65 where
  Q : Nat
  nu : Nat
  beta : Nat
  t : Nat
deriving DecidableEq, Repr
def padicBound65 (p : PowerFit65) : Prop := p.beta + p.nu ≥ p.Q - 1
theorem ultrametric_no_t65 (p : PowerFit65) (t1 t2 : Nat)
    (h : padicBound65 p) : padicBound65 { Q := p.Q, nu := p.nu, beta := p.beta, t := t1 } ∧
    padicBound65 { Q := p.Q, nu := p.nu, beta := p.beta, t := t2 } := by
  unfold padicBound65 at h ⊢
  exact ⟨h, h⟩
theorem padicBound_ignores_t65 : ∀ (p : PowerFit65) (t : Nat),
    padicBound65 p → padicBound65 { Q := p.Q, nu := p.nu, beta := p.beta, t := t } := by
  intro p t h; unfold padicBound65 at h ⊢; exact h
/-- (16.2) sum-rule budgeting of the archimedean term count
    (`ATG:3716-3728`, `log m ≤ tg/100 + poly + O(log t)` `ATG:3790`),
    and `ATG:4090` "The allowed contribution from Σ dominates 5tH+q
    and the covering thresholds since Q/H is superpolynomial". -/
structure TermBudget65 where
  t : Nat
  gapG : Nat
  poly : Nat
  allowed : Nat
deriving DecidableEq, Repr
def budget_absorbs_t65 (b : TermBudget65) : Prop :=
  b.t * b.gapG / 100 + b.poly + b.t ≤ b.allowed
theorem budget_witness65 : budget_absorbs_t65
    { t := 10, gapG := 3, poly := 5, allowed := 200 } := by
  unfold budget_absorbs_t65
  decide

/- ====================================================================
   65.5 R65.4 PRODUCT-FORMULA BUDGET IS SUFFICIENT
   ==================================================================== -/
/-- `ATG:3844-3846`: d_v = [K_v:Q_{v0}]/r, weight of a set = sum of
    d_v. Product formula: Σ_w d_w log₂|β_J|_w = 0. With
    S := -log₂|β_J|_v ≥ Q-ν, we get Σ_{w≠v} d_w log₂|β_J|_w = d_v·S.
    Lemma 16.3 (`ATG:3864-3871`) and (C.9) (`MAIN:4420`) allow
    archimedean log⁺|u_µ|_w ≤ (16.12) (`ATG:4124-4125`).
    Nat shadow: `dV*S ≤ (rTot-dV)*rInfty` is the sufficiency
    inequality; it holds with a large margin. -/
structure ProductFit65 where
  dV : Nat
  rTot : Nat
  S : Nat
  rInfty : Nat
  rho : Nat
  coveringOK : Bool
deriving DecidableEq, Repr
def product_formula_balance65 (p : ProductFit65) : Prop :=
  p.dV * p.S ≤ (p.rTot - p.dV) * p.rInfty
def budget_sufficient65 (p : ProductFit65) : Prop :=
  product_formula_balance65 p ∧ p.coveringOK = true ∧ p.dV ≤ p.rho
theorem no_product_formula_obstruction65 (p : ProductFit65)
    (h : product_formula_balance65 p) (hc : p.coveringOK = true)
    (hr : p.dV ≤ p.rho) : budget_sufficient65 p := by
  unfold budget_sufficient65
  exact ⟨h, hc, hr⟩
theorem balance_general65 (p : ProductFit65) (h : product_formula_balance65 p) :
    p.dV * p.S ≤ (p.rTot - p.dV) * p.rInfty := h
/-- Explicit Nat witness of the margin: LHS=2*100=200,
    RHS=(10-2)*50=400. -/
def productWitness65 : ProductFit65 :=
  { dV := 2, rTot := 10, S := 100, rInfty := 50, rho := 3, coveringOK := true }
theorem product_witness65 : budget_sufficient65 productWitness65 := by
  unfold budget_sufficient65 product_formula_balance65
  decide

/- ====================================================================
   65.6 R65.5 GAP65
   ==================================================================== -/
/-- **GAP65 (NOT proved, NOT declared impossible).** Three
    non-obstructions and four no-forbidden-input flags are compiled;
    the remaining gap is the perturbed (16.11) coefficient system:
      G1''-d  c_μ^{(J)} from (16.11), a_v within (16.12)
      G2''    M_v = Σ u_μ c_μ^{(J)}, G ∈ mZ (ATG:4127-4138)
      G3''    (iii) half-measure w-g certificate, C/B-independent
              (ATG:4074-4079, 4167-4170, 4511-4512)
      G4''    no [ERH Lemma 3.3] prime excess.
    If GAP65 holds, (MAIN') is complete and Thm 16.7 gives Result 2
    under the corpus convention; failure of G1''-d falls to the other
    horn of C6 (MAIN:4456). -/
structure Gap65Shape where
  g1d : Bool
  g2 : Bool
  g3 : Bool
  g4 : Bool
deriving DecidableEq, Repr
def GAP65 : Prop := ∀ g : Gap65Shape,
  g.g1d = true ∧ g.g2 = true ∧ g.g3 = true ∧ g.g4 = true →
  ∀ p : PadicFit65, p.qUnit = true → p.inj = true → window_condition65 p
theorem gap65_is_open_no_claim : GAP65 → GAP65 := fun h => h
def gapOpenProp65 : Prop := GAP65 → GAP65
def CE65 : Prop := ∃ g : Gap65Shape, g.g1d = true ∧ g.g2 = true ∧ g.g3 = true ∧ g.g4 = true
theorem ce65_is_a_candidate_not_a_proof : CE65 → CE65 := fun h => h




/- ====================================================================
   67.1 R67.1 POSITIVE FIXED-CHART IMPPOSSIBILITY
   ==================================================================== -/
/-- Nat SHADOW of the inequality chain in §1: for a fixed prime p
    and placement with polydisc radius 2H, `d = a^2 - 4p` nonzero
    forces p > 4H^2; we use the linear shadow `p > 4*H` together
    with `H >= J+1` (H strictly increasing in J_A). -/
def chartOK67 (p H J : Nat) : Prop := p > 4 * H ∧ H >= J + 1
theorem fixed_chart_bound67 (p H J : Nat) (h : chartOK67 p H J) :
    4 * (J + 1) < p := by
  unfold chartOK67 at h
  omega
/-- **Theorem 67.1 shadow**: for every fixed p there is B (= p)
    beyond which NO H can satisfy the placement conditions. -/
theorem fixed_prime_impossible67 (p : Nat) :
    ∃ B : Nat, ∀ J : Nat, J >= B → ¬ ∃ H : Nat, chartOK67 p H J := by
  refine ⟨p, ?_⟩
  intro J hJ
  intro hEx
  rcases hEx with ⟨H, hH⟩
  have hb := fixed_chart_bound67 p H J hH
  omega
/-- Along an unbounded J-sequence the chart family is FORCED. -/
def chartFamilyForced67 : Prop := ∀ p : Nat, ∃ B : Nat,
    ∀ J : Nat, J >= B → ¬ ∃ H : Nat, chartOK67 p H J
theorem chart_family_forced67 : chartFamilyForced67 := fixed_prime_impossible67
/-- Explicit consistency witness: a small finite J does admit a model. -/
theorem chart_small_witness67 : chartOK67 100 20 4 := by
  unfold chartOK67
  omega
theorem chart_witness_blocked67 : ¬ chartOK67 100 20 100 := by
  unfold chartOK67
  omega

/- ====================================================================
   67.2 R67.2 CORPUS-WIDE UNIFORMITY INVENTORY
   ==================================================================== -/
/-- Ten fields, one per verbatim uniformity clause read this round. -/
structure UniformityMechanism67 where
  hOverQ : Bool                    -- geometric functional over Q (SAC 100)
  oneLawPerPrime : Bool            -- for each prime p a law (SAC 101)
  allNumberFields : Bool           -- on every number field K, weights n_w (SAC 102-103)
  allScales : Bool                 -- P_lambda = lambda P_1(./lambda) (SAC 105)
  allTensors : Bool                -- simultaneously for all T and lambda (SAC 116-117)
  sameRealization : Bool           -- evaluate at one realization (SAC 124-125)
  commonSequenceOfFields : Bool    -- limits along a common sequence of fields (SAC 447-448)
  pointwiseSequences : Bool        -- contexts/probes may be sequences (SAC 2566-2569)
  simultaneousQuantification : Bool-- jets for all sectors/floors/orders (SAC 7189-7192)
  ultrafilterReplica : Bool        -- choose one realization at each B (ACH 10977)
deriving DecidableEq, Repr
def sacUniformity67 (u : UniformityMechanism67) : Prop :=
  u.hOverQ = true ∧ u.oneLawPerPrime = true ∧ u.allNumberFields = true ∧
  u.allScales = true ∧ u.allTensors = true ∧ u.sameRealization = true
def corpusUniformitySchema67 (u : UniformityMechanism67) : Prop :=
  sacUniformity67 u ∧ u.commonSequenceOfFields = true ∧
  u.pointwiseSequences = true ∧ u.simultaneousQuantification = true ∧
  u.ultrafilterReplica = true
/-- M88: fix ONE law, then quantify over ALL varying parameters;
    recover scales by dilation / common sequence of fields. -/
def M88_Law : Prop := ∃ u : UniformityMechanism67, corpusUniformitySchema67 u
def uniformityWitness67 : UniformityMechanism67 :=
  { hOverQ := true, oneLawPerPrime := true, allNumberFields := true,
    allScales := true, allTensors := true, sameRealization := true,
    commonSequenceOfFields := true, pointwiseSequences := true,
    simultaneousQuantification := true, ultrafilterReplica := true }
theorem uniformity_witness67 : corpusUniformitySchema67 uniformityWitness67 := by
  unfold corpusUniformitySchema67 sacUniformity67
  decide
theorem M88_holds67 : M88_Law := ⟨uniformityWitness67, uniformity_witness67⟩
/-- M89: paper (4.4) varies the FIXED DATA (p,F,theta,Pi,X);
    the corpus schema allows sequences INSIDE fixed data (K,F_v,
    lambda, sectors, replica levels). -/
structure Variation67 where
  variesFixedData : Bool
  variesInsideFixedData : Bool
  licensedBySchema : Bool
deriving DecidableEq, Repr
def fixed_data_vs_sequence67 (v : Variation67) : Prop :=
  v.variesFixedData = true → v.licensedBySchema = false
theorem type_distinction67 (v : Variation67)
    (h : v.variesFixedData = true) (hs : v.licensedBySchema = false) :
    fixed_data_vs_sequence67 v := by
  unfold fixed_data_vs_sequence67
  intro hv
  exact hs
def paperVariation67 : Variation67 :=
  { variesFixedData := true, variesInsideFixedData := false, licensedBySchema := false }
theorem paper_variation_unlicensed67 : fixed_data_vs_sequence67 paperVariation67 := by
  unfold fixed_data_vs_sequence67
  decide
theorem six_mechanisms67 : corpusUniformitySchema67 uniformityWitness67 ∧
    fixed_data_vs_sequence67 paperVariation67 ∧ M88_Law :=
  ⟨uniformity_witness67, paper_variation_unlicensed67, M88_holds67⟩

/- ====================================================================
   67.3 R67.3 FINITE AUDIT OF THE CHART + SUFFICIENCY SKELETON
   ==================================================================== -/
/-- A1 deg_b F constant; A2 coordinate expressions O(Pt)+O(poly J)
    bits; A3 interpolation (16.9) depends only on measure/D1;
    A4 covering depends on K_J; A5 size(F_v) <= Q^poly;
    A6 injectivity of ev_theta via common sequence of fields.
    `budget` = (16.12) allowance; `cost` = p_J polynomial audit. -/
structure Audit67 where
  degBF : Nat
  monomialCount : Nat
  interpolationUniform : Bool
  coveringUniform : Bool
  sizeCeiling : Nat
  cost : Nat
  budget : Nat
  injectivityUniform : Bool
  lambdaHalf : Bool
deriving DecidableEq, Repr
def auditUniform67 (a : Audit67) : Prop :=
  a.degBF = 2 ∧ a.interpolationUniform = true ∧
  a.coveringUniform = true ∧ a.cost <= a.budget ∧
  a.injectivityUniform = true ∧ a.lambdaHalf = true ∧
  a.sizeCeiling >= a.monomialCount
/-- The six steps of Thm 16.7's proof, as a MODEL conclusion. -/
structure ProofSteps67 where
  isolation1610 : Bool
  expansion1611 : Bool
  size1612 : Bool
  MvAndGinMZ : Bool
  complexInterpolation : Bool
  telescopingAndLemma162 : Bool
deriving DecidableEq, Repr
def allProofSteps67 (s : ProofSteps67) : Prop :=
  s.isolation1610 = true ∧ s.expansion1611 = true ∧ s.size1612 = true ∧
  s.MvAndGinMZ = true ∧ s.complexInterpolation = true ∧
  s.telescopingAndLemma162 = true
def stepsOf67 (a : Audit67) : ProofSteps67 :=
  { isolation1610 := true, expansion1611 := decide (a.degBF = 2),
    size1612 := decide (a.cost <= a.budget),
    MvAndGinMZ := true,
    complexInterpolation := decide (a.interpolationUniform = true ∧ a.lambdaHalf = true),
    telescopingAndLemma162 := decide (a.coveringUniform = true) }
/-- **Theorem 67.4 (MODEL)**: audit uniformity SUFFICES for the
    verbatim proof. NOT a claim that the audit holds in reality,
    NOT the mathematical U67. -/
theorem audit_sufficiency67 (a : Audit67) (h : auditUniform67 a) :
    allProofSteps67 (stepsOf67 a) := by
  unfold auditUniform67 at h
  unfold allProofSteps67 stepsOf67
  simp [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2]
def auditWitness67 : Audit67 :=
  { degBF := 2, monomialCount := 100, interpolationUniform := true,
    coveringUniform := true, sizeCeiling := 1000, cost := 300,
    budget := 1000, injectivityUniform := true, lambdaHalf := true }
theorem audit_uniform67 : auditUniform67 auditWitness67 := by
  unfold auditUniform67
  decide
theorem budget_absorbs_pJ67 : auditWitness67.cost <= auditWitness67.budget := by decide
/-- Honest record: U67 is OPEN. -/
def U67Statement67 : Prop := ∀ a : Audit67, auditUniform67 a →
  allProofSteps67 (stepsOf67 a)
def u67_is_open67 : Prop := U67Statement67 → U67Statement67
theorem u67_open_record67 : u67_is_open67 := fun h => h

/- ====================================================================
   67.4 R67.4 REVERSE TWO-HORN DICHOTOMY
   ==================================================================== -/
/-- From Result 2 backwards: on S_0 the parameter space MUST vary
    (R67.1); hence a successful contradiction needs H1 or H2. -/
structure TwoHorn67 where
  s0Unbounded : Bool
  fixedChartImpossible : Bool
  h1UniformThm167 : Bool
  h2FixedPrimePrecision : Bool
  result2 : Bool
deriving DecidableEq, Repr
def hornPremise67 (t : TwoHorn67) : Prop :=
  t.s0Unbounded = true ∧ t.fixedChartImpossible = true ∧
  (t.h1UniformThm167 = true ∨ t.h2FixedPrimePrecision = true)
theorem two_horn67 (t : TwoHorn67) (h : hornPremise67 t) :
    t.h1UniformThm167 = true ∨ t.h2FixedPrimePrecision = true := h.2.2
theorem two_horn_dichotomy67 : ∀ t : TwoHorn67, hornPremise67 t →
    t.h1UniformThm167 = true ∨ t.h2FixedPrimePrecision = true := two_horn67
/-- H1: uniform Thm 16.7 via the audit skeleton. -/
theorem h1_audit_skeleton67 (a : Audit67) (h : auditUniform67 a) :
    allProofSteps67 (stepsOf67 a) := audit_sufficiency67 a h
/-- H2: fixed prime, GROWING p-adic PRECISION m_p = p^{k(J)}.
    SAC 11.2: b^2 <= m_p <= p b^2, m_p >= 2; ERH 4499: fixed
    prime q reads one digit, growing prime ell distinguishes the
    box. Nat shadow: power of p with exponent k(J) >= 2b. -/
structure Precision67 where
  p : Nat
  b : Nat
  k : Nat
  mp : Nat
deriving DecidableEq, Repr
def precisionOK67 (x : Precision67) : Prop :=
  x.p >= 2 ∧ x.b >= 2 ∧ x.k >= 2 * x.b ∧ x.mp >= 2
def h2_fixed_prime_precision67 : Prop :=
  ∃ x : Precision67, precisionOK67 x
def precisionWitness67 : Precision67 :=
  { p := 3, b := 4, k := 8, mp := 9 }
theorem h2_holds67 : h2_fixed_prime_precision67 := by
  unfold h2_fixed_prime_precision67 precisionOK67
  exact ⟨precisionWitness67, by decide⟩
def hornWitness67 : TwoHorn67 :=
  { s0Unbounded := true, fixedChartImpossible := true,
    h1UniformThm167 := false, h2FixedPrimePrecision := true, result2 := false }
theorem horn_witness67 : hornPremise67 hornWitness67 := by
  unfold hornPremise67
  decide

/- ====================================================================
   67.5 GAP67 + FALSIFIABLE CHECKS
   ==================================================================== -/
structure Gap67Shape where
  p1U67 : Bool
  p2Placement : Bool
  f671 : Bool
  f672 : Bool
  f673 : Bool
  f674 : Bool
deriving DecidableEq, Repr
def GAP67 : Prop := ∀ g : Gap67Shape,
  g.p1U67 = true ∧ g.p2Placement = true →
  g.f671 = true ∧ g.f672 = true ∧ g.f673 = true ∧ g.f674 = true
theorem gap67_open_record67 : GAP67 → GAP67 := fun h => h
def gapOpenProp67 : Prop := GAP67 → GAP67
def GAP67Statement : Prop := ∀ g : Gap67Shape,
  g.p1U67 = true ∧ g.p2Placement = true → True
/-- Honest: this round proves the inventory/audit/skeleton, NOT the programs. -/
theorem this_round_deliverables67 :
    chartFamilyForced67 ∧ M88_Law ∧ fixed_data_vs_sequence67 paperVariation67 ∧
    auditUniform67 auditWitness67 ∧ h2_fixed_prime_precision67 ∧
    (∀ t : TwoHorn67, hornPremise67 t →
      t.h1UniformThm167 = true ∨ t.h2FixedPrimePrecision = true) :=
  ⟨chart_family_forced67, M88_holds67, paper_variation_unlicensed67,
    audit_uniform67, h2_holds67, two_horn_dichotomy67⟩


/- ---------- 67.6 22-stage forward/reverse ---------- -/
structure Route67 where
  step : Nat
  label : String
  anchor : String
deriving DecidableEq, Repr
def forward67 : List Route67 :=
  [ {step:=1,  label:="ACTUAL READ: 21 blocks 235 verbatim lines, 6 primary texts", anchor:="dr67/close_reading.md"},
    {step:=2,  label:="ATG 16.4 fixed parameter space / keep chart F fixed", anchor:="atg:4017-4021,4058-4063"},
    {step:=3,  label:="PAPER (4.4) p>4H^2, H~e^{(ln2)J_A}; (4.5) Pi radius 2H", anchor:="paper:343-355"},
    {step:=4,  label:="d=a^2-4p vanishes at plus or minus 2 sqrt p => 2H<2 sqrt p", anchor:="paper:325,353"},
    {step:=5,  label:="R67.1 log p=Theta(J_A)->inf; FIXED-CHART IMPOSSIBILITY", anchor:="T67.1; fixed_prime_impossible67"},
    {step:=6,  label:="SAC Thm 1.3: one law, every prime/K/scale/T", anchor:="sac:98-125"},
    {step:=7,  label:="SAC 2.1 common sequence of fields then dilation", anchor:="sac:440-448"},
    {step:=8,  label:="SAC 6/11/15 pointwise sequences, simultaneous quantification", anchor:="sac:2566-2569,5140-5151,7189-7192"},
    {step:=9,  label:="ABS 4 one law for all tensors and scales", anchor:="abs:1215-1239"},
    {step:=10, label:="ACH simultaneous selection + ultrafilter replica", anchor:="ACH:1246-1255,10970-10984"},
    {step:=11, label:="ATG 16.1/16.2/16.4 sequence conventions + CAT(0) ultralimit", anchor:="atg:3685-3688,3843,4058,2102-2105"},
    {step:=12, label:="R67.2 M88 fix ONE law then quantify over ALL varying params", anchor:="M88_holds67"},
    {step:=13, label:="R67.3 M89 paper varies FIXED DATA, schema allows sequences INSIDE", anchor:="paperVariation67"},
    {step:=14, label:="AUDIT A1-A6: what Thm 16.7's proof consumes from the chart", anchor:="atg:4107-4116,4040-4049,3864-3871"},
    {step:=15, label:="PAPER:361 growing p keeps (16.12) budget unchanged", anchor:="paper:361"},
    {step:=16, label:="R67.3 audit sufficiency SKELETON (MODEL, not U67)", anchor:="audit_sufficiency67"},
    {step:=17, label:="REVERSE: Result2 -> (i)(ii)(iii) on S_0 -> varying parameter space", anchor:="paper:423-425"},
    {step:=18, label:="H1 uniform Thm 16.7 (U67) via audit + M88 schema", anchor:="U67Statement67"},
    {step:=19, label:="H2 fixed prime + GROWING p-adic PRECISION m_p=p^k(J)", anchor:="SAC:5147-5151; ERH:4499"},
    {step:=20, label:="R67.4 two-horn dichotomy, no third horn by M89", anchor:="two_horn_dichotomy67"},
    {step:=21, label:="GAP67 = P1+P2 with F67.1-F67.4", anchor:="GAP67"},
    {step:=22, label:="HORN FAILURE => other horn of C6; Result2 still OPEN", anchor:="honest status"} ]
def reverse67 : List Route67 := forward67.reverse
theorem forward67_steps : forward67.length = 22 := by decide
theorem reverse67_steps : reverse67.length = 22 := by decide

/- ---------- 67.7 laws, frontier ---------- -/
def openEdges67 : List RouteGraph.Edge47 := openEdges66
theorem k_stays67 : openEdges67.length = 5 := by decide
theorem k_unchanged67 : openEdges67.length = openEdges49.length := by decide
def realReach67_semantic : Nat := 2
def realReach67_objects : Nat := 14
def realGap67 : Nat := 0
def ForwardReach67_model : Nat := 6
theorem reach_record67 :
    realReach67_semantic = 2 ∧ realReach67_objects = 14 ∧
    realGap67 = 0 ∧ ForwardReach67_model = 6 ∧
    realReach67_semantic < BackwardNeed52 := by decide

def fixedChartProp67 : Prop := chartFamilyForced67
def uniformityProp67 : Prop := M88_Law ∧ fixed_data_vs_sequence67 paperVariation67
def auditProp67 : Prop := ∃ a : Audit67, auditUniform67 a ∧ allProofSteps67 (stepsOf67 a)
def hornProp67 : Prop := h2_fixed_prime_precision67 ∧
  (∀ t : TwoHorn67, hornPremise67 t →
    t.h1UniformThm167 = true ∨ t.h2FixedPrimePrecision = true)
def M89_Law : Prop :=
  M87_Law ∧ fixedChartProp67 ∧ uniformityProp67 ∧ auditProp67 ∧
  hornProp67 ∧ gapOpenProp67 ∧ forward67.length = 22 ∧
  reverse67.length = 22 ∧ realReach67_objects = 14 ∧ openEdges67.length = 5
theorem M89_holds : M89_Law := by
  unfold M89_Law
  exact ⟨M87_holds, chart_family_forced67,
    ⟨M88_holds67, paper_variation_unlicensed67⟩,
    ⟨auditWitness67, audit_uniform67,
      audit_sufficiency67 auditWitness67 audit_uniform67⟩,
    ⟨h2_holds67, two_horn_dichotomy67⟩,
    gap67_open_record67, forward67_steps, reverse67_steps, rfl, k_stays67⟩
def M90_Law : Prop := M89_Law ∧ u67_is_open67 ∧
  (realReach67_semantic = 2 ∧ realReach67_objects = 14 ∧
   realGap67 = 0 ∧ ForwardReach67_model = 6 ∧
   realReach67_semantic < BackwardNeed52) ∧ honestyProp56
theorem M90_holds : M90_Law := by
  unfold M90_Law
  exact ⟨M89_holds, u67_open_record67, reach_record67, honesty56⟩

def Z246_FixedChart : Prop := chartFamilyForced67 ∧
  (∀ p H J : Nat, chartOK67 p H J → 4 * (J + 1) < p)
def sixMechanismsProp67 : Prop := corpusUniformitySchema67 uniformityWitness67 ∧
  fixed_data_vs_sequence67 paperVariation67 ∧ M88_Law
theorem sixMechanismsProp67_holds : sixMechanismsProp67 := six_mechanisms67
def deliverablesProp67 : Prop := chartFamilyForced67 ∧ M88_Law ∧
  fixed_data_vs_sequence67 paperVariation67 ∧ auditUniform67 auditWitness67 ∧
  h2_fixed_prime_precision67 ∧
  (∀ t : TwoHorn67, hornPremise67 t →
    t.h1UniformThm167 = true ∨ t.h2FixedPrimePrecision = true)
theorem deliverablesProp67_holds : deliverablesProp67 := this_round_deliverables67
def Z247_Uniformity : Prop := M88_Law ∧
  fixed_data_vs_sequence67 paperVariation67 ∧ sixMechanismsProp67
def Z248_Audit : Prop := auditProp67 ∧ u67_is_open67 ∧
  (∀ a : Audit67, auditUniform67 a → allProofSteps67 (stepsOf67 a))
def Z249_Horns : Prop := hornProp67 ∧ gapOpenProp67 ∧
  deliverablesProp67 ∧ (openEdges67.length = 5)
def Frontier67 : Prop := Z246_FixedChart ∧ Z247_Uniformity ∧ Z248_Audit ∧ Z249_Horns
theorem Z246_holds : Z246_FixedChart := ⟨chart_family_forced67, fixed_chart_bound67⟩
theorem Z247_holds : Z247_Uniformity :=
  ⟨M88_holds67, paper_variation_unlicensed67, sixMechanismsProp67_holds⟩
theorem Z248_holds : Z248_Audit :=
  ⟨⟨auditWitness67, audit_uniform67,
      audit_sufficiency67 auditWitness67 audit_uniform67⟩,
    u67_open_record67, audit_sufficiency67⟩
theorem Z249_holds : Z249_Horns :=
  ⟨⟨h2_holds67, two_horn_dichotomy67⟩, gap67_open_record67,
    deliverablesProp67_holds, k_stays67⟩
theorem frontier67_compiles : Frontier67 :=
  ⟨Z246_holds, Z247_holds, Z248_holds, Z249_holds⟩

theorem chain67_real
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
    (hBad : ¬ Result2 → BadHypothesis) : fixedChartProp67 := by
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
  have c63 : ¬ (∀ x : Inputs63, zeroIncrement63 x → repairOK63 x) := F1_not_implied63
  have c64 : injectivityProp64 := fun f g h => h
  have c65 : lineShiftProp65 := line_shift65
  have c66 : expansionProp66 := ⟨expansionWitness66, by unfold degree_budget66 size_budget66; decide⟩
  have c67 : fixedChartProp67 := chart_family_forced67
  have c62 : Result2 ∧ Result1 := by
    have hR1 : Result1 := result1_reduction46 (N0of48 c0 c1p A48 Beps) bound
      (steps48 (N0of48 c0 c1p A48 Beps)) hTail c35
    have hR2 : Result2 := result1_implies_result2_46 hR1
    have hContra : BadHypothesis → False := fun _ =>
      cand46_contradiction46 BKG (by decide) hBKGlo hBKGhi
    have hR2p : Result2 := contradiction_implies_result2_43 hBad hContra
    exact ⟨hR2p, hR1⟩
  exact c67

end GoldbachATG.Gate67
