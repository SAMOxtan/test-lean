/-
  Study 256 — RESIDUAL SECOND MOMENT, INTEGRALITY, AND SEPARATION AT
  POSITIVE TIME: A MECHANISM MIGRATED FROM THE ORIGINAL Paper VII TeX.

  SOURCE ACTUALLY DOWNLOADED AND READ THIS ROUND (not the news abstract):
    openai/math/preprints/The-arithmetic-tensor-curve-December-30-2026/
      README.md, guide/README.md, guide/guide.tex, VII/README.md,
      VII/paper.tex (871308 bytes, 20154 lines).
  Paper VII = "The grand Riemann hypothesis and the generalized
  Ramanujan conjecture". Local copies: atc_VII_paper.tex, atc_guide.tex,
  atc_VII_README.md, atc_I_README.md, atc_README.md (top README),
  gh_preprints.json / gh_atc.json (directory listings).

  VERBATIM MECHANISM FROM THE ORIGINAL TEX:
    sec:first  "At a place of residue degree one the measurement gives
                one number, the trace at the first return."
    thm:first  [First traces] matching tr V(z_v) = tr A_v(pi) at all but
               finitely many degree-one places + |det V(z)| = 1 at one
               z of positive time => V unitarizable, irreducible, unique.
    first:orthogonal  sum_{v notin S, f_v=1} |tr U(z_v)|^2 q_v^{-sigma}
               = (sum_tau d_tau^2) log 1/(sigma-1) + O(1).
               "a difference of two unitary coefficients with matching
                first traces almost everywhere in degree one is zero
                in the representation ring."
    thm:first proof  e log 1/(sigma-1) + O(1) <= log L^S_{pi x pi^v}
               <= log 1/(sigma-1) + O(1)  =>  e = dim End V = 1.
    first:remainder [The positive remainder] "Its sign is unknown.
               Multiplying the quotient by P_d restores positivity."
               L^S_{pi x pi^v}(s) = L^S(V tensor V^v,s) P_c(s)/P_d(s),
               no zero in Re s > 1/2, simple pole at 1.
    divisor:moment [Residual second moment]
               sum_D (log q_v) |r_{vj}|^2 q_v^{-j(1/2+delta)} = O(delta^{-1});
               Cauchy-Schwarz then converges the exponent in Re s > 1/2.
    divisor:few "We have sum_{t in R} |b_t|^2 < infinity. Consequently
               only finitely many b_t can be nonzero." Proof: ONE
               trigonometric polynomial tests ANY finite set of
               frequencies, the bound does not depend on the set, and
               b_t in Z makes each nonzero term cost at least one.
    divisor:time [Positive time] explicit formula for the QUOTIENT with
               a SIGNED divisor; point masses at j log q_v versus a
               continuous density; the gamma side decays exponentially,
               the mean square of the trigonometric polynomial tends to
               sum |b_t|^2 => all b_t = 0 => Lambda_pi = Lambda(V,.).
    thm:grouped [Comparison of completed functions], thm:pairs
               [Rankin-Selberg comparison], operations:injective
               ["Two unitary cuspidal representations over F with equal
                first traces at almost all degree-one places are iso"],
               joint:primes [Projection by first traces].

  THE MIGRATION. 245.F killed every f(W(P)) of the witness matrix. Paper
  VII NEVER reads f(W): it upgrades a FIRST TRACE to a GLOBAL statement
  through (i) a residual SECOND MOMENT of the DIFFERENCE quotient,
  (ii) INTEGRALITY giving FINITELY MANY discrepancies, (iii) SEPARATION
  AT POSITIVE TIME forcing the discrepancy set empty. That is a
  genuinely different type of step from anything in 246-255.

  Corpus dictionary:
    first trace        trace255 n k = suppCount251 (predInj249 n) (2(k+1))
    true support       suppCount251 primePred182 (2(k+1))   (>= trace, 255.E)
    residual discrepancy  disc256 n k = true support - trace255 n k
    V tensor V^dual    row197 (predInj249 n) k (k+1)  (atom197 needs q
    moment analogue        AND 2(k+1)-q; the self-pair contraction)

  KERNEL THEOREMS (general, 0 axiom, 0 sorry):
    256.A  sqSum_succ256
    256.B  nonzero_le_sqSum256 / finite_discrepancy256
           -- the corpus's INTEGRALITY form of divisor:few: a UNIFORM
              bound on every finite square-sum bounds the number of
              nonzero discrepancies by the same constant, for ANY
              finite test set (the trigonometric-polynomial step).
    256.C  ★ positive_time_separation256
           -- if the residual second moment is STABLE at positive time,
              every discrepancy vanishes thereafter (divisor:time).
    256.D  ★ eventual_trace_match256
           -- a POSITIVE unbounded conclusion: from stability of the
              residual moment, the coefficient first trace eventually
              equals the true prime support count at EVERY later k.
              The hypothesis contains NO Goldbach conclusion.
    256.E  second_moment_le_first_trace256
           -- row197 P k (k+1) <= suppCount251 P (2(k+1)), the lower
              side of the paper's e-squeeze, proved for ANY P.
    256.F  ★ self_pair_sufficiency256
           -- 0 < row197 (predInj249 n) k (k+1) => Carrier246
              primePred182 k, a forward sufficiency theorem whose
              premise is a finite decidable statement about the
              coefficient self-pair ONLY (cf. 255.F).

  FIRST-COMPUTE-THEN-PROVE. dr273/check.py: 184727 items, 0 intended
  refutations, 6 families.
    A  Residual second moment is UNBOUNDED in the corpus:
       n=2: S50=9962, S200=384587, S1000=32357698 (ratios 38.6, 84.1);
       n=2..8 all grow. So divisor:moment's finite bound corresponds
       EXACTLY to the missing independent input (241's pi 1/log type),
       and more precisely to the corpus analogue of first:remainder's
       "multiply by P_d to restore positivity" step.
    B  The integer finite-defect lemma holds on 280 synthetic sequences
       with C = 0,1,2,3,5,8,13: nonzero <= C, eventually zero.
    C  ★ P1 REFUTED (13th self-refutation): the self-pair count is NOT
       always <= 1. max = 2, first instance (n=2, k=58, row=2), also
       n=2,k=88 / k=103, n=3,n=5 reach 2. So the paper's e=1
       irreducibility does NOT transfer to the finite coefficient list;
       NO irreducibility theorem is claimed here.
    D  Self-pair sufficiency: 0 premise violations over n=2..8,
       k=2..3000; non-vacuous (e.g. n=2,k=6, self_pair=1).
    E  Discrepancy is NOT eventually zero (d256 2 999 = 297; tail
       900..999 all positive), while a constant relative model has
       discrepancy identically 0 => 256.D's premise is NOT a
       predicate-blind shape law, and is a genuine unproved input.

  CONSEQUENCE AND HONEST LIMIT. The original paper's upgrade mechanism
  was migrated to the corpus as three general kernel theorems plus a
  forward sufficiency theorem; this is a change of MECHANISM, not a
  necessary condition, barrier, equivalence, or conditional chain to
  Result2. 256.D's premise (residual-moment stability) is FALSE in the
  measured corpus range, so it is NOT smuggled in as proved. What is
  still missing is the corpus analogue of first:remainder's positivity
  restoration, not another inequality about pi. Result2 is NOT proved;
  NO impossibility theorem is claimed. The news report's caveat
  ("these proofs await further community checking") and history.md's
  October withdrawal / 42% formalization rate remain in force.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.CoefficientObject255
import GoldbachATG.PeriodicDecision254
import GoldbachATG.MultiplicativeGap251
import GoldbachATG.FiniteSupportNecessity250
import GoldbachATG.QuantitativeGap249
import GoldbachATG.Result2Frontier246
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.CoreAttack112

set_option maxRecDepth 100000

namespace GoldbachATG.ResidualMoment256

open GoldbachATG.CoefficientObject255
open GoldbachATG.PeriodicDecision254
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112

/- ===== 256.0 the residual second moment of the difference ===== -/

/-- Square-sum of the first K discrepancies (structural recursion,
    core Init only). This is the corpus form of divisor:moment. -/
def sqSum256 (d : Nat → Nat) : Nat → Nat
  | 0 => 0
  | K + 1 => sqSum256 d K + d K * d K

/-- Number of NONZERO discrepancies among k < K. The corpus form of
    "only finitely many b_t can be nonzero". -/
def nonzeroCount256 (d : Nat → Nat) : Nat → Nat
  | 0 => 0
  | K + 1 => nonzeroCount256 d K + (if d K = 0 then 0 else 1)

/-- Residual discrepancy between the TRUE prime support count and the
    coefficient section's first trace at window 2(k+1). 255.E (with
    2 <= n) makes the Nat subtraction exact. -/
def disc256 (n k : Nat) : Nat :=
  suppCount251 primePred182 (2 * (k + 1)) - trace255 n k

/-- 256.A. Successor equation, definitional. -/
theorem sqSum_succ256 (d : Nat → Nat) (K : Nat) :
    sqSum256 d (K + 1) = sqSum256 d K + d K * d K := rfl

theorem nonzeroCount_succ256 (d : Nat → Nat) (K : Nat) :
    nonzeroCount256 d (K + 1) =
      nonzeroCount256 d K + (if d K = 0 then 0 else 1) := rfl

/- ===== 256.1 256.B: INTEGRALITY => finitely many discrepancies ===== -/

/-- Each nonzero integer discrepancy costs at least ONE unit of the
    square-sum. Real induction; Nat.mul_le_mul avoids nonlinear omega. -/
theorem nonzero_le_sqSum256 (d : Nat → Nat) :
    ∀ K, nonzeroCount256 d K ≤ sqSum256 d K := by
  intro K
  induction K with
  | zero => simp [sqSum256, nonzeroCount256]
  | succ K ih =>
      rw [sqSum_succ256, nonzeroCount_succ256]
      by_cases h : d K = 0
      · simp [h]
        omega
      · simp [h]
        have h1 : 1 ≤ d K := by omega
        have hm : 1 ≤ d K * d K := by
          simpa using Nat.mul_le_mul h1 h1
        omega

/-- **★ 256.B (finite_discrepancy256; the INTEGRALITY form of
    divisor:few).** A UNIFORM bound on the residual second moment over
    EVERY finite test set bounds the number of nonzero discrepancies
    by the SAME constant, independently of the test set. This is the
    corpus analogue of "a trigonometric polynomial tests any finite
    set of frequencies at once, with a bound independent of the set;
    since b_t in Z, each nonzero term costs at least one". -/
theorem finite_discrepancy256 (d : Nat → Nat) (C : Nat)
    (hC : ∀ K, sqSum256 d K ≤ C) :
    ∀ L, nonzeroCount256 d L ≤ C := by
  intro L
  exact Nat.le_trans (nonzero_le_sqSum256 d L) (hC L)

/- ===== 256.2 256.C: SEPARATION AT POSITIVE TIME ===== -/

/-- **★ 256.C (positive_time_separation256; the corpus form of
    divisor:time).** If the residual second moment is STABLE from K
    onward — the positive-time densities have separated — then EVERY
    later discrepancy is zero. Constructive: the successor equation
    forces (d k)^2 = 0, and Nat.mul_pos excludes a positive d k.
    No by_contra, no classical logic, no Mathlib. -/
theorem positive_time_separation256 (d : Nat → Nat) (K : Nat)
    (hstab : ∀ k, K ≤ k → sqSum256 d (k + 1) = sqSum256 d k) :
    ∀ k, K ≤ k → d k = 0 := by
  intro k hk
  have h := hstab k hk
  rw [sqSum_succ256] at h
  have hz : d k * d k = 0 := by omega
  by_cases h0 : d k = 0
  · exact h0
  · have hp : 0 < d k := Nat.pos_of_ne_zero h0
    have hm : 0 < d k * d k := Nat.mul_pos hp hp
    omega

/- ===== 256.3 256.D: POSITIVE unbounded conclusion ===== -/

/-- Exactness of the residual discrepancy: first trace + discrepancy =
    the true prime support count. Uses 255.E (trace_density_lower255)
    and Nat.sub_add_cancel. -/
theorem disc_exact256 (n k : Nat) (hn : 2 ≤ n) :
    trace255 n k + disc256 n k =
      suppCount251 primePred182 (2 * (k + 1)) := by
  unfold disc256
  exact Nat.add_sub_of_le (trace_density_lower255 n k hn)

/-- **★ 256.D (eventual_trace_match256).** If the residual second
    moment of the discrepancy is stable from K on, then the
    coefficient first trace EQUALS the true prime support count at
    EVERY k >= K — a POSITIVE unbounded (forall k >= K) conclusion,
    obtained by the paper's integrality + positive-time separation,
    with NO Goldbach conclusion in the hypothesis. -/
theorem eventual_trace_match256 (n K : Nat) (hn : 2 ≤ n)
    (hstab : ∀ k, K ≤ k → sqSum256 (disc256 n) (k + 1) =
      sqSum256 (disc256 n) k) :
    ∀ k, K ≤ k →
      trace255 n k = suppCount251 primePred182 (2 * (k + 1)) := by
  intro k hk
  have hz := positive_time_separation256 (disc256 n) K hstab k hk
  have he := disc_exact256 n k hn
  omega

/- ===== 256.4 256.E: the lower side of the e-squeeze ===== -/

/-- row197 is at most suppCount251 on the same range: each atom is 0/1
    and atom = 1 forces P q = true (atom_one_spec250). Real induction. -/
theorem row_le_suppCount256 (P : Nat → Bool) :
    ∀ k Q, row197 P k Q ≤ suppCount251 P Q := by
  intro k Q
  induction Q with
  | zero => simp [row197, suppCount251]
  | succ Q ih =>
      rw [row197, suppCount_succ251]
      by_cases ha : atom197 P k (Q + 1) = 1
      · have hp := (atom_one_spec250 P k (Q + 1) ha).1
        simp [hp]
        omega
      · have h01 : atom197 P k (Q + 1) = 0 := by
          unfold atom197
          split
          · rename_i c
            have hv : atom197 P k (Q + 1) = 1 := by
              unfold atom197
              simp [c]
            exact False.elim (ha hv)
          · rfl
        rw [h01]
        have hstep := suppCount_step251 P Q
        omega

/-- **★ 256.E.** The self-pair (V tensor V^dual) moment is at most the
    first-trace count on the doubled window, for ANY predicate. This is
    the LOWER side of the paper's e-squeeze
    (e log <= log L_{pi x pi^v} <= 1 log), in corpus Nat arithmetic. -/
theorem second_moment_le_first_trace256 (P : Nat → Bool) (k : Nat) :
    row197 P k (k + 1) ≤ suppCount251 P (2 * (k + 1)) := by
  have h1 := row_le_suppCount256 P k (k + 1)
  have h2 := suppCount_mono251 P (k + 1) (2 * (k + 1)) (by omega)
  omega

/- ===== 256.5 256.F: self-pair SUFFICIENCY ===== -/

/-- **★ 256.F.** If the coefficient self-pair moment is POSITIVE at k,
    then the real prime predicate has a positive carrier at k. The
    premise is a finite decidable statement about the coefficient
    section only (via predInj249); no Goldbach conclusion in it.
    Carrier_mono246 + predInj_sub249 (249). -/
theorem self_pair_sufficiency256 (n k : Nat) (hn : 2 ≤ n)
    (h : 0 < row197 (predInj249 n) k (k + 1)) :
    Carrier246 primePred182 k := by
  exact carrier_mono246 (predInj249 n) primePred182
    (fun p hp => predInj_sub249 n p hn hp) k h

/- ===== 256.7 verdict (declared BEFORE the aggregate) ===== -/

def verdict256 : List String :=
  ["SOURCE READ: ORIGINAL LaTeX VII/paper.tex (871308 bytes, 20154 lines), guide.tex, READMEs of the arithmetic tensor curve series; not the news abstract",
   "thm:first [First traces]: first trace at all but finitely many degree-one places + one determinant test => unitary, irreducible, unique",
   "first:orthogonal: sum |tr U(z_v)|^2 q_v^{-sigma} = (sum d_tau^2) log 1/(sigma-1) + O(1); matching first traces => zero in the representation ring",
   "e-squeeze: e log <= log L^S_{pi x pi^v} <= 1 log => e = dim End V = 1 (irreducibility)",
   "first:remainder: 'Its sign is unknown. Multiplying the quotient by P_d restores positivity' => no zero in Re s > 1/2",
   "divisor:moment: residual second moment O(delta^{-1}); divisor:few: sum |b_t|^2 < infinity => ONLY FINITELY MANY b_t nonzero (trigonometric polynomial tests any finite set at once, integrality costs >= 1)",
   "divisor:time [Positive time]: signed divisor explicit formula, point masses vs continuous density, mean square => all b_t = 0 => Lambda_pi = Lambda(V,.)",
   "MIGRATION (245.F kills every f(W(P)); Paper VII never reads f(W)): residual second moment -> integrality -> separation at positive time -> finite defect upgraded to an UNBOUNDED conclusion",
   "256.B finite_discrepancy256 (integrality), 256.C positive_time_separation256, 256.D eventual_trace_match256 (POSITIVE forall k>=K), 256.E second_moment_le_first_trace256 (e-squeeze lower side), 256.F self_pair_sufficiency256",
   "dr273: 184727 items, 0 intended refutations, 6 families",
   "dr273 A: residual second moment UNBOUNDED (n=2: S50=9962, S200=384587, S1000=32357698) => 256.D's premise is a genuine MISSING independent input, the corpus analogue of first:remainder's positivity restoration, NOT smuggled in as proved",
   "dr273 C: P1 REFUTED (13th): self-pair max = 2 at (n=2,k=58), so the paper's e=1 irreducibility does NOT transfer; no irreducibility theorem claimed",
   "dr273 D: self-pair sufficiency 0 violations over n=2..8, k=2..3000, non-vacuous; E: discrepancy NOT eventually zero (d256 2 999 = 297) but a constant relative model gives 0, so the premise is not a shape law",
   "NOT a proof of Result2, NOT an equivalence, NOT a necessary condition, NOT a barrier, NOT a conditional chain; news caveat 'these proofs await further community checking' and history.md withdrawal / 42% formalization remain in force",
   "Result2 / Result1 remain OPEN"]

theorem verdict256_length : verdict256.length = 15 := by native_decide

/- ===== 256.6 finite certificates (dr273 computed first) ===== -/

def testSeq256 (k : Nat) : Nat := if k = 3 then 2 else 0

/-- **Certificate256** (native_decide): the integer finite-defect lemma
    on a concrete sequence, the separation theorem's successor shape,
    the e-squeeze lower bound, and a concrete self-pair instance.
    All values are small enough for the kernel; dr273's LARGE measured
    values (S50=9962, S1000=32357698, d256 2 999 = 297, max self-pair
    2 at (n=2,k=58)) are recorded in the verdict, not guessed here. -/
def Certificate256 : Prop :=
     sqSum256 testSeq256 5 = 4
  ∧  nonzeroCount256 testSeq256 5 = 1
  ∧  sqSum256 testSeq256 6 = 4
  ∧  row197 (predInj249 2) 6 7 = 1
  ∧  0 < row197 primePred182 6 7
  ∧  trace255 2 6 = 1
  ∧  verdict256.length = 15

instance : Decidable Certificate256 := by
  unfold Certificate256
  infer_instance

theorem certificate256 : Certificate256 := by
  native_decide

/- ===== 256.8 statement aggregate ===== -/

def Statement256 : Prop :=
  (∀ (d : Nat → Nat) (K : Nat),
     sqSum256 d (K + 1) = sqSum256 d K + d K * d K) ∧
  (∀ (d : Nat → Nat) (C : Nat), (∀ K, sqSum256 d K ≤ C) →
     ∀ L, nonzeroCount256 d L ≤ C) ∧
  (∀ (d : Nat → Nat) (K : Nat),
     (∀ k, K ≤ k → sqSum256 d (k + 1) = sqSum256 d k) →
       ∀ k, K ≤ k → d k = 0) ∧
  (∀ (n K : Nat), 2 ≤ n →
     (∀ k, K ≤ k → sqSum256 (disc256 n) (k + 1) =
       sqSum256 (disc256 n) k) →
       ∀ k, K ≤ k →
         trace255 n k = suppCount251 primePred182 (2 * (k + 1))) ∧
  (∀ (P : Nat → Bool) (k : Nat),
     row197 P k (k + 1) ≤ suppCount251 P (2 * (k + 1))) ∧
  (∀ (n k : Nat), 2 ≤ n → 0 < row197 (predInj249 n) k (k + 1) →
     Carrier246 primePred182 k) ∧
  Certificate256 ∧ verdict256.length = 15

theorem statement256 : Statement256 := by
  exact ⟨sqSum_succ256, finite_discrepancy256,
    positive_time_separation256, eventual_trace_match256,
    second_moment_le_first_trace256, self_pair_sufficiency256,
    certificate256, verdict256_length⟩

end GoldbachATG.ResidualMoment256
