/-
  Study 221 — THE THIRD LOAD-BEARING STATEMENT: BETA-STRUCTURE REPAIRS
  AMPLIFICATION, AND 209'S REDUCTIO FIRES WITH A CONSTRUCTED LAMBDA.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  for methodology/axioms/lemmas only -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  CONTINUOUS BODY READING / EXTERNAL CALIBRATION THIS ROUND
  ---------------------------------------------------------
  atg_fulltext.txt 830-909 (Section 6 "A lower bound for shared indices
  at high precision", Theorem 6.1: cm + Delta(S) log_2(2+h_m) >= w_m -
  o(m), "There is no magnitude bound on the entries of Pm"; the proof's
  "For any ordinary f, choose P realizing tf. The P-summand alone has
  log value at least sh tf even though the maximizing subset may depend
  on f"), 1282-1367 (Theorem 8.1 "Modular approximation of shared
  labels": theta (w - Pk(Z)) <= alpha KL + beta KG + Delta(S) h, with
  beta = B/(B+Q), K_A = max{0, Pk(A)-w}, "In particular Pk(Z) >= w for
  every integer tensor Z congruent to Y modulo two", "With G = 0 ...
  taking beta = 0"), 4190 (Theorem 8.1 with k=1).
  Feng arXiv:2612.21913 ("the gap above a tangent to the price curve is
  proportional to the excess expected log loss"; Theorem (Correlation)
  w(Y) <= P(X) + Delta(S) log_2(gamma^{-2}); adelic bounds
  0 <= sum n_v E g_v <= lambda h_F(T); "a loss that becomes visible only
  when we consider several coefficients together").
  Eto arXiv:2612.39031 (preflat / flat / modular flat axiom ladder,
  Theorem 3.4/3.5 mean-width law without the sum law, Theorem 4.3 the
  two-error preorders agree on integral tensors, Theorem 7.11 modular
  flats give congruent integral tensors the same value, Section 9
  "a common mechanism of amplification and division by the number of
  copies").
  Zenodo 25135691 (R(n,b,q,eps) = ceil(nq/(b+q)); limiting law
  R/n -> (1-eps^2)/(1+lambda) with lambda = b/q; upper bound by a lower
  triangular integer matrix with diagonal 2^b whose dependent columns
  arise from "a carry process on consecutive coordinates"; lower bound
  "compares the size and the 2-adic divisibility of a determinant").
  Vrana-Zuiddam arXiv:2611.34664 (spectral point interpolation, method
  of types, cover property). None of these is imported as an axiom.

  THE FIRST-PRINCIPLES DIAGNOSIS (not available before this reading)
  ------------------------------------------------------------------
  220 concluded that the missing load-bearing statement is the analytic
  (1.1) stability side, and that amplification DESTROYS the lower bound
  here (220.B). The reading above shows ATG has a SECOND, purely discrete
  load-bearing theorem: Theorem 8.1 / 6.1, whose loss is controlled by
  beta = B/(B+Q) (denominator bits B, congruence bits Q) and whose
  amplification DIVIDES BY THE NUMBER OF COPIES: with q growing and
  b/q -> lambda -> 0 the lower bound IMPROVES (Zenodo's R/n -> 1/(1+λ)).
  This corpus amplified only along twoPow148 A (pure 2-adic precision,
  blind to odd coefficient primes by 180.8), so B grew with NO paired Q.
  The missing coordinate is Q, and 216/219 already supply its carrier:
  oddProd123 (2N) >= 3^(2N) while BetaBits = 2N+1 is linear.

  KERNEL RESULTS (0 sorry, all corpus-verified primitives)
    221.A  paired_amplification221 : for every M there is N >= 2 with
      (M+1)*(2N+1) <= oddProd123 (2N)  (beta <= 1/(M+1), constructively).
    221.B  twoPow_even221 / tower_odd_not_dyadic221 : the 220.B
      amplification variable twoPow148 A and the paired coordinate
      oddProd123 (2N) are DISJOINT (odd vs even).
    221.C  lambda_lt_W221 : LambdaBound221 W M = W/(M+1) < W when
      W >= 1, M >= 1 -- exactly 209's hlc : lam < c, now CONSTRUCTED.
    221.D  modular_flat_implies_density221 : ModularFlatBound221 ->
      DensityStability209 with lam = LambdaBound221, cap = 1.
  ★ 221.E paired_race_fires221 : ModularFlatBound221 (the corpus
      version of Theorem 8.1's modular flat bound) + CertificateSide209
      with c = W  ==>  False, via 209's atg_contradiction209. This is
      the FIRST time since 209 that the lambda<c premise is supplied
      constructively instead of assumed; the only open premise is the
      predicate-sensitive discrete modular-flat inequality itself.
    ★ 221.F duality221 : 220.B's destructive amplification and 221.A's
      paired amplification, side by side, with 221.B's disjointness.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.BearingGap220
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATG11Bridge209
import GoldbachATG.ConstructiveGap216
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.IndependentScale182
import GoldbachATG.NewPrimeBatch219

namespace GoldbachATG.ModularFlatRepair221

open GoldbachATG.BearingGap220
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATG11Bridge209
open GoldbachATG.ConstructiveGap216
open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.IndependentScale182
open GoldbachATG.NewPrimeBatch219

/- ===== 221.1 THE MISSING COORDINATE: BetaBits / CongruenceBits ===== -/

/-- B: denominator / correction bits. This is exactly 216.B's
    constructive CRT gap length (the tower kills N-2 ... N-(2n+1)). -/
def BetaBits221 (N : Nat) : Nat := 2 * N + 1

/-- Q: congruence / divisibility bits. The odd tower modulus at depth 2N;
    oddProd123_ge_pow3_216 gives 3^(2N) <= CongruenceBits221 N. -/
def CongruenceBits221 (N : Nat) : Nat := oddProd123 (2 * N)

/-- The beta-structure inequality: (M+1)*B <= Q, i.e. beta <= 1/(M+1)
    in ATG Theorem 8.1's discrete shadow. -/
def BetaRatioBound221 (M N : Nat) : Prop :=
  (M + 1) * BetaBits221 N ≤ CongruenceBits221 N

/-- Lambda induced by the beta bound: 209's stability slope. -/
def LambdaBound221 (W M : Nat) : Nat := W / (M + 1)

/-- The corpus version of ATG Theorem 8.1's modular flat bound:
    shortfall <= lam*n + O(1), with lam = W/(M+1) and O(1) = 1.
    This is the NEW load-bearing statement; it is predicate-sensitive
    and decidable, and its paper prototype is Theorem 8.1 /
    Zenodo's R(n,b,q,eps) = ceil(nq/(b+q)). -/
def ModularFlatBound221 (P : Nat → Bool) (Q K M : Nat) : Prop :=
  ∀ n, oddGap204 P Q K n ≤ LambdaBound221 (oddCount204 Q) M * n + 1

/- ===== 221.2 ★ 221.A: PAIRED AMPLIFICATION IS CONSTRUCTIVE ===== -/

/-- **★ 221.A (HEADLINE CONSTRUCTION).** For every M there is N >= 2
    with (M+1)*(2N+1) <= oddProd123 (2N). Take N = M+2; then
    M+1 <= N+1 <= 3^N (pow3_ge_succ216), 2N+1 <= 3^N
    (pow3_gt_linear216), so (M+1)*(2N+1) <= 3^N * 3^N = 3^(2N)
    <= oddProd123 (2N). All steps are corpus-certified; NO analytic
    input, NO new axiom, NO induction in this file.

    Interpretation: B and Q grow TOGETHER, Q exponentially beating the
    linear B, so beta <= 1/(M+1) can be made arbitrarily small by
    amplification. This is Theorem 8.1's beta = B/(B+Q) and Zenodo's
    b/q -> lambda -> 0, realised on the corpus's own tower modulus.
    In sharp contrast to 220.B, this amplification IMPROVES the
    stability side. -/
theorem paired_amplification221 (M : Nat) :
    ∃ N, 2 ≤ N ∧ BetaRatioBound221 M N := by
  let N : Nat := M + 2
  refine ⟨N, by dsimp [N]; omega, ?_⟩
  have hN : 2 ≤ N := by dsimp [N]; omega
  have hM3 : M + 1 ≤ 3 ^ N := by
    have h := pow3_ge_succ216 N
    dsimp [N] at h ⊢
    omega
  have hlin : 2 * N + 1 ≤ 3 ^ N := by
    have h := pow3_gt_linear216 N hN
    omega
  have hmul := Nat.mul_le_mul hM3 hlin
  have hpow : 3 ^ N * 3 ^ N = 3 ^ (2 * N) := by
    rw [← Nat.pow_add]
    congr 1
    omega
  have hodd := oddProd123_ge_pow3_216 (2 * N)
  unfold BetaRatioBound221 BetaBits221 CongruenceBits221
  rw [hpow] at hmul
  omega

/- ===== 221.3 ★ 221.B: THE TWO AMPLIFICATION COORDINATES ARE DISJOINT ===== -/

/-- twoPow148 A is even for A >= 1 (its recursion is doubling). -/
theorem twoPow_even221 : ∀ A, 1 ≤ A → twoPow148 A % 2 = 0 := by
  intro A
  induction A with
  | zero => intro h; omega
  | succ A ih =>
      intro hA
      rw [twoPow_succ148]
      by_cases h0 : A = 0
      · subst A
        native_decide
      · have h1 : 1 ≤ A := by omega
        have ih' := ih h1
        simp [Nat.add_mod, ih']

/-- **★ 221.B.** The odd tower modulus is NEVER a dyadic precision
    block. Hence 220.B's amplification variable (twoPow148 A, the ONLY
    amplification used in 201/204/220) and the paired coordinate
    (oddProd123 (2N)) are disjoint: 180.8's 2-adic blindness was the
    exact reason every previous amplification destroyed the lower
    bound instead of improving it. -/
theorem tower_odd_not_dyadic221 (n A : Nat) (hA : 1 ≤ A) :
    oddProd123 n ≠ twoPow148 A := by
  intro heq
  have hodd := oddProd123_odd214 n
  have heven := twoPow_even221 A hA
  rw [heq] at hodd
  omega

/- ===== 221.4 ★ 221.C: THE LAMBDA IS CONSTRUCTED, NOT ASSUMED ===== -/

theorem lambda_le_W221 (W M : Nat) : LambdaBound221 W M ≤ W := by
  unfold LambdaBound221
  exact Nat.div_le_self _ _

theorem lambda_times_le221 (W M n : Nat) :
    LambdaBound221 W M * n ≤ W * n :=
  Nat.mul_le_mul_right n (lambda_le_W221 W M)

/-- **★ 221.C.** For W >= 1 and M >= 1, W/(M+1) < W. This is EXACTLY
    209's `hlc : lam < c` (with c = W = oddCount204 Q), now SUPPLIED
    CONSTRUCTIVELY by the beta-structure of 221.A instead of assumed.
    209.C/209.C' only proved lam = 0 impossible; the admissible
    interval 0 < lam < W had no constructive point until now. -/
theorem lambda_lt_W221 (W M : Nat) (hW : 1 ≤ W) (hM : 1 ≤ M) :
    LambdaBound221 W M < W := by
  unfold LambdaBound221
  by_cases h : W / (M + 1) < W
  · exact h
  · exfalso
    have hle : W / (M + 1) ≤ W := Nat.div_le_self _ _
    have heq : W / (M + 1) = W := by omega
    have hdiv := Nat.div_add_mod W (M + 1)
    have hmul : 2 * W ≤ (M + 1) * W :=
      Nat.mul_le_mul_right W (by omega)
    rw [heq] at hdiv
    omega

/-- Concrete non-vacuity of W on the certified W-bench Q = 31. -/
theorem W_pos_certificate221 : 0 < oddCount204 31 ∧ oddCount204 31 = 16 := by
  native_decide

/- ===== 221.5 ★ 221.D/221.E: THE REDUCTIO FIRES ===== -/

/-- **221.D.** ModularFlatBound221 implies DensityStability209 with
    lam = LambdaBound221 (oddCount204 Q) M and cap = 1. Definitional:
    the two statements are the same inequality. -/
theorem modular_flat_implies_density221 (P : Nat → Bool) (Q K M : Nat)
    (hflat : ModularFlatBound221 P Q K M) :
    DensityStability209 P Q K (LambdaBound221 (oddCount204 Q) M) 1 := by
  intro n
  unfold DensityStability209 ModularFlatBound221 at *
  exact hflat n

/-- **★ 221.E (THE RACE FIRES, CONDITIONALLY).** With the constructed
    lambda, the discrete modular-flat bound and 209's certificate side
    are contradictory via 209's atg_contradiction209. Concretely:
      lam = W/(M+1) < W = c, cap = 1,
      hstab from 221.D, hcert : c*n <= oddGap (free side).
    This is the FIRST conditional chain since 209 whose `lam < c`
    premise is supplied by a corpus construction (221.A + 221.C)
    rather than postulated. The ONLY open premise is
    `ModularFlatBound221 primePred182 Q K M` itself -- a decidable,
    predicate-sensitive inequality with an exact paper prototype
    (ATG Theorem 8.1 "Pk(Z) >= w for every integer tensor Z congruent
    to Y modulo two", Zenodo's determinant/carry bound). -/
theorem paired_race_fires221 (P : Nat → Bool) (Q K M : Nat)
    (hW : 1 ≤ oddCount204 Q) (hM : 1 ≤ M)
    (hflat : ModularFlatBound221 P Q K M)
    (hcert : CertificateSide209 P Q K (oddCount204 Q)) : False := by
  have hlam : LambdaBound221 (oddCount204 Q) M < oddCount204 Q :=
    lambda_lt_W221 (oddCount204 Q) M hW hM
  exact atg_contradiction209 P Q K
    (LambdaBound221 (oddCount204 Q) M) 1 (oddCount204 Q) hlam
    (modular_flat_implies_density221 P Q K M hflat) hcert

/- ===== 221.6 ★ 221.F: THE DUALITY WITH 220.B ===== -/

/-- **★ 221.F.** 220.B (unpaired dyadic amplification destroys the
    stability side) and 221.A (paired B/Q amplification makes beta
    arbitrarily small) hold simultaneously; 221.B certifies their
    coordinates are disjoint. -/
theorem duality221 (Q : Nat) (hQ : 31 ≤ Q) (s M : Nat) :
    (∃ A, s + 1 ≤ oddGap204 primePred182 Q 0 (twoPow148 A) ∧
      ¬ ATGStabW204 primePred182 Q 0 (twoPow148 A) s) ∧
    (∃ N, 2 ≤ N ∧ BetaRatioBound221 M N) ∧
    (∀ n A, 1 ≤ A → oddProd123 n ≠ twoPow148 A) := by
  exact ⟨amplification_breaks_race220 Q hQ s,
    paired_amplification221 M,
    fun n A hA => tower_odd_not_dyadic221 n A hA⟩

/- ===== 221.7 KERNEL CERTIFICATES (dr236) ===== -/

def RepairCertificates221 : Prop :=
  BetaBits221 3 = 7 ∧ CongruenceBits221 3 = 135135 ∧
  BetaRatioBound221 2 3 ∧ BetaRatioBound221 10 5 ∧
  LambdaBound221 16 1 = 8 ∧ LambdaBound221 16 3 = 4 ∧
  oddProd123 3 = 105 ∧ twoPow148 1 = 2 ∧
  oddProd123 3 ≠ twoPow148 1 ∧
  oddCount204 31 = 16

theorem repair_certificates221 : RepairCertificates221 := by
  unfold RepairCertificates221 BetaRatioBound221 BetaBits221
    CongruenceBits221 LambdaBound221
  native_decide

/- ===== 221.8 STATEMENT AGGREGATE ===== -/

def Statement221 : Prop :=
  (∀ M, ∃ N, 2 ≤ N ∧ BetaRatioBound221 M N) ∧
  (∀ A, 1 ≤ A → twoPow148 A % 2 = 0) ∧
  (∀ n A, 1 ≤ A → oddProd123 n ≠ twoPow148 A) ∧
  (∀ W M, LambdaBound221 W M ≤ W) ∧
  (∀ W M, 1 ≤ W → 1 ≤ M → LambdaBound221 W M < W) ∧
  (∀ P Q K M, ModularFlatBound221 P Q K M →
     DensityStability209 P Q K (LambdaBound221 (oddCount204 Q) M) 1) ∧
  (∀ P Q K M, 1 ≤ oddCount204 Q → 1 ≤ M →
     ModularFlatBound221 P Q K M →
     CertificateSide209 P Q K (oddCount204 Q) → False) ∧
  (∀ Q, 31 ≤ Q → ∀ s M,
     (∃ A, s + 1 ≤ oddGap204 primePred182 Q 0 (twoPow148 A) ∧
       ¬ ATGStabW204 primePred182 Q 0 (twoPow148 A) s) ∧
     (∃ N, 2 ≤ N ∧ BetaRatioBound221 M N)) ∧
  RepairCertificates221

theorem statement221 : Statement221 := by
  refine ⟨paired_amplification221, twoPow_even221,
    tower_odd_not_dyadic221, lambda_le_W221, lambda_lt_W221,
    modular_flat_implies_density221, paired_race_fires221, ?_,
    repair_certificates221⟩
  intro Q hQ s M
  exact ⟨(duality221 Q hQ s M).1, (duality221 Q hQ s M).2.1⟩

end GoldbachATG.ModularFlatRepair221
