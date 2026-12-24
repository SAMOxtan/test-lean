/-
  PrimeDensity117.lean — Deep Study 117.

  NOT a new method name and NOT an execution of Study 116 section 7.
  Study 116 located the remaining analytic input as a pi-type LOWER bound
  on `diagSum116`, and section 7 suggested proving "an arbitrarily low
  but real growth rate" from computable facts. Executing that suggestion
  mechanically would be the固化思维 the user warned against, and would
  also leave the question "what strength is actually needed?" open.

  This round changes the KIND of proof object a third time: it builds
  REAL prime-number theory inside core Lean (no Mathlib), and proves a
  DEFINITIVE quantitative incompatibility theorem.

  Sources (dr117/fine_reading.md): only the user's local papers.
  ATG如何用于ERH.md:73-75 (the LOWER bound is powered by the NEGATION of
  the target via Prop 3.4, the explicit formula and Gauss convolution --
  an INDEPENDENT theorem about the distribution of primes); :77-90
  (two opposite bounds on one object); ATG与强哥德巴赫猜想_搭桥深度分析.md:63
  (the target is a POSITIVE LOWER bound), :347 方向性缺口;
  哥德巴赫结果2_完整论文.md:343 (algebraic projector, so `r` is
  definitional and `rC` is a REAL counter); atg_fulltext.txt:4065
  (analytic non-existence NOT formalised here).

  ===== THE OBJECTS =====
  `piCount117 k := #{p < k : CoreAttack112.primeB p = true}` is the
  CLASSICAL prime-counting function over the corpus's real primality
  predicate (fully qualified: Study 116's CI proved there are TWO
  `primeB` names). `step117` is its increment.

  ===== THEOREM 117.A (index-doubling identity) =====
  `diagSum_eq_pi117 : diagSum116 N = piCount117 (N / 2 + 1)`.
  Real induction; omega's nat div/mod-by-2 preprocessing was CI-verified
  in Study 116 (`half_self_sub116`) and is used, NOT assumed, here.
  This IDENTIFIES Study 116's pi-type object with classical pi.

  ===== THEOREM 117.B (prime density upper bound) =====
  `primeB_even_false117 : 2 <= k -> primeB (2*k) = false`,
  `piCount117_le_half117 : 2 * piCount117 k <= k + 3`,
  `diagSum_quarter117 : 4 * diagSum116 N <= N + 8`.
  Real inductions and parity-divisibility. Hence Study 116's
  sharpening removes AT MOST about a quarter of the trivial bound:
  `sharpening_ceiling117 : 3 * N <= 4 * (N + 1 - diagSum116 N) + 12`.

  ===== THEOREM 117.C (Euclid, unconditional effective pi LOWER bound) =====
  `fac117`, `dvd_fac117`, `scan117`/`minDiv117` (bounded LEAST-divisor
  search, scanning UPWARD), `newPrime117 : 1 <= n -> ∃ p, n < p ∧
  primeB p = true ∧ p <= fac117 n + 1` -- a genuine
  NEW-PRIME-ABOVE-THRESHOLD theorem, proved from the factorial
  construction + minimal divisor + witness algebra
  (`Nat.mul_sub_left_distrib`, `Nat.mul_assoc`, `Nat.le_of_dvd`,
  `Nat.dvd_iff_mod_eq_zero`). Then
  `euclidRate117 : k+1 <= piCount117 (euclidBound117 k + 1)` is the
  corpus's FIRST unconditional effective lower bound on the located
  pi-type object, obtained by a real Euclid chain.

  ===== THEOREM 117.D (the definitive quantitative gap, HEADLINE) =====
  Let `DensityReq117 f a := ∀ B, f B + 1 - diagSum116 (f B) < a * B`
  be exactly the ERH incompatibility condition (`hs` of 116.H).
  `density_req_linear117` proves it FORCES `3 * f B <= 4 * (a * B)`:
  f must grow at most linearly and pi must have near-maximal density.
  `euclid_rate_cannot_certify117` proves the Euclid chain CANNOT
  inhabit it: `¬ DensityReq117 euclidBound117 a` for every a, by
  `euclidBound117_ge_pow117` (exponential growth) and
  `pow_ge_sq_shift117` (2^k >= k^2 for k >= 4), taking B = 4a+8.
  So the located gap is NOT "some weak effective rate"; it is a
  positive-density prime-distribution lower bound that the corpus's
  only constructive prime-existence theorem provably cannot supply.

  `Frontier117` packs the identity, the density bound, Euclid's rate,
  the linear ceiling and the incompatibility theorem.

  HONESTY. All objects are Nat/Bool over the corpus's REAL `primeB`;
  no Bool model of a formula is introduced. But this is NOT ATG
  Theorem 16.7, NOT (T8), NOT holomorphic rigidity, NOT the analytic
  prime theorem, and NOT a proof of Result2. The Iff
  `Result2 <-> StableExc115` is retained, not repeated; `excCount115`
  beyond the verified head remains exactly as open as the conjecture.
  Result2 and Result1 remain OPEN; the conjecture is NOT refuted --
  the aim is its proof.
  Core Lean only: structural recursion, induction, omega, Bool/%
  reflection with names taken from GREEN corpus files, native_decide
  on concrete closed data. No new axioms, no sorry, no
  Classical.choice, no Mathlib, no by_contra, no fin_cases.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.Progress

namespace GoldbachATG.PrimeDensity117

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.Progress

/- ===== 117.1 The classical prime-counting function ===== -/

/-- Fully qualified: `Basic.primeB` and `CoreAttack112.primeB` are TWO
    different definitions (Study 116 CI fix 1); `diag113` and `rC` use
    the CoreAttack112 one, and Study 113 proved the scanners agree. -/
def step117 (k : Nat) : Nat :=
  if CoreAttack112.primeB k = true then 1 else 0

def piCount117 : Nat -> Nat
  | 0 => 0
  | k + 1 => piCount117 k + step117 k

theorem step117_le_one117 (k : Nat) : step117 k ≤ 1 := by
  unfold step117
  split <;> omega

theorem piCount117_succ117 (k : Nat) :
    piCount117 (k + 1) = piCount117 k + step117 k := rfl

theorem piCount117_le_self117 (k : Nat) : piCount117 k ≤ k := by
  induction k with
  | zero => simp [piCount117]
  | succ k ih =>
      change piCount117 k + step117 k ≤ k + 1
      have hs := step117_le_one117 k
      omega

theorem piCount117_mono117 (N k : Nat) :
    piCount117 N ≤ piCount117 (N + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
      have hstep : piCount117 (N + k) ≤ piCount117 (N + k + 1) := by
        change piCount117 (N + k) ≤ piCount117 (N + k) + step117 (N + k)
        omega
      have hsucc : N + (k + 1) = N + k + 1 := by omega
      rw [hsucc]
      omega

theorem piCount117_step_true117 (p : Nat)
    (hp : CoreAttack112.primeB p = true) :
    piCount117 (p + 1) = piCount117 p + 1 := by
  change piCount117 p + step117 p = piCount117 p + 1
  unfold step117
  simp [hp]

/- ===== 117.2 THEOREM 117.A: the index-doubling identity ===== -/

/-- `diagSum116 N` counts primes p with 2p <= N, i.e. p < N/2+1.
    Real induction; omega's div/mod-by-2 preprocessing is used (it was
    CI-verified in Study 116's `half_self_sub116`). -/
theorem diagSum_eq_pi117 (N : Nat) :
    diagSum116 N = piCount117 (N / 2 + 1) := by
  induction N with
  | zero => native_decide
  | succ N ih =>
      change diagSum116 N + diag113 (N + 1) = piCount117 ((N + 1) / 2 + 1)
      rw [ih]
      by_cases hpar : (N + 1) % 2 = 0
      · have hdiv : (N + 1) / 2 = N / 2 + 1 := by omega
        have hdiag : diag113 (N + 1) = step117 (N / 2 + 1) := by
          unfold diag113
          split
          · rename_i hc
            unfold step117
            have hb : CoreAttack112.primeB (N / 2 + 1) = true := by
              simpa [hdiv] using hc.2
            simp [hb]
          · rename_i hc
            have hb : CoreAttack112.primeB (N / 2 + 1) ≠ true := by
              intro hbt
              apply hc
              refine ⟨hpar, ?_⟩
              simpa [hdiv] using hbt
            simp [step117, hb]
        rw [hdiag, hdiv]
        change piCount117 (N / 2 + 1) + step117 (N / 2 + 1) =
          piCount117 ((N / 2 + 1) + 1)
        rw [piCount117_succ117 (N / 2 + 1)]
      · have hdiv : (N + 1) / 2 = N / 2 := by omega
        have hdiag : diag113 (N + 1) = 0 := by
          unfold diag113
          split
          · rename_i hc
            exfalso
            exact hpar hc.1
          · rfl
        rw [hdiag, hdiv]
        omega

/- ===== 117.3 THEOREM 117.B: prime-density upper bounds ===== -/

/-- An even number >= 4 is not prime: the witness divisor is 2,
    and `primeB_spec` unfolds exactly to `2 <= p ∧ ∀ d<p, p % d ≠ 0`. -/
theorem primeB_even_false117 (k : Nat) (hk : 2 ≤ k) :
    CoreAttack112.primeB (2 * k) = false := by
  by_cases h : CoreAttack112.primeB (2 * k) = true
  · exfalso
    have hp := (CoreAttack112.primeB_spec (2 * k)).1 h
    rcases hp with ⟨hp2, hnodiv⟩
    have hmod : (2 * k) % 2 = 0 := by omega
    exact (hnodiv 2 (by omega) (by omega)) hmod
  · cases hb : CoreAttack112.primeB (2 * k) with
    | false => rfl
    | true => exact False.elim (h hb)

theorem step117_even_zero117 (k : Nat) (hk : 2 ≤ k) :
    step117 (2 * k) = 0 := by
  unfold step117
  simp [primeB_even_false117 k hk]

/-- `piCount117 (2*m) <= m+1`: at most one prime per pair (2m,2m+1),
    with the even entry killed except at 2m = 2. -/
theorem piCount117_even_le117 (m : Nat) : piCount117 (2 * m) ≤ m + 1 := by
  induction m with
  | zero => native_decide
  | succ m ih =>
      by_cases hm0 : m = 0
      · subst m
        native_decide
      by_cases hm1 : m = 1
      · subst m
        native_decide
      have hm2 : 2 ≤ m := by omega
      have hs0 : step117 (2 * m) = 0 := step117_even_zero117 m hm2
      have hs1 : step117 (2 * m + 1) ≤ 1 := step117_le_one117 (2 * m + 1)
      have heq : piCount117 (2 * (m + 1)) =
          (piCount117 (2 * m) + step117 (2 * m)) + step117 (2 * m + 1) := by
        rfl
      rw [heq, hs0]
      omega

/-- **THEOREM 117.B.** A genuine prime-density upper bound. -/
theorem piCount117_le_half117 (k : Nat) : 2 * piCount117 k ≤ k + 3 := by
  by_cases hpar : k % 2 = 0
  · have hdiv : k = 2 * (k / 2) := by omega
    rw [hdiv]
    have h := piCount117_even_le117 (k / 2)
    omega
  · have hdiv : k = 2 * (k / 2) + 1 := by omega
    rw [hdiv]
    have h := piCount117_even_le117 (k / 2)
    have hs := step117_le_one117 (2 * (k / 2))
    change 2 * (piCount117 (2 * (k / 2)) + step117 (2 * (k / 2))) ≤
      2 * (k / 2) + 1 + 3
    omega

/-- Study 116's pi-type object is at most about N/4. -/
theorem diagSum_quarter117 (N : Nat) : 4 * diagSum116 N ≤ N + 8 := by
  rw [diagSum_eq_pi117]
  have h := piCount117_le_half117 (N / 2 + 1)
  omega

/-- **Meta-quantitative theorem.** Study 116's arithmetic decomposition
    can remove AT MOST a quarter of the trivial upper bound `N+1`. -/
theorem sharpening_ceiling117 (N : Nat) :
    3 * N ≤ 4 * (N + 1 - diagSum116 N) + 12 := by
  have h1 := diagSum_quarter117 N
  have h2 := excCount_add_diag_le116 N
  omega

/- ===== 117.4 THEOREM 117.C: Euclid's new prime and effective rate ===== -/

def fac117 : Nat -> Nat
  | 0 => 1
  | n + 1 => fac117 n * (n + 1)

theorem fac117_pos117 (n : Nat) : 1 ≤ fac117 n := by
  induction n with
  | zero => simp [fac117]
  | succ n ih =>
      change 1 ≤ fac117 n * (n + 1)
      exact Nat.mul_pos (by omega) (by omega)

theorem fac117_le_add117 (n k : Nat) : fac117 n ≤ fac117 (n + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
      have hs : n + (k + 1) = n + k + 1 := by omega
      rw [hs]
      change fac117 n ≤ fac117 (n + k) * (n + k + 1)
      have hstep : fac117 (n + k) ≤ fac117 (n + k) * (n + k + 1) := by
        simpa using
          (Nat.mul_le_mul_left (fac117 (n + k)) (show 1 ≤ n + k + 1 by omega))
      exact Nat.le_trans ih hstep

theorem fac117_ge_two117 (m : Nat) (hm : 2 ≤ m) : 2 ≤ fac117 m := by
  have h := fac117_le_add117 2 (m - 2)
  have he : 2 + (m - 2) = m := by omega
  rw [he] at h
  have h2 : fac117 2 = 2 := by native_decide
  omega

theorem fac117_ge_self117 (n : Nat) : n ≤ fac117 n := by
  by_cases hn : n = 0
  · subst n
    simp [fac117]
  · have hpos := fac117_pos117 (n - 1)
    have he : n = (n - 1) + 1 := by omega
    rw [he]
    change (n - 1) + 1 ≤ fac117 (n - 1) * ((n - 1) + 1)
    have hm : 1 * ((n - 1) + 1) ≤ fac117 (n - 1) * ((n - 1) + 1) :=
      Nat.mul_le_mul_right ((n - 1) + 1) (by omega)
    omega

theorem fac117_ge_two_mul117 (n : Nat) (hn : 3 ≤ n) :
    2 * n ≤ fac117 n := by
  have hge := fac117_ge_two117 (n - 1) (by omega)
  have he : n = (n - 1) + 1 := by omega
  rw [he]
  change 2 * ((n - 1) + 1) ≤ fac117 (n - 1) * ((n - 1) + 1)
  exact Nat.mul_le_mul_right ((n - 1) + 1) hge

/-- Every d in [2,n] divides n!. Real induction with witness algebra. -/
theorem dvd_fac117 (n d : Nat) (hd2 : 2 ≤ d) (hdn : d ≤ n) :
    d ∣ fac117 n := by
  induction n generalizing d with
  | zero => omega
  | succ n ih =>
      by_cases hle : d ≤ n
      · rcases ih d hd2 hle with ⟨w, hw⟩
        refine ⟨w * (n + 1), ?_⟩
        change fac117 n * (n + 1) = d * (w * (n + 1))
        rw [hw, Nat.mul_assoc]
      · have hde : d = n + 1 := by omega
        refine ⟨fac117 n, ?_⟩
        change fac117 n * (n + 1) = d * fac117 n
        rw [hde, Nat.mul_comm]

/- Bounded LEAST-divisor search, scanning UPWARD.
   `scan117 m f` examines d = 2, 3, ..., f+2 and returns the LEAST d
   with `m % d = 0`, or 0 if there is none. Structural recursion on
   the fuel, so every lemma below is a genuine induction. -/
def scan117 (m : Nat) : Nat -> Nat
  | 0 => if m % 2 = 0 then 2 else 0
  | f + 1 =>
      if scan117 m f = 0 then
        (if m % (f + 3) = 0 then f + 3 else 0)
      else scan117 m f

theorem scan117_spec117 (m f : Nat) :
    scan117 m f = 0 ∨
    (2 ≤ scan117 m f ∧ scan117 m f ≤ f + 2 ∧ m % (scan117 m f) = 0) := by
  induction f with
  | zero =>
      by_cases h : m % 2 = 0
      · right
        have hs : scan117 m 0 = 2 := by simp [scan117, h]
        rw [hs]
        exact ⟨by omega, by omega, h⟩
      · left
        simp [scan117, h]
  | succ f ih =>
      by_cases hin : scan117 m f = 0
      · by_cases hnew : m % (f + 3) = 0
        · right
          have hs : scan117 m (f + 1) = f + 3 := by
            simp [scan117, hin, hnew]
          rw [hs]
          exact ⟨by omega, by omega, hnew⟩
        · left
          simp [scan117, hin, hnew]
      · rcases ih with hz | hp
        · omega
        · right
          have hs : scan117 m (f + 1) = scan117 m f := by
            simp [scan117, hin]
          rw [hs]
          rcases hp with ⟨h2, hle, hd⟩
          exact ⟨h2, by omega, hd⟩

theorem scan117_zero_spec117 (m f e : Nat) (he2 : 2 ≤ e) (hef : e ≤ f + 2)
    (hzero : scan117 m f = 0) (hdiv : m % e = 0) : False := by
  induction f generalizing e with
  | zero =>
      have he : e = 2 := by omega
      subst e
      by_cases h : m % 2 = 0
      · have hs : scan117 m 0 = 2 := by simp [scan117, h]
        omega
      · exact h hdiv
  | succ f ih =>
      by_cases hin : scan117 m f = 0
      · have hnew : m % (f + 3) = 0 → False := by
          by_cases h : m % (f + 3) = 0
          · have hs : scan117 m (f + 1) = f + 3 := by
              simp [scan117, hin, h]
            omega
          · exact h
        by_cases hele : e ≤ f + 2
        · exact ih e he2 hele hin hdiv
        · have he : e = f + 3 := by omega
          subst e
          exact hnew hdiv
      · have hs : scan117 m (f + 1) = scan117 m f := by
          simp [scan117, hin]
        omega

theorem scan117_least117 (m f d e : Nat) (hs : scan117 m f = d)
    (hd2 : 2 ≤ d) (he2 : 2 ≤ e) (helt : e < d)
    (hdiv : m % e = 0) : False := by
  induction f generalizing d e with
  | zero =>
      by_cases h : m % 2 = 0
      · have hs0 : scan117 m 0 = 2 := by simp [scan117, h]
        omega
      · have hs0 : scan117 m 0 = 0 := by simp [scan117, h]
        omega
  | succ f ih =>
      by_cases hin : scan117 m f = 0
      · by_cases hnew : m % (f + 3) = 0
        · have hsd : d = f + 3 := by
            have hs' : scan117 m (f + 1) = f + 3 := by
              simp [scan117, hin, hnew]
            omega
          subst d
          exact scan117_zero_spec117 m f e he2 (by omega) hin hdiv
        · have hs' : scan117 m (f + 1) = 0 := by
            simp [scan117, hin, hnew]
          omega
      · have hs' : scan117 m (f + 1) = scan117 m f := by
          simp [scan117, hin]
        exact ih d e (by omega) hd2 he2 helt hdiv

/-- `minDiv117 m` is the least divisor d >= 2 of m (for m >= 2), with
    d <= m. The fuel m-2 covers exactly the range 2..m. -/
def minDiv117 (m : Nat) : Nat := scan117 m (m - 2)

theorem minDiv117_props117 (m : Nat) (hm : 2 ≤ m) :
    2 ≤ minDiv117 m ∧ minDiv117 m ≤ m ∧
    m % (minDiv117 m) = 0 ∧
    (∀ e, 2 ≤ e → e < minDiv117 m → m % e ≠ 0) := by
  have hf : (m - 2) + 2 = m := by omega
  have hs := scan117_spec117 m (m - 2)
  rcases hs with hzero | hpos
  · exfalso
    have hmm : m % m = 0 := by simp
    exact scan117_zero_spec117 m (m - 2) m hm (by omega)
      (by simpa [minDiv117] using hzero) hmm
  · rcases hpos with ⟨h2, hle, hd⟩
    have hdres : scan117 m (m - 2) = minDiv117 m := by rfl
    refine ⟨h2, by omega, hd, ?_⟩
    intro e he2 helt
    exact scan117_least117 m (m - 2) (minDiv117 m) e hdres h2 he2 helt

/-- **THEOREM 117.C part 1 (Euclid).** For every n >= 1 there is a
    NEW prime above n, no larger than n!+1. This is a genuine
    number-theoretic theorem proved in core Lean: the minimal divisor
    of n!+1 is > n (else it divides 1) and is prime (else a smaller
    divisor of it would divide n!+1, contradicting minimality). -/
theorem newPrime117 (n : Nat) (hn : 1 ≤ n) :
    ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧ p ≤ fac117 n + 1 := by
  let m := fac117 n + 1
  have hm : 2 ≤ m := by
    have h := fac117_pos117 n
    dsimp [m]
    omega
  let d := minDiv117 m
  have hprops := minDiv117_props117 m hm
  have hd2 : 2 ≤ d := hprops.1
  have hdle : d ≤ m := hprops.2.1
  have hdvd : m % d = 0 := hprops.2.2.1
  have hleast : ∀ e, 2 ≤ e → e < d → m % e ≠ 0 := hprops.2.2.2
  have hdn : n < d := by
    by_cases hle : d ≤ n
    · exfalso
      rcases dvd_fac117 n d hd2 hle with ⟨w, hw⟩
      rcases (Nat.dvd_iff_mod_eq_zero).2 hdvd with ⟨b, hb⟩
      have hdc : d * (b - w) = 1 := by
        rw [Nat.mul_sub_left_distrib]
        dsimp [m] at hb
        omega
      have hdle1 : d ≤ 1 := Nat.le_of_dvd (by omega) ⟨b - w, hdc.symm⟩
      omega
    · omega
  have hprime : CoreAttack112.primeB d = true := by
    apply (CoreAttack112.primeB_spec d).2
    constructor
    · exact hd2
    · intro e he2 helt
      intro he_dvd
      rcases (Nat.dvd_iff_mod_eq_zero).2 he_dvd with ⟨c, hc⟩
      rcases (Nat.dvd_iff_mod_eq_zero).2 hdvd with ⟨b, hb⟩
      have hem : m % e = 0 := by
        apply (Nat.dvd_iff_mod_eq_zero).1
        refine ⟨c * b, ?_⟩
        rw [hb, hc, Nat.mul_assoc]
      exact (hleast e he2 helt) hem
  refine ⟨d, hdn, hprime, ?_⟩
  dsimp [m] at hdle
  exact hdle

/-- The Euclid chain: each step is factorial-of-the-previous + 1. -/
def euclidBound117 : Nat -> Nat
  | 0 => 2
  | k + 1 => fac117 (euclidBound117 k) + 1

theorem euclidBound117_ge_add117 (k : Nat) : k + 2 ≤ euclidBound117 k := by
  induction k with
  | zero => native_decide
  | succ k ih =>
      have h := fac117_ge_self117 (euclidBound117 k)
      change k + 1 + 2 ≤ fac117 (euclidBound117 k) + 1
      omega

theorem euclidBound117_pos117 (k : Nat) : 1 ≤ euclidBound117 k := by
  have h := euclidBound117_ge_add117 k
  omega

/-- **THEOREM 117.C part 2.** The corpus's FIRST unconditional
    effective lower bound on the located pi-type object: there are at
    least k+1 primes below `euclidBound117 k + 1`. -/
theorem euclidRate117 (k : Nat) : k + 1 ≤ piCount117 (euclidBound117 k + 1) := by
  induction k with
  | zero => native_decide
  | succ k ih =>
      rcases newPrime117 (euclidBound117 k) (euclidBound117_pos117 k) with
        ⟨p, hpE, hpp, hple⟩
      have hdef : euclidBound117 (k + 1) = fac117 (euclidBound117 k) + 1 := rfl
      have hpbound : p + 1 ≤ euclidBound117 (k + 1) + 1 := by omega
      have hstep := piCount117_step_true117 p hpp
      have hmono := piCount117_mono117 (p + 1)
        (euclidBound117 (k + 1) + 1 - (p + 1))
      have heq : p + 1 + (euclidBound117 (k + 1) + 1 - (p + 1)) =
          euclidBound117 (k + 1) + 1 := by omega
      rw [heq] at hmono
      have hEarg : euclidBound117 k + 1 ≤ p := by omega
      have hmonoE := piCount117_mono117 (euclidBound117 k + 1)
        (p - (euclidBound117 k + 1))
      have heqE : euclidBound117 k + 1 + (p - (euclidBound117 k + 1)) = p := by omega
      rw [heqE] at hmonoE
      change k + 1 + 1 ≤ piCount117 (euclidBound117 (k + 1) + 1)
      omega

/- ===== 117.5 THEOREM 117.D: the definitive quantitative gap ===== -/

/-- Exactly the ERH incompatibility condition (`hs` of 116.H). -/
def DensityReq117 (f : Nat -> Nat) (a : Nat) : Prop :=
  ∀ B, f B + 1 - diagSum116 (f B) < a * B

/-- Any inhabitant of the density requirement must grow AT MOST
    LINEARLY, and forces pi to have near-maximal density. Real omega
    from `diagSum_quarter117` and Study 116's decomposition. -/
theorem density_req_linear117 (f : Nat -> Nat) (a : Nat)
    (hs : DensityReq117 f a) :
    ∀ B, 3 * f B ≤ 4 * (a * B) := by
  intro B
  have h1 := hs B
  have h2 := diagSum_quarter117 (f B)
  have h3 := excCount_add_diag_le116 (f B)
  omega

/-- The requirement in its positive-density form: pi(f B/2+1) must be
    at least f B + 2 - a*B, i.e. a POSITIVE fraction of f B. -/
theorem density_req_needs_density117 (f : Nat -> Nat) (a : Nat)
    (hs : DensityReq117 f a) :
    ∀ B, f B + 2 - a * B ≤ diagSum116 (f B) := by
  intro B
  have h1 := hs B
  have h2 := excCount_add_diag_le116 (f B)
  omega

/-- Euclid-chain exponential growth: `2^k <= euclidBound117 k`. -/
theorem euclidBound117_ge_pow117 (k : Nat) : 2 ^ k ≤ euclidBound117 k := by
  induction k with
  | zero => native_decide
  | succ k ih =>
      by_cases hk : k = 0
      · subst k
        native_decide
      · have h3 : 3 ≤ euclidBound117 k := by
          have h := euclidBound117_ge_add117 k
          omega
        have hd := fac117_ge_two_mul117 (euclidBound117 k) h3
        have hp : 2 ^ (k + 1) = 2 ^ k * 2 := Nat.pow_succ 2 k
        rw [hp]
        change 2 ^ k * 2 ≤ fac117 (euclidBound117 k) + 1
        omega

/-- `2^(4+j) >= (4+j)^2` for all j, by real induction using
    `Nat.succ_mul`, `Nat.mul_succ` and `Nat.mul_le_mul_left`. -/
theorem pow_ge_sq_shift117 (j : Nat) :
    (4 + j) * (4 + j) ≤ 2 ^ (4 + j) := by
  induction j with
  | zero => native_decide
  | succ j ih =>
      have hp : 2 ^ (4 + (j + 1)) = 2 ^ (4 + j) * 2 := by
        rw [show 4 + (j + 1) = (4 + j) + 1 by omega, Nat.pow_succ]
      rw [hp]
      have hmul : 2 * (4 + j) + 1 ≤ (4 + j) * (4 + j) := by
        have h3 : 3 * (4 + j) ≤ (4 + j) * (4 + j) :=
          Nat.mul_le_mul_right (4 + j) (show 3 ≤ 4 + j by omega)
        omega
      have hexp : (4 + (j + 1)) * (4 + (j + 1)) =
          (4 + j) * (4 + j) + (2 * (4 + j) + 1) := by
        rw [show 4 + (j + 1) = (4 + j) + 1 by omega]
        rw [Nat.succ_mul, Nat.mul_succ]
        omega
      rw [hexp]
      omega

/-- **THEOREM 117.D (HEADLINE).** The Euclid chain CANNOT inhabit the
    ERH incompatibility condition, for ANY a. Take B = 4a+8; then
    `euclidBound117 B >= B^2 >= 4aB`, contradicting the linear ceiling
    `3 * euclidBound117 B <= 4aB`. So the located gap is NOT "some weak
    effective rate", but a positive-density prime-distribution lower
    bound that elementary Euclid provably cannot supply. -/
theorem euclid_rate_cannot_certify117 (a : Nat) :
    ¬ DensityReq117 euclidBound117 a := by
  intro hs
  let B := 4 * a + 8
  have hlin := density_req_linear117 euclidBound117 a hs B
  have hp := euclidBound117_ge_pow117 B
  have hs0 : 4 ≤ B := by dsimp [B]; omega
  have hsq := pow_ge_sq_shift117 (B - 4)
  have he : 4 + (B - 4) = B := by omega
  rw [he] at hsq
  have hbig : 4 * (a * B) ≤ euclidBound117 B := by
    have hB : 4 * a ≤ B := by dsimp [B]; omega
    have hBB : 4 * a * B ≤ B * B := Nat.mul_le_mul_right B hB
    rw [Nat.mul_assoc] at hBB
    omega
  have hge := euclidBound117_ge_add117 B
  omega

/- ===== 117.6 Frontier ===== -/

def Frontier117 : Prop :=
  (∀ N, diagSum116 N = piCount117 (N / 2 + 1)) ∧
  (∀ N, 4 * diagSum116 N ≤ N + 8) ∧
  (∀ N, 3 * N ≤ 4 * (N + 1 - diagSum116 N) + 12) ∧
  (∀ n, 1 ≤ n → ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧
     p ≤ fac117 n + 1) ∧
  (∀ k, k + 1 ≤ piCount117 (euclidBound117 k + 1)) ∧
  (∀ (f : Nat -> Nat) (a : Nat), DensityReq117 f a →
     ∀ B, 3 * f B ≤ 4 * (a * B)) ∧
  (∀ a, ¬ DensityReq117 euclidBound117 a) ∧
  (Result2 ↔ StableExc115)

theorem frontier117_compiles : Frontier117 := by
  refine ⟨diagSum_eq_pi117, diagSum_quarter117, sharpening_ceiling117,
          ?_, euclidRate117, ?_, euclid_rate_cannot_certify117,
          result2_iff_stable_exc115⟩
  · intro n hn
    exact newPrime117 n hn
  · intro f a hs
    exact density_req_linear117 f a hs

/- 117.7 Kernel probes: computed independently, not guessed. -/
def probe117 : List Nat :=
  [ piCount117 0, piCount117 3, piCount117 4, piCount117 10,
    diagSum116 8, diagSum116 32, euclidBound117 0, euclidBound117 1,
    euclidBound117 2, fac117 3, excCount115 32 ]

theorem probe117_value : probe117 = [0, 1, 2, 4, 2, 6, 2, 3, 7, 6, 1] := by
  native_decide

end GoldbachATG.PrimeDensity117
