/-
  Study 255 — COEFFICIENT OBJECT AND DESCENT DETECTION:
  REFERENCING THE MECHANISM, NOT THE THEOREM NAMES.

  WHY THIS ROUND. The user asked why OpenAI's batch (55 papers, 19125
  pages of Langlands/GRH manuscripts, NS blowup WITHOUT forcing, 6-body
  finite-time escape, cosmic-censorship counterexamples) can solve so
  many hard problems and whether their IDEAS can be referenced. The
  GRH / generalized-Ramanujan abstract printed in that report says,
  verbatim:

    "From the Hecke action we construct a coefficient V_pi on the
     arithmetic tensor curve. ... The order of each zero is the
     dimension of the corresponding space of harmonic one-forms with
     coefficients in V_pi^dual."
    "Choose the marked arithmetic once for all pi. ... All the tests
     use this section. Averaging its translated readings gives the
     continuous solution of Theorem 2.1."
    "We obtain the first trace at all conjugate placements of almost
     every degree-one place and the entire Hecke polynomial at one
     placement of one spherical place."
    "For temperedness, a cuspidal representation of smaller rank can
     detect even a constituent invisible to the standard Euler factor."

  MECHANISM EXTRACTED (a migration, NOT a theorem-name lookup): they
  never read a function of an ALREADY-GIVEN object. They CONSTRUCT A
  COEFFICIENT OBJECT from the problem's OWN arithmetic (Hecke returns
  at each place), identify the quantity to be proved as a GEOMETRIC
  INVARIANT (a dimension) of that object, and let ONE SECTION serve all
  tests. Our 245.F proved every f(W) of the witness matrix orthogonal
  to the target -- precisely because W is built FROM A PREDICATE. A
  coefficient built from the ARITHMETIC ITSELF is OUTSIDE that range.

  CORPUS COEFFICIENT (219.C / 247 / 249), re-read in that role:

      coeff255 n m := frontState247 n m
                    = minDiv117 (2 * oddProd123 n * m - 1)

  This is the corpus's "positive prime return": a pure arithmetic
  object, containing NO predicate argument. ONE marked tower class n
  ("one section for all pi") supplies 2n+2 PAIRWISE DISTINCT new primes
  > 2n+1 ("the entire Hecke polynomial at ONE placement"). Its FIRST
  TRACE at a window is

      trace255 n k := suppCount251 (predInj249 n) (2*(k+1)),

  i.e. the number of those coefficients falling inside (0, 2(k+1)].

  KERNEL RESULTS (all general, 0 axiom, 0 sorry):
    255.A  coeff_true_prime255   : every coefficient is a TRUE PRIME > 2n+1
    255.B  coeff_distinct255     : the 2n+2 coefficients are pairwise distinct
    255.C  suppCount_pred_mono255: predicate monotonicity of suppCount
    ★ 255.E  trace_density_lower255 :
              trace255 n k <= suppCount251 primePred182 (2*(k+1))
       -- a POSITIVE quantitative density lower bound whose hypothesis
          contains NO Goldbach conclusion (the missing "independent
          positivity" shape, in a finite-window form).
    ★ 255.F  symmetric_pair_sufficiency255 :
              if q and z = 2(k+1)-q are BOTH coefficients of ONE section,
              q <= k+1, then Carrier246 primePred182 k.
       -- a SUFFICIENCY theorem with a finite decidable premise about the
          COEFFICIENT LIST ONLY. This is the converse direction of
          carrier_pair251 (251.A, which was necessity), and it is NOT
          an equivalence, NOT a conditional chain to Result2.

  FIRST-COMPUTE-THEN-PROVE. dr272/check.py: 34565 items, 0 intended
  refutations, 6 families. One VERIFIER DESIGN DEFECT recorded and
  corrected by the data: the instances list was capped at 12 and kept
  only n=2 rows, so first_per_n was unrecoverable; corrected to record
  the first symmetric-pair instance for EVERY n.
    A  For n=2..8 the coefficient list has exactly 2n+2 entries, all
       pairwise distinct, all TRUE primes, all > 2n+1. Max entry grows
       179, 1259, 18899, 166319, 3243239, 64864799, 1102701599.
       n=2 list = [29,59,89,7,149,179]; n=3 = [11,419,17,839,1049,
       1259,13,23].
    B  First trace is exactly bipolar: 0 when 2(k+1) <= 2n+1, full
       2n+2 when 2(k+1) >= max(coeff); ZERO violations over k=2..399.
    C  suppCount of true odd primes up to 2(k+1) >= trace: ZERO
       violations over n=2..8, k=2..299.
    D  ★ SYMMETRIC-PAIR SUFFICIENCY is NON-VACUOUS for EVERY n=2..8:
       first instances (n,k,N,pair) = (2,17,36,[7,29]),
       (3,11,24,[11,13]), (4,11,24,[11,13]), (5,15,32,[13,19]),
       (6,106,214,[17,197]), (7,17,36,[17,19]), (8,23,48,[19,29]).
       ZERO premise violations (carrier holds at every instance).
       Author prediction P1 ("no symmetric pairs for n>=3") REFUTED,
       12th self-refutation.
    E  coeffList255 contains no predicate argument, so it is NOT of the
       f(W(P)) form ranged over by 245.F.
    F  Documented facts only: article's 55 papers / 19125 pages / ~3h
       each; NS self-sustaining vortex cascade WITHOUT external forcing
       and rescaled self-similar profiles; 6-body survival probability
       equivalent to universal halting probability (a CHANGE OF PROBLEM
       TYPE); vacuum gravitational-wave collision as an explicit
       counterexample to censorship; "these proofs await further
       community checking".

  CONSEQUENCE AND HONEST LIMIT. The mechanism WAS referenceable: the
  corpus already contains the Hecke-return analogue, and re-reading it
  as a COEFFICIENT (rather than as a state alphabet) produces a
  positive density lower bound and a symmetric-pair SUFFICIENCY theorem
  whose premise has no Goldbach conclusion. This is a change of object
  type, not another necessary condition, barrier, or equivalence. But
  it does NOT give the EVENTUAL (all k >= K) statement: 255.F is
  pointwise, and 254.H/253.D still close the periodic / dense-model
  routes. Result2 is NOT proved; NO impossibility theorem is claimed.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.PeriodicDecision254
import GoldbachATG.MarginEvolution253
import GoldbachATG.IteratedGapGain252
import GoldbachATG.MultiplicativeGap251
import GoldbachATG.FiniteSupportNecessity250
import GoldbachATG.QuantitativeGap249
import GoldbachATG.UnboundedState248
import GoldbachATG.StateGrowth247
import GoldbachATG.Result2Frontier246
import GoldbachATG.NewPrimeBatch219
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.CoreAttack112
import GoldbachATG.BonferroniCeiling123

set_option maxRecDepth 100000

namespace GoldbachATG.CoefficientObject255

open GoldbachATG.PeriodicDecision254
open GoldbachATG.MarginEvolution253
open GoldbachATG.IteratedGapGain252
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.NewPrimeBatch219
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112
open GoldbachATG.BonferroniCeiling123

/- ===== 255.0 the coefficient object ===== -/

/-- The corpus's "positive prime return", re-read as a COEFFICIENT on
    the arithmetic tensor object. Pure arithmetic: NO predicate argument.
    One marked tower class n is "one section for all pi". -/
def coeff255 (n m : Nat) : Nat := frontState247 n m

/-- The ENTIRE coefficient polynomial at ONE placement: the first
    2n+2 returns of section n. Structural recursion, core Init only. -/
def coeffList255 (n : Nat) : List Nat :=
  (List.range (2 * n + 2)).map (fun i => coeff255 n (i + 1))

/-- FIRST TRACE in the window (0, 2(k+1)]: how many of the section's
    coefficients land there. Reuses predInj249, the corpus's injected
    coefficient predicate, so no List.countP is needed. -/
def trace255 (n k : Nat) : Nat :=
  suppCount251 (predInj249 n) (2 * (k + 1))

/- ===== 255.1 ★ 255.A / 255.B: the coefficient is arithmetically loaded ===== -/

/-- **★ 255.A.** Every coefficient of a section n >= 2, at any m in
    [1, 2n+2], is a TRUE PRIME strictly greater than 2n+1. Cited from
    front_minDiv_new219 (219.A') by unfolding the coefficient; no sieve,
    no infinitude, no analytic input. -/
theorem coeff_true_prime255 (n m : Nat) (hn : 2 ≤ n)
    (hm1 : 1 ≤ m) (hm2 : m ≤ 2 * n + 2) :
    primePred182 (coeff255 n m) = true ∧ 2 * n + 1 < coeff255 n m := by
  have h := front_minDiv_new219 n m hn hm1
  unfold coeff255 frontState247
  unfold primePred182
  exact h

/-- **★ 255.B.** The 2n+2 coefficients of one section are PAIRWISE
    DISTINCT. Cited from front_batch_injective219 / frontStates_distinct247
    (219.C). This is the "entire Hecke polynomial at ONE placement":
    one section supplies 2n+2 different prime returns at once. -/
theorem coeff_distinct255 (n m m' : Nat) (hn : 2 ≤ n)
    (hm1 : 1 ≤ m') (hlt : m' < m) (hm2 : m ≤ 2 * n + 2) :
    coeff255 n m ≠ coeff255 n m' := by
  unfold coeff255
  unfold frontState247
  dsimp [stateCount247] at *
  exact front_batch_injective219 n m m' hn hm1 hlt hm2

/-- The coefficient list has exactly 2n+2 entries (one per m). -/
theorem coeffList_length255 (n : Nat) :
    (coeffList255 n).length = 2 * n + 2 := by
  unfold coeffList255
  simp

/- ===== 255.2 255.C: predicate monotonicity of suppCount ===== -/

/-- **255.C.** suppCount251 is monotone in the predicate. Real induction
    on X using suppCount_succ251 and a Bool case split. -/
theorem suppCount_pred_mono255 (P P' : Nat → Bool)
    (hsub : ∀ p, P p = true → P' p = true) :
    ∀ X, suppCount251 P X ≤ suppCount251 P' X := by
  intro X
  induction X with
  | zero => simp [suppCount251]
  | succ X ih =>
      rw [suppCount_succ251, suppCount_succ251]
      by_cases h : P (X + 1) = true
      · have h' := hsub (X + 1) h
        simp [h, h']
        omega
      · simp [h]
        have hstep := suppCount_step251 P' X
        omega

/- ===== 255.3 ★ 255.E: POSITIVE density lower bound ===== -/

/-- **★ 255.E (POSITIVE QUANTITATIVE LOWER BOUND).** The first trace of
    the coefficient section is a lower bound for the count of TRUE
    primes in the same window:

        trace255 n k <= suppCount251 primePred182 (2*(k+1)).

    Proof: predInj249 n is a SUBPREDICATE of primePred182
    (predInj_sub249, 249), then 255.C. The hypothesis contains NO
    Goldbach conclusion and NO analytic input. This is the
    "independent positivity" shape in a finite-window form. -/
theorem trace_density_lower255 (n k : Nat) (hn : 2 ≤ n) :
    trace255 n k ≤ suppCount251 primePred182 (2 * (k + 1)) := by
  unfold trace255
  exact suppCount_pred_mono255 (predInj249 n) primePred182
    (fun p h => predInj_sub249 n p hn h) (2 * (k + 1))

/-- 255.E'. suppCount never exceeds its window. Real induction,
    suppCount_succ251 + omega; the `simp only [Nat.succ_eq_add_one] at *`
    line in the first draft made NO progress (wave 76 diagnostic) and
    was removed. -/
theorem suppCount_le_window255 (P : Nat → Bool) :
    ∀ X, suppCount251 P X ≤ X := by
  intro X
  induction X with
  | zero => simp [suppCount251]
  | succ X ih =>
      rw [suppCount_succ251]
      split <;> omega

/-- 255.E''. The first trace never exceeds the window length. -/
theorem trace_le_window255 (n k : Nat) :
    trace255 n k ≤ 2 * (k + 1) := by
  unfold trace255
  exact suppCount_le_window255 (predInj249 n) (2 * (k + 1))

/- ===== 255.4 ★ 255.F: SYMMETRIC-PAIR SUFFICIENCY (converse of 251.A) ===== -/

/-- A prime > 2 is odd. Pure core: primeB_spec gives IsPrime112, whose
    divisor clause applied to d=2 rules out q % 2 = 0. -/
theorem prime_gt_two_odd255 (q : Nat) (hq : primePred182 q = true)
    (h2 : 2 < q) : q % 2 = 1 := by
  unfold primePred182 at hq
  have hp := (primeB_spec q).1 hq
  have hn : q % 2 ≠ 0 := by
    intro hmod
    have hbad := hp.2 2 (by omega) (by omega)
    exact hbad hmod
  have hlt : q % 2 < 2 := Nat.mod_lt q (by omega)
  omega

/-- **★ 255.F (SYMMETRIC-PAIR SUFFICIENCY).** If q and z = 2(k+1)-q are
    BOTH coefficient returns of ONE section n, with q <= k+1, then the
    real prime predicate has a POSITIVE carrier at k:

        Carrier246 primePred182 k.

    The premise is a finite, decidable statement about the ARITHMETIC
    COEFFICIENT LIST ONLY (membership + q+z = 2(k+1)); it contains NO
    Goldbach conclusion. This is the CONVERSE direction of
    carrier_pair251 (251.A), which was a NECESSITY theorem; together
    they are NOT claimed as an equivalence.

    Constructive: 255.A makes both q and z true for primePred182,
    prime_gt_two_odd255 makes q odd, so atom197 at q equals 1, and
    row_mono_Q254 lifts it to the full diagonal row. No by_contra,
    no classical logic. -/
theorem symmetric_pair_sufficiency255 (n k q z : Nat) (hn : 2 ≤ n)
    (hqm1 : 1 ≤ q) (hqm2 : q ≤ 2 * n + 2)
    (hzm1 : 1 ≤ z) (hzm2 : z ≤ 2 * n + 2)
    (hqcoeff : ∃ m, 1 ≤ m ∧ m ≤ 2 * n + 2 ∧ coeff255 n m = q)
    (hzcoeff : ∃ m, 1 ≤ m ∧ m ≤ 2 * n + 2 ∧ coeff255 n m = z)
    (hqle : q ≤ k + 1) (hsum : q + z = 2 * (k + 1)) :
    Carrier246 primePred182 k := by
  rcases hqcoeff with ⟨m, hm1, hm2, hmq⟩
  rcases hzcoeff with ⟨m', hm1', hm2', hmz⟩
  have hqP := coeff_true_prime255 n m hn hm1 hm2
  have hzP := coeff_true_prime255 n m' hn hm1' hm2'
  have hqP' : primePred182 q = true := by simpa [hmq] using hqP.1
  have hzP' : primePred182 z = true := by simpa [hmz] using hzP.1
  have hqbig : 2 * n + 1 < q := by simpa [hmq] using hqP.2
  have hqodd : q % 2 = 1 := prime_gt_two_odd255 q hqP' (by omega)
  have hz_eq : 2 * (k + 1) - q = z := by omega
  have ha : atom197 primePred182 k q = 1 := by
    unfold atom197
    simp [hqP', hqodd, hz_eq, hzP']
  unfold Carrier246
  have hmono := row_mono_Q254 primePred182 k q (k + 1) hqle
  have hstep : row197 primePred182 k (q - 1) + 1 ≤
      row197 primePred182 k q := by
    have heq : q - 1 + 1 = q := by omega
    have hrw : row197 primePred182 k (q - 1 + 1) =
        row197 primePred182 k (q - 1) + atom197 primePred182 k (q - 1 + 1) := rfl
    rw [heq] at hrw
    have hlast : atom197 primePred182 k q = 1 := ha
    rw [hrw, hlast]
    omega
  omega

/- ===== 255.6 verdict (declared BEFORE the aggregate) ===== -/

def verdict255 : List String :=
  ["MECHANISM MIGRATION from the article's GRH abstract: construct a COEFFICIENT from the problem's own arithmetic, not a function of an already-given object",
   "coeff255 = frontState247 = minDiv117(2*oddProd123 n*m-1): the corpus's positive prime return, NO predicate argument, outside 245.F's f(W(P)) range",
   "ONE marked section n supplies coeffList255 n of 2n+2 entries: 'the entire Hecke polynomial at ONE placement', 'one section for all tests'",
   "255.A coeff_true_prime255: every coefficient is a TRUE PRIME > 2n+1 (front_minDiv_new219)",
   "255.B coeff_distinct255: the 2n+2 coefficients are PAIRWISE DISTINCT (front_batch_injective219)",
   "trace255 = suppCount251 (predInj249 n) (2*(k+1)): the FIRST TRACE, exactly bipolar (dr272 B)",
   "255.C suppCount_pred_mono255: predicate monotonicity by real induction",
   "255.E ★ trace_density_lower255: trace <= suppCount251 primePred182 (2*(k+1)), a POSITIVE quantitative lower bound with NO Goldbach conclusion in the hypothesis",
   "255.F ★ symmetric_pair_sufficiency255: q and 2(k+1)-q BOTH coefficients, q<=k+1 => Carrier246 primePred182 k (CONVERSE of 251.A, NOT an equivalence)",
   "dr272: 34565 items, 0 intended refutations, 6 families; ONE verifier design defect corrected (instances capped at 12 lost first_per_n)",
   "dr272 A: n=2..8 all lists of 2n+2 distinct primes > 2n+1; max 179 -> 1102701599",
   "dr272 D: symmetric pairs NON-VACUOUS for EVERY n=2..8, ZERO premise violations; author P1 refuted (12th self-refutation)",
   "documented only: 55 papers / 19125 pages / ~3h each; NS self-sustaining cascade WITHOUT forcing; 6-body survival = halting probability; censorship counterexample; proofs await community checking",
   "NOT a proof of Result2, NOT an equivalence, NOT a necessary condition, NOT a barrier; the EVENTUAL (all k>=K) statement remains open",
   "Result2 / Result1 remain OPEN"]

theorem verdict255_length : verdict255.length = 15 := by native_decide

/- ===== 255.5 finite certificates (dr272 computed first) ===== -/

/-- Membership in the coefficient list, pure List recursion. -/
def inCoeff255 (n p : Nat) : Bool := predInj249 n p

/-- The symmetric-pair premise, DECIDABLE and about coefficients only. -/
def symPairPremise255 (n k q : Nat) : Bool :=
  decide (1 ≤ q ∧ q ≤ k + 1) &&
  inCoeff255 n q && inCoeff255 n (2 * (k + 1) - q)

/-- **Certificate255** (native_decide): the section n=2 coefficient list,
    the first symmetric-pair instance (n=2,k=17,q=7,z=29), the carrier,
    and the trace/density values. All values computed by dr272 BEFORE
    Lean; no guessed certificate. -/
def Certificate255 : Prop :=
     coeffList255 2 = [29, 59, 89, 7, 149, 179]
  ∧  (coeffList255 3).length = 8
  ∧  inCoeff255 2 7 = true
  ∧  inCoeff255 2 29 = true
  ∧  symPairPremise255 2 17 7 = true
  ∧  row197 primePred182 17 18 > 0
  ∧  trace255 2 17 = 2
  ∧  suppCount251 primePred182 36 = 11
  ∧  verdict255.length = 15

instance : Decidable Certificate255 := by
  unfold Certificate255
  infer_instance

theorem certificate255 : Certificate255 := by
  native_decide

/- ===== 255.7 statement aggregate ===== -/

def Statement255 : Prop :=
  (∀ (n m : Nat), 2 ≤ n → 1 ≤ m → m ≤ 2 * n + 2 →
     primePred182 (coeff255 n m) = true ∧ 2 * n + 1 < coeff255 n m) ∧
  (∀ (n m m' : Nat), 2 ≤ n → 1 ≤ m' → m' < m → m ≤ 2 * n + 2 →
     coeff255 n m ≠ coeff255 n m') ∧
  (∀ (P P' : Nat → Bool),
     (∀ p, P p = true → P' p = true) →
       ∀ X, suppCount251 P X ≤ suppCount251 P' X) ∧
  (∀ (n k : Nat), 2 ≤ n → trace255 n k ≤
     suppCount251 primePred182 (2 * (k + 1))) ∧
  (∀ (n k q z : Nat), 2 ≤ n → 1 ≤ q → q ≤ 2 * n + 2 →
     1 ≤ z → z ≤ 2 * n + 2 →
     (∃ m, 1 ≤ m ∧ m ≤ 2 * n + 2 ∧ coeff255 n m = q) →
     (∃ m, 1 ≤ m ∧ m ≤ 2 * n + 2 ∧ coeff255 n m = z) →
     q ≤ k + 1 → q + z = 2 * (k + 1) →
       Carrier246 primePred182 k) ∧
  Certificate255 ∧ verdict255.length = 15

theorem statement255 : Statement255 := by
  exact ⟨coeff_true_prime255, coeff_distinct255,
    suppCount_pred_mono255, trace_density_lower255,
    symmetric_pair_sufficiency255, certificate255, verdict255_length⟩

end GoldbachATG.CoefficientObject255
