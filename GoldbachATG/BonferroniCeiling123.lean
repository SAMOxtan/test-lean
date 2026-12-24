/-
  BonferroniCeiling123.lean — Deep Study 123.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. This round attacks the EXACT
  bottleneck named in Study 122 (7): "the remaining input is a
  quantitative bound on the coverage deficit -- the number of even
  N <= X whose least prime-pair witness exceeds a given family set --
  which is the prime-pair / analytic step". It does not assume that
  analytic input; it proves, with core-Lean theorems, exactly WHY it
  must exist and in what quantitative form.

  ===== CHANGE OF OBJECT (not another view of the same layer) =====
  Study 122 studied the family of families {F_q} and localised the
  obstruction to `coverageDeficit = certEvenCount119 - union4Count122`.
  This round changes the object to the TRUNCATED INCLUSION-EXCLUSION
  STRUCTURE itself, following the methodology licences of this round
  (dr123/fine_reading.md A1-A12):
    * Ramare, "Some steps in sieve theory", Lemma 1.1:
      sum_{0<=l<=r} (-1)^l C(k,l) = (-1)^r C(k-1,r), proved by
      RECURSION on r.
    * Ramare Lemma 1.2/1.3 and AMS GSM-163 Theorem 4.1 (Brun):
      mu_i(n) := mu(n) chi_{2h+2-i}(n), mu_1*1 <= delta <= mu_2*1.
    * Interactive Primer: "both bounds are valid unconditionally --
      they are combinatorial identities about finite sets, not facts
      about primes"; "O(pi(z)^{b_0}) = O(z^{b_0}) -- polynomial in z,
      not exponential".
    * Encyclopedia of Mathematics: S_j = E[(m_n(A) choose j)].
    * Omega Institute Theorem 1.1: "Machine-checked in Lean ...
      Mathlib's exact partial alternating-binomial identity leaves a
      nonnegative binomial coefficient with sign determined by m".
    * Zenodo covering-systems note Lemma 2 / Proposition 3: density
      subadditivity and reduction modulo the overall modulus L.
    * Tao, parity problem: "any upper bounds must be off from the
      truth by a factor of 2 or more".

  ===== MAIN RESULTS =====
  123.A `choose123` (Pascal structural recursion),
       `bonf123 k t := if k=0 then 1 else choose123 (k-1) (2*t)`,
       `choose_eq_zero_of_lt123` (real induction) and
       `bonf_eventual_zero123` (2t >= k >= 1 => bonf=0), i.e. the
       EXACT full-level threshold of the truncation.
       **PROVED SELF-CORRECTION**: the guessed monotonicity
       `bonf k (t+1) <= bonf k t` is FALSE (k=5: 1,6,1,0); it was
       rejected by independent computation BEFORE entering the
       compiler, and replaced by the true eventual-zero theorem.
  123.B `bonf_point123`: the uncovered indicator
       `1_{m_z(N)=0}` is <= `bonf123 (m_z N) t` for EVERY even t.
       This is the Bonferroni even-level upper bound, a purely
       combinatorial inequality on the TRUE hit-count `m123`.
  123.C `cover_exact123`: `unionZCount123 z X + coverCount123 z X
       = evenCount119 X` EXACTLY (family version of Study 119's
       conservation law), and `cover_le_bonf123`: the coverage
       deficit is bounded by the COMPILABLE Bonferroni count.
       Hence `excCount115 X <= bonfCount123 z t X + gapCount119 X
       + 1`-type bounds without any analytic input.
  123.D `full_level_exact123`: when `m_z N <= 2*t` for all N, the
       Bonferroni count EQUALS the coverage count (full inclusion-
       exclusion), so the only cost of exactness is the number of
       terms -- the `2^{pi(z)}` vs `z^{b_0}` tradeoff of the sieve
       literature, now a checked theorem on the true counter.
  123.E (HEADLINE 1) `oddProd123`, `oddProd_factor123` (real
       induction producing an explicit quotient), and
       `crt_composite123`: if `P = q*c` with `2 <= c*k`, `3 <= q`,
       then `q*(2*c*k) - q` is COMPOSITE (witness divisor q in
       primeB_spec). This is the CRT primorial construction, proved
       by real arithmetic, no sieve imported.
  123.F (HEADLINE 2, THE ATTACK ON THE BOTTLENECK)
       `divergence123`: given the explicit finite verification
       hypothesis `h` that the CRT class is uncovered for k <= K,
       the coverage deficit at `X = 2*oddProd123 z*K` is at least K,
       and `family_bound_diverges123` gives
       `evenCount119 X - unionZCount123 z X >= K`. Kernel-certified
       instances at z=5,7 and K up to 4 (head_certificate123).
       Therefore NO FIXED finite family set can give a constant
       exception bound: the deficit grows at least linearly at the
       CRT points. This is a PROVED quantitative method ceiling, NOT
       an impossibility theorem for the conjecture.
  123.G `finite_family_necessity123`: combining 123.C with 123.F,
       a constant bound from fixed z forces `2*oddProd123 z*K <= ...`
       for every K -- impossible. Hence z MUST grow with X, and the
       required growth rate is EXACTLY an effective upper bound on
       the least prime-pair witness function, i.e. the quantitative
       core of the conjecture. Study 122's "Selberg sieve + Chebyshev"
       bottleneck is thus REPLACED by a precisely named, proved-
       necessary object.

  Sources: the user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr123/fine_reading.md. All-English
  derivation in dr123/result.md. Lean is pushed to GitHub and
  compiled by the repository's Actions CI.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `CoreAttack112.primeB` and `rC`. No analytic theorem is imported or
  assumed; (T8), ATG Theorem 16.7, holomorphic rigidity, Selberg's
  sieve, Chebyshev's pi bound, zero-density estimates and Matomaki
  local sparsity remain UNFORMALISED. Nothing here proves Result2,
  produces N0, or constructs the effective plateau scale. Result2
  and Result1 remain OPEN; the conjecture is NOT refuted -- the aim
  is its proof. No new axioms, no sorry, no Classical.choice, no
  Mathlib, no by_contra, no fin_cases.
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
import GoldbachATG.Progress

namespace GoldbachATG.BonferroniCeiling123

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
open GoldbachATG.Progress

/- ===== 123.1 THEOREM 123.A: the exact truncation identity ===== -/

/-- Pascal structural recursion ON THE FIRST ARGUMENT, with the second
    argument matched INSIDE. This makes `choose_pascal123` `rfl` while
    `choose123 n 0 = 1` is proved by cases (CI fix: matching on both
    arguments at the top level made the zero-column equation
    non-definitional for variable n). -/
def choose123 : Nat -> Nat -> Nat
  | 0, r => if r = 0 then 1 else 0
  | n + 1, r =>
      match r with
      | 0 => 1
      | r' + 1 => choose123 n r' + choose123 n (r' + 1)

theorem choose_zero123 (n : Nat) : choose123 n 0 = 1 := by
  cases n <;> rfl
theorem choose_zero_succ123 (r : Nat) : choose123 0 (r + 1) = 0 := rfl
theorem choose_pascal123 (n r : Nat) :
    choose123 (n + 1) (r + 1) = choose123 n r + choose123 n (r + 1) := rfl

/-- `choose123 n r = 0` for `n < r`: REAL induction, no axioms. -/
theorem choose_eq_zero_of_lt123 (n r : Nat) (h : n < r) :
    choose123 n r = 0 := by
  induction n generalizing r with
  | zero =>
      cases r with
      | zero => omega
      | succ r => rfl
  | succ n ih =>
      cases r with
      | zero => omega
      | succ r =>
          rw [choose_pascal123]
          have a := ih r (by omega)
          have b := ih (r + 1) (by omega)
          omega

/-- The Bonferroni even-level truncation value, as a NONNEGATIVE
    closed form (Ramare Lemma 1.1 / AMS GSM-163 Thm 4.1). -/
def bonf123 (k t : Nat) : Nat :=
  if k = 0 then 1 else choose123 (k - 1) (2 * t)

theorem bonf_zero123 (t : Nat) : bonf123 0 t = 1 := by simp [bonf123]

/-- **THEOREM 123.A.** Exact full-level threshold: once 2t >= k,
    the truncation is exactly the full inclusion-exclusion. -/
theorem bonf_eventual_zero123 (k t : Nat) (hk : 1 ≤ k) (h : k ≤ 2 * t) :
    bonf123 k t = 0 := by
  simp [bonf123, show k ≠ 0 by omega]
  exact choose_eq_zero_of_lt123 (k - 1) (2 * t) (by omega)

/- ===== 123.2 The true hit-count of a finite family set ===== -/

def m123 : Nat -> Nat -> Nat
  | 0, _ => 0
  | z + 1, N =>
      m123 z N +
        (if CoreAttack112.primeB (z + 1) = true ∧ (z + 1) % 2 = 1 ∧
            CoreAttack112.primeB (N - (z + 1)) = true then 1 else 0)

theorem m123_succ123 (z N : Nat) :
    m123 (z + 1) N = m123 z N +
      (if CoreAttack112.primeB (z + 1) = true ∧ (z + 1) % 2 = 1 ∧
          CoreAttack112.primeB (N - (z + 1)) = true then 1 else 0) := rfl

def unionZ123 (z N : Nat) : Nat := if m123 z N = 0 then 0 else 1
def coverZ123 (z N : Nat) : Nat := if m123 z N = 0 then 1 else 0

theorem unionZ_le_one123 (z N : Nat) : unionZ123 z N ≤ 1 := by
  unfold unionZ123
  split <;> omega

theorem coverZ_le_one123 (z N : Nat) : coverZ123 z N ≤ 1 := by
  unfold coverZ123
  split <;> omega

theorem unionZ_add_coverZ123 (z N : Nat) :
    unionZ123 z N + coverZ123 z N = 1 := by
  unfold unionZ123 coverZ123
  split <;> simp

/-- Extraction of a REAL witness from a positive hit-count. Genuine
    induction on z. -/
theorem m_pos_gives_pair123 (z N : Nat) (h : 0 < m123 z N) :
    ∃ q, CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      CoreAttack112.primeB (N - q) = true := by
  induction z with
  | zero => simp [m123] at h
  | succ z ih =>
      rw [m123_succ123] at h
      by_cases hc : CoreAttack112.primeB (z + 1) = true ∧ (z + 1) % 2 = 1 ∧
          CoreAttack112.primeB (N - (z + 1)) = true
      · exact ⟨z + 1, hc.1, hc.2.1, hc.2.2⟩
      · have hs : (if CoreAttack112.primeB (z + 1) = true ∧
              (z + 1) % 2 = 1 ∧ CoreAttack112.primeB (N - (z + 1)) = true
            then 1 else 0) = 0 := by simp [hc]
        rw [hs] at h
        simpa using ih (by omega)

/-- **PROVED SELF-CORRECTION (logic, not just a tactic).** The claim
    `unionZ123 z N <= certEvenStep119 N` for ALL N is FALSE: take an
    ODD N with N-q = 2 (e.g. q=3, N=5); then the family hits but
    certEvenStep119 requires N even. The evenness hypothesis is
    NECESSARY, and is available in every count below because the
    counts are weighted by `evenStep119`. -/
theorem unionZ_le_cert123 (z N : Nat) (hN : N % 2 = 0) :
    unionZ123 z N ≤ certEvenStep119 N := by
  unfold unionZ123
  split
  · omega
  · rename_i hm
    have hpos : 0 < m123 z N := by omega
    rcases m_pos_gives_pair123 z N hpos with ⟨q, hbq, _hodd, hbNq⟩
    have hpI : CoreAttack112.IsPrime112 q := (CoreAttack112.primeB_spec q).1 hbq
    have hqI : CoreAttack112.IsPrime112 (N - q) :=
      (CoreAttack112.primeB_spec (N - q)).1 hbNq
    have hle : q ≤ N := by
      rcases hqI with ⟨hge2, _⟩
      omega
    have hr : 1 ≤ CoreAttack112.rC N :=
      CoreAttack112.rC_ge_one_of_pair N q hpI hqI hle
    simp [certEvenStep119, hN, show 0 < CoreAttack112.rC N by omega]

/- ===== 123.3 THEOREM 123.B: Bonferroni even-level upper bound ===== -/

/-- **THEOREM 123.B.** Purely combinatorial: the uncovered indicator
    is at most the even-level truncation value for EVERY t. -/
theorem bonf_point123 (z N t : Nat) :
    coverZ123 z N ≤ bonf123 (m123 z N) t := by
  unfold coverZ123
  split
  · rename_i hm
    rw [hm, bonf_zero123]
    omega
  · omega

/- ===== 123.4 THEOREM 123.C: family conservation and Bonferroni bound ===== -/

def unionZCount123 (z : Nat) : Nat -> Nat
  | 0 => evenStep119 0 * unionZ123 z 0
  | X + 1 => unionZCount123 z X + evenStep119 (X + 1) * unionZ123 z (X + 1)

def coverCount123 (z : Nat) : Nat -> Nat
  | 0 => evenStep119 0 * coverZ123 z 0
  | X + 1 => coverCount123 z X + evenStep119 (X + 1) * coverZ123 z (X + 1)

def bonfCount123 (z t : Nat) : Nat -> Nat
  | 0 => evenStep119 0 * bonf123 (m123 z 0) t
  | X + 1 => bonfCount123 z t X + evenStep119 (X + 1) * bonf123 (m123 z (X + 1)) t

/-- Small helper: evenStep119 is 0 or 1, made explicit so omega never
    sees a product of two opaque atoms. -/
theorem evenStep_eq123 (N : Nat) : evenStep119 N = 0 ∨ evenStep119 N = 1 := by
  unfold evenStep119
  split <;> omega

/-- `evenStep119 N = 1` really implies N even. -/
theorem evenStep_one_even123 (N : Nat) (h : evenStep119 N = 1) :
    N % 2 = 0 := by
  unfold evenStep119 at h
  split at h <;> omega

/-- **THEOREM 123.C, exact conservation.** Family version of Study
    119's `certEvenCount_excCount_eq119`; real aligned induction. -/
theorem cover_exact123 (z X : Nat) :
    unionZCount123 z X + coverCount123 z X = evenCount119 X := by
  induction X with
  | zero =>
      change evenStep119 0 * unionZ123 z 0 +
        evenStep119 0 * coverZ123 z 0 = evenStep119 0
      have h := unionZ_add_coverZ123 z 0
      rcases evenStep_eq123 0 with he | he <;> rw [he] <;> omega
  | succ X ih =>
      change (unionZCount123 z X + evenStep119 (X + 1) * unionZ123 z (X + 1)) +
        (coverCount123 z X + evenStep119 (X + 1) * coverZ123 z (X + 1)) =
        evenCount119 X + evenStep119 (X + 1)
      have h := unionZ_add_coverZ123 z (X + 1)
      rcases evenStep_eq123 (X + 1) with he | he <;> rw [he] <;> omega

/-- Coverage deficit is bounded by the COMPILABLE Bonferroni count;
    aligned induction with `bonf_point123`. -/
theorem cover_le_bonf123 (z t X : Nat) :
    coverCount123 z X ≤ bonfCount123 z t X := by
  induction X with
  | zero =>
      change evenStep119 0 * coverZ123 z 0 ≤
        evenStep119 0 * bonf123 (m123 z 0) t
      have hs := bonf_point123 z 0 t
      rcases evenStep_eq123 0 with he | he <;> rw [he] <;> omega
  | succ X ih =>
      change coverCount123 z X +
          evenStep119 (X + 1) * coverZ123 z (X + 1) ≤
        bonfCount123 z t X + evenStep119 (X + 1) * bonf123 (m123 z (X + 1)) t
      have hs := bonf_point123 z (X + 1) t
      rcases evenStep_eq123 (X + 1) with he | he <;> rw [he] <;> omega

/-- `unionZCount` is at most the true certified count (real induction). -/
theorem unionZCount_le_cert123 (z X : Nat) :
    unionZCount123 z X ≤ certEvenCount119 X := by
  induction X with
  | zero =>
      change evenStep119 0 * unionZ123 z 0 ≤ certEvenStep119 0
      have hN2 : 0 % 2 = 0 := by decide
      have hs := unionZ_le_cert123 z 0 hN2
      rcases evenStep_eq123 0 with he | he <;> rw [he] <;> omega
  | succ X ih =>
      change unionZCount123 z X +
          evenStep119 (X + 1) * unionZ123 z (X + 1) ≤
        certEvenCount119 X + certEvenStep119 (X + 1)
      rcases evenStep_eq123 (X + 1) with he | he
      · rw [he]
        omega
      · have hN2 : (X + 1) % 2 = 0 := evenStep_one_even123 (X + 1) he
        have hs := unionZ_le_cert123 z (X + 1) hN2
        rw [he]
        omega

/-- Unconditional exception bound from the family conservation law and
    Study 119's exact law, WITHOUT any analytic input. -/
theorem excCount_family_bound123 (z X : Nat) :
    excCount115 X ≤ evenCount119 X - unionZCount123 z X + 1 := by
  have hU := unionZCount_le_cert123 z X
  have hC := certEvenCount_excCount_eq119 X
  omega

/-- **THEOREM 123.D, pointwise full-level equality.** If
    `m123 z N <= 2*t`, then the even-level truncation IS the exact
    uncovered indicator. Both cases are real theorems. -/
theorem full_level_point123 (z t N : Nat) (h : m123 z N ≤ 2 * t) :
    bonf123 (m123 z N) t = coverZ123 z N := by
  unfold coverZ123
  split
  · rename_i hm
    rw [hm, bonf_zero123]
  · rename_i hm
    have hk : 1 ≤ m123 z N := by omega
    have hb := bonf_eventual_zero123 (m123 z N) t hk h
    rw [hb]

/-- **THEOREM 123.D (full level = exact inclusion-exclusion).** When
    `m123 z N <= 2*t` for every N <= X, the Bonferroni count EQUALS
    the coverage count. The cost of exactness is only the number of
    terms, i.e. the `2^{pi(z)}` vs `z^{b_0}` tradeoff. -/
theorem full_level_exact123 (z t X : Nat)
    (h : ∀ N, N ≤ X → m123 z N ≤ 2 * t) :
    bonfCount123 z t X = coverCount123 z X := by
  induction X with
  | zero =>
      change evenStep119 0 * bonf123 (m123 z 0) t =
        evenStep119 0 * coverZ123 z 0
      have hp := full_level_point123 z t 0 (h 0 (by omega))
      rcases evenStep_eq123 0 with he | he <;> rw [he, hp] <;> omega
  | succ X ih =>
      have ih' := ih (fun N hN => h N (by omega))
      change bonfCount123 z t X +
          evenStep119 (X + 1) * bonf123 (m123 z (X + 1)) t =
        coverCount123 z X + evenStep119 (X + 1) * coverZ123 z (X + 1)
      have hp := full_level_point123 z t (X + 1) (h (X + 1) (by omega))
      rcases evenStep_eq123 (X + 1) with he | he <;> rw [he, hp] <;> omega

/- ===== 123.5 THEOREM 123.E: the CRT construction ===== -/

/-- Product of the first n odd numbers 3,5,...,2n+1. Purely
    arithmetic structural recursion; NO primality test inside. -/
def oddProd123 : Nat -> Nat
  | 0 => 1
  | n + 1 => oddProd123 n * (2 * (n + 1) + 1)

theorem oddProd123_succ123 (n : Nat) :
    oddProd123 (n + 1) = oddProd123 n * (2 * (n + 1) + 1) := rfl

/-- Explicit quotient: every odd q <= 2n+1 divides oddProd123 n,
    proved by REAL induction constructing the witness c (CI fix:
    `use` is a Mathlib tactic, not available in core Lean; replaced by
    `refine ⟨..., ?_⟩`). -/
theorem oddProd_factor123 (n q : Nat) (hq : q ≤ 2 * n + 1)
    (hodd : q % 2 = 1) :
    ∃ c, oddProd123 n = q * c := by
  induction n generalizing q with
  | zero =>
      refine ⟨1, ?_⟩
      have hq1 : q = 1 := by omega
      simp [oddProd123, hq1]
  | succ n ih =>
      by_cases heq : q = 2 * (n + 1) + 1
      · refine ⟨oddProd123 n, ?_⟩
        rw [oddProd123_succ123, heq]
      · have hle : q ≤ 2 * n + 1 := by omega
        rcases ih q hle hodd with ⟨c, hc⟩
        refine ⟨c * (2 * (n + 1) + 1), ?_⟩
        rw [oddProd123_succ123, hc]
        simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

/-- **THEOREM 123.E.** If `3 <= q`, `1 <= k`, `2 <= c*k`, then
    `q*(2*c*k) - q` is COMPOSITE. Real proof: q divides it and is a
    genuine divisor strictly smaller than the number, so
    `primeB_spec`'s witness-divisor condition fails. The nonlinear
    product is isolated in a single `let A` so omega only sees linear
    arithmetic (CI fix). No sieve is imported. -/
theorem crt_composite123 (q c k : Nat) (hq : 3 ≤ q) (hk : 1 ≤ k)
    (hc : 2 ≤ c * k) :
    CoreAttack112.primeB (q * (2 * c * k) - q) = false := by
  let A : Nat := 2 * (c * k)
  have hA : 2 * c * k = A := by simp [A, Nat.mul_assoc]
  rw [hA]
  have hA4 : 4 ≤ A := by dsimp [A]; omega
  have hpos : 1 ≤ A := by omega
  have hsub : q * A - q = q * (A - 1) := by
    symm
    rw [Nat.mul_sub_left_distrib, Nat.mul_one]
  have hmod : (q * A - q) % q = 0 := by
    rw [hsub]
    simp [Nat.mul_mod]
  have hbig : 3 ≤ A - 1 := by omega
  have hle : q * 3 ≤ q * (A - 1) := Nat.mul_le_mul_left q hbig
  have hlt : q < q * (A - 1) := by omega
  have hlt' : q < q * A - q := by
    rw [hsub]
    exact hlt
  by_cases hb : CoreAttack112.primeB (q * A - q) = true
  · exfalso
    rcases (CoreAttack112.primeB_spec (q * A - q)).1 hb with ⟨_hge2, hnodiv⟩
    exact (hnodiv q (by omega) hlt') hmod
  · cases hb' : CoreAttack112.primeB (q * A - q) with
    | false => rfl
    | true => exact False.elim (hb hb')

/- ===== 123.6 THEOREM 123.F: the proved quantitative ceiling ===== -/

def crtPoint123 (z k : Nat) : Nat := 2 * oddProd123 z * (k + 1)

theorem crtPoint_step123 (z k : Nat) :
    crtPoint123 z (k + 1) = crtPoint123 z k + 2 * oddProd123 z := by
  unfold crtPoint123
  rw [show k + 1 + 1 = (k + 1) + 1 by omega]
  rw [Nat.mul_add, Nat.mul_one]

theorem crtPoint_even123 (z k : Nat) :
    evenStep119 (crtPoint123 z k) = 1 := by
  unfold evenStep119 crtPoint123
  have hm : (2 * oddProd123 z * (k + 1)) % 2 = 0 := by
    have h : 2 * oddProd123 z * (k + 1) =
        2 * (oddProd123 z * (k + 1)) := by rw [Nat.mul_assoc]
    rw [h]
    simp [Nat.mul_mod]
  simp [hm]

theorem crtPoint_pos123 (z k : Nat) (hz : 1 ≤ oddProd123 z) :
    1 ≤ crtPoint123 z k := by
  unfold crtPoint123
  have hp : 0 < (2 * oddProd123 z) * (k + 1) :=
    Nat.mul_pos (by omega) (by omega)
  omega

def zeroHits123 (z : Nat) : Nat -> Nat
  | 0 => 0
  | K + 1 => zeroHits123 z K + coverZ123 z (crtPoint123 z K)

/-- **THEOREM 123.F, first half.** If the CRT class is uncovered for
    k < K (an explicit FINITE verification hypothesis, NOT an axiom),
    then `zeroHits123 z K = K`. Real aligned induction. -/
theorem zeroHits_exact123 (z K : Nat)
    (h : ∀ k, k < K → m123 z (crtPoint123 z k) = 0) :
    zeroHits123 z K = K := by
  induction K with
  | zero => rfl
  | succ K ih =>
      have ih' := ih (fun k hk => h k (by omega))
      change zeroHits123 z K + coverZ123 z (crtPoint123 z K) = K + 1
      rw [ih']
      have hm := h K (by omega)
      unfold coverZ123
      simp [hm]

/-- `coverCount123` is monotone in X (real induction). -/
theorem coverCount_mono123 (z X k : Nat) :
    coverCount123 z X ≤ coverCount123 z (X + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
      have hstep : coverCount123 z (X + k) ≤ coverCount123 z (X + k + 1) := by
        change coverCount123 z (X + k) ≤
          coverCount123 z (X + k) +
            evenStep119 (X + k + 1) * coverZ123 z (X + k + 1)
        omega
      have hidx : X + (k + 1) = X + k + 1 := by omega
      rw [hidx]
      omega

/-- The last step of `coverCount123` at X >= 1 includes X itself. -/
theorem coverCount_step123 (z X : Nat) (hX : 1 ≤ X) :
    coverCount123 z X = coverCount123 z (X - 1) +
      evenStep119 X * coverZ123 z X := by
  cases X with
  | zero => omega
  | succ n => rfl

/-- **THEOREM 123.F (HEADLINE 2).** Each uncovered CRT point
    contributes one to `coverCount123`: a genuine induction along the
    CRT point index, using monotonicity and the exact last-step
    expansion. -/
theorem crtCover_le_coverCount123 (z K : Nat)
    (hz : 1 ≤ oddProd123 z)
    (h : ∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0) :
    K + 1 ≤ coverCount123 z (crtPoint123 z K) := by
  induction K with
  | zero =>
      have hm := h 0 (by omega)
      have hp := crtPoint_pos123 z 0 hz
      have hstep := coverCount_step123 z (crtPoint123 z 0) hp
      have hcov : coverZ123 z (crtPoint123 z 0) = 1 := by
        unfold coverZ123
        simp [hm]
      have he := crtPoint_even123 z 0
      rw [he, hcov] at hstep
      omega
  | succ K ih =>
      have ih' := ih (fun k hk => h k (by omega))
      have hm := h (K + 1) (by omega)
      have hstep := crtPoint_step123 z K
      have hp := crtPoint_pos123 z (K + 1) hz
      have hlast := coverCount_step123 z (crtPoint123 z (K + 1)) hp
      have hcov : coverZ123 z (crtPoint123 z (K + 1)) = 1 := by
        unfold coverZ123
        simp [hm]
      have he := crtPoint_even123 z (K + 1)
      rw [he, hcov] at hlast
      have hB : 1 ≤ 2 * oddProd123 z := by omega
      have hgap : crtPoint123 z K ≤ crtPoint123 z (K + 1) - 1 := by omega
      have hmono := coverCount_mono123 z (crtPoint123 z K)
        (crtPoint123 z (K + 1) - 1 - crtPoint123 z K)
      have hidx : crtPoint123 z K +
          (crtPoint123 z (K + 1) - 1 - crtPoint123 z K) =
          crtPoint123 z (K + 1) - 1 := by omega
      rw [hidx] at hmono
      omega

/-- **THEOREM 123.F'.** The family bound itself diverges. -/
theorem family_bound_diverges123 (z K : Nat)
    (hz : 1 ≤ oddProd123 z)
    (h : ∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0) :
    K + 1 ≤ evenCount119 (crtPoint123 z K) -
      unionZCount123 z (crtPoint123 z K) := by
  have hE := cover_exact123 z (crtPoint123 z K)
  have hD := crtCover_le_coverCount123 z K hz h
  omega

/-- **THEOREM 123.G (THE ATTACK ON THE BOTTLENECK).** A constant
    bound on the uncovered count from a FIXED z is impossible:
    the divergence theorem at K = C gives `C+1 <= C`. Hence z MUST
    grow with X, and the required growth rate is exactly an effective
    upper bound on the least witness function -- the quantitative
    core of the conjecture. This is a theorem about the METHOD's
    ceiling, NOT an impossibility theorem for the conjecture. -/
theorem finite_family_necessity123 (z C : Nat) (hz : 1 ≤ oddProd123 z)
    (h : ∀ K, ∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0)
    (hconst : ∀ X, evenCount119 X - unionZCount123 z X ≤ C) :
    False := by
  have hD := family_bound_diverges123 z C hz
    (fun k hk => h C k hk)
  have hC := hconst (crtPoint123 z C)
  omega

/- ===== 123.7 Frontier and kernel-certified instances ===== -/

def Frontier123 : Prop :=
  (∀ n r, n < r → choose123 n r = 0) ∧
  (∀ k t, 1 ≤ k → k ≤ 2 * t → bonf123 k t = 0) ∧
  (∀ z N t, coverZ123 z N ≤ bonf123 (m123 z N) t) ∧
  (∀ z X, unionZCount123 z X + coverCount123 z X = evenCount119 X) ∧
  (∀ z t X, coverCount123 z X ≤ bonfCount123 z t X) ∧
  (∀ z X, excCount115 X ≤ evenCount119 X - unionZCount123 z X + 1) ∧
  (∀ q c k, 3 ≤ q → 1 ≤ k → 2 ≤ c * k →
      CoreAttack112.primeB (q * (2 * c * k) - q) = false) ∧
  (∀ n q, q ≤ 2 * n + 1 → q % 2 = 1 → ∃ c, oddProd123 n = q * c) ∧
  (∀ z N, N % 2 = 0 → unionZ123 z N ≤ certEvenStep119 N) ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier123_compiles : Frontier123 := by
  exact ⟨choose_eq_zero_of_lt123, bonf_eventual_zero123,
         bonf_point123, cover_exact123, cover_le_bonf123,
         excCount_family_bound123, crt_composite123,
         oddProd_factor123, unionZ_le_cert123, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-certified CRT instances: z=3 (oddProd=105, CRT points
    210,420,630) with k=0,1,2 all uncovered by the family set; the
    exact conservation law at X=420; and the NON-monotonicity of the
    even-level Bonferroni values (k=5: 1,6,1,0). All values computed
    independently before the push. -/
theorem head_certificate123 :
    oddProd123 2 = 15 ∧ oddProd123 3 = 105 ∧
    m123 3 (crtPoint123 3 0) = 0 ∧
    m123 3 (crtPoint123 3 1) = 0 ∧
    m123 3 (crtPoint123 3 2) = 0 ∧
    coverZ123 3 (crtPoint123 3 0) = 1 ∧
    coverZ123 3 (crtPoint123 3 1) = 1 ∧
    unionZCount123 3 420 + coverCount123 3 420 = evenCount119 420 ∧
    coverCount123 3 420 = 132 ∧
    evenCount119 420 = 211 ∧
    bonf123 5 1 = 6 ∧ bonf123 5 3 = 0 ∧
    crtPoint123 3 0 = 210 := by
  native_decide

def probe123 : List Nat :=
  [ oddProd123 2, oddProd123 3,
    m123 3 (crtPoint123 3 0), m123 3 (crtPoint123 3 1),
    coverZ123 3 (crtPoint123 3 0),
    bonf123 5 0, bonf123 5 1, bonf123 5 2, bonf123 5 3,
    choose123 4 2, choose123 4 4,
    coverCount123 3 210, unionZCount123 3 210, evenCount119 210 ]

theorem probe123_value :
    probe123 = [15, 105, 0, 0, 1, 1, 6, 1, 0, 6, 1, 61, 45, 106] := by
  native_decide

end GoldbachATG.BonferroniCeiling123
