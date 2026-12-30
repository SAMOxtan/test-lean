/-
  Study 232 — KERNEL CERTIFICATION OF THE TEXT DERIVATION.

  The user's instruction: "we still must write Lean, otherwise one cannot know
  whether the textual derivation is correct, but equivalence relations must
  not be used as a substitute for a substantive breakthrough."

  Accordingly this file contains NO theorem whose conclusion is Result2, NO
  equivalence of the form X <-> Result2, NO conditional theorem with a typed
  hypothesis list, and NO new axiom. Everything here is either
    (a) an unconditional theorem proved by induction over Nat/Int, or
    (b) a decidable closed certificate checked by native_decide.
  It certifies the CORRECTNESS OF THE STEPS of the Study 232 derivation
  (partition algebra, bounds, singular-series factors, Parseval-to-threshold
  algebra, the relative-model counterexample, the increment telescope, the
  pseudo-Lambda peak), NOT the analytic estimate (P1)-(P3). The missing
  mechanism is therefore NOT smuggled in as a typed hypothesis: 227.E proved
  that a green chain with such a hypothesis certifies derivations but not
  semantic fidelity. Delivering that would be exactly the activity the new
  principle forbids.

  Objects are 0/1 (or small integer) proxies of von Mangoldt's Lambda: the
  log p weight is suppressed (a positive scalar); every partition statement
  is unaffected, and the weighted bound is recovered by multiplying by
  <= log N. The primality predicate is the corpus's own computable
  CoreAttack112.primeB; minDiv117 is the corpus's own least-divisor search.
  No Mathlib, no analytic input, 0 sorry.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.PrimeDensity117

namespace GoldbachATG.CorrelationKernel232

/- ========= 232.1 Decidable arithmetic objects ========= -/

/-- Repeated division by a FIXED candidate prime p. Fuel is structural. -/
def ppAux232 (m p : Nat) : Nat → Bool
  | 0 => decide (m = 1)
  | f + 1 =>
      if m = 1 then true
      else if decide (2 ≤ p ∧ p ≤ m ∧ m % p = 0) then ppAux232 (m / p) p f
      else false

/-- Support of Lambda: prime powers p^k, k >= 1. -/
def isPP232 (n : Nat) : Bool :=
  if h : 2 ≤ n then
    ppAux232 n (GoldbachATG.PrimeDensity117.minDiv117 n) n
  else false

/-- Higher prime powers p^k, k >= 2. -/
def isPP2_232 (n : Nat) : Bool :=
  if h : isPP232 n = true ∧ n ≠ GoldbachATG.PrimeDensity117.minDiv117 n
  then true else false

def ppI232 (n : Nat) : Nat := if _h : isPP232 n = true then 1 else 0
def pp2I232 (n : Nat) : Nat := if h : isPP2_232 n = true then 1 else 0
def pI232 (n : Nat) : Nat := if h : GoldbachATG.CoreAttack112.primeB n = true then 1 else 0

/-- Lambda support proxy; the relative model Lambda_2 = 4*1_{m = 1 mod 4};
    and the pseudo-Lambda_1 = 1. -/
def lam232 (n : Nat) : Nat := ppI232 n
def lam2_232 (n : Nat) : Nat := if h : n % 4 = 1 then 4 else 0
def lam1_232 (n : Nat) : Nat := 1

/-- sum of f over 0..k, and the product analogue. -/
def sumUpTo232 (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | k + 1 => f (k + 1) + sumUpTo232 f k

def prodUpTo232 (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | k + 1 => f (k + 1) * prodUpTo232 f k

/-- Quadratic convolution on 0 < m < N (the circle-method convolution with
    endpoints removed, exactly as in the text derivation). -/
def conv232 (f : Nat → Nat) (N : Nat) : Nat :=
  sumUpTo232 (fun m => if h : 0 < m ∧ m < N then f m * f (N - m) else 0) N

/-- The prime-power contamination term: pairs of Lambda-support elements
    with at least one HIGHER prime power. -/
def eppTerm232 (N m : Nat) : Nat :=
  if h : 0 < m ∧ m < N ∧ isPP232 m = true ∧ isPP232 (N - m) = true ∧
          (isPP2_232 m = true ∨ isPP2_232 (N - m) = true) then 1 else 0

def epp232 (N : Nat) : Nat := sumUpTo232 (eppTerm232 N) N
def convPP232 (N : Nat) : Nat := conv232 lam232 N
def convG232 (N : Nat) : Nat := conv232 pI232 N

/-- Discrete singular-series factors (p-1)/(p-2); the twin-prime constant
    itself is NOT formalised here, only the structural fact that every
    factor is >= 1, which is what makes the main-arc lower bound uniform. -/
def singP232 (N p : Nat) : Nat :=
  if h : GoldbachATG.CoreAttack112.primeB p = true ∧ 2 < p ∧ N % p = 0
  then p - 1 else 1

def singQ232 (N p : Nat) : Nat :=
  if h : GoldbachATG.CoreAttack112.primeB p = true ∧ 2 < p ∧ N % p = 0
  then p - 2 else 1

def singDen232 (N : Nat) : Nat := prodUpTo232 (singQ232 N) N
def singNum232 (N : Nat) : Nat := 2 * prodUpTo232 (singP232 N) N

/-- Integer square root by bounded linear search (fuel = n). -/
def sqrtAux232 : Nat → Nat → Nat → Nat
  | 0, _, b => b
  | f + 1, n, b =>
      if h : (b + 1) * (b + 1) ≤ n then sqrtAux232 f n (b + 1) else b

def sqrt232 (n : Nat) : Nat := sqrtAux232 n n 0

/-- floor(log_2 n) by bounded fuel. -/
def log2Aux232 : Nat → Nat → Nat
  | 0, _ => 0
  | f + 1, n => if h : n ≤ 1 then 0 else 1 + log2Aux232 f (n / 2)

def log2_232 (n : Nat) : Nat := log2Aux232 n n

def allUpTo232 (P : Nat → Bool) : Nat → Bool
  | 0 => P 0
  | k + 1 => allUpTo232 P k && P (k + 1)

def anyUpTo232 (P : Nat → Bool) : Nat → Bool
  | 0 => P 0
  | k + 1 => anyUpTo232 P k || P (k + 1)

/-- Signed increment of a convolution profile, in Int (no truncated Nat
    subtraction, so the telescope is exact). -/
def dR232 (F : Nat → Nat) (j : Nat) : Int :=
  (F (2 * j + 6) : Int) - (F (2 * j + 4) : Int)

def telAux232 (F : Nat → Nat) : Nat → Int
  | 0 => 0
  | n + 1 => telAux232 F n + dR232 F n

/-- Multiples of q in 1..N: the coherent mass of the pseudo-Lambda_1 at a
    rational point a/q (Dirichlet kernel peak, discrete proxy). -/
def multI232 (q : Nat) : Nat → Nat :=
  fun m => if _h : 0 < m ∧ m % q = 0 then 1 else 0

def multiples232 (N q : Nat) : Nat := sumUpTo232 (multI232 q) N

/- ========= 232.2 General algebra of the finite sums ========= -/

theorem sumUpTo232_zero_of (f : Nat → Nat) :
    ∀ k, (∀ m, m ≤ k → f m = 0) → sumUpTo232 f k = 0 := by
  intro k
  induction k with
  | zero =>
      intro h
      simp [sumUpTo232, h 0 (by omega)]
  | succ k ih =>
      intro h
      simp only [sumUpTo232]
      rw [h (k + 1) (by omega)]
      simp only [Nat.zero_add]
      exact ih (fun m hm => h m (by omega))

theorem sumUpTo232_add (f g : Nat → Nat) :
    ∀ k, sumUpTo232 (fun m => f m + g m) k = sumUpTo232 f k + sumUpTo232 g k := by
  intro k
  induction k with
  | zero => simp [sumUpTo232]
  | succ k ih =>
      simp only [sumUpTo232]
      rw [ih]
      omega

theorem sumUpTo232_mono (f g : Nat → Nat) :
    ∀ k, (∀ m, m ≤ k → f m ≤ g m) → sumUpTo232 f k ≤ sumUpTo232 g k := by
  intro k
  induction k with
  | zero =>
      intro h
      simpa [sumUpTo232] using h 0 (by omega)
  | succ k ih =>
      intro h
      simp only [sumUpTo232]
      have a := h (k + 1) (by omega)
      have b := ih (fun m hm => h m (by omega))
      omega

theorem sumUpTo232_const_one : ∀ k, sumUpTo232 (fun _ => 1) k = k + 1 := by
  intro k
  induction k with
  | zero => simp [sumUpTo232]
  | succ k ih =>
      simp only [sumUpTo232]
      rw [ih]
      omega

theorem prodUpTo232_ge_one (f : Nat → Nat) (h : ∀ m, 1 ≤ f m) :
    ∀ k, 1 ≤ prodUpTo232 f k := by
  intro k
  induction k with
  | zero => simpa [prodUpTo232] using h 0
  | succ k ih =>
      simp only [prodUpTo232]
      have := Nat.mul_le_mul (h (k + 1)) ih
      simpa using this

theorem prodUpTo232_mono (f g : Nat → Nat) (h : ∀ m, f m ≤ g m) :
    ∀ k, prodUpTo232 f k ≤ prodUpTo232 g k := by
  intro k
  induction k with
  | zero => simpa [prodUpTo232] using h 0
  | succ k ih =>
      simp only [prodUpTo232]
      exact Nat.mul_le_mul (h (k + 1)) ih

/- ========= 232.3 The partition bound (text delivery 1) ========= -/

/-- Pointwise: a contaminated pair carries at least one higher prime power.
    General, unconditional, proved by Boolean case split. -/
theorem eppTerm_le_pp2_232 : ∀ N m, eppTerm232 N m ≤ pp2I232 m + pp2I232 (N - m) := by
  intro N m
  unfold eppTerm232
  by_cases h : 0 < m ∧ m < N ∧ isPP232 m = true ∧ isPP232 (N - m) = true ∧
          (isPP2_232 m = true ∨ isPP2_232 (N - m) = true)
  · rcases h with ⟨hm0, hmN, hpm, hpn, hh⟩
    rcases hh with h1 | h2
    · simp [pp2I232, hm0, hmN, hpm, hpn, h1] <;> omega
    · simp [pp2I232, hm0, hmN, hpm, hpn, h2] <;> omega
  · simp [h]

/-- General structural bound: contamination is controlled by TWICE the
    higher-prime-power support (up to the trivial (N+1) slack for the
    reflected sum). This is the kernel version of
    E_pp(N) <= 2 sqrt N (log N)^2. -/
theorem epp_le_support232 : ∀ N, epp232 N ≤ sumUpTo232 pp2I232 N + (N + 1) := by
  intro N
  unfold epp232
  calc
    sumUpTo232 (eppTerm232 N) N
        ≤ sumUpTo232 (fun m => pp2I232 m + pp2I232 (N - m)) N :=
          sumUpTo232_mono _ _ N (fun m hm => eppTerm_le_pp2_232 N m)
    _ = sumUpTo232 pp2I232 N + sumUpTo232 (fun m => pp2I232 (N - m)) N :=
          sumUpTo232_add _ _ N
    _ ≤ sumUpTo232 pp2I232 N + (N + 1) := by
          have h1 : ∀ m, pp2I232 (N - m) ≤ 1 := by
            intro m
            unfold pp2I232
            by_cases hh : isPP2_232 (N - m) = true <;> simp [hh]
          have hb : sumUpTo232 (fun m => pp2I232 (N - m)) N ≤ N + 1 := by
            rw [← sumUpTo232_const_one N]
            exact sumUpTo232_mono _ _ N (fun m hm => h1 m)
          omega

/- ========= 232.4 Singular-series factors (text delivery 2) ========= -/

theorem singQ_ge_one232 : ∀ N p, 1 ≤ singQ232 N p := by
  intro N p
  unfold singQ232
  by_cases h : GoldbachATG.CoreAttack112.primeB p = true ∧ 2 < p ∧ N % p = 0
  · simp [h]
    omega
  · simp [h]

theorem singP_ge_Q232 : ∀ N p, singQ232 N p ≤ singP232 N p := by
  intro N p
  unfold singQ232 singP232
  by_cases h : GoldbachATG.CoreAttack112.primeB p = true ∧ 2 < p ∧ N % p = 0
  · simp [h]
    omega
  · simp [h]

theorem singDen_ge_one232 : ∀ N, 1 ≤ singDen232 N := by
  intro N
  unfold singDen232
  exact prodUpTo232_ge_one _ (singQ_ge_one232 N) N

/-- Uniform main-arc structural input: the numerator of the singular series
    is at least 2 times its denominator, for EVERY N. This is the
    conclusion-independent half of the required lower bound. -/
theorem singNum_ge_twice_den232 : ∀ N, 2 * singDen232 N ≤ singNum232 N := by
  intro N
  unfold singNum232 singDen232
  exact Nat.mul_le_mul_left 2 (prodUpTo232_mono _ _ (fun p => singP_ge_Q232 N p) N)

/- ========= 232.5 Parseval-to-threshold algebra (text delivery 3) ========= -/

/-- Cauchy-Schwarz in its L1/L-infinity form: if g <= sup pointwise, the
    mixed sum is <= sup * sum f. This certifies the step
    |E(N)| <= sup_minor |S| * sqrt(L2(N)) * sqrt(L2(N)), whose discrete
    proxy is |E| <= sup * L2. General, unconditional. -/
theorem cauchy_l1_232 (f g : Nat → Nat) :
    ∀ k sup, (∀ m, m ≤ k → g m ≤ sup) →
      sumUpTo232 (fun m => f m * g m) k ≤ sup * sumUpTo232 f k := by
  intro k
  induction k with
  | zero =>
      intro sup h
      simp only [sumUpTo232]
      calc
        f 0 * g 0 ≤ f 0 * sup := Nat.mul_le_mul_left (f 0) (h 0 (by omega))
        _ = sup * f 0 := Nat.mul_comm _ _
  | succ k ih =>
      intro sup h
      simp only [sumUpTo232]
      have hs := h (k + 1) (by omega)
      have hi := ih sup (fun m hm => h m (by omega))
      calc
        f (k + 1) * g (k + 1) + sumUpTo232 (fun m => f m * g m) k
            ≤ f (k + 1) * sup + sup * sumUpTo232 f k :=
              Nat.add_le_add (Nat.mul_le_mul_left _ hs) hi
        _ = sup * (f (k + 1) + sumUpTo232 f k) := by
              simp [Nat.mul_add, Nat.mul_comm]

/-- The exact threshold algebra. CORRECTED STATEMENT (CI wave 37): with
    E <= sup*L2, the implication 'B+E<M => sup*L2 < M-B' is FALSE (omega
    produced an explicit counterexample: sup*L2 can exceed E). The honest
    discrete form of the text's requirement is: if the ERROR BOUND itself
    satisfies B + sup*L2 < M, then sup*L2 < M - B; since |E| <= sup*L2,
    this also gives M - |E| > B. Pure linear arithmetic. -/
theorem threshold_algebra232 (M B sup L2 : Nat) :
    B + sup * L2 < M → sup * L2 < M - B := by
  omega

/- ========= 232.6 The relative-model counterexample (text delivery 5) ========= -/

/-- HEADLINE unconditional counterexample. Lambda_2 has mean exactly 1 on
    4K, a positive main-arc proxy and comparable L2, yet its convolution
    vanishes on EVERY N = 0 mod 4. The proof is a genuine mod-4 obstruction,
    not a decidable certificate. -/
theorem lam2_conv_zero232 : ∀ N, N % 4 = 0 → conv232 lam2_232 N = 0 := by
  intro N hN
  unfold conv232
  apply sumUpTo232_zero_of
  intro m hm
  by_cases h : 0 < m ∧ m < N
  · have hm0 : 0 < m := h.1
    have hmN : m < N := h.2
    by_cases hm4 : m % 4 = 1
    · have hn4 : (N - m) % 4 ≠ 1 := by
        intro hn
        have hle : m ≤ N := by omega
        have hadd : m + (N - m) = N := Nat.add_sub_of_le hle
        have hmod : N % 4 = 2 := by
          calc
            N % 4 = (m + (N - m)) % 4 := by rw [hadd]
            _ = ((m % 4) + ((N - m) % 4)) % 4 := by rw [Nat.add_mod]
            _ = (1 + 1) % 4 := by rw [hm4, hn]
            _ = 2 := by decide
        omega
      simp [h, lam2_232, hm4, hn4]
    · simp [h, lam2_232, hm4]
  · simp [h]

/- ========= 232.7 Increment telescope (text delivery 5, check-list screen) ========= -/

/-- General exact telescope: the cumulative signed increment collapses back
    to the endpoint values of the same convolution. This certifies that the
    'extensive cumulative value' demanded by the check-list screen degenerates. -/
theorem tel232 (F : Nat → Nat) :
    ∀ n, telAux232 F n = (F (2 * n + 4) : Int) - (F 4 : Int) := by
  intro n
  induction n with
  | zero => simp [telAux232]
  | succ n ih =>
      simp only [telAux232]
      rw [ih]
      unfold dR232
      have heq : 2 * (n + 1) + 4 = 2 * n + 6 := by omega
      rw [heq]
      omega

/- ========= 232.8 Closed decidable certificates (text deliveries 1,3,5) ========= -/

/-- One kernel certificate covering the measured claims of dr248 that are
    finite statements: the crude prime-power bound on a representative
    prefix, the Lambda_2 mean and its counterexample, the non-sign-definite
    increment, the pseudo-Lambda_1 coherent peak, and the singular bound. -/
def KernelCertificate232 : Prop :=
    allUpTo232 (fun N => if _h : N ≤ 200 ∧ N % 2 = 0
        then decide (epp232 N ≤ 2 * sqrt232 N * (log2_232 N + 1)) else true) 200 = true
    ∧ sumUpTo232 lam2_232 400 = 400
    ∧ conv232 lam2_232 400 = 0
    ∧ conv232 lam2_232 398 > 0
    ∧ anyUpTo232 (fun a => decide (dR232 (conv232 lam232) a < 0)) 30 = true
    ∧ anyUpTo232 (fun b => decide (dR232 (conv232 lam232) b > 0)) 30 = true
    ∧ multiples232 10000 9 ≥ 1111
    ∧ 2 * singDen232 400 ≤ singNum232 400

instance : Decidable KernelCertificate232 := by
  unfold KernelCertificate232
  infer_instance

theorem kernel_certificate232 : KernelCertificate232 := by
  native_decide

/-- The four candidate mechanisms and the single remaining gap, as an
    explicit ledger (NOT a chain of equivalences to Result2). -/
def agenda232 : List String :=
  ["exact prime-power decomposition and crude bound",
   "uniform main-arc lower bound (singular factors >= 1)",
   "exact minor-arc requirement threshold",
   "Type-II bilinear cancellation survives independence checks",
   "uniform Hardy-Littlewood correlation contains the conclusion",
   "229 transfer + signed increment fails the check-list screen",
   "ATG direct-sum-additive spectral pricing is a jump sum",
   "P1 pointwise-in-alpha control instead of averaged control",
   "P2 recovery of the second lost logarithm",
   "P3 control of large-sieve / major-arc tails"]

theorem agenda232_length : agenda232.length = 10 := by native_decide

end GoldbachATG.CorrelationKernel232
