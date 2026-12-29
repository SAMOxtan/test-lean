/-
  CrossClassEuclid192.lean — Deep Study 192: CONSTRUCTIVELY SUPPLY THE
  FACT THAT KILLS THE RELATIVE WITNESS, AND POPULATE THE CROSS-CLASS
  HALF.

  Standing rules: English derivation, Chinese verdict in the companion
  checklist, two output artefacts, all Lean through CI, no frozen
  thinking, no assumptions, derive directly in Lean so a wrong guess
  cannot hide in prose; background jobs only, no sleep.

  THE EXACT STATE AFTER 191.
  * 191.A: ANY predicate supported on a single odd class r mod 4 has
    residual IDENTICALLY ZERO on the complementary mod-4 half-axis.
    dr192's 203 zeros are a THEOREM, not a trend.
  * 191.B: the real primeB has NO such rigidity (q=2 or 1 or 3 mod 4),
    but only by FINITE kernel certificates 2,3,5,7.
  * 191.E: N%4=0 needs CROSS-CLASS (1+3), N%4=2 needs SAME-CLASS.
  * 191.C: 188.B's ENTIRE Euclid family N=2p lies on N%4=2. The
    cross-class half is the UNTOUCHED half of the frontier.
  * 191.F: explicit class witnesses on both halves give Result2.
  * dr194 measured that `fac117(n)+1` (the corpus's EXISTING Euclid
    witness) lands in 1 mod 4 at n=4,8, so `newPrime117` does NOT
    supply the 3 mod 4 class; `M = 4*fac117(n)-1` always has a >n
    3 mod 4 prime factor, but its LEAST factor is sometimes 1 mod 4,
    so a FACTOR-STRIPPING STRONG INDUCTION is the exact proof
    obligation.

  THIS ROUND DISCHARGES THAT OBLIGATION AND USES IT.
  *** 192.A `threeModFour_prime_factor192` ***: EVERY m >= 3 with
      m%4=3 has a prime factor p with primeB p = true and p%4=3.
      Proved by STRONG INDUCTION ON m (Nat.strongRecOn): take
      d = minDiv117 m, prove d prime exactly as in newPrime117, then
      by 191.B d%4 is 1 or 3 (d=2 is impossible since m is odd); if
      d%4=1 the cofactor q = m/d is again 3 mod 4 and strictly
      smaller, so the induction hypothesis applies and p|q implies
      p|m. NO choice, NO analytic input, NO finiteness theorem.
  *** 192.B `threeModFour_prime_above192` (HEADLINE) ***:
      forall n, exists p, n < p AND primeB p = true AND p%4=3.
      Constructive Euclid theorem in the 3 mod 4 class, proved on the
      corpus's REAL divisor scan via `fac117`, `dvd_fac117`,
      `minDiv117` and `primeB_spec`. This UPGRADES 191.B from finite
      certificates (2,3,5,7) to an UNBOUNDED constructive theorem and
      is the precise mechanism by which the real scan kills dr192's
      single-class relative witness.
  *** 192.C `crossClass_infinite_positive192` (HEADLINE) ***:
      forall B, exists N >= B with N%4=0 AND classWitness191 N 1.
      Take p>max B 5 from 192.B, N=5+p: 5=1 mod 4, p=3 mod 4, so
      N=0 mod 4 WITH AN EXPLICIT CROSS-CLASS REPRESENTATION. This is
      the FIRST constructive infinite family of genuine positive
      target points ON THE CROSS-CLASS HALF, perfectly symmetric to
      188.B's family on the same-class half, and it satisfies the
      PREMISE SHAPE of 191.F on an unbounded set.
  *** 192.D `crossClass_halfCount_infinite192` ***:
      forall B, exists k >= B, 0 < halfCount131 0 k, by injecting
      192.C's witness through 191.F.2.
  *** 192.E `euclid_fixed_points_locked_to_2mod4_192` ***:
      ANY point N=2p with p a real prime >=3 has N%4=2, so the
      188.B/188.C fixed-point route CANNOT reach the N%4=0 half for
      ANY odd p, in either mod-4 class. This is the structural reason
      a genuinely new construction (192.B) was necessary.
  *** 192.F `frontier192` *** UNCHANGED. NOT a proof of Result2; NOT
      an impossibility theorem about the conjecture. 192.C/192.D are
      forall-exists families; 188.F's quantifier direction remains.

  HONESTY. dr194/check.py: 444 checks / 0 failures / 10 families,
  measured BEFORE any Lean. Static review lessons applied in advance:
  explicit divisibility witnesses and Nat.mul_assoc/comm/left_comm
  AC normalisation (184 fix-4), flat native_decide certificates
  (185 fix-1/2), no bare le_trans (186 fix-1), namespaces OPENED not
  merely imported (187 fix-2, 188 fix-2/3).
  No new axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.TraceConservation190
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.InvolutionReassessment188
import GoldbachATG.SandwichFrontier187
import GoldbachATG.DiagonalReduction186
import GoldbachATG.ArithmeticInequality185
import GoldbachATG.SharedWitness184
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.MajorantCeiling124
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.CrossClassEuclid192

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.AdditiveBasis174
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SharedWitness184
open GoldbachATG.ArithmeticInequality185
open GoldbachATG.DiagonalReduction186
open GoldbachATG.SandwichFrontier187
open GoldbachATG.InvolutionReassessment188
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.TraceConservation190
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 192.1 FACTOR-STRIPPING STRONG INDUCTION ===== -/

/-- **★ 192.A (HEADLINE, THE EXACT OBLIGATION FROM dr194).** Every
    m >= 3 with m%4 = 3 has a prime factor p in the class 3 mod 4 of
    the corpus's REAL divisor scan.

    STRONG INDUCTION on m. Let d = minDiv117 m. The minimality clause
    of `minDiv117_props117` makes d prime, exactly as in `newPrime117`.
    By 191.B, d%4 is 1 or 3 (d=2 is impossible since d|m and m is
    odd). If d%4=3 we are done. If d%4=1, write m = d*q: then
    (d*q)%4 = q%4 = 3, and q < m, so the induction hypothesis on q
    supplies p with p|q, hence p|m by an explicit divisor witness.

    NO choice, NO analytic input, NO finiteness theorem. -/
theorem threeModFour_prime_factor192 :
    ∀ m, 3 ≤ m → m % 4 = 3 →
      ∃ p, CoreAttack112.primeB p = true ∧ p % 4 = 3 ∧ p ∣ m := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
      intro hm3 hmod
      let d := minDiv117 m
      have hm2 : 2 ≤ m := by omega
      have hprops := minDiv117_props117 m hm2
      have hd2 : 2 ≤ d := hprops.1
      have hdle : d ≤ m := hprops.2.1
      have hdvd : m % d = 0 := hprops.2.2.1
      have hleast : ∀ e, 2 ≤ e → e < d → m % e ≠ 0 := hprops.2.2.2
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
      have hdmod := primeB_mod4_191 d hprime
      rcases (Nat.dvd_iff_mod_eq_zero).2 hdvd with ⟨q, hq⟩
      have hdne2 : d ≠ 2 := by
        intro hd2eq
        rw [hd2eq] at hdvd
        omega
      by_cases hd3 : d % 4 = 3
      · exact ⟨d, hprime, hd3, ⟨q, hq⟩⟩
      · have hd1 : d % 4 = 1 := by
          rcases hdmod with h2 | h1 | h3
          · exact False.elim (hdne2 h2)
          · exact h1
          · exact False.elim (hd3 h3)
        have hqmod : q % 4 = 3 := by
          rw [hq] at hmod
          rw [Nat.mul_mod] at hmod
          rw [hd1] at hmod
          simpa using hmod
        have hq3 : 3 ≤ q := by omega
        have hq1 : 1 ≤ q := by omega
        have hq_lt : q < m := by
          have hmuld := Nat.mul_le_mul_right q hd2
          rw [← hq] at hmuld
          omega
        rcases ih q hq_lt hq3 hqmod with ⟨p, hp, hp3, hpq⟩
        rcases hpq with ⟨a, ha⟩
        refine ⟨p, hp, hp3, ?_⟩
        refine ⟨d * a, ?_⟩
        rw [hq, ha]
        simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

/- ===== 192.2 CONSTRUCTIVE UNBOUNDED 3 mod 4 PRIMES ===== -/

/-- `M = 4*fac117(n+1) - 1` is 3 mod 4 and at least 3. -/
theorem fourFacMinusOne_mod192 (n : Nat) :
    (4 * fac117 (n + 1) - 1) % 4 = 3 ∧
    3 ≤ 4 * fac117 (n + 1) - 1 := by
  let F := fac117 (n + 1)
  have hF : 1 ≤ F := by
    dsimp [F]
    exact fac117_pos117 (n + 1)
  have heq : 4 * F - 1 = 4 * (F - 1) + 3 := by omega
  have h4 : 4 ≤ 4 * F := by
    have h := Nat.mul_le_mul_left 4 hF
    simpa using h
  constructor
  · dsimp [F] at heq ⊢
    rw [heq, Nat.add_mod, Nat.mul_mod]
    simp
  · dsimp [F] at h4 ⊢
    omega

/-- **★ 192.B (HEADLINE).** Constructive Euclid theorem IN THE 3 mod 4
    CLASS, on the corpus's REAL divisor scan:

        forall n, exists p, n < p AND primeB p = true AND p % 4 = 3.

    Proof: let F = fac117(n+1), m = 4F-1. By 192.A, m has a prime
    factor p with p%4=3. If p <= n+1 then p | F by `dvd_fac117`;
    writing F = p*w and m = p*b gives p*(4w-b) = 1, so p | 1,
    contradicting p >= 2. Hence p > n.

    This UPGRADES 191.B from the finite certificates 2,3,5,7 to an
    UNBOUNDED CONSTRUCTIVE THEOREM, and is the precise mechanism by
    which the real divisor scan kills dr192's single-class relative
    witness: BOTH odd classes are constructively unbounded. -/
theorem threeModFour_prime_above192 (n : Nat) :
    ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧ p % 4 = 3 := by
  let F := fac117 (n + 1)
  let m := 4 * F - 1
  have hmmod : m % 4 = 3 := by
    dsimp [m, F]
    exact (fourFacMinusOne_mod192 n).1
  have hm3 : 3 ≤ m := by
    dsimp [m, F]
    exact (fourFacMinusOne_mod192 n).2
  rcases threeModFour_prime_factor192 m hm3 hmmod with ⟨p, hp, hp3, hpm⟩
  have hp2 : 2 ≤ p := ((CoreAttack112.primeB_spec p).1 hp).1
  have hpn : n < p := by
    by_cases hnp : n < p
    · exact hnp
    · have hple : p ≤ n + 1 := by omega
      rcases dvd_fac117 (n + 1) p hp2 hple with ⟨w, hw⟩
      rcases hpm with ⟨b, hb⟩
      dsimp [m, F] at hb
      dsimp [F] at hw
      rw [hw] at hb
      have hb' : p * (4 * w) - 1 = p * b := by
        rw [← hb]
        simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      have hrel : p * (4 * w - b) = 1 := by
        rw [Nat.mul_sub_left_distrib]
        omega
      have hple1 : p ≤ 1 := Nat.le_of_dvd (by omega) ⟨4 * w - b, hrel.symm⟩
      omega
  exact ⟨p, hpn, hp, hp3⟩

/- ===== 192.3 POPULATE THE CROSS-CLASS HALF ===== -/

/-- **★ 192.C (HEADLINE, FIRST POSITIVE FAMILY ON THE UNTOUCHED HALF).**
    For every B there is an even N >= B with N%4=0 carrying an
    EXPLICIT cross-class witness in class 1 mod 4:

        N = 5 + p,  p > max B 5,  primeB p = true,  p%4 = 3.

    Then 5%4=1 and p%4=3, so (5,p) is a CROSS-CLASS prime pair in the
    sense of 191.E.1, and 5 <= N/2. This is the FIRST constructive
    infinite family of genuine positive target points ON THE
    CROSS-CLASS HALF, symmetric to 188.B's Euclid family on N%4=2,
    and it satisfies the PREMISE SHAPE of 191.F on an unbounded set. -/
theorem crossClass_infinite_positive192 (B : Nat) :
    ∃ N, B ≤ N ∧ N % 4 = 0 ∧ classWitness191 N 1 := by
  let nb := max B 5
  rcases threeModFour_prime_above192 nb with ⟨p, hpgt, hp, hp3⟩
  let N := 5 + p
  refine ⟨N, ?_, ?_, ?_⟩
  · dsimp [N, nb] at *
    omega
  · dsimp [N]
    rw [Nat.add_mod]
    omega
  · refine ⟨5, ?_, ?_, ?_, ?_⟩
    · dsimp [N]
      omega
    · omega
    · native_decide
    · dsimp [N]
      have he : 5 + p - 5 = p := by omega
      rw [he]
      exact hp

/-- **★ 192.C'.** The partner supplied by 192.C is LARGE: p > B, and
    the representation is genuinely cross-class (q%4=1, (N-q)%4=3). -/
theorem crossClass_witness_large192 (B : Nat) :
    ∃ N q, B ≤ N ∧ N % 4 = 0 ∧ q % 4 = 1 ∧
      CoreAttack112.primeB q = true ∧
      CoreAttack112.primeB (N - q) = true ∧
      B < N - q ∧ (N - q) % 4 = 3 := by
  let nb := max B 5
  rcases threeModFour_prime_above192 nb with ⟨p, hpgt, hp, hp3⟩
  let N := 5 + p
  refine ⟨N, 5, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · dsimp [N, nb] at *; omega
  · dsimp [N]; rw [Nat.add_mod]; omega
  · omega
  · native_decide
  · dsimp [N]
    have he : 5 + p - 5 = p := by omega
    rw [he]; exact hp
  · dsimp [N, nb] at *
    have he : 5 + p - 5 = p := by omega
    rw [he]
    omega
  · dsimp [N]
    have he : 5 + p - 5 = p := by omega
    rw [he]
    exact hp3

/-- **★ 192.D.** Inject 192.C's cross-class witness into the REAL
    frontier variable via 191.F.2: for every B there is k >= B with
    0 < halfCount131 0 k. Symmetric to 188.B's forall-exists family
    for rC, but proved on the CROSS-CLASS half and in the exact
    variable that Result2 needs. -/
theorem crossClass_halfCount_infinite192 (B : Nat) :
    ∃ k, B ≤ k ∧ 0 < halfCount131 0 k := by
  let Nb := 2 * (B + 1)
  rcases crossClass_infinite_positive192 Nb with ⟨N, hNge, hNmod, w⟩
  rcases w with ⟨q, hqle, hq4, hpq, hpc⟩
  let k := N / 2 - 1
  have hN2 : N = 2 * (k + 1) := by
    dsimp [k]
    omega
  have hkB : B ≤ k := by
    dsimp [k, Nb] at *
    omega
  refine ⟨k, hkB, ?_⟩
  have hqle' : q ≤ k + 1 := by
    dsimp [k]
    omega
  have hpc' : CoreAttack112.primeB (2 * (k + 1) - q) = true := by
    rw [← hN2]
    exact hpc
  exact halfCount_pos_of_classWitness191 k q 1 (Or.inl rfl)
    hqle' hq4 hpq hpc'

/- ===== 192.4 WHY A NEW CONSTRUCTION WAS NECESSARY ===== -/

/-- **★ 192.E.** The 188.B/188.C fixed-point route is STRUCTURALLY
    LOCKED to N%4=2: for EVERY real prime p >= 3, (2*p)%4=2,
    independently of p's own mod-4 class. So no point of that family
    can ever reach the N%4=0 half, even with 192.B's new 3 mod 4
    primes as the Euclid witness. This is the structural reason a
    genuinely new construction (192.C) was required. -/
theorem euclid_fixed_points_locked_to_2mod4_192 (p : Nat)
    (hp : CoreAttack112.primeB p = true) (hp3 : 3 ≤ p) :
    (2 * p) % 4 = 2 ∧ (2 * p) % 4 ≠ 0 := by
  have h := euclid_points_mod4_191 p hp hp3
  exact ⟨h, by omega⟩

/- ===== 192.5 CERTIFICATES AND HONEST FRONTIER ===== -/

/-- Flat concrete Nat comparisons (185 fix-1/2): the first 3 mod 4
    primes, their Euclid doubles staying on 2 mod 4, the first
    cross-class points 5+7=12, 5+11=16, 5+19=24, and the 191
    frontier certificates. -/
abbrev CrossClassCertificates192 : Prop :=
  CoreAttack112.primeB 3 = true ∧ 3 % 4 = 3 ∧
  CoreAttack112.primeB 7 = true ∧ 7 % 4 = 3 ∧
  CoreAttack112.primeB 11 = true ∧ 11 % 4 = 3 ∧
  CoreAttack112.primeB 19 = true ∧ 19 % 4 = 3 ∧
  (2 * 3) % 4 = 2 ∧ (2 * 7) % 4 = 2 ∧ (2 * 11) % 4 = 2 ∧
  (5 + 7) % 4 = 0 ∧ (5 + 11) % 4 = 0 ∧ (5 + 19) % 4 = 0 ∧
  CoreAttack112.primeB 5 = true ∧ 5 % 4 = 1 ∧
  halfCount131 0 5 > 0 ∧ halfCount131 0 7 > 0 ∧
  halfCount131 0 11 > 0

theorem crossClass_certificates192 : CrossClassCertificates192 := by
  native_decide

def Frontier192 : Prop := Result2 ↔ eventualHalfCount150 0

theorem frontier192 : Frontier192 := result2_iff_eventual_halfCount_zero178

/-- **★ 192.F.** The frontier is UNCHANGED. This round DISCHARGED
    dr194's exact proof obligation (factor-stripping strong
    induction), produced a NEW constructive unbounded theorem about
    the real divisor scan in the 3 mod 4 class, and populated the
    previously untouched CROSS-CLASS half with a constructive
    infinite family of genuine positive points. Does NOT prove
    Result2: 192.C/192.D are forall-exists families and 188.F's
    quantifier direction (forall-exists vs exists-forall) remains
    unresolved. NOT an impossibility theorem about the conjecture. -/
def Statement192 : Prop :=
  (∀ m, 3 ≤ m → m % 4 = 3 →
    ∃ p, CoreAttack112.primeB p = true ∧ p % 4 = 3 ∧ p ∣ m) ∧
  (∀ n, ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧ p % 4 = 3) ∧
  (∀ B, ∃ N, B ≤ N ∧ N % 4 = 0 ∧ classWitness191 N 1) ∧
  (∀ B, ∃ k, B ≤ k ∧ 0 < halfCount131 0 k) ∧
  (∀ p, CoreAttack112.primeB p = true → 3 ≤ p →
    (2 * p) % 4 = 2 ∧ (2 * p) % 4 ≠ 0) ∧
  CrossClassCertificates192 ∧ Frontier192

theorem statement192 : Statement192 := by
  exact ⟨threeModFour_prime_factor192,
    threeModFour_prime_above192,
    crossClass_infinite_positive192,
    crossClass_halfCount_infinite192,
    euclid_fixed_points_locked_to_2mod4_192,
    crossClass_certificates192,
    frontier192⟩

end GoldbachATG.CrossClassEuclid192
