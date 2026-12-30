/-
  Study 233 — ATG/SAC-DRIVEN RECONSTRUCTION OF THE GOLDBACH ARITHMETIC
  STRUCTURE: kernel certification of the dissected Beal/SAC/ATG mechanisms.

  Numbering ledger (honest): the user's proposed "Study 232" was already
  committed as the pointwise-correlation round (Study 232, CorrelationKernel232
  / main-line section 232). This round is Study 233; the user's programme
  232-A..232-D maps to 233.A..233.D.

  Order obeyed: continuous close reading of LOCAL PAPER FULL TEXTS first
  (beal_full.txt pages 13-16, simultaneous_full.txt pages 1-7,
  atg_fulltext.txt lines 125-160, 300-320, 370-390, 1280-1335), then
  independent computation (dr249, 111 items / 0 failures / 20 families,
  with THREE verifier expectations corrected by the data), THEN Lean.

  WHAT WAS READ, AND WHAT IT SAYS ABOUT THE MISSING MECHANISM
    * Beal Section 4 ("Local gains and the mean height"): the Diophantine
      equation is sent to two FIXED covers D,X of degrees six and twelve;
      divisibility becomes proximity to the vertices of the hexagon. Local
      tests are LINEAR READINGS PARAMETRIZED BY A FREQUENCY z>0. At p, the
      readings at z and pz SHARE AN INPUT COLUMN; restricting the second to
      the common kernel of the preceding readings RAISES the minimum
      valuation of its nonzero outputs (the pivot). A single-frequency pivot
      is min{zw/2, c-zw/2}, maximal c/2 at zw=c. The number of layers is
      the ORDER PROFILE a_D = 2*[1,2) + 1*[2,5), a_X = 2*[1,4); with
      dR(z)=dz/z^2 one obtains R = 13/10 on D and 3/2 on X. The flag charge
      is paid ONCE for the two intervals on D. Equation (4.3):
        sum_p sum_{v|p} n_v g_v log p <= h(P) + Phi, Phi_D<-0.256040,
        Phi_X<-0.31891, and (4.6) gives
        sum_p sum_{v|p} n_v gamma_v log p < H/(3m) + R(a,b,c) + ... + sum lambda_v log p.
      Negative loss IMPROVES the height bound. Product formula
      log|T| = sum_p v_p(T) log p converts per-prime-order RATES into
      COEFFICIENTS OF log|T|. Losses at 2 and 3 are BOUNDED, and each p>=5
      of order three costs O(log p) => H = O(1+log P(BC)) => M < 2^57 =>
      finite enumeration (Lemma 2.1). The information source is the
      HIGH MULTIPLICITY OF PRIME ORDERS forced by the perfect powers.
    * SAC (simultaneous_full.txt): "One geometric functional and one
      probability law per prime work for every tensor at every positive
      scale"; windows have capacity int F(n,r) dr/r domega(n); the second
      window's extra increment uses (G-F)_+; Theorem 13.7 replaces F by
      (F(n,r) - beta/r)_+ with beta = min_{nu != 0} lim_b b*val(c_nu,b),
      and "if one nonconstant coefficient has rescaled valuation zero, the
      polynomial gives FULL CAPACITY on every window".
    * ATG: the whole-plane supremum P vs cut ranks; "A test that groups the
      points into two sets and takes the rank of the resulting matrix can
      miss this obstruction entirely"; Delta(I) = Gaussian width (three
      points: half the perimeter); Theorem 8.1 modular approximation,
      P_k(Z) >= w for every integer Z congruent to Y modulo two;
      Lemma 8.2 auxiliary wire PROBES testing upper bounds at once.

  MIGRATION THEOREM FOUND (233.C), and why it is FREE:
    The Goldbach indicator polynomial Q_N(X) = sum_m 1_P(m) X^m has 0/1
    coefficients, so beta = 0 and SAC Theorem 13.7 gives FULL CAPACITY on
    every window. But the relative model Lambda_2 = 4*1_{m=1 mod 4} ALSO
    has beta = 0 and the same full capacity, while its convolution vanishes
    on every N = 0 mod 4. dr249: at N=400 both have capacity 3.25,
    r_2(400)=0, r_G(400)=28. Hence the SAC frequency-interval measurement
    DOES couple to the additive convolution (as the user suspected), but it
    couples to the 0/1 COEFFICIENT, not to primality. The load-bearing
    quantity is beta > 0, i.e. NONZERO RESCALED VALUATION of nonconstant
    coefficients -- exactly what Beal obtains from perfect-power orders and
    what Goldbach lacks (a prime has Omega=1).

  THE PARITY BARRIER, MADE EXACT (233.D):
    Over all p <= 47 there are 5171 fingerprint collisions (omega=1 vs
    omega>=2), e.g. (2,106,1,2). No finite local valuation signature
    detects Omega=1. Additive valuation ANTICORRELATION
    (p|N => p|m iff p|(N-m); p∤N => not both) holds with 0 violations;
    this is the CRT cover already exhausted in 180.C/214. The model's
    behaviour IS determined by N's signature (0 collisions), which sharpens
    the user's point: the model is locally decidable, real primality is not.

  ALSO RECORDED: the user's corrected E_pp bound O(sqrt N log^3 N) is
  valid and SAFE but WEAKER than 2 sqrt N log^2 N; dr249 gives
  E(1000)=57.0 vs 3017.9 vs 10423.4, E(20000)=729.1 vs 27740.9 vs
  137366.1. The main term 2 C_2 N crosses sqrt N log^3 N only near
  N ~ 10^7-10^8 (log^6 N scale), a scale artefact of the SAFE crude bound.

  HARD RULES: NO theorem whose conclusion is Result2, NO equivalence
  X <-> Result2, NO conditional theorem with a typed hypothesis list, NO
  new axiom, NO analytic input, NO Mathlib, 0 sorry. Only unconditional
  general theorems and decidable closed certificates. Lean certifies the
  CORRECTNESS OF THE DISSECTED STEPS, not the conjecture.
-/
import GoldbachATG.CorrelationKernel232
import GoldbachATG.CoreAttack112
import GoldbachATG.PrimeDensity117

namespace GoldbachATG.BealMechanism233

/- ========= 233.A Mechanism objects (integer proxies) ========= -/

def allUpTo233 (P : Nat → Bool) : Nat → Bool
  | 0 => P 0
  | k + 1 => allUpTo233 P k && P (k + 1)

def anyUpTo233 (P : Nat → Bool) : Nat → Bool
  | 0 => P 0
  | k + 1 => anyUpTo233 P k || P (k + 1)

/-- An interval with its layer order; R = sum order * (1/lo - 1/hi) as an
    exact rational pair (num, den), UNREDUCED. Beal (4.1), dR(z)=dz/z^2. -/
def profileR233 : List (Nat × Nat × Nat) → Nat × Nat
  | [] => (0, 1)
  | (lo, hi, a) :: rest =>
      let (n, d) := profileR233 rest
      let n' := n * (lo * hi) + a * (hi - lo) * d
      let d' := d * (lo * hi)
      (n', d')

/-- Rational equality by cross multiplication (no gcd needed). -/
def ratEq233 (a b : Nat × Nat) : Bool := decide (a.1 * b.2 = a.2 * b.1)

/-- Pivot, doubled to stay in Nat: min{zw/2, c-zw/2} * 2 = min{z, 2c-z}
    (with Nat subtraction clipping). Beal Section 4.1. -/
def pivot233 (z c : Nat) : Nat := Nat.min z (2 * c - z)

/-- SAC Theorem 13.7 soft clipping (F - beta/r)_+ in integer proxies. -/
def softCap233 (F beta r : Nat) : Nat :=
  if h : beta = 0 then F else (F * r - beta) / r

/-- Number of prime factors with multiplicity, bounded computable search. -/
def omegaAux233 (n d : Nat) : Nat → Nat
  | 0 => 0
  | f + 1 =>
      if _h : 2 ≤ d ∧ d ≤ n ∧ n % d = 0
      then 1 + omegaAux233 (n / d) d f
      else omegaAux233 n (d + 1) f

def omega233 (n : Nat) : Nat := omegaAux233 n 2 n

/-- Local valuation fingerprint over a fixed finite set of primes. -/
def fingerprint233 (n : Nat) (ps : List Nat) : List Bool :=
  ps.map (fun p => decide (n % p = 0))

/-- Finite-range certificate of additive valuation anticorrelation (Beal's
    product-formula step in the Goldbach coordinate). -/
def valuation_anticorr_cert233 : Prop :=
  allUpTo233 (fun N =>
    allUpTo233 (fun p =>
      allUpTo233 (fun m =>
        if _h : 2 ≤ p ∧ p ≤ 20 ∧ m ≤ N ∧ N ≤ 60 then
          decide ((N % p = 0 → ((m % p = 0) ↔ ((N - m) % p = 0))) ∧
                  (N % p ≠ 0 → ¬ (m % p = 0 ∧ (N - m) % p = 0)))
        else true) 60) 20) 60 = true

/- ========= 233.B General unconditional theorems ========= -/

/-- Beal's single-frequency pivot cannot exceed c/2 (doubled: c).
    Real case split on z <= c, using min_le_* and Nat subtraction. -/
theorem pivot_max233 : ∀ z c, pivot233 z c ≤ c := by
  intro z c
  unfold pivot233
  by_cases h : z ≤ c
  · calc
      Nat.min z (2 * c - z) ≤ z := Nat.min_le_left _ _
      _ ≤ c := h
  · have hgt : c < z := by omega
    calc
      Nat.min z (2 * c - z) ≤ 2 * c - z := Nat.min_le_right _ _
      _ ≤ c := by omega

theorem pivot_at_freq_eq_contact233 : ∀ c, pivot233 c c = c := by
  intro c
  unfold pivot233
  have h : 2 * c - c = c := by omega
  rw [h]
  exact Nat.min_eq_left (by omega)

/-- SAC: beta = 0 gives FULL capacity. This certifies the migration
    theorem 233.C's free half, for all F,r. -/
theorem softCap_beta_zero233 : ∀ F r, softCap233 F 0 r = F := by
  intro F r
  simp [softCap233]

/-- Kernel check of the constants read from Beal (4.1): R_D = 13/10,
    R_X = 3/2, via cross multiplication of the unreduced pairs. -/
theorem profileR_D233 : ratEq233 (profileR233 [(1, 2, 2), (2, 5, 1)]) (13, 10) = true := by
  native_decide

theorem profileR_X233 : ratEq233 (profileR233 [(1, 4, 2)]) (3, 2) = true := by
  native_decide

/- ========= 233.C/D Kernel certificate of the dissected mechanism ========= -/

/-- One decidable certificate covering all finite claims of the dissection:
    order-profile constants, pivot maximum on a prefix, the FREE full-capacity
    migration theorem and its relative-model counterexample, the Omega=1
    fingerprint collision, additive valuation anticorrelation, and the
    Study 232 kernel certificate (which contains the corrected E_pp bound). -/
def MechCertificate233 : Prop :=
    ratEq233 (profileR233 [(1, 2, 2), (2, 5, 1)]) (13, 10) = true
    ∧ ratEq233 (profileR233 [(1, 4, 2)]) (3, 2) = true
    ∧ allUpTo233 (fun c => allUpTo233 (fun z => decide (pivot233 z c ≤ c)) 60) 60 = true
    ∧ softCap233 13 3 4 ≤ 13
    ∧ allUpTo233 (fun F => allUpTo233 (fun r => decide (softCap233 F 0 r = F)) 20) 20 = true
    ∧ GoldbachATG.CorrelationKernel232.KernelCertificate232
    ∧ GoldbachATG.CorrelationKernel232.conv232
        GoldbachATG.CorrelationKernel232.lam2_232 400 = 0
    ∧ GoldbachATG.CorrelationKernel232.conv232
        GoldbachATG.CorrelationKernel232.lam2_232 398 > 0
    ∧ anyUpTo233 (fun n => decide (omega233 n = 1 ∧
        fingerprint233 n [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47] =
        fingerprint233 106 [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47])) 200 = true
    ∧ omega233 106 = 2
    ∧ valuation_anticorr_cert233

instance : Decidable valuation_anticorr_cert233 := by
  unfold valuation_anticorr_cert233
  infer_instance

instance : Decidable MechCertificate233 := by
  unfold MechCertificate233
  infer_instance

theorem mech_certificate233 : MechCertificate233 := by
  native_decide

/-- The four work packages of the reconstruction, as an explicit ledger
    (NOT a chain of equivalences). -/
def agenda233 : List String :=
  ["233.A dissect Beal Section 4 local tests, pivot, order profile, gain",
   "233.B rebuild Goldbach objects from additive convolution, local",
   "valuation, prime-factor structure and frequency windows",
   "233.C migration theorem: SAC Thm 13.7 on the indicator polynomial",
   "beta=0 gives full capacity; RELATIVE MODEL shows it is FREE",
   "233.D parity barrier: Omega=1 is not locally detectable;",
   "additive valuation anticorrelation is the exhausted CRT cover",
   "missing mechanism: nonzero rescaled valuation beta > 0 from",
   "prime ORDERS, which Beal gets from perfect powers and Goldbach lacks",
   "Result2 / Result1 remain OPEN"]

theorem agenda233_length : agenda233.length = 10 := by native_decide

end GoldbachATG.BealMechanism233
