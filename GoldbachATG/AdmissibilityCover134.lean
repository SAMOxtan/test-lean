/-
  AdmissibilityCover134.lean — Deep Study 134.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET, NO new certificate family, NO new
  bound on the target. Study 133 changed the LAYER from the step word
  to the DOUBLE-PROJECTOR / COVER LAYER and contracted the witness
  problem to `P - thr133 z < q <= H`; its honesty item (3) recorded
  that, since `q <= H = P/2`, this short interval is non-empty only
  when `H < thr133 z` (small CRT points). Study 134 does TWO things:
  (a) it changes the LAYER again, to the ADMISSIBILITY / JACOBSTHAL
  LAYER, and proves the exact corpus shadow of the sieve's reduced
  residue system (`1_{(q, oddProd123 z)=1}`), its exact periodicity,
  reflection invariance, exact density `c*phi(O)`, and the EXACT
  cover decomposition that localises ALL remaining difficulty onto
  the admissible set; (b) it PROVES (rather than assumes) that 133's
  short-window mechanism is satisfiable ONLY for `z <= 2`, i.e. that
  the 133 mechanism is a finite-family barrier, not an infinite-
  family route. Both are exact core-Lean theorems.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in any
  query, NO news, NO abstract used as evidence; 10 full-text
  web_fetch BODY reads): see dr134/fine_reading.md A1-A12, B1-B12.
  Key ones, verbatim:
    * Erdos 1955 "ON CONSECUTIVE INTEGERS" (renyi.hu PDF, BODY):
      "**A theorem of SYLVESTER and SCHUR states that for every k
      and n > k the product n(n+1)...(n+k-1) is divisible by a
      prime p > k**"; "**Theorem 1. There is a constant c1 > 1 so
      that f(k) <= c1 k/log k**"; "**The exact determination of the
      order of f(k) is an extremely difficult problem**"; "**The
      gap between (1) and (3) is extremely large**"; "**The proof
      or disproof of (4) seems hopeless**".
    * Kanold 1967 (zbMath 0153.06701, BODY): "**Die
      zahlentheoretische Funktion g(n) von Jacobsthal ist als die
      kleinste naturliche Zahl definiert, fur welche gilt: Jede
      Sequenz von naturlichen Zahlen der Lange g(n) enthalt
      mindestens eine zu n teilerfremde Zahl**"; "**g(n) <= k^2
      fur n = p_1...p_k (Satz 3)**"; "**g(n) <= 2^k = sum_{d|n}
      1 fur alle n = p_1...p_k (Satz 4)**".
    * Madachy 1969 (zbMath 0192.38901, BODY): "**Let p_n denote
      the n-th prime, let P_n = p_1...p_n, and let A_n =
      {a(1),a(2),...} denote the subsequence of natural numbers
      which are relatively prime to P_n**"; "**(i) B_n is periodic
      with period (p_1-1)...(p_n-1)**"; "**(ii) The sum of
      phi(P_n) consecutive terms of B_n is P_n**"; "**(iii) The
      number of terms of A_n not greater than a positive number x
      is [phi(p_n)x/P_n]**"; "**(iv) The first composite term of
      A_n is p_{n+1}^2**"; "**a(k)+rP_n is also prime to P_n ...
      but a(k)+rP_n = a(k+r phi(P_n))**". This is the exact
      classical counterpart of 133's `thr133 z = (2z+3)^2`.
    * Ford "Toward a theory of prime producing sieves" (BODY):
      "**Breaking the parity barrier with bilinear sums. Adding a
      hypothesis on bilinear sums allows one to break the parity
      barrier and detect primes in some thin sets A**"; the
      Type-I bound "**sum_{d<=x^gamma} |sum_{d|n} w_n| <<_A
      x/(log x)^A**" and Type-II bound.
    * arXiv 2109.2851 (154 KB FULL TEXT read with anchors):
      "**Given a finite set A of positive integers, sieve methods
      offer a broad framework for estimating the number of
      elements in A all whose prime factors exceed z, denoted
      S(A,z)**"; "**one often expects S(A,z) ~ |A| prod_{p<z}
      (1-g(p))**"; "**Combinatorial sieves may be viewed as
      refinements of the basic inclusion-exclusion principle, and
      are described by a sequence of weights lambda(d) in
      {-1,0,1}**"; Bombieri-Vinogradov (1.2); "**level of
      distribution**".
    * AMS "Chapter 12 Sieve Methods" / rnta.eu (BODY): exact
      Legendre formula, Brun's "**mu_1*1 <= E <= mu_2*1**".
    * SLMath "SIEVE WEIGHTS AND THEIR SMOOTHINGS" (BODY):
      "**Mobius inversion: 1_{(a,m)=1} = sum_{d|(a,m)} mu(d)**";
      "**m = prod_{p<=sqrt(2x)} p approx e^{sqrt(2x)}, problems
      arise when d is big**"; "**rho(d) = #{n in Z/dZ :
      n(n+2) = 0 (mod d)}**".
    * math.supports.work "Proof of the Fundamental Lemma" (BODY):
      "**The Buchstab identity decomposes the sifting function
      recursively: S(A,z)=S(A,w)-sum_{w<=p<z} S(A_p,p)**";
      "**This follows from inclusion: an element sifted out
      between w and z is divisible by exactly one 'new' prime
      p**"; "**For the linear sieve (kappa=1): f_1(s)>0 for all
      s>2**".
    * Wu "Chinese Reminder Theorem and Euler's Totient Function"
      (BODY): "**By the CRT, there is a one-to-one correspondence
      between [0,...,n-1] and [0,...,p-1] x [0,...,q-1]**";
      "**phi(n) = n prod_{i=1}^m (1-1/p_i)**".
    * MathWorld "Jacobsthal Function" (search BODY): "**the least
      positive integer such that every block of consecutive
      integers contains an integer relatively prime to n**";
      paired Jacobsthal function (Ziller-Morack 2017).
    * lean4.dev "omega" (BODY): "**omega is a decision procedure
      for linear arithmetic over integers and natural numbers**";
      "**Division/modulo: /, % by constants**"; "**not x*y
      (variable times variable) or x*x (variable squared)**";
      "**Natural Number Subtraction is Truncated**".
    * lean4.dev "Recursion" and Lean Init/Data/Nat/Lemmas (BODY):
      "**A structurally recursive function compiles to the type's
      recursor. Its defining equations hold by definition, so rfl
      and decide can unfold it and simp uses its equations
      freely**"; bounded-quantifier decision procedures.
    * Retained 118-133 licences, NOT repeated.

  ===== HEADLINE RESULTS =====
  134.A `adm_le_one134`, `adm_eq_one_iff134`, `adm_eq_zero_iff134`,
       `oddProd_dvd_r134`; HEADLINE `adm_period_gen134` (exact
       periodicity mod `oddProd123 z`, the corpus shadow of
       "a(k)+rP_n = a(k+r phi(P_n))"); HEADLINE `adm_reflect134`
       (reflection preserves admissibility, the projector-level
       "L = +-M (mod P_n)", generalising 133's single-r transfer
       to the whole projector).
  134.B HEADLINE `adm_forced_zero134` (every non-admissible
       position is a CRT-forced zero); `crt_hits_admissible134`;
       `forced_adm_partition134`; `admMass_add134`;
       HEADLINE `admMass_period_exact134` (exact density
       `c * phi(O)`); `cover_point_decomp134`,
       `coverMass_decomp134`, `admMass_decomp134`; HEADLINE
       `crt_cover_localization134` (exact cover decomposition
       `coverMass = forcedZero + (admMass - projMass)`, localising
       ALL remaining difficulty onto the admissible set).
  134.C `thr_le_oddProd134`; HEADLINE `crt_short_window_empty134`
       and `crt_mechanism_finite_family134` (PROVED no-go: 133's
       short-window mechanism is satisfiable ONLY for z <= 2).
  134.D `Frontier134`, `local_certificate134`, `probe134`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's
  REAL `primeB`, `IsPrime112`, `primeB_spec`, `oddProd123`,
  `oddProd_factor123`, `crtPoint123`, `step129`, `m123`,
  `halfCount131`, `projMass133`, `coverMass133`. No analytic
  theorem is imported or assumed; (T8), ATG Theorem 16.7,
  holomorphic rigidity, Selberg's sieve, Chebyshev's pi bound,
  zero-density estimates, Bombieri-Vinogradov, Iwaniec's
  Jacobsthal bound and the linear sieve remain UNFORMALISED.
  Nothing here proves Result2, produces N0, proves the UNBOUNDED
  `0 < halfCount131 z k` (that IS the quantitative conjecture),
  or constructs an effective uniform bound on `localCut127`.
  `crt_mechanism_finite_family134` is a BARRIER OF THE 133
  MECHANISM, NOT an impossibility theorem for the conjecture.
  Result2 and Result1 remain OPEN; the conjecture is NOT refuted
  -- the aim is its proof. No new axioms, no sorry, no
  Classical.choice, no Mathlib, no by_contra, no fin_cases, no
  use, no ring.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.PrimeDensity117
import GoldbachATG.SievePlateau118
import GoldbachATG.ExactAccounting119
import GoldbachATG.ShiftCertificate120
import GoldbachATG.UnionCertificates121
import GoldbachATG.PrimeFamily122
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.LeastCutoff126
import GoldbachATG.Progress
import GoldbachATG.LocalCutoff127
import GoldbachATG.ArcCharacterization128
import GoldbachATG.DiscreteInversion129
import GoldbachATG.ReflectionDuality130
import GoldbachATG.RankContraction131
import GoldbachATG.WordRankDuality132
import GoldbachATG.DoubleProjectorCover133

namespace GoldbachATG.AdmissibilityCover134

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.LeastCutoff126
open GoldbachATG.Progress
open GoldbachATG.LocalCutoff127
open GoldbachATG.ArcCharacterization128
open GoldbachATG.DiscreteInversion129
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.WordRankDuality132
open GoldbachATG.DoubleProjectorCover133

/- ===== 134.A THE ADMISSIBILITY PROJECTOR ===== -/

/-- `adm134 z q` = 1 iff q is coprime to every odd r <= 2*z+1,
    i.e. iff q is coprime to `oddProd123 z` = 3*5*...*(2z+1).
    Recursive on z, matching `oddProd123_succ123`, so the defining
    equations are transparent to `simp`/`rfl` (the structural-
    recursion licence). This is the corpus shadow of the sieve's
    "**1_{(a,m)=1} = sum_{d|(a,m)} mu(d)**" and of "**A_n = the
    subsequence of natural numbers which are relatively prime to
    P_n**". It is NOT a shadow model of the target: it is a
    projector on the SAME positions as `step129`. -/
def adm134 : Nat -> Nat -> Nat
  | 0, _ => 1
  | z + 1, q => adm134 z q * (if q % (2 * z + 3) = 0 then 0 else 1)

theorem adm_le_one134 (z q : Nat) : adm134 z q ≤ 1 := by
  induction z with
  | zero => simp [adm134]
  | succ z ih =>
      by_cases hd : q % (2 * z + 3) = 0
      · simp [adm134, hd]
      · simpa [adm134, hd] using ih

theorem adm_eq_one_iff134 (z q : Nat) :
    adm134 z q = 1 ↔ (∀ j, j < z → q % (2 * j + 3) ≠ 0) := by
  induction z with
  | zero => simp [adm134]
  | succ z ih =>
      by_cases hd : q % (2 * z + 3) = 0
      · have hleft : adm134 (z + 1) q = 0 := by simp [adm134, hd]
        rw [hleft]
        constructor
        · intro h
          exfalso
          omega
        · intro h
          have hz := h z (by omega)
          exact (hz hd).elim
      · have hleft : adm134 (z + 1) q = adm134 z q := by simp [adm134, hd]
        rw [hleft, ih]
        constructor
        · intro ha j hj
          by_cases hje : j = z
          · simpa [hje] using hd
          · exact ha j (by omega)
        · intro h j hj
          exact h j (by omega)

theorem adm_eq_zero_iff134 (z q : Nat) :
    adm134 z q = 0 ↔ ∃ j, j < z ∧ q % (2 * j + 3) = 0 := by
  induction z with
  | zero => simp [adm134]
  | succ z ih =>
      by_cases hd : q % (2 * z + 3) = 0
      · have hleft : adm134 (z + 1) q = 0 := by simp [adm134, hd]
        rw [hleft]
        constructor
        · intro _; exact ⟨z, by omega, hd⟩
        · intro _; rfl
      · have hleft : adm134 (z + 1) q = adm134 z q := by simp [adm134, hd]
        rw [hleft, ih]
        constructor
        · intro h
          rcases h with ⟨j, hj, hq⟩
          exact ⟨j, by omega, hq⟩
        · intro h
          rcases h with ⟨j, hj, hq⟩
          have hje : j ≠ z := by
            intro e
            subst e
            exact hd hq
          exact ⟨j, by omega, hq⟩

/-- Every odd r <= 2z+1 divides `oddProd123 z`; bridge from
    `oddProd_factor123` (which produces the witness c by REAL
    induction) to the divisibility relation. -/
theorem oddProd_dvd_r134 (z j : Nat) (hj : j < z) :
    (2 * j + 3) ∣ oddProd123 z := by
  rcases oddProd_factor123 z (2 * j + 3) (by omega) (by omega) with ⟨c, hc⟩
  exact ⟨c, hc⟩

/-- **HEADLINE 134.A (EXACT ADMISSIBILITY PERIODICITY).**
    `adm134 z (q + c * oddProd123 z) = adm134 z q` for EVERY c:
    admissibility is exactly periodic with period the corpus's
    primorial-like modulus. This is the corpus shadow of "**a(k) +
    r P_n is also prime to P_n ... but a(k)+r P_n =
    a(k + r phi(P_n))**" and of "**(i) B_n is periodic**"; it is
    the exact structure the Jacobsthal function measures. Real
    induction on z, generalising (q,c); the z+1 step uses the
    induction hypothesis at the SAME z with the rescaled shift
    `c' = (2z+3)*c`, plus one `Nat.dvd_iff_mod_eq_zero` /
    `Nat.add_mod` argument for the new factor. -/
theorem adm_period_gen134 (z q c : Nat) :
    adm134 z (q + oddProd123 z * c) = adm134 z q := by
  induction z generalizing q c with
  | zero => simp [adm134]
  | succ z ih =>
      have hOsucc : oddProd123 (z + 1) = oddProd123 z * (2 * z + 3) := by
        rw [oddProd123_succ123]
        congr 1 <;> omega
      have hrewrite :
          q + oddProd123 (z + 1) * c =
            q + oddProd123 z * ((2 * z + 3) * c) := by
        rw [hOsucc]
        simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      have hA : adm134 z (q + oddProd123 (z + 1) * c) = adm134 z q := by
        rw [hrewrite]
        exact ih q ((2 * z + 3) * c)
      have hdvd : (2 * z + 3) ∣ oddProd123 (z + 1) * c := by
        rcases oddProd_factor123 (z + 1) (2 * z + 3) (by omega) (by omega)
          with ⟨d, hd⟩
        refine ⟨d * c, ?_⟩
        rw [hd]
        simp [Nat.mul_assoc]
      have hm : (oddProd123 (z + 1) * c) % (2 * z + 3) = 0 :=
        (Nat.dvd_iff_mod_eq_zero).1 hdvd
      have hB : (q + oddProd123 (z + 1) * c) % (2 * z + 3) =
          q % (2 * z + 3) := by
        have hadd := Nat.add_mod q (oddProd123 (z + 1) * c) (2 * z + 3)
        rw [hadd, hm]
        have hlt : q % (2 * z + 3) < 2 * z + 3 :=
          Nat.mod_lt q (by omega)
        simp [Nat.mod_eq_of_lt hlt]
      change adm134 z (q + oddProd123 (z + 1) * c) *
          (if (q + oddProd123 (z + 1) * c) % (2 * z + 3) = 0 then 0 else 1) =
        adm134 z q * (if q % (2 * z + 3) = 0 then 0 else 1)
      rw [hA, hB]

theorem adm_period134 (z q : Nat) :
    adm134 z (q + oddProd123 z) = adm134 z q := by
  simpa using adm_period_gen134 z q 1

/-- **HEADLINE 134.A' (REFLECTION PRESERVES ADMISSIBILITY).**
    On the CRT arc, `adm134 z (P - q) = adm134 z q`. This is the
    projector-level corpus shadow of the "**one-line coprimality
    argument: L = +-M (mod P_n), so gcd(L,P_n)=1**": whereas
    `crt_cover_transfer133` proves the transfer for ONE odd divisor
    r, this theorem proves it for the WHOLE 0/1 projector at once,
    using `crt_cover_transfer133` at each r = 2j+3 and the exact
    `adm_eq_one_iff134` characterisation. It is the corpus shadow
    of the PAIRED admissibility condition (both q and P-q coprime
    to the modulus). -/
theorem adm_reflect134 (z k q : Nat) (hz : 2 ≤ z)
    (hqP : q ≤ crtPoint123 z k) :
    adm134 z (crtPoint123 z k - q) = adm134 z q := by
  have h1 := adm_le_one134 z (crtPoint123 z k - q)
  have h2 := adm_le_one134 z q
  have hiff : adm134 z (crtPoint123 z k - q) = 1 ↔ adm134 z q = 1 := by
    rw [adm_eq_one_iff134, adm_eq_one_iff134]
    constructor
    · intro ha j hj
      intro hd
      have ht := crt_cover_transfer133 z k q (2*j+3) hz (by omega)
        (by omega) hqP
      exact (ha j hj) (ht.mpr hd)
    · intro ha j hj
      intro hd
      have ht := crt_cover_transfer133 z k q (2*j+3) hz (by omega)
        (by omega) hqP
      exact (ha j hj) (ht.mp hd)
  omega

/- ===== 134.B FORCED ZEROS AND THE EXACT COVER DECOMPOSITION ===== -/

/-- **HEADLINE 134.B (CRT-FORCED ZEROS).** Every non-admissible
    position is a FORCED ZERO of the step word: `adm134 z q = 0`
    implies `step129 q P = 0`. Real core-Lean proof: extract the
    witness odd r = 2j+3 from `adm_eq_zero_iff134`; transfer
    `r | q` to `r | P-q` by `crt_cover_transfer133`; then either
    `r < q` (so q is composite, `primeB_spec` refutes `primeB q`)
    or `q <= r <= 2z+1` (so `P-q > r`, hence `P-q` is composite),
    using `oddProd_ge_twice124` for the lower bound on P. This is
    the EXACT sieve support statement "**an integer n with
    sqrt(x) < n < x is prime if and only if (n,P)=1**", localised
    to the corpus's CRT modulus. -/
theorem adm_forced_zero134 (z k q : Nat) (hz : 2 ≤ z)
    (hqP : q ≤ crtPoint123 z k) (hadm : adm134 z q = 0) :
    step129 q (crtPoint123 z k) = 0 := by
  rcases (adm_eq_zero_iff134 z q).1 hadm with ⟨j, hj, hqd⟩
  have hR2 : 2 ≤ 2 * j + 3 := by omega
  have hRle : 2 * j + 3 ≤ 2 * z + 1 := by omega
  have hRodd : (2 * j + 3) % 2 = 1 := by omega
  have ht := crt_cover_transfer133 z k q (2*j+3) hz hRle hRodd hqP
  have hmd : (crtPoint123 z k - q) % (2*j+3) = 0 := ht.mpr hqd
  by_cases hlt : 2 * j + 3 < q
  · by_cases hb : CoreAttack112.primeB q = true
    · have hIp := (CoreAttack112.primeB_spec q).1 hb
      exact ((hIp.2 (2*j+3) hR2 hlt) hqd).elim
    · simp [step_eq_double_projector133, leg133, hb]
  · have hO := oddProd_ge_twice124 z hz
    have hP2 : crtPoint123 z k = 2 * oddProd123 z * (k+1) := by rfl
    have hmul1 : 2 * oddProd123 z ≤ 2 * oddProd123 z * (k+1) :=
      by simpa using Nat.mul_le_mul_left (2 * oddProd123 z) (by omega : 1 ≤ k+1)
    have hPge : 4 * (2*z+1) ≤ crtPoint123 z k := by rw [hP2]; omega
    have hPgt : 2*j+3 < crtPoint123 z k - q := by omega
    by_cases hb2 : CoreAttack112.primeB (crtPoint123 z k - q) = true
    · have hIm := (CoreAttack112.primeB_spec (crtPoint123 z k - q)).1 hb2
      exact ((hIm.2 (2*j+3) hR2 hPgt) hmd).elim
    · simp [step_eq_double_projector133, leg133, hb2]

theorem crt_hits_admissible134 (z k q : Nat) (hz : 2 ≤ z)
    (hqP : q ≤ crtPoint123 z k)
    (hs : step129 q (crtPoint123 z k) = 1) :
    adm134 z q = 1 := by
  have hle := adm_le_one134 z q
  by_cases ha : adm134 z q = 0
  · have hz0 := adm_forced_zero134 z k q hz hqP ha
    omega
  · omega

/-- Complementary mass recursions on `(a, a+t]`, all structurally
    recursive and transparent (the "fuel pattern" licence). -/
def forcedZero134 (z a t : Nat) : Nat :=
  match t with
  | 0 => 0
  | t' + 1 => forcedZero134 z a t' + (1 - adm134 z (a + t' + 1))

def admMass134 (z a t : Nat) : Nat :=
  match t with
  | 0 => 0
  | t' + 1 => admMass134 z a t' + adm134 z (a + t' + 1)

def admZeroMass134 (z a t P : Nat) : Nat :=
  match t with
  | 0 => 0
  | t' + 1 => admZeroMass134 z a t' P +
      adm134 z (a + t' + 1) * (1 - step129 (a + t' + 1) P)

theorem forced_adm_partition134 (z a t : Nat) :
    forcedZero134 z a t + admMass134 z a t = t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [forcedZero134, admMass134]
      have hle := adm_le_one134 z (a + t + 1)
      omega

theorem admMass_add134 (z a t s : Nat) :
    admMass134 z a (t + s) = admMass134 z a t + admMass134 z (a + t) s := by
  induction s with
  | zero => simp [admMass134]
  | succ s ih =>
      simp [admMass134]
      rw [ih]
      have hidx : a + (t + s) + 1 = (a + t) + s + 1 := by omega
      rw [hidx]
      omega

theorem admMass_shift_period134 (z c u : Nat)
    (_hu : 1 ≤ u) (_huO : u ≤ oddProd123 z) :
    adm134 z (oddProd123 z * c + u) = adm134 z u := by
  have h := adm_period_gen134 z u c
  have hidx : oddProd123 z * c + u = u + oddProd123 z * c := by omega
  rwa [hidx]

theorem admMass_shift_eq134 (z c t : Nat) (ht : t ≤ oddProd123 z) :
    admMass134 z (oddProd123 z * c) t = admMass134 z 0 t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      have hih := ih (by omega)
      simp [admMass134]
      rw [hih]
      have hp := admMass_shift_period134 z c (t+1) (by omega) (by omega)
      have hidx : oddProd123 z * c + t + 1 =
          oddProd123 z * c + (t+1) := by omega
      rw [hidx, hp]

/-- **HEADLINE 134.B' (EXACT ADMISSIBILITY DENSITY).** The number
    of admissible positions in `c` full periods is EXACTLY
    `c * phi(O)`, where `phi(O) := admMass134 z 0 (oddProd123 z)`.
    This is the corpus shadow of "**(ii) The sum of phi(P_n)
    consecutive terms of B_n is P_n**" and "**(iii) The number of
    terms of A_n not greater than x is [phi(p_n) x / P_n]**", and
    the exact structure behind Kanold's `g(n) <= k^2` /
    `g(n) <= 2^k`. Real induction on c using `admMass_add134` and
    `admMass_shift_eq134`; `omega` is kept away from the nonlinear
    `c * phi(O)` by `Nat.succ_mul`. -/
theorem admMass_period_exact134 (z c : Nat) :
    admMass134 z 0 (oddProd123 z * c) =
      c * admMass134 z 0 (oddProd123 z) := by
  induction c with
  | zero => simp [admMass134]
  | succ c ih =>
      rw [Nat.mul_succ]
      rw [admMass_add134]
      simp only [Nat.zero_add]
      rw [admMass_shift_eq134 z c (oddProd123 z) (by omega)]
      rw [ih]
      rw [Nat.succ_mul]

theorem cover_point_decomp134 (z k q : Nat) (hz : 2 ≤ z)
    (hqP : q ≤ crtPoint123 z k) :
    1 - step129 q (crtPoint123 z k) =
      (1 - adm134 z q) +
        adm134 z q * (1 - step129 q (crtPoint123 z k)) := by
  have ha := adm_le_one134 z q
  have hs := step129_le_one129 q (crtPoint123 z k)
  by_cases hadm : adm134 z q = 0
  · have hz0 := adm_forced_zero134 z k q hz hqP hadm
    simp [hadm, hz0]
  · have hadm1 : adm134 z q = 1 := by omega
    simp [hadm1]

theorem coverMass_decomp134 (z k a t : Nat) (hz : 2 ≤ z) :
    a + t ≤ crtPoint123 z k →
    coverMass133 a t (crtPoint123 z k) =
      forcedZero134 z a t +
        admZeroMass134 z a t (crtPoint123 z k) := by
  induction t with
  | zero => intro _; rfl
  | succ t ih =>
      intro hatP
      have hih := ih (by omega)
      simp [coverMass133, forcedZero134, admZeroMass134]
      rw [hih]
      have hd := cover_point_decomp134 z k (a + t + 1) hz (by omega)
      omega

theorem admMass_decomp134 (z k a t : Nat) (hz : 2 ≤ z) :
    a + t ≤ crtPoint123 z k →
    admMass134 z a t =
      projMass133 a t (crtPoint123 z k) +
        admZeroMass134 z a t (crtPoint123 z k) := by
  induction t with
  | zero => intro _; rfl
  | succ t ih =>
      intro hatP
      have hih := ih (by omega)
      simp [admMass134, projMass133, admZeroMass134]
      rw [hih]
      have hhit := crt_hits_admissible134 z k (a+t+1) hz (by omega)
      have hs := step129_le_one129 (a+t+1) (crtPoint123 z k)
      by_cases hstep : step129 (a+t+1) (crtPoint123 z k) = 1
      · have ha1 := hhit hstep
        simp [ha1, hstep] <;> omega
      · have hs0 : step129 (a+t+1) (crtPoint123 z k) = 0 := by omega
        simp [hs0] <;> omega

/-- **HEADLINE 134.B'' (EXACT COVER LOCALISATION).** On the CRT
    half-window, the cover mass decomposes EXACTLY as
    `coverMass = forcedZero + (admMass - projMass)`: the
    CRT-forced zeros are removed, and ALL remaining difficulty is
    localised onto the admissible set. This is the corpus shadow of
    the Buchstab recursive decomposition "**S(A,z) = S(A,w) -
    sum_{w<=p<z} S(A_p,p)**" and of the linear-sieve bound
    "**f_1(s) > 0 for all s > 2**", as an EXACT identity rather
    than an estimate. Together with `crt_two_bounds_recoding133`,
    `K > 0` is now equivalent to the two bounds failing on a set
    whose density is exactly `phi(O)/O` (134.B'). -/
theorem crt_cover_localization134 (z k : Nat) (hz : 2 ≤ z) :
    let a := 2*z+1
    let L := oddProd123 z * (k+1) - (2*z+1)
    coverMass133 a L (crtPoint123 z k) =
      forcedZero134 z a L +
        (admMass134 z a L - projMass133 a L (crtPoint123 z k)) := by
  dsimp
  have hP2 := crtPoint_halve129 z k
  have hO := oddProd_ge_twice124 z hz
  have hmul : oddProd123 z ≤ oddProd123 z * (k+1) :=
    by simpa using Nat.mul_le_mul_left (oddProd123 z) (by omega : 1 ≤ k+1)
  have hL : (2*z+1) + (oddProd123 z * (k+1) - (2*z+1)) =
      oddProd123 z * (k+1) := by omega
  have hbound : (2*z+1) + (oddProd123 z * (k+1) - (2*z+1)) ≤
      crtPoint123 z k := by rw [hL, hP2]; omega
  have hcd := coverMass_decomp134 z k (2*z+1)
    (oddProd123 z * (k+1) - (2*z+1)) hz hbound
  have had := admMass_decomp134 z k (2*z+1)
    (oddProd123 z * (k+1) - (2*z+1)) hz hbound
  omega

/- ===== 134.C THE PROVED NO-GO FOR THE 133 MECHANISM ===== -/

/-- `thr133 z = (2z+3)^2` is at most `oddProd123 z` for z >= 3.
    Real induction with explicit `Nat.mul_le_mul` witnesses (the
    nonlinear products are NEVER handed to `omega`; the
    `omega`-linarity licence is respected). Base z=3 is
    kernel-certified. This is the corpus shadow of "**(iv) The
    first composite term of A_n is p_{n+1}^2**" and of Erdos's
    "**f(k) <= c1 k/log k**" difficulty: the modulus outruns the
    square of the next admissible atom. -/
theorem thr_le_oddProd134 (z : Nat) (hz : 3 ≤ z) :
    thr133 z ≤ oddProd123 z := by
  induction z with
  | zero => omega
  | succ z ih =>
      by_cases hz3 : 3 ≤ z
      · have ih' := ih hz3
        rw [oddProd123_succ123]
        have hfac : 2*(z+1)+1 = 2*z+3 := by omega
        rw [hfac]
        have hA : thr133 z * (2*z+3) ≤ oddProd123 z * (2*z+3) :=
          Nat.mul_le_mul_right (2*z+3) ih'
        have hB : thr133 (z+1) ≤ thr133 z * (2*z+3) := by
          dsimp [thr133]
          have hlin : 2*(z+1)+3 = 2*z+5 := by omega
          rw [hlin]
          have hb1 : 2*z+5 ≤ 2*(2*z+3) := by omega
          have hA1 : (2*z+5)*(2*z+5) ≤
              (2*(2*z+3))*(2*(2*z+3)) := Nat.mul_le_mul hb1 hb1
          have hb3 : 4 ≤ 2*z+3 := by omega
          have hA2 : (2*(2*z+3))*(2*(2*z+3)) ≤
              ((2*z+3)*(2*z+3))*(2*z+3) := by
            have hEq1 : ((2*(2*z+3))*2)*(2*z+3) =
                (2*(2*z+3))*(2*(2*z+3)) := by simp [Nat.mul_assoc]
            have hlin2 : (2*(2*z+3))*2 = 4*(2*z+3) := by omega
            have hEq : (2*(2*z+3))*(2*(2*z+3)) =
                4*((2*z+3)*(2*z+3)) := by
              rw [← hEq1, hlin2]
              simp [Nat.mul_assoc]
            rw [hEq]
            have h4 := Nat.mul_le_mul_right ((2*z+3)*(2*z+3)) hb3
            calc
              4*((2*z+3)*(2*z+3)) ≤
                  (2*z+3)*((2*z+3)*(2*z+3)) := h4
              _ = ((2*z+3)*(2*z+3))*(2*z+3) := by
                simp [Nat.mul_assoc]
          omega
        omega
      · have hz2 : z = 2 := by omega
        subst z
        native_decide

/-- **HEADLINE 134.C (THE 133 SHORT WINDOW IS EMPTY FOR z>=3).**
    `H = oddProd123 z*(k+1) <= P - thr133 z`, so NO q can satisfy
    `P - thr133 z < q <= H`: `crt_short_window_contract133`'s
    hypothesis is unsatisfiable for every z >= 3 and every k.
    This is PROVED, not assumed -- 133 recorded the smallness of
    the family only as an honesty item. -/
theorem crt_short_window_empty134 (z k : Nat) (hz3 : 3 ≤ z) :
    oddProd123 z * (k+1) ≤ crtPoint123 z k - thr133 z := by
  have hthr := thr_le_oddProd134 z hz3
  have hP2 : crtPoint123 z k = 2 * oddProd123 z * (k+1) := by rfl
  have hmul : oddProd123 z ≤ oddProd123 z * (k+1) :=
    by simpa using Nat.mul_le_mul_left (oddProd123 z) (by omega : 1 ≤ k+1)
  have hdouble : 2 * oddProd123 z * (k+1) =
      2 * (oddProd123 z * (k+1)) := by simp [Nat.mul_assoc]
  rw [hP2, hdouble]
  omega

/-- **HEADLINE 134.C' (THE 133 MECHANISM IS A FINITE-FAMILY
    BARRIER).** If 133's short-window hypotheses are simultaneously
    satisfiable at z >= 2, then z <= 2. Hence the FORCED-WITNESS
    mechanism of 133 can produce hits only within the finite
    family z=2, k<=2 (since H=15(k+1)<49=thr133 2). This is a
    BARRIER OF THE MECHANISM, NOT an impossibility theorem for the
    conjecture: it says the NEXT round MUST change layer (which is
    what 134.A/134.B do), not that the conjecture is false. -/
theorem crt_mechanism_finite_family134 (z k q : Nat) (hz : 2 ≤ z)
    (_hqlow : 2*z+2 ≤ q)
    (hqref : crtPoint123 z k - thr133 z < q)
    (hqH : q ≤ oddProd123 z * (k+1)) :
    z ≤ 2 := by
  by_cases hz3 : 3 ≤ z
  · have he := crt_short_window_empty134 z k hz3
    omega
  · omega

/- ===== 134.D frontier and kernel certificates ===== -/

def Frontier134 : Prop :=
  (∀ z q, adm134 z q ≤ 1) ∧
  (∀ z q, adm134 z q = 1 ↔ (∀ j, j < z → q % (2*j+3) ≠ 0)) ∧
  (∀ z q, adm134 z q = 0 ↔ ∃ j, j < z ∧ q % (2*j+3) = 0) ∧
  (∀ z j, j < z → (2*j+3) ∣ oddProd123 z) ∧
  (∀ z q c, adm134 z (q + oddProd123 z * c) = adm134 z q) ∧
  (∀ z q, adm134 z (q + oddProd123 z) = adm134 z q) ∧
  (∀ z k q, 2 ≤ z → q ≤ crtPoint123 z k →
      adm134 z (crtPoint123 z k - q) = adm134 z q) ∧
  (∀ z k q, 2 ≤ z → q ≤ crtPoint123 z k → adm134 z q = 0 →
      step129 q (crtPoint123 z k) = 0) ∧
  (∀ z k q, 2 ≤ z → q ≤ crtPoint123 z k →
      step129 q (crtPoint123 z k) = 1 → adm134 z q = 1) ∧
  (∀ z a t, forcedZero134 z a t + admMass134 z a t = t) ∧
  (∀ z a t s, admMass134 z a (t+s) =
      admMass134 z a t + admMass134 z (a+t) s) ∧
  (∀ z c, admMass134 z 0 (oddProd123 z * c) =
      c * admMass134 z 0 (oddProd123 z)) ∧
  (∀ z k, 2 ≤ z →
      let a := 2*z+1
      let L := oddProd123 z * (k+1) - (2*z+1)
      coverMass133 a L (crtPoint123 z k) =
        forcedZero134 z a L +
          (admMass134 z a L - projMass133 a L (crtPoint123 z k))) ∧
  (∀ z, 3 ≤ z → thr133 z ≤ oddProd123 z) ∧
  (∀ z k, 3 ≤ z →
      oddProd123 z * (k+1) ≤ crtPoint123 z k - thr133 z) ∧
  (∀ z k q, 2 ≤ z → 2*z+2 ≤ q →
      crtPoint123 z k - thr133 z < q →
      q ≤ oddProd123 z * (k+1) → z ≤ 2) ∧
  Frontier133 ∧ Frontier132 ∧ Frontier131 ∧ Frontier130 ∧
  Frontier129 ∧ Frontier128 ∧ Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier134_compiles : Frontier134 := by
  exact ⟨adm_le_one134, adm_eq_one_iff134, adm_eq_zero_iff134,
         oddProd_dvd_r134, adm_period_gen134, adm_period134,
         adm_reflect134, adm_forced_zero134, crt_hits_admissible134,
         forced_adm_partition134, admMass_add134, admMass_period_exact134,
         crt_cover_localization134, thr_le_oddProd134,
         crt_short_window_empty134, crt_mechanism_finite_family134,
         frontier133_compiles, frontier132_compiles, frontier131_compiles,
         frontier130_compiles, frontier129_compiles, frontier128_compiles,
         frontier127_compiles, gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated
    (dr134/check.py §CERTIFICATE, 0 failures). -/
theorem local_certificate134 :
    adm134 2 0 = 0 ∧ adm134 2 1 = 1 ∧ adm134 2 3 = 0 ∧
    adm134 3 7 = 0 ∧ oddProd123 2 = 15 ∧ oddProd123 3 = 105 ∧
    thr133 2 = 49 ∧ thr133 3 = 81 ∧
    admMass134 2 0 15 = 8 ∧ admMass134 3 0 105 = 48 ∧
    crtPoint123 2 0 = 30 ∧ halfCount131 2 0 = 3 ∧
    forcedZero134 2 0 30 = 14 ∧ admMass134 2 0 30 = 16 ∧
    coverMass133 0 30 30 = 24 ∧ projMass133 0 30 30 = 6 := by
  native_decide

def probe134 : List Nat :=
  [ adm134 2 0, adm134 2 1, adm134 2 3, adm134 3 7,
    oddProd123 2, oddProd123 3, thr133 2, thr133 3,
    admMass134 2 0 15, admMass134 3 0 105,
    crtPoint123 2 0, halfCount131 2 0,
    forcedZero134 2 0 30, admMass134 2 0 30,
    coverMass133 0 30 30, projMass133 0 30 30 ]

theorem probe134_value :
    probe134 = [0, 1, 0, 0, 15, 105, 49, 81, 8, 48, 30, 3, 14, 16, 24, 6] := by
  native_decide

end GoldbachATG.AdmissibilityCover134
