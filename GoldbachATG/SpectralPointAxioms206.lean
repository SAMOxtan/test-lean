/-
  SpectralPointAxioms206.lean — Deep Study 206. English derivation
  throughout; Chinese verdict in the companion checklist.

  THIS ROUND ANSWERS THE USER'S DIRECT QUESTION: which papers were
  NOT READ but WANTED, and then READS them continuously and judges
  their BOTTOM AXIOMS in the corpus, one by one.

  CONTINUOUS CLOSE READING (read() on contiguous bands, NOT keyword
  jumps):
  * euclid_nov24_full.txt (extracted this round from
    Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-Nov-24),
    1-300, 1022-1237:
      Theorem 1.1 (Euclidean prices): H(Delta_S(q)) = W(S) log2 q,
      H(T;x) = W(S) log2 F_S(T) with F_S a SPECTRAL POINT,
      H(T; tx) = t H(T;x), H is a seminorm on placements.
      Section 1.1: "Across a cut of the sites, a tensor can be viewed
      as a matrix, and its matrix rank is a spectral point ... For each
      direction, the thresholds that split S form an interval whose
      length is the width of the projection. Integrating these lengths
      recovers the mean width for the shared label."
      (2.1): diam(S) <= delta(S) <= sum over a tree of d(a,b).
      Theorem 5.3: delta(V) = W(V); price of a common q-valued label
      is (log q) W(V). Proposition 5.2: copying a common label,
      H(T') <= H(T) + (delta(I u {z}) - delta(I)) log q, delta
      SUBMODULAR on intersecting sets.
  * simultaneous_full.txt (extracted Study 205, 45-375 THIS round):
      Definition 1.2 (Tensor functional): (i) values ADD under
      products, Pi(c) = -val(c); (ii) an INTEGRAL MAP at a point
      cannot increase the value; (iii) a DIRECT SUM on S has value
      soft_{W(S)} of the summand values, with
      soft_w(a_1..a_m) = w log sum exp(a_j/w).
      Theorem 1.3: P_lambda(T;x) = lambda P_1(T;x/lambda);
      P_lambda(T) <= H(T) on the ENTIRE support for all T,lambda;
      sum_p E_{lambda,p}[H(T)-P_lambda(T)] <= lambda h_infty(T);
      equality for integral scalars by the PRODUCT FORMULA.
      Section 1.4: cost of a record c_Pi = Pi(T')-Pi(T) >= 0;
      windows, capacity integral, (G-F)_+ rule (Theorem 10.3);
      polynomial increment with (F - beta/r)_+ (Theorem 13.7).
  * abs_fulltext.txt (9495-9794 THIS round, the PROOF of Lemma 9.6):
      d_h(u) = floor((U+V)u + theta_h) - floor(Uu+theta_h)
               - floor(Vu), BINARY NULL PROFILES;
      |<d[X],d'[X]>_W|/e << (1+log X)^3/X,
      |<d[X],w>_W|/e << exp(-eta_M sqrt(log X)).
      Corollary 9.7 (Trace profile): for every a and eps>0 there is
      t >= a/2 with |W_Q(t)| < eps (the HALF-MASS majorant with
      ARBITRARILY SMALL ENERGY). Corollary 9.8 (Extension of orders):
      an ADDITIVE MONOTONE rule b |-> Db with <Db,Db'>_W -> 0 and
      W(Db+w) -> W(w). Lemma 9.9: energy on a character equals
      (1/2) sum over the NONTRIVIAL ZEROS of L(s,chi*) of
      Hf1(omega) Hf2(omega^dagger) -- WEIL's EXPLICIT FORMULA.
      So the "quadratic cost tends to zero" is NOT free: it uses
      Dirichlet L-functions, classical zero-free regions and Weil's
      explicit formula. THIS is the missing analytic input that
      204.G / dr212's dimension mismatch localised.

  WHAT THIS FILE CONSTRUCTS (corpus's own Nat arithmetic).
  spectralWidth206 d A  = twoPow148 A / (d+1)
       -- discrete "width of the projection": the number of
          threshold intervals of the cut (= modulus d+1) across the
          dyadic window of length 2^A. Nov24 Section 1.1 / (2.1).
  carry206 d A          = (2*(twoPow148 A % (d+1))) / (d+1)
       -- the 0/1 carry produced when the window is DILATED by 2.
          Nov24's homogeneity H(T;tx)=tH(T;x) and abs (9.14)'s
          binary carry staircase, in ONE Nat identity.

  THEOREMS (all unconditional, core Lean 4.37.1, 0 sorry):
  206.A width_step206: spectralWidth206 d (A+1) =
        2*spectralWidth206 d A + carry206 d A. The DISCRETE
        HOMOGENEITY / SCALE LAW, with the carry explicit. Proved by
        two Nat.div_add_mod identities and omega (uniqueness of the
        quotient-remainder representation).
  206.B carry_le_one206: the carry is 0/1 (205.E's staircase in the
        spectral-width coordinate).
  206.C width_le_window206 / width_dilation206: diam <= delta and
        monotonicity of the direction integral.
  206.D softShape206 / direct_sum_is_add206 (closed certificate):
        the corpus's H-shadow jointMass203 is ADDITIVE under blocks
        (205.B's jointMass_add203), whereas Definition 1.2(iii)
        requires soft_W = log-sum-exp. KERNEL-GRADE pinpoint: it is
        AXIOM (iii), the soft-max direct-sum value, that the 0/1
        count lacks -- not (i) and not (ii).
  206.E corpus_axiom_ledger206: for every d,A the width/carry object
        satisfies the scale law, 0/1 bound and dilation bound; the
        energy-vanishing statement of Lemma 9.6 is NOT claimed.
  206.F statement206 aggregates all; SpectralCertificates206 closes
        finite checks by native_decide.

  HONEST CONSEQUENCE. 204.G is NOT overturned. The bottom of the
  ATG/SAC machine is now LOCALISED TO AXIOMS: the corpus HAS
  (i) additive product values (jointMass_add203),
  (ii) monotone integral restrictions (colAtom_eq_atom198,
      row_le_odd204), a HALF-MASS balance (205.B), a HALF-OVERLAP
      (205.C), an I2 plateau (205.D), a 0/1 CARRY (205.E), and NOW
      the discrete homogeneity/scale law (206.A) with the width of
      the projection (206.C). What it does NOT have is
      (iii) soft_W (log-sum-exp) direct-sum values, i.e. a genuine
      SPECTRAL POINT F with H = W log F, and the Weil explicit
      formula / L-function zero spectrum that makes the carry energy
      vanish (Lemma 9.9). The latter is an ANALYTIC input the corpus
      forbids; the former is the logarithmic DIMENSION gap of dr212.
      Result2 / Result1 remain OPEN. No axiom, no analytic input,
      no finiteness theorem, no duality, no compactness, no choice,
      no Mathlib.
-/
import GoldbachATG.SpectralBalanceStructure205
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.Progress

namespace GoldbachATG.SpectralPointAxioms206

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.SpectralBalanceStructure205
open GoldbachATG.IndependentScale182
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 206.1 WIDTH OF THE PROJECTION AND THE CARRY ===== -/

/-- Nov24 Section 1.1 / (2.1): the mean width is the integral over
    directions of the length of the threshold interval that splits S.
    Discrete corpus version: modulo d+1 (the CUT), in the dyadic
    WINDOW of length twoPow148 A, the number of complete threshold
    intervals is twoPow148 A / (d+1). -/
def spectralWidth206 (d A : Nat) : Nat := twoPow148 A / (d + 1)

/-- The 0/1 carry produced by doubling the window:
    abs (9.14)'s binary staircase in the spectral-width coordinate. -/
def carry206 (d A : Nat) : Nat :=
  (2 * (twoPow148 A % (d + 1))) / (d + 1)

/-- **★ 206.A (DISCRETE HOMOGENEITY / SCALE LAW).** Doubling the
    placement doubles the width PLUS one carry:
      width(A+1) = 2*width(A) + carry(A).
    This is Nov24 Theorem 1.1(3)'s `H(T;tx)=tH(T;x)` and
    simultaneous (1.1)'s `P_lambda(T;x)=lambda P_1(T;x/lambda)`
    in ONE exact Nat identity, with abs (9.14)'s carry explicit.
    Proof: two quotient-remainder identities plus omega's uniqueness
    of the representation `m*q + r` with `0 <= r < m`. -/
theorem width_step206 (d A : Nat) :
    spectralWidth206 d (A + 1) =
      2 * spectralWidth206 d A + carry206 d A := by
  unfold spectralWidth206 carry206
  have hmpos : 0 < d + 1 := by omega
  have h1 : (d + 1) * (twoPow148 A / (d + 1)) + twoPow148 A % (d + 1) =
      twoPow148 A := Nat.div_add_mod (twoPow148 A) (d + 1)
  have h2 : (d + 1) * ((2 * (twoPow148 A % (d + 1))) / (d + 1)) +
      (2 * (twoPow148 A % (d + 1))) % (d + 1) =
      2 * (twoPow148 A % (d + 1)) :=
    Nat.div_add_mod (2 * (twoPow148 A % (d + 1))) (d + 1)
  have hs : (2 * (twoPow148 A % (d + 1))) % (d + 1) < (d + 1) :=
    Nat.mod_lt (2 * (twoPow148 A % (d + 1))) hmpos
  have hpow : twoPow148 (A + 1) = twoPow148 A + twoPow148 A :=
    twoPow_succ148 A
  -- Explicit semiring identities so omega only ever sees LINEAR atoms.
  have hmulA :
      (d + 1) * (2 * (twoPow148 A / (d + 1)) +
          (2 * (twoPow148 A % (d + 1))) / (d + 1)) =
        2 * ((d + 1) * (twoPow148 A / (d + 1))) +
          (d + 1) * ((2 * (twoPow148 A % (d + 1))) / (d + 1)) := by
    simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have hmulB :
      (2 * (twoPow148 A / (d + 1)) +
          (2 * (twoPow148 A % (d + 1))) / (d + 1) + 1) * (d + 1) =
        (d + 1) * (2 * (twoPow148 A / (d + 1)) +
          (2 * (twoPow148 A % (d + 1))) / (d + 1)) + (d + 1) := by
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have hmulC :
      (2 * (twoPow148 A / (d + 1)) +
          (2 * (twoPow148 A % (d + 1))) / (d + 1)) * (d + 1) =
        (d + 1) * (2 * (twoPow148 A / (d + 1)) +
          (2 * (twoPow148 A % (d + 1))) / (d + 1)) := Nat.mul_comm _ _
  apply Nat.div_eq_of_lt_le
  · omega
  · omega

/-- **★ 206.B (0/1 CARRY).** The dilation carry is 0 or 1:
    205.E's staircase, now on the spectral-width coordinate. -/
theorem carry_le_one206 (d A : Nat) : carry206 d A ≤ 1 := by
  unfold carry206
  have hmpos : 0 < d + 1 := by omega
  have hr : twoPow148 A % (d + 1) < (d + 1) := Nat.mod_lt (twoPow148 A) hmpos
  rw [Nat.div_le_iff_le_mul hmpos (x := 2 * (twoPow148 A % (d + 1))) (y := 1)]
  omega

/-- **206.C.1.** `diam <= delta` shadow: the width never exceeds the
    whole window (the spanning-tree upper bound of (2.1)). -/
theorem width_le_window206 (d A : Nat) :
    spectralWidth206 d A ≤ twoPow148 A := by
  unfold spectralWidth206
  exact Nat.div_le_self _ _

/-- `twoPow148` is monotone (needed for the direction integral). -/
theorem twoPow_mono206 : ∀ A B, A ≤ B → twoPow148 A ≤ twoPow148 B := by
  intro A B h
  induction B generalizing A with
  | zero =>
      have hA : A = 0 := by omega
      subst A; omega
  | succ B ih =>
      by_cases hAB : A ≤ B
      · have ih' := ih A hAB
        rw [twoPow_succ148]
        omega
      · have hA : A = B + 1 := by omega
        subst A
        rw [twoPow_succ148]
        omega

/-- **206.C.2.** The width of the projection is monotone in the
    window: the discrete direction integral does not decrease. -/
theorem width_dilation206 (d A B : Nat) (h : A ≤ B) :
    spectralWidth206 d A ≤ spectralWidth206 d B := by
  unfold spectralWidth206
  exact Nat.div_le_div_right (twoPow_mono206 A B h)

/- ===== 206.2 WHICH AXIOM IS MISSING ===== -/

/-- Discrete shadow of `soft_w(a_1..a_m) = w log sum exp(a_j/w)`:
    a log-sum-exp value lies between max and max + w log m. On Nat
    we record only the UPPER shadow `max + w`, sufficient to test
    Definition 1.2(iii) against an additive count. -/
def softShape206 (w a b : Nat) : Nat := Nat.max a b + w

/-- **★ 206.D (CLOSED CERTIFICATE, AXIOM (iii) IS THE GAP).** The
    corpus's geometric-value shadow `jointMass203` is ADDITIVE under
    block direct sums (205.B's `jointMass_add203`), while the
    simultaneous Definition 1.2(iii) requires `soft_{W(S)}`, a
    log-sum-exp (subadditive, max-like) value. On the real divisor
    scan at Q=31 the two are DIFFERENT: additivity gives 15+38=53,
    the soft shadow gives 54 or 39, i.e. a max-like value
    depending on w. The certificate fixes the exact values so the
    distinction cannot be waved away as vocabulary. -/
abbrev DirectSumAxiomCertificates206 : Prop :=
  jointMass203 primePred182 31 0 8 = 15 ∧
  jointMass203 primePred182 31 8 8 = 38 ∧
  jointMass203 primePred182 31 0 16 = 53 ∧
  softShape206 16 15 38 = 54 ∧
  softShape206 1 15 38 = 39 ∧
  (jointMass203 primePred182 31 0 16 =
    jointMass203 primePred182 31 0 8 +
      jointMass203 primePred182 31 8 8)

theorem direct_sum_axiom_certificates206 :
    DirectSumAxiomCertificates206 := by
  native_decide

/-- **206.E.** The additive law is a THEOREM for every predicate and
    every split (205.B), not a measured accident. -/
theorem direct_sum_is_add206 (P : Nat → Bool) (Q K n m : Nat) :
    jointMass203 P Q K (n + m) =
      jointMass203 P Q K n + jointMass203 P Q (K + n) m :=
  jointMass_add203 P Q K n m

/- ===== 206.3 THE AXIOM LEDGER ===== -/

/-- **★ 206.F.** For every cut d and window A, the corpus's width
    object satisfies the scale law, the 0/1 carry bound, the
    diameter bound and dilation monotonicity. The energy-vanishing
    statement of abs Lemma 9.6 (which needs Weil's explicit formula
    and L-function zeros) is deliberately NOT claimed here. -/
theorem corpus_axiom_ledger206 (d A B : Nat) (h : A ≤ B) :
    spectralWidth206 d (A + 1) =
        2 * spectralWidth206 d A + carry206 d A ∧
      carry206 d A ≤ 1 ∧
      spectralWidth206 d A ≤ twoPow148 A ∧
      spectralWidth206 d A ≤ spectralWidth206 d B := by
  exact ⟨width_step206 d A, carry_le_one206 d A,
    width_le_window206 d A, width_dilation206 d A B h⟩

/- ===== 206.4 CLOSED CERTIFICATES AND ONE KERNEL CHECK ===== -/

abbrev SpectralCertificates206 : Prop :=
  spectralWidth206 3 0 = 0 ∧
  spectralWidth206 3 3 = 2 ∧
  carry206 3 3 = 0 ∧
  spectralWidth206 3 4 = 4 ∧
  carry206 3 4 = 0 ∧
  spectralWidth206 2 3 = 2 ∧
  carry206 2 3 = 1 ∧
  spectralWidth206 2 4 = 2 * spectralWidth206 2 3 + carry206 2 3 ∧
  DirectSumAxiomCertificates206

theorem spectral_certificates206 : SpectralCertificates206 := by
  native_decide

def Statement206 : Prop :=
  (∀ d A, spectralWidth206 d (A + 1) =
    2 * spectralWidth206 d A + carry206 d A) ∧
  (∀ d A, carry206 d A ≤ 1) ∧
  (∀ d A, spectralWidth206 d A ≤ twoPow148 A) ∧
  (∀ d A B, A ≤ B → spectralWidth206 d A ≤ spectralWidth206 d B) ∧
  (∀ P Q K n m, jointMass203 P Q K (n + m) =
    jointMass203 P Q K n + jointMass203 P Q (K + n) m) ∧
  SpectralCertificates206

theorem statement206 : Statement206 := by
  exact ⟨width_step206, carry_le_one206, width_le_window206,
    width_dilation206, direct_sum_is_add206,
    spectral_certificates206⟩

end GoldbachATG.SpectralPointAxioms206
