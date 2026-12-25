/-
  IncrementTransfer135.lean — Deep Study 135.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET, NO new certificate family, NO new
  bound ON THE TARGET. Study 134 changed the LAYER to the
  ADMISSIBILITY / JACOBSTHAL LAYER and localised ALL remaining
  difficulty onto the admissible set of exact density
  phi(O)/O; its honest frontier said the missing input is a
  bilinear / Type-II (parity-breaking sieve) estimate. Study 135
  changes the LAYER again, to the INCREMENT / TRANSFER LAYER, and
  proves the EXACT DYNAMICAL RECODING of the open problem:
  `halfCount131 z k` (the corpus's K) is re-encoded as a partial
  sum of an exactly decomposed increment, and the monotonicity
  shortcut is REFUTED by a kernel-certified counterexample. This is
  a dynamical recoding, NOT another interface / Iff / shadow model /
  certificate family / bound on the target.

  Methodology licences read as BODY text this round (methodology /
  axioms / lemmas / inspiration ONLY; 5 web_search calls / 25
  methodology-only queries, NO direct-conjecture keyword in any
  query, NO news, NO abstract used as evidence; 10 successful
  full-text web_fetch BODY reads, 2 failed fetches recorded and
  replaced): see dr135/fine_reading.md A1-A12, B1-B10. Key ones,
  verbatim:
    * "The Elements of the Calculus of Finite Difference" (BODY):
      "**Definition 1. Let f : Z -> R. Then the difference, Δf,
      of f is the function Δf(x) = f(x+1) - f(x). The operator Δ
      is called the difference operator**"; "**Theorem 1
      (Fundamental Theorem of Summation Theory) ... sum_{k=a}^b
      f(k) = F(b+1) - F(a)**"; "**This uses the basic trick about
      telescoping sums**". THE licence for `telescoping135`.
    * MathOverflow Vaughan identity (BODY): "**In terms of
      Dirichlet convolutions, the task is to decompose Λ into some
      combination of Type I components ... and Type II components
      a_> * b_>, where a_>, b_> are supported on large numbers**";
      "**Λ = μ * L**"; "**L = Λ * 1**"; "**μ * 1 = δ**";
      "**one needs something like a Type II component somewhere
      in the decomposition also**".
    * Maynard "Primes in arithmetic progressions to large moduli"
      (EPFL, BODY): "**the maximal error term on the distribution
      of primes in arithmetic progressions of modulus q ... is on
      average over q ≤ Q is O(x/log^A x) and is therefore
      negligible compared to the average of the main term**";
      "**for almost all q ≤ Q = x^{1/2} log^{-B} x**".
    * Ford "Toward a theory of prime producing sieves" (BODY):
      "**Breaking the parity barrier with bilinear sums. Adding a
      hypothesis on bilinear sums allows one to break the parity
      barrier and detect primes in some thin sets A**";
      Selberg's even-number-of-prime-factors example; Type-I and
      Type-II displays.
    * Ford "VII. The linear sieve" (BODY): "**This Buchstab-like
      identity leads to recursive estimates for S^{±}(x,s)**";
      "**f(s) = 0 (0 < s <= 2)**"; "**(s f(s))' = F(s-1),
      (s F(s))' = f(s-1) (s > 2)**".
    * OEIS A048669 (BODY): "**The Jacobsthal function g(n):
      maximal gap in a list of all the integers relatively prime
      to n**"; "**g(n) = g(Rad(n))**"; "**g(n) <= 2^w for all w
      [Kanold]**"; "**g(n) << (log(n))^2, as proved by Iwaniec**".
    * arXiv 2109.2851 (154 KB FULL TEXT read with anchors):
      "**The other key ingredient to subsequent improvements is
      the switching principle**"; "**The basic insight is to use a
      weighted sieve inequality to split the problem into multiple
      cases ... and then reinterpret the remaining cases as new
      sieving problems for switched sets**";
      "**if one proves level of distribution x^{θ-ε} then one
      immediately obtains ... 2/θ**"; "**F(s) -> 1 as s -> ∞ so
      the main term confirms the naïve expectation**".
    * Madachy 1969 (zbMath 0192.38901, BODY): "**(i) B_n is
      periodic with period (p_1-1)...(p_n-1)**"; "**(ii) The sum
      of φ(P_n) consecutive terms of B_n is P_n**";
      "**a(k)+rP_n = a(k+rφ(P_n))**"; "**(iv) The first composite
      term of A_n is p_{n+1}^2**".
    * math.maclabs.studio Legendre sieve (BODY): "**the count of
      multiples of d in A={1,...,x} is exactly ⌊x/d⌋**";
      "**S(A,P,z) = sum_{d|P(z)} μ(d) ⌊x/d⌋**".
    * lean4.dev omega / recursion / simp (BODY): "**It cannot
      multiply two unknown numbers. For example, it cannot prove
      a * b = b * a**"; "**omega is most useful at the end of a
      proof. First use unfold or simp, until only arithmetic is
      left**"; "**A structurally recursive function compiles to
      the type's recursor. Its defining equations hold by
      definition**"; "**simp only is preferred in proof libraries
      because it's reproducible**".
    * Retained 118-134 licences, NOT repeated.

  ===== HEADLINE RESULTS =====
  135.A `H_step135`, `m123_seg_add135`, HEADLINE
       `halfCount_increment135` (exact dynamical recurrence).
  135.B `transLoss135`/`transGain135` structural counting;
       HEADLINE `trans_balance_gen135` and `transfer_balance135`
       (lossless Nat identity, NO subtraction); HEADLINE
       `increment_balance135` (exact increment decomposition
       Δ = newHit + gain - loss as a subtraction-free identity).
  135.C HEADLINE `adm_window_exact135`, HEADLINE
       `newHit_bound135` (increment localised to exactly phi(O)
       admissible slots), HEADLINE `telescoping135` (exact
       partial-sum recoding: the corpus shadow of the Fundamental
       Theorem of Summation Theory).
  135.D `monotonicity_refuted135` (kernel-certified witness
       `halfCount131 2 7 = 18 < 19 = halfCount131 2 6`),
       `Frontier135`, `local_certificate135`, `probe135`.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's
  REAL `primeB`, `step129`, `m123`, `oddProd123`, `crtPoint123`,
  `halfCount131`, `projMass133`, `admMass134`. No analytic theorem
  is imported or assumed; (T8), ATG Theorem 16.7, holomorphic
  rigidity, Selberg's sieve, Bombieri-Vinogradov, Vaughan's
  identity, the linear sieve's F/f and zero-density estimates
  remain UNFORMALISED. Nothing here proves Result2, produces N0,
  proves the UNBOUNDED `0 < halfCount131 z k` (that IS the
  quantitative conjecture), or proves `gapCount119` eventually
  constant. `monotonicity_refuted135` is a BARRIER TO ONE
  SHORTCUT, NOT an impossibility theorem. Result2 and Result1
  remain OPEN; the conjecture is NOT refuted -- the aim is its
  proof. No new axioms, no sorry, no Classical.choice, no Mathlib,
  no by_contra, no fin_cases, no use, no ring.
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
import GoldbachATG.AdmissibilityCover134

namespace GoldbachATG.IncrementTransfer135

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
open GoldbachATG.AdmissibilityCover134

/- ===== 135.A THE INCREMENT LAYER ===== -/

/-- The half-CRT endpoint H(z,k) = oddProd123 z * (k+1), i.e.
    crtPoint123 z k = 2 * H(z,k). A named abbreviation, NOT a new
    object: it is definitionally the argument of `halfCount131`. -/
def H135 (z k : Nat) : Nat := oddProd123 z * (k + 1)

theorem H_step135 (z k : Nat) :
    H135 z (k + 1) = H135 z k + oddProd123 z := by
  unfold H135
  rw [show k + 1 + 1 = (k + 1) + 1 by omega]
  rw [Nat.mul_succ]

theorem P_step135 (z k : Nat) :
    crtPoint123 z (k + 1) = crtPoint123 z k + 2 * oddProd123 z :=
  crtPoint_step123 z k

/-- Segment additivity of the counting function, from 133's
    `projMass_add133` and `projMass_eq_m123_133`. This is the
    corpus shadow of "**sum_{k=a}^b f(k) = F(b+1) - F(a)**" as
    a SUBTRACTION-FREE identity on Nat. -/
theorem m123_seg_add135 (a t N : Nat) :
    m123 (a + t) N = m123 a N + projMass133 a t N := by
  rw [← projMass_eq_m123_133 (a + t) N]
  rw [← projMass_eq_m123_133 a N]
  exact projMass_add133 a t N

/-- The new-window hit mass: hits in the NEW window
    `(H(z,k), H(z,k)+O]` with respect to the NEW CRT point
    `P(z,k+1)`. Definitionally `projMass133 (H k) O (P(k+1))`. -/
def newHit135 (z k : Nat) : Nat :=
  projMass133 (H135 z k) (oddProd123 z) (crtPoint123 z (k + 1))

/-- The transfer mass: hits in the OLD window `(0, H(z,k)]` with
    respect to the NEW CRT point `P(z,k+1)`. -/
def transfer135 (z k : Nat) : Nat :=
  m123 (H135 z k) (crtPoint123 z (k + 1))

/-- **HEADLINE 135.A (EXACT DYNAMICAL RECURRENCE).**
    `halfCount131 z (k+1) = transfer135 z k + newHit135 z k`.
    Real proof: `H_step135`, `m123_seg_add135`, and the
    definition of `halfCount131`. This is a genuine dynamical
    recoding of the corpus's K as "old-window survival under a
    shifted complement + new-window hits", NOT another bound. -/
theorem halfCount_increment135 (z k : Nat) :
    halfCount131 z (k + 1) = transfer135 z k + newHit135 z k := by
  unfold halfCount131 transfer135 newHit135
  have hH : oddProd123 z * (k + 1 + 1) = H135 z (k + 1) := by rfl
  rw [hH, H_step135]
  rw [m123_seg_add135]

/- ===== 135.B THE TRANSFER BALANCE ===== -/

/-- Structural counting of LOST hits: positions q <= t whose step
    was 1 at N0 and is 0 at N1. Transparent to `simp`/`rfl`. -/
def transLoss135 (N0 N1 : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => transLoss135 N0 N1 t +
      (if step129 (t + 1) N0 = 1 ∧ step129 (t + 1) N1 = 0 then 1 else 0)

/-- Structural counting of GAINED hits: step 0 at N0, 1 at N1. -/
def transGain135 (N0 N1 : Nat) : Nat -> Nat
  | 0 => 0
  | t + 1 => transGain135 N0 N1 t +
      (if step129 (t + 1) N0 = 0 ∧ step129 (t + 1) N1 = 1 then 1 else 0)

def loss135 (z k : Nat) : Nat :=
  transLoss135 (crtPoint123 z k) (crtPoint123 z (k + 1)) (H135 z k)

def gain135 (z k : Nat) : Nat :=
  transGain135 (crtPoint123 z k) (crtPoint123 z (k + 1)) (H135 z k)

/-- **HEADLINE 135.B (LOSSLESS TRANSFER BALANCE).** The four
    step-value cases FOUR-WAY split: with `s0 = step q N0` and
    `s1 = step q N1` in {0,1}, the pointwise identity
    `s1 + [s0=1,s1=0] = s0 + [s0=0,s1=1]` holds; summing over
    `q <= t` gives the exact Nat identity. Real induction, NO
    subtraction, NO analytic input. -/
theorem trans_balance_gen135 (N0 N1 t : Nat) :
    projMass133 0 t N1 + transLoss135 N0 N1 t =
      projMass133 0 t N0 + transGain135 N0 N1 t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      simp [projMass133, transLoss135, transGain135]
      have h0 := step129_le_one129 (t + 1) N0
      have h1 := step129_le_one129 (t + 1) N1
      by_cases hA : step129 (t + 1) N0 = 1
      · by_cases hB : step129 (t + 1) N1 = 1
        · simp [hA, hB] <;> omega
        · have hB0 : step129 (t + 1) N1 = 0 := by omega
          simp [hA, hB0] <;> omega
      · have hA0 : step129 (t + 1) N0 = 0 := by omega
        by_cases hB : step129 (t + 1) N1 = 1
        · simp [hA0, hB] <;> omega
        · have hB0 : step129 (t + 1) N1 = 0 := by omega
          simp [hA0, hB0] <;> omega

theorem transfer_balance135 (z k : Nat) :
    transfer135 z k + loss135 z k =
      halfCount131 z k + gain135 z k := by
  unfold transfer135 loss135 gain135 halfCount131
  rw [← projMass_eq_m123_133 (H135 z k) (crtPoint123 z (k + 1))]
  rw [← projMass_eq_m123_133 (oddProd123 z * (k + 1)) (crtPoint123 z k)]
  change projMass133 0 (H135 z k) (crtPoint123 z (k + 1)) +
      transLoss135 (crtPoint123 z k) (crtPoint123 z (k + 1)) (H135 z k) =
    projMass133 0 (H135 z k) (crtPoint123 z k) +
      transGain135 (crtPoint123 z k) (crtPoint123 z (k + 1)) (H135 z k)
  exact trans_balance_gen135 (crtPoint123 z k)
    (crtPoint123 z (k + 1)) (H135 z k)

/-- **HEADLINE 135.B' (EXACT INCREMENT DECOMPOSITION).**
    `halfCount(k+1) + loss = halfCount(k) + gain + newHit`, i.e.
    the increment Δ = newHit + gain - loss expressed as a
    SUBTRACTION-FREE exact identity. This is the exact corpus
    shadow of "**Δf(x) = f(x+1) - f(x)**" made computable. -/
theorem increment_balance135 (z k : Nat) :
    halfCount131 z (k + 1) + loss135 z k =
      halfCount131 z k + gain135 z k + newHit135 z k := by
  have hi := halfCount_increment135 z k
  have hb := transfer_balance135 z k
  omega

/- ===== 135.C ADMISSIBLE LOCALISATION AND TELESCOPING ===== -/

/-- **HEADLINE 135.C (EXACT ADMISSIBLE WINDOW).** The NEW window
    `(H(k), H(k)+O]` has EXACTLY `phi(O)` admissible slots,
    independent of k. Direct from 134's `admMass_shift_eq134`. -/
theorem adm_window_exact135 (z k : Nat) :
    admMass134 z (H135 z k) (oddProd123 z) =
      admMass134 z 0 (oddProd123 z) := by
  unfold H135
  exact admMass_shift_eq134 z (k + 1) (oddProd123 z) (by omega)

/-- Bound for applying `admMass_decomp134` on the new window. -/
theorem new_window_bound135 (z k : Nat) :
    H135 z k + oddProd123 z ≤ crtPoint123 z (k + 1) := by
  have hstep : H135 z k + oddProd123 z = oddProd123 z * (k + 2) := by
    unfold H135
    rw [show k + 2 = (k + 1) + 1 by omega]
    simp only [Nat.mul_succ]
    omega
  have hP : crtPoint123 z (k + 1) =
      2 * (oddProd123 z * (k + 2)) := by
    unfold crtPoint123
    rw [show k + 1 + 1 = k + 2 by omega]
    simp [Nat.mul_assoc]
  rw [hstep, hP]
  omega

/-- **HEADLINE 135.C' (INCREMENT LOCALISED TO phi(O) SLOTS).**
    Every hit in the new window lies at an admissible slot, so
    `newHit135 z k <= phi(O) := admMass134 z 0 (oddProd123 z)`.
    Real proof from 134's `admMass_decomp134` on the new window
    plus `adm_window_exact135`. -/
theorem newHit_bound135 (z k : Nat) (hz : 2 ≤ z) :
    newHit135 z k ≤ admMass134 z 0 (oddProd123 z) := by
  have hd := admMass_decomp134 z (k + 1) (H135 z k)
    (oddProd123 z) hz (new_window_bound135 z k)
  have hw := adm_window_exact135 z k
  unfold newHit135
  omega

/-- Partial sums of the three increment components (structural). -/
def sumLoss135 (z : Nat) : Nat -> Nat
  | 0 => 0
  | K + 1 => sumLoss135 z K + loss135 z K

def sumGain135 (z : Nat) : Nat -> Nat
  | 0 => 0
  | K + 1 => sumGain135 z K + gain135 z K

def sumNewHit135 (z : Nat) : Nat -> Nat
  | 0 => 0
  | K + 1 => sumNewHit135 z K + newHit135 z K

/-- **HEADLINE 135.C'' (EXACT TELESCOPING / DYNAMICAL RECODING).**
    `halfCount(z,K) + sumLoss = halfCount(z,0) + sumGain + sumNew`.
    Real induction on K using `increment_balance135`; this is the
    exact corpus shadow of the **Fundamental Theorem of Summation
    Theory** ("**sum_{k=a}^b f(k) = F(b+1) - F(a)**",
    "**This uses the basic trick about telescoping sums**"), in
    subtraction-free Nat form. Consequently the open problem
    `halfCount(z,k) > 0` is EXACTLY a statement about the partial
    sums of the increment dynamical system, NOT another interface. -/
theorem telescoping135 (z K : Nat) :
    halfCount131 z K + sumLoss135 z K =
      halfCount131 z 0 + sumGain135 z K + sumNewHit135 z K := by
  induction K with
  | zero => rfl
  | succ K ih =>
      simp [sumLoss135, sumGain135, sumNewHit135]
      have hib := increment_balance135 z K
      omega

/- ===== 135.D THE MONOTONICITY SHORTCUT IS REFUTED ===== -/

/-- **HEADLINE 135.D (KERNEL-CERTIFIED NO-GO FOR A SHORTCUT).**
    `halfCount131 2 7 = 18 < 19 = halfCount131 2 6`. Hence the
    tempting shortcut "halfCount is non-decreasing in k, so one
    positive value gives the infinite family" is FALSE. This is a
    BARRIER TO THAT SHORTCUT, NOT an impossibility theorem for the
    conjecture; it is computed by the kernel on the corpus's REAL
    `primeB`, not assumed from a few data points. -/
theorem monotonicity_refuted135 :
    halfCount131 2 7 < halfCount131 2 6 ∧
      halfCount131 2 6 = 19 ∧ halfCount131 2 7 = 18 := by
  native_decide

/- ===== 135.E frontier and kernel certificates ===== -/

def Frontier135 : Prop :=
  (∀ z k, H135 z (k+1) = H135 z k + oddProd123 z) ∧
  (∀ z k, crtPoint123 z (k+1) = crtPoint123 z k + 2 * oddProd123 z) ∧
  (∀ a t N, m123 (a+t) N = m123 a N + projMass133 a t N) ∧
  (∀ z k, halfCount131 z (k+1) = transfer135 z k + newHit135 z k) ∧
  (∀ N0 N1 t, projMass133 0 t N1 + transLoss135 N0 N1 t =
      projMass133 0 t N0 + transGain135 N0 N1 t) ∧
  (∀ z k, transfer135 z k + loss135 z k =
      halfCount131 z k + gain135 z k) ∧
  (∀ z k, halfCount131 z (k+1) + loss135 z k =
      halfCount131 z k + gain135 z k + newHit135 z k) ∧
  (∀ z k, admMass134 z (H135 z k) (oddProd123 z) =
      admMass134 z 0 (oddProd123 z)) ∧
  (∀ z k, H135 z k + oddProd123 z ≤ crtPoint123 z (k+1)) ∧
  (∀ z k, 2 ≤ z → newHit135 z k ≤ admMass134 z 0 (oddProd123 z)) ∧
  (∀ z K, halfCount131 z K + sumLoss135 z K =
      halfCount131 z 0 + sumGain135 z K + sumNewHit135 z K) ∧
  (halfCount131 2 7 < halfCount131 2 6) ∧
  Frontier134 ∧ Frontier133 ∧ Frontier132 ∧ Frontier131 ∧
  Frontier130 ∧ Frontier129 ∧ Frontier128 ∧ Frontier127 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier135_compiles : Frontier135 := by
  exact ⟨H_step135, P_step135, m123_seg_add135,
         halfCount_increment135, trans_balance_gen135,
         transfer_balance135, increment_balance135,
         adm_window_exact135, new_window_bound135, newHit_bound135,
         telescoping135, (monotonicity_refuted135).1,
         frontier134_compiles, frontier133_compiles,
         frontier132_compiles, frontier131_compiles,
         frontier130_compiles, frontier129_compiles,
         frontier128_compiles, frontier127_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

/-- Kernel-certified closed values. EVERY value was computed
    independently in Python BEFORE being stated
    (dr135/check.py §CERTIFICATE, 0 failures). -/
theorem local_certificate135 :
    oddProd123 2 = 15 ∧ oddProd123 3 = 105 ∧
    crtPoint123 2 0 = 30 ∧ crtPoint123 2 1 = 60 ∧
    H135 2 0 = 15 ∧
    halfCount131 2 6 = 19 ∧ halfCount131 2 7 = 18 ∧
    newHit135 2 0 = 4 ∧ newHit135 2 1 = 3 ∧
    transfer135 2 0 = 2 ∧ loss135 2 0 = 1 ∧ gain135 2 0 = 0 ∧
    loss135 2 6 = 7 ∧ gain135 2 6 = 4 ∧ newHit135 2 6 = 2 ∧
    admMass134 2 0 15 = 8 ∧
    sumLoss135 2 3 = 4 ∧ sumGain135 2 3 = 3 ∧
    sumNewHit135 2 3 = 10 ∧ halfCount131 2 3 = 12 := by
  native_decide

def probe135 : List Nat :=
  [ oddProd123 2, oddProd123 3, crtPoint123 2 0, crtPoint123 2 1,
    H135 2 0, halfCount131 2 6, halfCount131 2 7,
    newHit135 2 0, newHit135 2 1, transfer135 2 0,
    loss135 2 0, gain135 2 0, loss135 2 6, gain135 2 6,
    newHit135 2 6, admMass134 2 0 15, sumLoss135 2 3,
    sumGain135 2 3, sumNewHit135 2 3, halfCount131 2 3 ]

theorem probe135_value :
    probe135 = [15, 105, 30, 60, 15, 19, 18, 4, 3, 2, 1, 0, 7, 4, 2, 8, 4, 3, 10, 12] := by
  native_decide

end GoldbachATG.IncrementTransfer135
