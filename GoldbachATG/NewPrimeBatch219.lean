/-
  Study 219 — THE m-AXIS NEW-PRIME BATCH: ONE TOWER CLASS SUPPLIES
  2n+2 DISTINCT NEW PRIMES AT ONCE, AND FrontPrime217 BECOMES AN
  EXTREMAL PROBLEM FOR THE CORPUS'S OWN minDiv117.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only if the local corpus cannot supply -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  All proofs use ONLY corpus-verified primitives: Nat.dvd_iff_mod_eq_zero,
  Nat.mul_mod, Nat.add_mod, Nat.mod_add_div, omega, minDiv117_props117,
  primeB_spec, oddProd_factor123. NO Nat.Coprime / gcd API, NO classical
  logic, NO by_contra / push_neg, NO Mathlib tactics.

  WHAT 218 LEFT
  -------------
  F_A(m) := 2*A*m - 1 with A = oddProd123 n is the front predecessor on
  tower class n. 218.C: no r|A divides any F_A(m). 218.D: consecutive
  F-values have no common divisor >= 2. 218.E: 217.G's covering moduli
  cannot close the q=1 hatch. External calibration identified the
  missing input as a Dirichlet prime in the progression
  (2A-1) + (m-1)*2A, forbidden by the corpus hard rules.

  FIRST-PRINCIPLES CONSTRUCTION (this round)
  ------------------------------------------
  Let d_m := minDiv117 (F_A(m)), the corpus's OWN Euclid engine applied
  to the m axis. Three exact facts, all constructive:

  (i)  MASTER IDENTITY 2*A*m = F_A(m) + 1 gives (2*A*m) % d = 1
       whenever d | F_A(m); in particular d does NOT divide 2*A.
  (ii) d_m is PRIME (minimality argument copied from newPrime117), and
       d_m > 2n+1: every odd r <= 2n+1 divides A (oddProd_factor123),
       and r=2 / even r cannot divide the odd number 2*A*m-1.
       *** Every prime factor of a front predecessor is a NEW prime,
           outside the whole tower modulus set. ***
  (iii) MOD-EUCLID ELIMINATION (new corpus primitive): if (b*m)%d = 1
       and (b*u)%d = 0 then u%d = 0, because
       u%d = (u*((b*m)%d))%d = (u*(b*m))%d = ((b*u)*m)%d = 0.
       With b = 2*A, u = m-m', this shows that a common prime factor of
       F_A(m) and F_A(m') must divide m-m'. Since 2n+1 >= m-m' > 0
       and d > 2n+1, NO such factor exists.

  Hence the first 2n+2 front predecessors on tower class n have
  PAIRWISE DISTINCT least prime factors, each a new prime > 2n+1:
  a CONSTRUCTIVE BATCH of >= 2n+2 new primes from ONE tower class.
  This is 207's "estimate all positions together to avoid the log m
  term" / ATG's global-object assembly in exact Nat form, and the
  m-axis dual of 192.B / 193.B / newPrime117 (which supply ONE prime
  per step on the n axis).

  KERNEL RESULTS
    ★ 219.A  front_minDiv_new219 : primeB d_m = true AND 2n+1 < d_m.
    ★ 219.B  mod_euclid219 : the corpus's first mod-only Euclid
             elimination lemma.
    ★ 219.C  front_batch_injective219 : m != m' within 2n+2 =>
             d_m != d_m' (the batch certificate).
      219.D  front_batch_lower_bound219 : d_1 <= 2*oddProd123 n - 1,
             i.e. the factorial-scale Euclid gap IS a theorem here
             (195.F on the m axis).
    ★ 219.E  front_prime_iff_minDiv219 :
             FrontPrime217 n m  <=>  minDiv117 (F_A(m)) = F_A(m).
             The surviving coordinate becomes an EXTREMAL problem for
             the corpus's own constructive function, with no analytic
             input imported.
      219.F  native_decide certificates for n = 2..4.

  DEEP CONCLUSION
  ---------------
  218 named the missing input (Dirichlet prime in an AP) and proved the
  covering machine cannot substitute for it. 219 supplies the
  CONSTRUCTIVE SHADOW of that input: >= 2n+2 distinct new primes on one
  tower class, all inside the factorial-scale window, and translates
  "F_A(m) is prime" into "minDiv117 attains its upper bound". The
  analytic gap is therefore now a precise, decidable, single-value
  extremal question about a corpus function -- not a vague methodological
  absence. It is NOT closed: no theorem here proves minDiv117 attains
  F_A(m) for large m.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.MAxisEuclid218
import GoldbachATG.FrontEscape217
import GoldbachATG.ConstructiveGap216
import GoldbachATG.GrowthLawPhase215
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.PrimeDensity117
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.CoreAttack112

namespace GoldbachATG.NewPrimeBatch219

open GoldbachATG.MAxisEuclid218
open GoldbachATG.FrontEscape217
open GoldbachATG.ConstructiveGap216
open GoldbachATG.GrowthLawPhase215
open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.PrimeDensity117
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.CoreAttack112

/- ===== 219.1 THE LEAST-PRIME MAP ON THE m AXIS ===== -/

/-- d_m := minDiv117 (F_A(m)), the corpus's Euclid engine on the m axis. -/
def FrontMinDiv219 (A m : Nat) : Nat := minDiv117 (FrontForm218 A m)

/-- F_A(m) >= 2 for A >= 1, m >= 1 (so minDiv117_props117 applies). -/
theorem front_form_ge_two219 (A m : Nat) (hA : 2 ≤ A) (hm : 1 ≤ m) :
    2 ≤ FrontForm218 A m := by
  have hAm : 2 ≤ A * m := by
    have h := Nat.mul_le_mul hA hm
    simpa using h
  have h4 : 4 ≤ 2 * A * m := by
    have h := Nat.mul_le_mul_left 2 hAm
    simpa [Nat.mul_assoc] using h
  unfold FrontForm218
  omega

/-- **219.A, part 1.** d_m is PRIME. Minimality argument from 117. -/
theorem front_minDiv_prime219 (A m : Nat) (hA : 2 ≤ A) (hm : 1 ≤ m) :
    CoreAttack112.primeB (FrontMinDiv219 A m) = true := by
  let F := FrontForm218 A m
  let d := minDiv117 F
  have hF2 : 2 ≤ F := front_form_ge_two219 A m hA hm
  have hprops := minDiv117_props117 F hF2
  have hd2 : 2 ≤ d := hprops.1
  have hdvd : F % d = 0 := hprops.2.2.1
  have hleast : ∀ e, 2 ≤ e → e < d → F % e ≠ 0 := hprops.2.2.2
  have hprime : CoreAttack112.primeB d = true := by
    apply (CoreAttack112.primeB_spec d).2
    constructor
    · exact hd2
    · intro e he2 helt
      intro he_dvd
      rcases (Nat.dvd_iff_mod_eq_zero).2 he_dvd with ⟨c, hc⟩
      rcases (Nat.dvd_iff_mod_eq_zero).2 hdvd with ⟨b, hb⟩
      have hem : F % e = 0 := by
        apply (Nat.dvd_iff_mod_eq_zero).1
        refine ⟨c * b, ?_⟩
        rw [hb, hc, Nat.mul_assoc]
      exact (hleast e he2 helt) hem
  change CoreAttack112.primeB d = true at hprime ⊢
  exact hprime

/-- **219.A, part 2 (the master congruence).** d | F_A(m) implies
    (2*A*m) % d = 1, so in particular d does NOT divide 2*A. -/
theorem front_master_congruence219 (A m d : Nat) (hA : 1 ≤ A) (hm : 1 ≤ m)
    (hd2 : 2 ≤ d) (hdvd : d ∣ FrontForm218 A m) :
    (2 * A * m) % d = 1 := by
  have hF : FrontForm218 A m % d = 0 := (Nat.dvd_iff_mod_eq_zero).1 hdvd
  rw [front_master_identity218 A m hA hm]
  rw [Nat.add_mod, hF]
  have h1d : 1 % d = 1 := Nat.mod_eq_of_lt (by omega)
  simpa [h1d]

/- ===== 219.2 ★ 219.A: EVERY PRIME FACTOR IS A NEW PRIME ===== -/

/-- **★ 219.A (HEADLINE).** With A = oddProd123 n, n >= 2, m >= 1:
    every r >= 2 dividing F_A(m) satisfies 2n+1 < r. Proof:
    r odd and r <= 2n+1 would give r | A (oddProd_factor123), but
    then r | 2*A*m = F_A(m)+1 and r | F_A(m), so r | 1, impossible.
    r even is impossible because F_A(m) is odd. In particular the
    least prime factor d_m is a NEW prime outside the whole tower
    modulus set {3,5,...,2n+1}. -/
theorem front_divisor_new219 (n m r : Nat) (hn : 2 ≤ n) (hm : 1 ≤ m)
    (hr2 : 2 ≤ r) (hdvd : r ∣ FrontForm218 (oddProd123 n) m) :
    2 * n + 1 < r := by
  let A := oddProd123 n
  have hA : 1 ≤ A := oddProd123_ge_one214 n
  by_cases hle : r ≤ 2 * n + 1
  · exfalso
    have hcong : (2 * A * m) % r = 1 :=
      front_master_congruence219 A m r hA hm hr2 hdvd
    by_cases hodd : r % 2 = 1
    · rcases oddProd_factor123 n r hle hodd with ⟨c, hc⟩
      have hzero : (2 * A * m) % r = 0 := by
        apply (Nat.dvd_iff_mod_eq_zero).1
        change r ∣ 2 * oddProd123 n * m
        rw [hc]
        refine ⟨2 * c * m, ?_⟩
        simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
      omega
    · have hre : 2 ∣ r := (Nat.dvd_iff_mod_eq_zero).2 (by omega)
      rcases hre with ⟨u, hu⟩
      have hdiv := Nat.mod_add_div (2 * A * m) r
      rw [hcong, hu] at hdiv
      simp [Nat.mul_assoc] at hdiv
      omega
  · omega

/-- **219.A' (INSTANTIATION).** d_m itself is prime and new. -/
theorem front_minDiv_new219 (n m : Nat) (hn : 2 ≤ n) (hm : 1 ≤ m) :
    CoreAttack112.primeB (FrontMinDiv219 (oddProd123 n) m) = true ∧
    2 * n + 1 < FrontMinDiv219 (oddProd123 n) m := by
  let A := oddProd123 n
  have hA2 : 2 ≤ A := by
    have h3 := oddProd123_ge_three215 n (by omega)
    dsimp [A]
    omega
  have hF2 : 2 ≤ FrontForm218 A m := front_form_ge_two219 A m hA2 hm
  have hprops := minDiv117_props117 (FrontForm218 A m) hF2
  have hdvd : FrontMinDiv219 A m ∣ FrontForm218 A m := by
    apply (Nat.dvd_iff_mod_eq_zero).2
    exact hprops.2.2.1
  exact ⟨front_minDiv_prime219 A m hA2 hm,
    front_divisor_new219 n m (FrontMinDiv219 A m) hn hm hprops.1 hdvd⟩

/- ===== 219.3 ★ 219.B: MOD-ONLY EUCLID ELIMINATION ===== -/

/-- **★ 219.B (NEW CORPUS PRIMITIVE).** If (b*m)%d = 1 and (b*u)%d = 0
    then u%d = 0. Pure mod arithmetic, no gcd/Coprime API, no classical
    logic:
      u%d = (u*((b*m)%d))%d = (u*(b*m))%d = ((b*u)*m)%d = 0.
    This is Euclid's lemma (p prime, p∤b, p|bu ⇒ p|u) in the only form
    the corpus can certify constructively. -/
theorem mod_euclid219 (d b u m : Nat) (hd : 2 ≤ d)
    (hbm : (b * m) % d = 1) (hbu : (b * u) % d = 0) :
    u % d = 0 := by
  have hA : (u * (b * m)) % d = u % d := by
    rw [Nat.mul_mod, hbm]
    simp
  have hB : (u * (b * m)) % d = 0 := by
    rw [show u * (b * m) = (b * u) * m by
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]]
    rw [Nat.mul_mod, hbu]
    simp
  rw [hA] at hB
  omega

/- ===== 219.4 ★ 219.C: THE BATCH CERTIFICATE ===== -/

/-- Common prime factor of two front predecessors divides the m-gap. -/
theorem front_common_dvd_gap219 (n m m' d : Nat) (hn : 2 ≤ n)
    (hm' : 1 ≤ m') (hm : m' ≤ m) (hd2 : 2 ≤ d)
    (hd1 : d ∣ FrontForm218 (oddProd123 n) m')
    (hd2' : d ∣ FrontForm218 (oddProd123 n) m) :
    d ∣ (m - m') := by
  let A := oddProd123 n
  have hA : 1 ≤ A := oddProd123_ge_one214 n
  have hdiff : FrontForm218 A m = FrontForm218 A m' + 2 * A * (m - m') := by
    have hm_eq : m = m' + (m - m') := by omega
    have hexp : 2 * A * m = 2 * A * m' + 2 * A * (m - m') := by
      rw [hm_eq]
      simp [Nat.mul_add, Nat.mul_assoc]
    have hge : 2 ≤ 2 * A * m' := front_form_ge_two218 A m' hA hm'
    unfold FrontForm218
    rw [hexp]
    omega
  have hbu' : (2 * A * (m - m')) % d = 0 := by
    have hFm' : FrontForm218 A m' % d = 0 := (Nat.dvd_iff_mod_eq_zero).1 hd1
    have hFm : FrontForm218 A m % d = 0 := (Nat.dvd_iff_mod_eq_zero).1 hd2'
    rw [hdiff] at hFm
    rw [Nat.add_mod, hFm'] at hFm
    simpa using hFm
  have hbu : d ∣ 2 * A * (m - m') := (Nat.dvd_iff_mod_eq_zero).2 hbu' 
  have hbm : (2 * A * m) % d = 1 :=
    front_master_congruence219 A m d hA (by omega) hd2 hd2'
  have hu := mod_euclid219 d (2 * A) (m - m') m hd2
    (by simpa [Nat.mul_assoc] using hbm)
    (by simpa [Nat.mul_assoc] using (Nat.dvd_iff_mod_eq_zero).1 hbu)
  exact (Nat.dvd_iff_mod_eq_zero).2 hu

/-- **★ 219.C (THE BATCH).** On tower class n >= 2, the first 2n+2
    front predecessors have PAIRWISE DISTINCT least prime factors:
    1 <= m' < m <= 2n+2  ==>  d_m != d_m'. Each d_m is a prime > 2n+1
    by 219.A'. So ONE tower class constructively supplies at least
    2n+2 DISTINCT NEW primes at once. This is 207's "all positions
    together avoids the log m term" / ATG's global-object assembly in
    exact Nat form, and the m-axis dual of 192.B / 193.B. -/
theorem front_batch_injective219 (n m m' : Nat) (hn : 2 ≤ n)
    (hm' : 1 ≤ m') (hlt : m' < m) (hmle : m ≤ 2 * n + 2) :
    FrontMinDiv219 (oddProd123 n) m ≠ FrontMinDiv219 (oddProd123 n) m' := by
  let A := oddProd123 n
  let d := FrontMinDiv219 A m
  intro heq
  have hA : 1 ≤ A := oddProd123_ge_one214 n
  have hA2 : 2 ≤ A := by
    have h3 := oddProd123_ge_three215 n (by omega)
    dsimp [A]
    omega
  have hF2m : 2 ≤ FrontForm218 A m := front_form_ge_two219 A m hA2 (by omega)
  have hF2m' : 2 ≤ FrontForm218 A m' := front_form_ge_two219 A m' hA2 hm'
  have hp := minDiv117_props117 (FrontForm218 A m) hF2m
  have hp' := minDiv117_props117 (FrontForm218 A m') hF2m' 
  have hd2 : 2 ≤ d := hp.1
  have hdvdm : d ∣ FrontForm218 A m := (Nat.dvd_iff_mod_eq_zero).2 hp.2.2.1
  have hdvdm' : d ∣ FrontForm218 A m' := by
    have hbase : FrontMinDiv219 A m' ∣ FrontForm218 A m' := by
      apply (Nat.dvd_iff_mod_eq_zero).2
      exact hp'.2.2.1
    have hdeq : d = FrontMinDiv219 A m' := by
      dsimp [d, A]
      exact heq
    rwa [hdeq]
  have hgap := front_common_dvd_gap219 n m m' d hn hm' (by omega) hd2 hdvdm' hdvdm
  have hdnew := (front_minDiv_new219 n m hn (by omega)).2
  rcases hgap with ⟨t, ht⟩
  have hgappos : 1 ≤ m - m' := by omega
  have hgaple : m - m' ≤ 2 * n + 1 := by omega
  have ht1 : 1 ≤ t := by
    by_cases ht0 : t = 0
    · subst t
      simp at ht
      omega
    · omega
  have hdle_gap : d ≤ m - m' := by
    rw [ht]
    simpa using Nat.mul_le_mul_left d ht1
  have hdnew' : 2 * n + 1 < d := by simpa [d, A] using hdnew
  have hdle' : d ≤ 2 * n + 1 := Nat.le_trans hdle_gap hgaple
  omega

/- ===== 219.5 219.D: THE FACTORIAL-SCALE EUCLID GAP IS A THEOREM ===== -/

/-- **219.D.** d_1 lies in [2n+2, 2*oddProd123 n - 1]. The upper end
    is the factorial-scale tower modulus: 195.F's Euclid-supply
    mismatch becomes a KERNEL THEOREM on the m axis. -/
theorem front_batch_lower_bound219 (n : Nat) (hn : 2 ≤ n) :
    2 * n + 1 < FrontMinDiv219 (oddProd123 n) 1 ∧
    FrontMinDiv219 (oddProd123 n) 1 ≤ 2 * oddProd123 n - 1 := by
  let A := oddProd123 n
  have hA2 : 2 ≤ A := by
    have h3 := oddProd123_ge_three215 n (by omega)
    dsimp [A]
    omega
  have hF2 : 2 ≤ FrontForm218 A 1 := front_form_ge_two219 A 1 hA2 (by omega)
  have hp := minDiv117_props117 (FrontForm218 A 1) hF2
  have hdvd : FrontMinDiv219 A 1 ∣ FrontForm218 A 1 :=
    (Nat.dvd_iff_mod_eq_zero).2 hp.2.2.1
  constructor
  · exact (front_minDiv_new219 n 1 hn (by omega)).2
  · have hle := hp.2.1
    change minDiv117 (FrontForm218 A 1) ≤ FrontForm218 A 1 at hle
    change minDiv117 (FrontForm218 A 1) ≤ 2 * A - 1
    unfold FrontForm218 at hle ⊢
    simpa [Nat.mul_assoc] using hle

/- ===== 219.6 ★ 219.E: THE EXTREMAL BRIDGE ===== -/

/-- **★ 219.E (THE BRIDGE).** FrontPrime217 n m (the surviving q=1
    coordinate) holds IFF the corpus's OWN constructive function
    minDiv117 attains its upper bound F_A(m). Forward: primeB F = true
    and d|F with 2<=d<F would contradict IsPrime112's no-small-divisor
    clause, so d = F. Backward: d = F and d is prime (219.A' part 1)
    give primeB F = true. NO analytic input is imported: Dirichlet's
    prime supply is replaced by a decidable single-value extremal
    question about a corpus function. -/
theorem front_prime_iff_minDiv219 (n m : Nat) (hn : 2 ≤ n) (hm : 1 ≤ m) :
    FrontPrime217 n m ↔
      FrontMinDiv219 (oddProd123 n) m = FrontForm218 (oddProd123 n) m := by
  let A := oddProd123 n
  have hA2 : 2 ≤ A := by
    have h3 := oddProd123_ge_three215 n (by omega)
    dsimp [A]
    omega
  have hF2 : 2 ≤ FrontForm218 A m := front_form_ge_two219 A m hA2 hm
  let d := FrontMinDiv219 A m
  have hp := minDiv117_props117 (FrontForm218 A m) hF2
  have hd2 : 2 ≤ d := hp.1
  have hdle : d ≤ FrontForm218 A m := hp.2.1
  have hdvd : d ∣ FrontForm218 A m := (Nat.dvd_iff_mod_eq_zero).2 hp.2.2.1
  constructor
  · intro hprime
    have hspec := (CoreAttack112.primeB_spec (FrontForm218 A m)).1 hprime
    by_cases heq : d = FrontForm218 A m
    · exact heq
    · exfalso
      have hdlt : d < FrontForm218 A m := by omega
      have hmod := (Nat.dvd_iff_mod_eq_zero).1 hdvd
      exact (hspec.2 d hd2 hdlt) hmod
  · intro heq
    have hdprime : CoreAttack112.primeB d = true :=
      front_minDiv_prime219 A m hA2 hm
    have heq' : FrontMinDiv219 A m = FrontForm218 A m := by
      simpa [A] using heq
    have hFprime : CoreAttack112.primeB (FrontForm218 A m) = true := by
      rw [← heq']
      simpa [d] using hdprime
    simpa [FrontPrime217, A, FrontForm218] using hFprime

/- ===== 219.7 KERNEL CERTIFICATES (dr234) ===== -/

/-- Native-decided values of d_m for n = 2..4, m = 1..4, plus the
    primality of the front at selected m. All independently computed
    BEFORE these statements. -/
def BatchCertificates219 : Prop :=
  FrontMinDiv219 15 1 = 29 ∧ FrontMinDiv219 15 2 = 59 ∧
  FrontMinDiv219 15 3 = 89 ∧ FrontMinDiv219 15 4 = 7 ∧
  FrontMinDiv219 105 1 = 11 ∧ FrontMinDiv219 105 2 = 419 ∧
  FrontMinDiv219 105 3 = 17 ∧
  FrontPrime217 3 2 ∧
  (¬ FrontPrime217 3 3) ∧
  FrontMinDiv219 105 3 = 17 ∧
  2 * 3 + 1 < FrontMinDiv219 105 1 ∧
  2 * 3 + 1 < FrontMinDiv219 105 2 ∧
  2 * 4 + 1 < FrontMinDiv219 945 1

theorem batch_certificates219 : BatchCertificates219 := by
  unfold BatchCertificates219 FrontMinDiv219 FrontPrime217 FrontForm218
  native_decide

/- ===== 219.8 STATEMENT AGGREGATE ===== -/

def Statement219 : Prop :=
  (∀ A m, 2 ≤ A → 1 ≤ m → 2 ≤ FrontForm218 A m) ∧
  (∀ A m, 2 ≤ A → 1 ≤ m →
     CoreAttack112.primeB (FrontMinDiv219 A m) = true) ∧
  (∀ n m r, 2 ≤ n → 1 ≤ m → 2 ≤ r →
     r ∣ FrontForm218 (oddProd123 n) m → 2 * n + 1 < r) ∧
  (∀ n m, 2 ≤ n → 1 ≤ m →
     CoreAttack112.primeB (FrontMinDiv219 (oddProd123 n) m) = true ∧
     2 * n + 1 < FrontMinDiv219 (oddProd123 n) m) ∧
  (∀ d b u m, 2 ≤ d → (b * m) % d = 1 → (b * u) % d = 0 → u % d = 0) ∧
  (∀ n m m', 2 ≤ n → 1 ≤ m' → m' < m → m ≤ 2 * n + 2 →
     FrontMinDiv219 (oddProd123 n) m ≠ FrontMinDiv219 (oddProd123 n) m') ∧
  (∀ n, 2 ≤ n →
     2 * n + 1 < FrontMinDiv219 (oddProd123 n) 1 ∧
     FrontMinDiv219 (oddProd123 n) 1 ≤ 2 * oddProd123 n - 1) ∧
  (∀ n m, 2 ≤ n → 1 ≤ m →
     (FrontPrime217 n m ↔
       FrontMinDiv219 (oddProd123 n) m = FrontForm218 (oddProd123 n) m)) ∧
  BatchCertificates219

theorem statement219 : Statement219 := by
  exact ⟨front_form_ge_two219, front_minDiv_prime219,
    front_divisor_new219, front_minDiv_new219, mod_euclid219,
    front_batch_injective219, front_batch_lower_bound219,
    front_prime_iff_minDiv219, batch_certificates219⟩

end GoldbachATG.NewPrimeBatch219
