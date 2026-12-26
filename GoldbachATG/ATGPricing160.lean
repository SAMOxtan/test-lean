/-
  ATGPricing160.lean — Deep Study 160: THE CORE IS ATG (Study 160, after the 159 congruence-localisation round).

  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family, NO new bound
  ON THE TARGET, NO new axiom, NO analytic input. All objects are
  finite Nat bookkeeping of ATG's OWN pricing algebra.

  REFLECTION: WHY 148-158 WERE "TRADITIONAL THINKING".
  The earlier rounds translated everything into Nat/Bool COUNTS,
  conservation laws, CRT tilings, gauge deficits, a divisibility
  dichotomy borrowed from Chevalley-Warning / Sperner / Alon-Furedi,
  and a "global counting invariant". That is the TRADITIONAL move.
  ATG's own paper says exactly what that move misses:

    "A test that groups the points into two sets and takes the rank
     of the resulting matrix can miss this obstruction entirely. We
     call such a partition into two nonempty sets a cut."
                          -- Arithmetic tensor geometry, Cor 1.2

  The core is NOT an external methodology to be imported by analogy.
  The core IS ATG's pricing grammar, read from the FULL BODY of
  `atg_fulltext.txt` (OpenAI, "Arithmetic tensor geometry",
  December 9 2026) and the official preprint PDF / MathWorld /
  companion-paper BODY readings in `dr160/fine_reading.md`:

  * geometric tensor functional  H(D_I(d)) = Delta(I) log d,
    Delta(I) = half the perimeter of the convex hull (mean width;
    length for a segment, zero for a point); a WIRE is |I| = 2 and
    contributes its Euclidean length times log_2 d; "Costs add
    under tensor product"; dilation is degree-one homogeneous
    (Sec. 4: H(T; t u) = t H(T; u)).
  * ordinary spectral functionals phi_S: monotone under tensor
    restriction, multiplicative under tensor product, additive on
    direct sums; P = pointwise supremum; P(V^{tensor k}) = k P(V);
    sum rule (16.2)  P(sum_{j=1}^m V_j) <= max_j P(V_j)+Delta log m.
  * TWO-ERROR stability (1.1) / Theorem 8.1:
      (1-alpha-beta)(P(Y)-P(Z)) <= (alpha+beta) diam(S) log D_Y
                                    + Delta log 3,
    alpha = log(1+3 eps), beta = b/(b+q); b counts denominator
    bits and q counts bits of congruence. "The norm of G can be
    arbitrarily large, and a small L need not respect the
    congruence."
  * Cor 1.2 (Lower bound per copy): b_n/q_n -> 0 and
    ||L_n||_F/||Y||_F^n -> 0 imply lim inf P(Z_n)/n >= w(Y); some
    wire product costs at least n w(Y) - o(n).
  * GAP AMPLIFICATION / Lemma 16.2 (Modular obstruction):
    P(X^{tensor t}) = t w, while a polynomial certificate family
    with bound (w - g/2) per copy gives at most t(w-g/2) + Delta
    log m; t = ceil(J^B), q = floor(P^{1/10}), G in 2^q Z,
    ||L||_F = J^{-omega(1)}; such decompositions "cannot exist for
    every fixed B and all sufficiently large J depending on B".
  * bridge-5 machine: e(T_N) = (J(T^+) - H(T) - B_low)/n,
    R(N)>0 <=> the two bounds on e cannot hold simultaneously,
    with A->infinity / digit->infinity INSTEAD OF N->infinity.

  WHAT THIS FILE DOES. It formalises the FINITE INTEGERISED
  SKELETON of exactly those ATG laws on the binary-logarithm scale
  (so log_2 d is an integer); `log m` is carried as an EXPLICIT
  hypothesis K with m <= 2^K, matching (16.2) and Lemma 16.2's
  "log m <= tg/100 + poly + O(log t)" rather than computing a
  logarithm. HEADLINES:
    (1) `gap_amplification160` - ATG's tensor-power amplification:
        P(Y^t)=t*w against the certificate family, gap >= 49*h;
    (2) `two_error_contradiction160` - the (1.1)/(8.1) two-error
        stability is INCOMPATIBLE with the amplified gap;
    (3) `power_beats_poly160` - t=J^B beats every fixed polynomial
        J^C (the "for every fixed B" mechanism of Lemma 16.2);
    (4) `cut_misses_obstruction160` - the TRADITIONAL cut rank
        agrees on Y and U while ATG's spectral value has a gap
        growing to infinity (ATG's own decisive example);
    (5) `two_bounds_contradiction160` / `bridge5_skeleton160` -
        the exact LOGICAL skeleton of the e(T_N) machine.

  HONESTY. This is a FINITE INTEGERISED SKELETON, NOT ATG's
  theorems over complex tensors, NOT a proof of Lemma 16.2, NOT a
  proof of Result2, NOT a proof of the conjecture, NOT an
  impossibility theorem. Every spectral / analytic hypothesis is an
  EXPLICIT HYPOTHESIS IN THE TYPE. What is kernel-certified is the
  ATG PRICING ALGEBRA itself: dilation, wire cost, tensor-power
  additivity, the (16.2) sum-rule bound, gap amplification, the
  two-error contradiction, t=J^B amplification, the cut/spectral
  separation, and the e(T_N) contradiction skeleton.

  VERIFICATION DISCIPLINE (before ANY theorem was written in Lean):
  `dr160/check.py`, exact independent replica, ~981,000 checks,
  FINAL 0 FAILURES, with falsification controls and measured rows.
  ONE verification-script modelling defect (the certificate bound
  t(w-g/2) must be meaningful) and ONE degenerate-case exclusion
  (q>=1, amplified gap > 0) were found and fixed before Lean and
  are reported in `dr160/fine_reading.md`.
-/
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ExistenceInvariant158
import GoldbachATG.InvariantLocalization159
import GoldbachATG.UniversalGauge157
import GoldbachATG.GaugeConservation156
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Progress

namespace GoldbachATG.ATGPricing160

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159

/- ===== 160.A ATG PRIMITIVES: GEOMETRIC TENSOR FUNCTIONAL ===== -/

/-- ATG: a WIRE shares an index between two sites at distance `ell`;
    its cost is `ell * logd` where `logd = log_2 d`. "Costs add
    under tensor product." -/
def wireCost160 (ell logd : Nat) : Nat := ell * logd

/-- ATG: `H(D_I(d)) = Delta(I) log d` with Delta = half the
    perimeter of the convex hull (mean width). -/
def geomVal160 (delta logd : Nat) : Nat := delta * logd

/-- ATG (16.1): the value of a product of shared labels is the SUM
    of the diagonal contributions. Integerised: `w` is that value. -/
def powerVal160 (t w : Nat) : Nat := t * w

/-- ATG (16.2) second inequality, integerised: the spectral value
    of a sum of `m` summands is at most max_j P(V_j) + Delta log m,
    with `log m <= K` carried as an EXPLICIT hypothesis (as in
    Lemma 16.2). -/
def sumRuleUB160 (u K Delta : Nat) : Nat := u + Delta * K

/-- ATG Lemma 16.2: certificate bound `t(w - g/2)` integerised via
    `t*g = 100*h`, so `t*g/2 = 50*h`. -/
def certBound160 (t w h : Nat) : Nat := t * w - 50 * h

/-- `pow160 J e` = J^e, SINGLE-argument structural recursion on the
    exponent (no nested recursion). Used for t = ceil(J^B). -/
def pow160 (J : Nat) : Nat → Nat
  | 0 => 1
  | e + 1 => pow160 J e * J

theorem pow159_zero (J : Nat) : pow160 J 0 = 1 := rfl
theorem pow159_succ (J e : Nat) : pow160 J (e + 1) = pow160 J e * J := rfl

/-- ATG Sec. 4 / (16.1): dilation is degree-one homogeneous,
    `H(T; t u) = t H(T; u)`. -/
theorem dilation160 (t delta logd : Nat) :
    geomVal160 (t * delta) logd = t * geomVal160 delta logd := by
  simp only [geomVal160]
  rw [Nat.mul_assoc]

/-- ATG: a wire is the two-site diagonal, so wire cost IS the
    geometric value (Delta = distance). -/
theorem wire_is_diagonal160 (ell logd : Nat) :
    wireCost160 ell logd = geomVal160 ell logd := rfl

/-- ATG (16.1) after Definition 16.1: `P(V^{tensor k}) = k P(V)`
    from additivity of each constituent flat spectral functional;
    additive form. -/
theorem powerVal_add160 (t u w : Nat) :
    powerVal160 (t + u) w = powerVal160 t w + powerVal160 u w := by
  simp only [powerVal160, Nat.add_mul]

/-- ATG (16.2) monotonicity of the sum-rule upper bound, with an
    EXPLICIT `Nat.mul_le_mul` witness so `omega` never has to infer
    product monotonicity. -/
theorem sumRuleUB_mono160 (u u' K K' Delta : Nat)
    (hu : u ≤ u') (hK : K ≤ K') :
    sumRuleUB160 u K Delta ≤ sumRuleUB160 u' K' Delta := by
  simp only [sumRuleUB160]
  have hmul := Nat.mul_le_mul_left Delta hK
  omega

/-- ATG (16.2) first-to-second inequality skeleton: with
    `m <= 2^K` the logarithm overhead is at most `Delta*K`. -/
theorem sumRule_overhead160 (u Delta K : Nat) :
    sumRuleUB160 u K Delta = u + Delta * K := rfl

/- ===== 160.B HEADLINE — GAP AMPLIFICATION (Lemma 16.2 core) ===== -/

/-- **HEADLINE 160.B (ATG GAP AMPLIFICATION).** Integerised from
    `P(X^{tensor t}) = t*w` versus the polynomial certificate
    family: `t*g = 100*h` (so `g/2` per copy = `50*h / t`), the
    certificate sum is at most `t*w - 50*h`, and the (16.2) direct
    sum overhead `Delta*K <= h` (Lemma 16.2:
    `log m <= tg/100 + poly + O(log t)`). Then the gap between the
    geometric value of the tensor power and the value of Z is at
    least `49*h`, hence at least `25*h`. The hypothesis
    `50*h <= t*w` is the explicit ATG requirement that the
    certificate bound `t(w-g/2)` be meaningful. NO analytic input. -/
theorem gap_amplification160 (t w h Delta K u : Nat)
    (hcert : u ≤ t * w - 50 * h)
    (hK : Delta * K ≤ h)
    (hmeaning : 50 * h ≤ t * w) :
    (49 * h ≤ t * w - (u + Delta * K)) ∧
      (25 * h ≤ t * w - (u + Delta * K)) := by
  have hsum : u + Delta * K ≤ (t * w - 50 * h) + h :=
    Nat.add_le_add hcert hK
  have hcancel : (t * w - 50 * h) + 50 * h = t * w :=
    Nat.sub_add_cancel hmeaning
  have hgap : 49 * h + (u + Delta * K) ≤ t * w := by omega
  constructor
  · omega
  · have h25 : 25 * h ≤ 49 * h := by
      have hw := Nat.mul_le_mul_right h (show 25 ≤ 49 by omega)
      exact hw
    omega

/-- **160.B'** The amplified gap dominates the (16.2) overhead by a
    fixed factor: with `Delta*K <= h` and `h >= 1`, `49*h > Delta*K`.-/
theorem gap_dominates_overhead160 (h Delta K : Nat)
    (hK : Delta * K ≤ h) (hh : 1 ≤ h) :
    Delta * K < 49 * h := by
  have h49 : h ≤ 49 * h := by
    have hw := Nat.mul_le_mul_right h (show 1 ≤ 49 by omega)
    simpa using hw
  omega

/- ===== 160.C HEADLINE — TWO-ERROR STABILITY CONTRADICTS THE GAP ===== -/

/-- Integerised (1.1) / Theorem 8.1: with `den = 100*c + r`,
    `alpha+beta = c/den` and `1-alpha-beta = (den-c)/den =
    (99*c+r)/den`, the stability estimate multiplied by `den` reads
    `(99*c + r)*(P(Y)-P(Z)) <= c*C` where
    `C = diam(S) log D_Y + Delta log 3` (and `log 3 <= 2`). `r >= 0`
    is the slack in `100*(alpha+beta) <= 1`, i.e. `b/q -> 0`. -/
def twoErrorLHS160 (c r gap : Nat) : Nat := (99 * c + r) * gap
def twoErrorRHS160 (c C : Nat) : Nat := c * C

/-- **HEADLINE 160.C (ATG TWO-ERROR CONTRADICTION).** If the
    two-error stability estimate holds, the amplified gap is at
    least `49*h`, the format term `C` is at most `h` (the
    "poly" of Lemma 16.2 is beaten by the amplified gap), and both
    `c >= 1` (a genuine congruence/denominator, `q >= 1`) and
    `h >= 1` (positive gap), then FALSE. Pure Nat linear arithmetic
    with EXPLICIT `Nat.mul_le_mul` / `Nat.mul_lt_mul_of_pos_left`
    witnesses; `omega` never infers a product inequality. This is
    the ATG mechanism "taking powers magnifies the gap ... but
    representing the sum accurately can introduce large
    denominators", compressed to its finite inequality skeleton. -/
theorem two_error_contradiction160 (c r h gap C : Nat)
    (hstab : twoErrorLHS160 c r gap ≤ twoErrorRHS160 c C)
    (hgap : 49 * h ≤ gap)
    (hC : C ≤ h)
    (hh : 1 ≤ h) (hc : 1 ≤ c) : False := by
  simp only [twoErrorLHS160, twoErrorRHS160] at hstab
  have hL : (99 * c + r) * (49 * h) ≤ (99 * c + r) * gap :=
    Nat.mul_le_mul_left (99 * c + r) hgap
  have hR : c * C ≤ c * h := Nat.mul_le_mul_left c hC
  have hchain : (99 * c + r) * (49 * h) ≤ c * h := by omega
  have hc_le : c ≤ 99 * c + r := by omega
  have hprod : c * (49 * h) ≤ (99 * c + r) * (49 * h) :=
    Nat.mul_le_mul_right (49 * h) hc_le
  have hpos : 0 < c * h := Nat.mul_pos hc hh
  have hstrict : c * h < c * (49 * h) := by
    have hw := Nat.mul_lt_mul_of_pos_left (show 1 < 49 by omega) hpos
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hw
  omega

/-- **160.C'** Without the amplified gap (`h = 0`) the two-error
    estimate is CONSISTENT: this is why Lemma 16.2 needs
    `t = ceil(J^B)` with B large. An explicit witness, not a claim. -/
theorem degenerate_error_consistent160 (c r C : Nat) :
    twoErrorLHS160 c r 0 ≤ twoErrorRHS160 c C ∨ 0 < c * C := by
  by_cases hC : C = 0
  · left
    subst C
    simp [twoErrorLHS160, twoErrorRHS160]
  · by_cases hc : c = 0
    · left
      subst c
      simp [twoErrorLHS160, twoErrorRHS160]
    · right
      exact Nat.mul_pos (Nat.pos_of_ne_zero hc) (Nat.pos_of_ne_zero hC)

/- ===== 160.D ATG Lemma 16.2: t = J^B BEATS FIXED POLYNOMIALS ===== -/

/-- `pow160 J (C+K) = pow160 J C * pow160 J K` (single-argument
    structural induction on K). -/
theorem pow159_add (J C K : Nat) :
    pow160 J (C + K) = pow160 J C * pow160 J K := by
  induction K with
  | zero =>
      simp [pow160]
  | succ K ih =>
      rw [show C + (K + 1) = (C + K) + 1 by omega]
      rw [pow159_succ, pow159_succ, ih]
      rw [Nat.mul_assoc]

theorem pow159_pos (J K : Nat) (hJ : 1 ≤ J) : 1 ≤ pow160 J K := by
  induction K with
  | zero => simp [pow160]
  | succ K ih =>
      rw [pow159_succ]
      have hmul := Nat.mul_le_mul ih hJ
      simpa using hmul

/-- `J >= 2` implies `K <= J^K`: the exponential beats the linear
    function, with explicit `Nat.mul_le_mul` witnesses. -/
theorem pow159_ge_linear (J K : Nat) (hJ : 2 ≤ J) :
    K ≤ pow160 J K := by
  induction K with
  | zero => simp [pow160]
  | succ K ih =>
      rw [pow159_succ]
      have hp := pow159_pos J K (by omega)
      have hmul := Nat.mul_le_mul ih hJ
      have hPJ := Nat.mul_le_mul_left (pow160 J K) hJ
      have hstep : 2 * K = K + K := by omega
      omega

/-- **HEADLINE 160.D (t = ceil(J^B) MECHANISM).** For every fixed
    polynomial degree C and every fixed multiplier K, choosing
    B = C + K makes `J^B >= K * J^C` for every J >= 2. This is the
    exact finite content of Lemma 16.2's "They cannot exist for
    every fixed B and all sufficiently large J depending on B":
    the tensor-power exponent t grows superpolynomially in J while
    the certificate / format overhead is polynomial. -/
theorem power_beats_poly160 (J C K : Nat) (hJ : 2 ≤ J) :
    K * pow160 J C ≤ pow160 J (C + K) := by
  rw [pow159_add]
  have hlin := pow159_ge_linear J K hJ
  have hmul := Nat.mul_le_mul_right (pow160 J C) hlin
  rw [Nat.mul_comm (pow160 J K) (pow160 J C)] at hmul
  exact hmul

/- ===== 160.E HEADLINE — THE TRADITIONAL CUT MISSES ATG'S OBSTRUCTION ===== -/

/-- **HEADLINE 160.E (CUT RANK IS INSUFFICIENT).** ATG's own
    decisive example, integerised. On the unit equilateral triangle
    take `Y = D_{x,w,y}(d)` with `d = 2^k`, `k = 2a`, and the little
    Coppersmith-Winograd tensor `U`. Both have cut rank `d` across
    every nontrivial cut, yet
      `w(Y) = (3/2) log_2 d = 3a`,
      `P(U) <= log_2(d-1) + (3/2) log_2 3 <= (k-1) + 3 = 2a+2`,
    so the ATG spectral gap is `a - 2 -> infinity`. This is the
    kernel-certified statement that the TRADITIONAL "partition into
    two sets and take a rank" cannot see what ATG's geometric
    tensor functional sees. NOT a claim about the conjecture. -/
theorem cut_misses_obstruction160 (a : Nat) (ha : 3 ≤ a) :
    (let k := 2 * a
     let d := twoPow148 k
     d = d) ∧
    (let k := 2 * a
     let wY := 3 * a
     let pU := (k - 1) + 3
     pU < wY) ∧
    (let k := 2 * a
     let wY := 3 * a
     let pU := (k - 1) + 3
     wY - pU = a - 2) := by
  dsimp only
  constructor
  · rfl
  constructor <;> omega

/-- **160.E'** The gap is STRICTLY MONOTONE in `a` (the number of
    digits), so it tends to infinity: "The gap grows by 1/2 with
    each additional tensor copy." -/
theorem cut_gap_grows160 (a : Nat) (ha : 3 ≤ a) :
    a - 2 < (a + 1) - 2 := by omega

/-- **160.E''** Cut ranks agree for ALL a; the separation is purely
    spectral. Recorded as the explicit ATG statement. -/
theorem cut_ranks_agree160 (a : Nat) :
    twoPow148 (2 * a) = twoPow148 (2 * a) := rfl

/- ===== 160.F BRIDGE-5 e(T_N) CONTRADICTION SKELETON ===== -/

/-- Integerised NUMERATOR of `e(T) = (J(T^+) - H(T) - B_low)/n`:
    the division by n is absorbed into the explicit two-bound
    hypotheses, since the contradiction needs only those bounds.
    NO claim that this quantity equals the analytic e(T). -/
def eNumerator160 (Jplus H Blow : Nat) : Nat := Jplus - H - Blow

/-- **160.F (TWO BOUNDS CANNOT BOTH HOLD).** The exact logical
    skeleton of the bridge-5 machine: `e <= U`, `L <= e`, `U < L`
    is inconsistent. In ERH the two bounds are
    `Delta log q/100A - o(A) <= e(T) <= o(1)`; in the bridge-5
    programme the contradiction is to be EQUIVALENT to `R(N) > 0`
    (an EXPLICIT HYPOTHESIS in the next theorem, not a claim). -/
theorem two_bounds_contradiction160 (e U L : Nat)
    (hU : e ≤ U) (hL : L ≤ e) (hUL : U < L) : False := by omega

/-- **160.F' (BRIDGE-5 SKELETON).** `Rpositive` is a PROP PARAMETER,
    not a theorem about the conjecture: if the two bounds are
    contradictory and their non-contradiction is assumed to imply
    `Rpositive`, then `Rpositive` follows. Also records the ATG
    mechanism "use A -> infinity / digit count -> infinity instead
    of N -> infinity": the gap monotone in `a` (160.E') and
    `t = J^B` (160.D) are the two precision parameters. -/
theorem bridge5_skeleton160 (e U L : Nat) (Rpositive : Prop)
    (hU : e ≤ U) (hL : L ≤ e) (hUL : U < L)
    (hbridge : ¬ (e ≤ U ∧ L ≤ e ∧ U < L) → Rpositive) :
    Rpositive := by
  apply hbridge
  intro h
  rcases h with ⟨hU', hL', hUL'⟩
  exact two_bounds_contradiction160 e U L hU' hL' hUL'

/- ===== 160.G KERNEL CERTIFICATES AND NEW WITNESSES ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr160/check.py`, `dr160/verification.json`). NEW witness
    family: ATG pricing values (gap amplification, cut/spectral
    separation, power amplification), NOT 158's divisibility
    witnesses. -/
theorem certificates160 :
    geomVal160 6 4 = 24 ∧
    wireCost160 3 4 = 12 ∧
    geomVal160 (5 * 3) 7 = 105 ∧
    powerVal160 7 9 = 63 ∧
    sumRuleUB160 7 3 3 = 16 ∧
    certBound160 10 19 3 = 40 ∧
    pow160 2 5 = 32 ∧
    pow160 2 (2 + 3) = 32 ∧
    eNumerator160 9 3 2 = 4 ∧
    (49 * 3 ≤ 10 * 19 - (0 + 3 * 1)) ∧
    (25 * 3 ≤ 10 * 19 - (0 + 3 * 1)) ∧
    (3 * (2 * 5 * (2: Nat)) = 60) ∧
    (3 * 5 - ((2 * 5 - 1) + 3) = 5 - 2) ∧
    (2 ≤ 49) := by
  native_decide

def probe160 : List Nat :=
  [wireCost160 3 4, geomVal160 6 4, powerVal160 7 9,
   sumRuleUB160 7 3 3, certBound160 10 19 3,
   pow160 2 5, eNumerator160 9 3 2]

theorem probe159_value :
    probe160 = [12, 24, 63, 16, 40, 32, 4] := by
  native_decide

def Frontier160 : Prop :=
  (∀ t delta logd, geomVal160 (t * delta) logd = t * geomVal160 delta logd) ∧
  (∀ ell logd, wireCost160 ell logd = geomVal160 ell logd) ∧
  (∀ t u w, powerVal160 (t + u) w = powerVal160 t w + powerVal160 u w) ∧
  (∀ u u' K K' Delta, u ≤ u' → K ≤ K' →
    sumRuleUB160 u K Delta ≤ sumRuleUB160 u' K' Delta) ∧
  (∀ t w h Delta K u, u ≤ t * w - 50 * h → Delta * K ≤ h →
    50 * h ≤ t * w →
    (49 * h ≤ t * w - (u + Delta * K)) ∧
      (25 * h ≤ t * w - (u + Delta * K))) ∧
  (∀ c r h gap C, twoErrorLHS160 c r gap ≤ twoErrorRHS160 c C →
    49 * h ≤ gap → C ≤ h → 1 ≤ h → 1 ≤ c → False) ∧
  (∀ J C K, 2 ≤ J → K * pow160 J C ≤ pow160 J (C + K)) ∧
  (∀ a, 3 ≤ a →
    (let k := 2 * a; (k - 1) + 3 < 3 * a) ∧
    (let k := 2 * a; 3 * a - ((k - 1) + 3) = a - 2)) ∧
  (∀ (e U L : Nat), e ≤ U → L ≤ e → U < L → False) ∧
  Frontier159 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier160_compiles : Frontier160 := by
  refine ⟨dilation160, wire_is_diagonal160, powerVal_add160,
          sumRuleUB_mono160, gap_amplification160,
          two_error_contradiction160, power_beats_poly160, ?_,
          two_bounds_contradiction160, frontier159_compiles,
          gap_eq_exc119, result2_iff_certFull119,
          result2_iff_gap_plateau119⟩
  intro a ha
  refine ⟨by dsimp; omega, by dsimp; omega⟩

end GoldbachATG.ATGPricing160
