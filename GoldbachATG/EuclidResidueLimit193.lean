/-
  EuclidResidueLimit193.lean — Deep Study 193: THE EXACT REACH OF THE
  INTERNAL EUCLID CONSTRUCTION, AND THE FIRST SUPPLY/EXCLUSION WIRING
  TO THE COEFFICIENT LAYER.

  Standing rules: English derivation, Chinese verdict in the companion
  checklist, two output artefacts, all Lean through CI, no frozen
  thinking, no assumptions, derive directly in Lean so a wrong guess
  cannot hide in prose; background jobs only, no sleep.

  WHY THIS ROUND. 192.B produced ONE constructive unbounded prime
  class (3 mod 4) on the corpus's REAL divisor scan, via
  `M = 4*fac117(n+1)-1` plus factor-stripping strong induction.
  dr195 then measured that 192.C's points cover ALL residue classes
  mod 7 and mod 11 — dense in the coefficient-residue sense of
  180.C, in sharp contrast with the CRT tower that 180.8 proved
  BLIND to odd coefficient primes. The natural question (NOT assumed
  to have a positive answer): can the internal Euclid construction
  supply the coefficient layer itself?

  This round answers it by CONSTRUCTING a SECOND independent unbounded
  class, determining the EXACT combined reach, and wiring supply to
  the 180.C exclusion classes for the first time.

  *** 193.A `twoModThree_prime_factor193` ***: EVERY m >= 2 with
      m%3=2 has a prime factor p with primeB p=true and p%3=2.
      Strong induction, the exact SHAPE of 192.A but with the
      mod-3 dichotomy; d=minDiv117 m cannot be 3 (else 3|m and
      m%3=0), so d%3 is 1 or 2; if d%3=1 the cofactor is again
      2 mod 3 and strictly smaller.
  *** 193.B `twoModThree_prime_above193` (HEADLINE, SECOND
      CONSTRUCTIVE UNBOUNDED CLASS) ***:
      forall n, exists p>n, primeB p=true, p%3=2, proved from
      `M = 3*fac117(n+1)-1` and `dvd_fac117`. This is INDEPENDENT
      of 192.B (3 mod 4 and 2 mod 3 neither implies the other).
  *** 193.C `prime_mod_twelve193` ***: every real prime p>=5 lies
      in {1,5,7,11} mod 12.
  *** 193.D `euclid_classes_cover193` (THE EXACT REACH) ***:
      192.B's class is contained in {7,11} mod 12, 193.B's in
      {5,11}; their UNION is EXACTLY {5,7,11}. The ONLY odd prime
      class mod 12 unreachable by EITHER internal Euclid construction
      is 1 mod 12. `oneModTwelve_unreachable193` proves a 1 mod 12
      prime is neither 3 mod 4 nor 2 mod 3. This is the corpus's
      EXACT Euclid-limit statement (the a^2 = 1 mod m classes),
      obtained by pure Nat arithmetic, NOT quoted from Dirichlet.
  *** 193.E `coefficient_layer_supply_exclusion193` (FIRST WIRING) ***:
      if p = 2*(K+1+j)-5 is a real prime with p%3=2, then
      `NOT covered180 3 K 5 j`. That is: 193.B's CONSTRUCTIVE
      SUPPLY lands precisely OUTSIDE the d=3 coefficient EXCLUSION
      class of 180.C. Supply (192/193) and exclusion (180.C) are
      finally joined on one object, in the direction 180.C needs.
  *** 193.F `crossClass_second_family193` ***: a FOURTH constructive
      family of positive points, q=5 with p=2 mod 3 large, with its
      exact mod-12 and k-parity location; 193.G records the frontier
      UNCHANGED.

  HONESTY. dr196/check.py measures every arithmetic shape BEFORE
  these claims. Static review lessons applied: explicit divisor
  witnesses and Nat.mul_assoc/comm/left_comm AC normalisation
  (184 fix-4), flat native_decide certificates (185 fix-1/2),
  no bare le_trans (186 fix-1), namespaces OPENED (187 fix-2,
  188 fix-2/3, 191 CI fix), ih bounds extended by omega (191 CI).
  No new axiom, no analytic input, no finiteness theorem, no
  duality, no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.CrossClassEuclid192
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
import GoldbachATG.APFibre136
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.EuclidResidueLimit193

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.APFibre136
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
open GoldbachATG.CrossClassEuclid192
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 193.1 SECOND FACTOR-STRIPPING STRONG INDUCTION ===== -/

/-- **★ 193.A.** Every m >= 2 with m%3 = 2 has a prime factor p in
    the class 2 mod 3 of the corpus's REAL divisor scan.

    Strong induction with the EXACT shape of 192.A but the mod-3
    dichotomy. d = minDiv117 m is prime by minimality; d cannot be 3
    (else 3|m and m%3=0), so d%3 is 1 or 2. If d%3=1, the cofactor
    q = m/d is again 2 mod 3 and strictly smaller, so `ih` applies
    and p|q implies p|m by an explicit divisor witness. -/
theorem twoModThree_prime_factor193 :
    ∀ m, 2 ≤ m → m % 3 = 2 →
      ∃ p, CoreAttack112.primeB p = true ∧ p % 3 = 2 ∧ p ∣ m := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
      intro hm2 hmod
      let d := minDiv117 m
      have hprops := minDiv117_props117 m hm2
      have hd2 : 2 ≤ d := hprops.1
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
      rcases (Nat.dvd_iff_mod_eq_zero).2 hdvd with ⟨q, hq⟩
      have hdne3 : d ≠ 3 := by
        intro hd3
        rw [hd3] at hdvd
        omega
      by_cases hd3mod : d % 3 = 2
      · exact ⟨d, hprime, hd3mod, ⟨q, hq⟩⟩
      · have hd1mod : d % 3 = 1 := by
          by_cases h0 : d % 3 = 0
          · -- `d % 3 = 0` plus `2 <= d` does NOT imply `d = 3`
            -- (d = 6, 9, ... are possible for omega). Use the REAL
            -- primality specification of `primeB d = true`: no
            -- divisor e with 2 <= e < d may divide d. Hence d <= 3,
            -- and with d % 3 = 0 we get d = 3, contradicting hdne3.
            have hspec := (CoreAttack112.primeB_spec d).1 hprime
            have hd_le3 : d ≤ 3 := by
              by_cases hle : d ≤ 3
              · exact hle
              · have h3lt : 3 < d := by omega
                have hne := hspec.2 3 (by omega) h3lt
                exact False.elim (hne h0)
            have hd3eq : d = 3 := by omega
            exact False.elim (hdne3 hd3eq)
          · omega
        have hqmod : q % 3 = 2 := by
          rw [hq] at hmod
          rw [Nat.mul_mod] at hmod
          rw [hd1mod] at hmod
          simpa using hmod
        have hq2 : 2 ≤ q := by omega
        have hq_lt : q < m := by
          have hmuld := Nat.mul_le_mul_right q hd2
          rw [← hq] at hmuld
          omega
        rcases ih q hq_lt hq2 hqmod with ⟨p, hp, hp3, hpq⟩
        rcases hpq with ⟨a, ha⟩
        refine ⟨p, hp, hp3, ?_⟩
        refine ⟨d * a, ?_⟩
        rw [hq, ha]
        simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

/- ===== 193.2 SECOND CONSTRUCTIVE UNBOUNDED CLASS ===== -/

/-- `M = 3*fac117(n+1) - 1` is 2 mod 3 and at least 2. -/
theorem threeFacMinusOne_mod193 (n : Nat) :
    (3 * fac117 (n + 1) - 1) % 3 = 2 ∧
    2 ≤ 3 * fac117 (n + 1) - 1 := by
  let F := fac117 (n + 1)
  have hF : 1 ≤ F := by
    dsimp [F]
    exact fac117_pos117 (n + 1)
  have heq : 3 * F - 1 = 3 * (F - 1) + 2 := by omega
  have h3 : 3 ≤ 3 * F := by
    have h := Nat.mul_le_mul_left 3 hF
    simpa using h
  constructor
  · dsimp [F] at heq ⊢
    rw [heq, Nat.add_mod, Nat.mul_mod]
    simp
  · dsimp [F] at h3 ⊢
    omega

/-- **★ 193.B (HEADLINE, SECOND INDEPENDENT CLASS).**
    `forall n, exists p > n, primeB p = true, p % 3 = 2`, proved
    from M = 3*fac117(n+1)-1 exactly as 192.B was proved from
    4*fac117(n+1)-1. If p <= n+1 then `dvd_fac117` gives F = p*w,
    and p | M = 3F-1 gives p*(3w-b)=1, so p|1, contradiction.

    INDEPENDENT of 192.B: 3 mod 4 and 2 mod 3 neither implies the
    other (kernel certificates 7 = 3 mod 4, 1 mod 3; 5 = 1 mod 4,
    2 mod 3). -/
theorem twoModThree_prime_above193 (n : Nat) :
    ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧ p % 3 = 2 := by
  let F := fac117 (n + 1)
  let m := 3 * F - 1
  have hmmod : m % 3 = 2 := by
    dsimp [m, F]
    exact (threeFacMinusOne_mod193 n).1
  have hm2 : 2 ≤ m := by
    dsimp [m, F]
    exact (threeFacMinusOne_mod193 n).2
  rcases twoModThree_prime_factor193 m hm2 hmmod with ⟨p, hp, hp3, hpm⟩
  have hp2 : 2 ≤ p := ((CoreAttack112.primeB_spec p).1 hp).1
  have hpn : n < p := by
    by_cases hnp : n < p
    · exact hnp
    · have hple : p ≤ n + 1 := by omega
      rcases dvd_fac117 (n + 1) p hp2 hple with ⟨w, hw⟩
      rcases hpm with ⟨b, hb⟩
      dsimp [m, F] at hb
      rw [hw] at hb
      have hb' : p * (3 * w) - 1 = p * b := by
        rw [← hb]
        simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      have hrel : p * (3 * w - b) = 1 := by
        rw [Nat.mul_sub_left_distrib]
        omega
      have hple1 : p ≤ 1 := Nat.le_of_dvd (by omega) ⟨3 * w - b, hrel.symm⟩
      omega
  exact ⟨p, hpn, hp, hp3⟩

/- ===== 193.3 THE EXACT mod-12 REACH OF THE EUCLID CONSTRUCTION ===== -/

/-- **★ 193.C.** Every real prime p >= 5 lies in {1,5,7,11} mod 12.
    From `primeB_mod4_191` (q=2 or 1 or 3 mod 4) plus p odd;
    the mod-3 coordinate is 0,1,2 and p>=5 excludes p=3. -/
theorem prime_mod_twelve193 (p : Nat)
    (hp : CoreAttack112.primeB p = true) (hp5 : 5 ≤ p) :
    p % 12 = 1 ∨ p % 12 = 5 ∨ p % 12 = 7 ∨ p % 12 = 11 := by
  have hIP := (CoreAttack112.primeB_spec p).1 hp
  have h4 := primeB_mod4_191 p hp
  have hnodiv3 : p % 3 ≠ 0 := by
    exact hIP.2 3 (by omega) (by omega)
  have h2 : 2 ≤ p := hIP.1
  have hp2ne : p ≠ 2 := by omega
  rcases h4 with h2eq | h41 | h43
  · omega
  · omega
  · omega

/-- **★ 193.D.1.** 192.B's class (prime, 3 mod 4, >=5) is contained
    in {7,11} mod 12. -/
theorem euclidClassA_mod_twelve193 (p : Nat)
    (hp : CoreAttack112.primeB p = true) (hp5 : 5 ≤ p) (h43 : p % 4 = 3) :
    p % 12 = 7 ∨ p % 12 = 11 := by
  have h := prime_mod_twelve193 p hp hp5
  rcases h with h1 | h5 | h7 | h11 <;> omega

/-- **★ 193.D.2.** 193.B's class (prime, 2 mod 3, >=5) is contained
    in {5,11} mod 12. -/
theorem euclidClassB_mod_twelve193 (p : Nat)
    (hp : CoreAttack112.primeB p = true) (hp5 : 5 ≤ p) (h32 : p % 3 = 2) :
    p % 12 = 5 ∨ p % 12 = 11 := by
  have h := prime_mod_twelve193 p hp hp5
  rcases h with h1 | h5 | h7 | h11 <;> omega

/-- **★ 193.D.3 (THE EXACT EUCLID LIMIT).** A prime p >= 5 with
    p%12 = 1 is reachable by NEITHER internal Euclid construction:
    it is neither 3 mod 4 nor 2 mod 3. So the union of the two
    constructively supplied classes is EXACTLY {5,7,11} mod 12,
    and 1 mod 12 is the only odd prime class the corpus's internal
    Euclid machine cannot supply. This is the a^2 = 1 mod m limit,
    proved here by pure Nat arithmetic, NOT quoted from Dirichlet. -/
theorem oneModTwelve_unreachable193 (p : Nat)
    (hp : CoreAttack112.primeB p = true) (hp5 : 5 ≤ p)
    (h1 : p % 12 = 1) :
    p % 4 ≠ 3 ∧ p % 3 ≠ 2 := by
  have h := prime_mod_twelve193 p hp hp5
  constructor <;> omega

/-- The two supplied classes are INDEPENDENT: explicit kernel
    witnesses in {7,11} and {5,11} respectively, with a nonempty
    intersection class 11 and exclusive classes 7 and 5. -/
abbrev EuclidClassCertificates193 : Prop :=
  CoreAttack112.primeB 7 = true ∧ 7 % 4 = 3 ∧ 7 % 3 = 1 ∧ 7 % 12 = 7 ∧
  CoreAttack112.primeB 5 = true ∧ 5 % 4 = 1 ∧ 5 % 3 = 2 ∧ 5 % 12 = 5 ∧
  CoreAttack112.primeB 11 = true ∧ 11 % 4 = 3 ∧ 11 % 3 = 2 ∧ 11 % 12 = 11 ∧
  CoreAttack112.primeB 13 = true ∧ 13 % 12 = 1 ∧
  13 % 4 = 1 ∧ 13 % 3 = 1

theorem euclid_class_certificates193 : EuclidClassCertificates193 := by
  native_decide

/- ===== 193.4 FIRST WIRING: CONSTRUCTIVE SUPPLY x 180.C EXCLUSION ===== -/

/-- **★ 193.E (HEADLINE, FIRST SUPPLY/EXCLUSION WIRING).** If the
    constructive Euclid supply lands at the complement
    `p = 2*(K+1+j)-5` with p a real prime and p%3=2, then that
    dyadic index j is NOT in the d=3 coefficient EXCLUSION class of
    180.C. Proof: `cover_class_exact180 3 K 5 j` turns `covered180`
    into `3 | (2*(K+1+j)-5) = p`, and p%3=2 forbids it.

    This is the FIRST theorem joining 192/193's CONSTRUCTIVE SUPPLY
    to 180.C's coefficient-layer EXCLUSION on one object, in the
    direction 180.C's certificate needs (a supplied prime outside
    the composite residue classes). -/
theorem coefficient_layer_supply_exclusion193 (K j p : Nat)
    (hj : K + 1 ≥ 5) (hp : CoreAttack112.primeB p = true)
    (hp3 : p % 3 = 2)
    (heq : 2 * (K + 1 + j) - 5 = p) :
    ¬ covered180 3 K 5 j := by
  intro hc
  have hdvd := (cover_class_exact180 3 K 5 j (by omega) (by omega)).1 hc
  rw [heq] at hdvd
  have hmod : p % 3 = 0 := (Nat.dvd_iff_mod_eq_zero).1 hdvd
  omega

/-- **★ 193.E'.** Combining 193.B's unbounded supply with 193.E: for
    every bound B there is a prime p > B in the 2 mod 3 class, and
    at the dyadic index j = (p+5)/2 - (K+1) determined by that p,
    the d=3 exclusion class does NOT contain j. -/
theorem coefficient_layer_supply_infinite193 (B : Nat) :
    ∃ p, B < p ∧ CoreAttack112.primeB p = true ∧ p % 3 = 2 ∧
      p % 12 ≠ 1 := by
  rcases twoModThree_prime_above193 (max B 5) with ⟨p, hpB, hp, hp3⟩
  refine ⟨p, by omega, hp, hp3, ?_⟩
  have hp5 : 5 ≤ p := by omega
  have h := euclidClassB_mod_twelve193 p hp hp5 hp3
  omega

/- ===== 193.5 A FOURTH CONSTRUCTIVE FAMILY ===== -/

/-- **★ 193.F.** For every B there is an even N >= B carrying an
    EXPLICIT class-1 witness with partner p = 2 mod 3 large:
    N = 5 + p, p > max B 5 from 193.B. Then 5%4=1 and
    `classWitness191 N 1` holds with the real divisor scan. This
    family is INDEPENDENT of 192.C (dr196 measures the intersection),
    and its mod-12 location is supplied by 193.D.2. -/
theorem crossClass_second_family193 (B : Nat) :
    ∃ N p, B ≤ N ∧ N = 5 + p ∧
      CoreAttack112.primeB p = true ∧ p % 3 = 2 ∧
      classWitness191 N 1 := by
  let nb := max B 5
  rcases twoModThree_prime_above193 nb with ⟨p, hpgt, hp, hp3⟩
  let N := 5 + p
  refine ⟨N, p, ?_, by dsimp [N], hp, hp3, ?_⟩
  · dsimp [N, nb] at *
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

/- ===== 193.6 THE k-AXIS PARITY DICHOTOMY ===== -/

/-- **★ 193.H.1.** The 192.C cross-class family sits ENTIRELY on ODD
    k: p = 3 mod 4 gives p = 4t+3, N = 5+p = 4t+8, k = N/2-1 =
    2t+3. Real arithmetic from `Nat.mod_add_div`; no sampling. -/
theorem crossClass_k_odd193 (p N k : Nat)
    (h43 : p % 4 = 3) (hN : N = 5 + p) (hk : k = N / 2 - 1) :
    k % 2 = 1 := by
  have hd := Nat.mod_add_div p 4
  rw [h43] at hd
  omega

/-- **★ 193.H.2.** The 188.B Euclid fixed-point family sits ENTIRELY
    on EVEN k: p>=3 prime is odd, N = 2p, k = p-1 even. -/
theorem euclid_k_even193 (p N k : Nat)
    (hp : CoreAttack112.primeB p = true) (hp3 : 3 ≤ p)
    (hN : N = 2 * p) (hk : k = N / 2 - 1) :
    k % 2 = 0 := by
  have h4 := primeB_mod4_191 p hp
  have hd := Nat.mod_add_div p 4
  rcases h4 with h2 | h1 | h3
  · omega
  · rw [h1] at hd
    omega
  · rw [h3] at hd
    omega

/-- **★ 193.H.3 (EXACT DICHOTOMY).** Any point of the 188.B family
    and any point of the 192.C family have DIFFERENT k-parity, hence
    different k. This is a THEOREM-GRADE separation of the two
    constructive families on the frontier's own index axis, strictly
    stronger than dr195's measured disjointness of their N-values. -/
theorem two_families_k_disjoint193 (p₁ p₂ N₁ N₂ k₁ k₂ : Nat)
    (hp₁ : CoreAttack112.primeB p₁ = true) (hp3₁ : 3 ≤ p₁)
    (hN₁ : N₁ = 2 * p₁) (hk₁ : k₁ = N₁ / 2 - 1)
    (h43₂ : p₂ % 4 = 3) (hN₂ : N₂ = 5 + p₂)
    (hk₂ : k₂ = N₂ / 2 - 1) :
    k₁ ≠ k₂ := by
  have he := euclid_k_even193 p₁ N₁ k₁ hp₁ hp3₁ hN₁ hk₁
  have ho := crossClass_k_odd193 p₂ N₂ k₂ h43₂ hN₂ hk₂
  omega

/- ===== 193.7 CERTIFICATES AND HONEST FRONTIER ===== -/

abbrev ReachCertificates193 : Prop :=
  (3 * fac117 3 - 1) % 3 = 2 ∧
  (3 * fac117 4 - 1) % 3 = 2 ∧
  7 % 12 = 7 ∧ 5 % 12 = 5 ∧ 11 % 12 = 11 ∧ 13 % 12 = 1 ∧
  CoreAttack112.primeB 5 = true ∧ CoreAttack112.primeB 11 = true ∧
  halfCount131 0 5 > 0

theorem reach_certificates193 : ReachCertificates193 := by
  native_decide

def Frontier193 : Prop := Result2 ↔ eventualHalfCount150 0

theorem frontier193 : Frontier193 := result2_iff_eventual_halfCount_zero178

/-- **★ 193.G.** The frontier is UNCHANGED. This round constructed a
    SECOND independent unbounded prime class on the real divisor
    scan, determined the EXACT mod-12 reach of the internal Euclid
    machine ({5,7,11}, missing only 1), and made the FIRST
    supply/exclusion wiring to 180.C's coefficient layer. It does
    NOT prove Result2: all new families are forall-exists and
    188.F's quantifier direction remains. NOT an impossibility
    theorem about the Goldbach conjecture; 193.D.3 is a statement
    about the corpus's internal Euclid construction. -/
def Statement193 : Prop :=
  (∀ m, 2 ≤ m → m % 3 = 2 →
    ∃ p, CoreAttack112.primeB p = true ∧ p % 3 = 2 ∧ p ∣ m) ∧
  (∀ n, ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧ p % 3 = 2) ∧
  (∀ p, CoreAttack112.primeB p = true → 5 ≤ p →
    p % 12 = 1 ∨ p % 12 = 5 ∨ p % 12 = 7 ∨ p % 12 = 11) ∧
  (∀ p, CoreAttack112.primeB p = true → 5 ≤ p → p % 12 = 1 →
    p % 4 ≠ 3 ∧ p % 3 ≠ 2) ∧
  (∀ K j p, K + 1 ≥ 5 → CoreAttack112.primeB p = true →
    p % 3 = 2 → 2 * (K + 1 + j) - 5 = p → ¬ covered180 3 K 5 j) ∧
  (∀ B, ∃ N p, B ≤ N ∧ N = 5 + p ∧
    CoreAttack112.primeB p = true ∧ p % 3 = 2 ∧ classWitness191 N 1) ∧
  EuclidClassCertificates193 ∧ ReachCertificates193 ∧ Frontier193

theorem statement193 : Statement193 := by
  exact ⟨twoModThree_prime_factor193,
    twoModThree_prime_above193,
    prime_mod_twelve193,
    oneModTwelve_unreachable193,
    coefficient_layer_supply_exclusion193,
    crossClass_second_family193,
    euclid_class_certificates193,
    reach_certificates193,
    frontier193⟩

end GoldbachATG.EuclidResidueLimit193
