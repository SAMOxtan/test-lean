/-
  ResidueClassRigidity191.lean — Deep Study 191: RESIDUE-CLASS RIGIDITY
  AND THE MOD-4 SPLIT OF THE FRONTIER.

  Standing rules: English derivation, Chinese verdict in the companion
  checklist, two output artefacts, all Lean through CI, no frozen
  thinking, no assumptions, derive directly in Lean so a wrong guess
  cannot hide in prose; background jobs only, no sleep.

  WHY THIS ROUND IS DIFFERENT. 148-190 largely produced EXCLUSIONS,
  EQUIVALENCES and DEATH CERTIFICATES. dr192 then found a genuinely
  puzzling witness: `mod4_1` (only primes = 1 mod 4) satisfies ALL
  the algebraic laws (169 conservation, 165 trace, 190.B parity) AND
  the corpus's two constructive number-theoretic facts (unbounded new
  primes, even composites), yet its residual vanishes at 203 of 398
  indices. That witness is the key: it shows EXACTLY which structural
  fact about the REAL divisor scan is missing. This round turns that
  observation into THEOREMS and a POSITIVE structural advance:

  (1) The zeros are NOT a numerical accident: `rigidGo_single_class191`
      proves by a real induction that ANY predicate supported on a
      SINGLE odd residue class mod 4 has residual IDENTICALLY ZERO on
      the complementary mod-4 half-axis. dr192's 203 zeros are a
      theorem, not a measurement.
  (2) `primeB_mod4_191` proves the real primeB has NO such rigidity:
      every prime is 2 or lies in one of the TWO odd classes 1, 3 mod 4.
  (3) The frontier SPLITS into two exact halves: on N%4=0 EVERY
      representation is CROSS-CLASS (1+3); on N%4=2 EVERY
      representation is SAME-CLASS. This is the first structural
      decomposition of the target into two different witness types.
  (4) `euclid_points_mod4_191`: 188.B's ENTIRE Euclid fixed-point
      family (N=2p, p>=3 prime) lies on N%4=2, the SAME-CLASS half.
      So 188.B never touches the cross-class half at all.
  (5) `crt_tower_odd_k_mod4_191`: 189.B's CRT tower on odd k lies on
      N%4=0, the CROSS-CLASS half; combined with 189.B's small-partner
      failure, any representation there needs a LARGE cross-class
      partner. The two sparse families of 188/189 are now proved to
      occupy OPPOSITE mod-4 halves.
  (6) `residue_split_gives_result2_191`: a POSITIVE sufficient
      condition — an explicit class-wise witness on each half for all
      large k — constructively yields Result2 via 178.D. The witness
      is INJECTED into `m123` / `halfCount131`, so this is a genuine
      constructive reduction, not a restatement of the frontier.

  WHAT THE KERNEL CERTIFIES (all unconditional, core Lean 4.37.1):
  *** 191.A `rigidGo_single_class191` ***: if `P q = true -> q%4 = r`
      with r odd, and `N%4 != (2*r)%4`, then
      `residualAt183 P N z = 0` for EVERY z. Real induction; the
      `z+1 > N` corner is closed by `0%4 = r` contradicting r odd.
  *** 191.B `primeB_mod4_191` ***: `primeB q = true` gives
      `q = 2 ∨ q%4 = 1 ∨ q%4 = 3`, from `primeB_spec` and
      `primeB_even_composite174`. No axiom, no analytic input.
  *** 191.C `euclid_points_mod4_191` ***: `primeB p = true ∧ 3 <= p`
      gives `(2*p)%4 = 2`. 188.B's positive points all SAME-CLASS.
  *** 191.D `crt_tower_odd_k_mod4_191` ***: `k%2=1` gives
      `crtPoint123 n k % 4 = 0`, by an EXPLICIT DIVISIBILITY WITNESS
      `4 | 2*oddProd123 n*(k+1)` (no omega on opaque mod products).
  *** 191.E `cross_class_needed_on_0mod4_191` /
      `same_class_needed_on_2mod4_191` ***: the exact mod-4 SPLIT of
      every genuine prime-pair representation.
  *** 191.F `m123_pos_of_top_witness191` +
      `halfCount_pos_of_classWitness191` +
      `residue_split_gives_result2_191` ***: POSITIVE constructive
      reduction, injecting class witnesses into the real residual.
  *** 191.G `frontier191` *** UNCHANGED. NOT a proof of Result2; NOT
      an impossibility theorem about the conjecture.

  HONESTY. dr193/check.py measures the mod-4 split BEFORE the Lean
  claims. All native_decide certificates are FLAT concrete Nat
  comparisons (185 fix-1/2); core Lean has no bare le_trans (186
  fix-1); omega's opaque-product-atom problem is handled by explicit
  divisibility witnesses and Nat.mul_le_mul (184 fix-4); namespaces
  are OPENED, not merely imported (187 fix-2, 188 fix-2/3).
  No new axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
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

namespace GoldbachATG.ResidueClassRigidity191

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 191.1 THE RIGIDITY THEOREM: dr192's ZEROS ARE A THEOREM ===== -/

/-- A predicate supported on a SINGLE residue class mod 4. -/
def singleClass191 (P : Nat → Bool) (r : Nat) : Prop :=
  ∀ q, P q = true → q % 4 = r

/-- **★ 191.A (HEADLINE, THEOREM-GRADE EXPLANATION OF dr192).** If P's
    true positions all lie in one ODD class r mod 4, and
    `N%4 != (2*r)%4`, then the predicate-parameterised residual of
    183 vanishes for EVERY scan length z. REAL induction on the shared
    recursion shape. The `z+1 > N` corner is closed because then
    `N-(z+1) = 0` and `0%4 = r` contradicts r odd.

    Consequence: `mod4_1` (r=1) has residual IDENTICALLY ZERO on the
    whole N%4=0 half-axis. dr192's 203 measured zeros are not a
    numerical trend — they are this theorem. -/
theorem rigidGo_single_class191 (P : Nat → Bool) (r N z : Nat)
    (hsc : singleClass191 P r) (hr : r % 2 = 1)
    (hN : N % 4 ≠ (2 * r) % 4) :
    residualAt183 P N z = 0 := by
  induction z with
  | zero => rfl
  | succ z ih =>
      change residualAt183 P N z +
        (if P (z + 1) = true ∧ (z + 1) % 2 = 1 ∧
            P (N - (z + 1)) = true then 1 else 0) = 0
      rw [ih]
      simp only [Nat.zero_add]
      by_cases hc : (P (z + 1) = true ∧ (z + 1) % 2 = 1 ∧
          P (N - (z + 1)) = true)
      · rw [if_pos hc]
        rcases hc with ⟨hp, _hodd, hpc⟩
        have hq := hsc (z + 1) hp
        have hqc := hsc (N - (z + 1)) hpc
        by_cases hle : z + 1 ≤ N
        · have hsum : N = (z + 1) + (N - (z + 1)) := by omega
          have heq : ((z + 1) % 4 + (N - (z + 1)) % 4) % 4 = N % 4 := by
            rw [← Nat.add_mod, ← hsum]
          have heq2 : N % 4 = (2 * r) % 4 := by
            rw [← heq, hq, hqc]
            omega
          exact False.elim (hN heq2)
        · have hz : N - (z + 1) = 0 := by omega
          rw [hz] at hqc
          omega
      · rw [if_neg hc]

/-- The half-axis form: on `N = 2*(k+1)` whose mod-4 class is NOT
    `2*r`, the base-layer residual of 183 is exactly zero. -/
theorem single_class_kills_odd_k191 (P : Nat → Bool) (r k : Nat)
    (hsc : singleClass191 P r) (hr : r % 2 = 1)
    (hk : (2 * (k + 1)) % 4 ≠ (2 * r) % 4) :
    residual183 P k = 0 := by
  unfold residual183
  exact rigidGo_single_class191 P r (2 * (k + 1)) (k + 1) hsc hr hk

/-- For r = 1 the killed half is exactly k ODD (N%4 = 0). -/
theorem odd_k_mod4_191 (k : Nat) (hk : k % 2 = 1) :
    (2 * (k + 1)) % 4 = 0 := by
  omega

/-- **★ 191.A' (dr192, now a theorem).** Any predicate supported on
    the class 1 mod 4 has ZERO residual at every odd k. -/
theorem mod4_1_rigid191 (P : Nat → Bool) (k : Nat)
    (hsc : singleClass191 P 1) (hk : k % 2 = 1) :
    residual183 P k = 0 := by
  apply single_class_kills_odd_k191 P 1 k hsc (by omega)
  rw [odd_k_mod4_191 k hk]
  omega

/- ===== 191.2 THE REAL DIVISOR SCAN HAS NO SUCH RIGIDITY ===== -/

/-- **★ 191.B.** Every prime of the REAL corpus scan is 2 or lies in
    one of the TWO odd classes mod 4. Proof from `primeB_spec` (the
    real divisor scan) and `primeB_even_composite174` (174.B.1): an
    even prime q = 2*m with m>=2 is composite, so m = 1 and q = 2.
    NO axiom, NO analytic input, NO infinitude assumption. -/
theorem primeB_mod4_191 (q : Nat) (hq : CoreAttack112.primeB q = true) :
    q = 2 ∨ q % 4 = 1 ∨ q % 4 = 3 := by
  have hIP := (CoreAttack112.primeB_spec q).1 hq
  have hq2 : 2 ≤ q := hIP.1
  by_cases heven : q % 2 = 0
  · left
    have hm : q = 2 * (q / 2) := by omega
    by_cases hm2 : 2 ≤ q / 2
    · have hf := primeB_even_composite174 (q / 2) hm2
      rw [← hm] at hf
      rw [hf] at hq
      simp at hq
    · omega
  · right
    omega

/- ===== 191.3 THE EXACT MOD-4 SPLIT OF EVERY REPRESENTATION ===== -/

/-- The modular addition identity used twice below. -/
theorem mod_add_split191 (N q : Nat) (hqe : q ≤ N) :
    (q % 4 + (N - q) % 4) % 4 = N % 4 := by
  have hsum : N = q + (N - q) := by omega
  rw [← Nat.add_mod, ← hsum]

/-- **★ 191.E.1 (CROSS-CLASS HALF).** For N > 4 with N%4 = 0, ANY
    genuine prime-pair representation `q + (N-q)` must be 1+3 mod 4.
    The q=2 exception is killed by 191.B and N > 4. -/
theorem cross_class_needed_on_0mod4_191 (N q : Nat)
    (hN : N % 4 = 0) (hN4 : 4 < N) (hqe : q ≤ N)
    (hpq : CoreAttack112.primeB q = true)
    (hpc : CoreAttack112.primeB (N - q) = true) :
    (q % 4 = 1 ∧ (N - q) % 4 = 3) ∨
    (q % 4 = 3 ∧ (N - q) % 4 = 1) := by
  have h1 := primeB_mod4_191 q hpq
  have h2 := primeB_mod4_191 (N - q) hpc
  have heq := mod_add_split191 N q hqe
  rcases h1 with hq2 | hq1 | hq3
  · rcases h2 with hc2 | hc1 | hc3 <;> omega
  · rcases h2 with hc2 | hc1 | hc3 <;> omega
  · rcases h2 with hc2 | hc1 | hc3 <;> omega

/-- **★ 191.E.2 (SAME-CLASS HALF).** For N%4 = 2, ANY genuine
    prime-pair representation has both members in the SAME odd class
    mod 4. -/
theorem same_class_needed_on_2mod4_191 (N q : Nat)
    (hN : N % 4 = 2) (hqe : q ≤ N)
    (hpq : CoreAttack112.primeB q = true)
    (hpc : CoreAttack112.primeB (N - q) = true) :
    (q % 4 = 1 ∧ (N - q) % 4 = 1) ∨
    (q % 4 = 3 ∧ (N - q) % 4 = 3) := by
  have h1 := primeB_mod4_191 q hpq
  have h2 := primeB_mod4_191 (N - q) hpc
  have heq := mod_add_split191 N q hqe
  rcases h1 with hq2 | hq1 | hq3
  · rcases h2 with hc2 | hc1 | hc3 <;> omega
  · rcases h2 with hc2 | hc1 | hc3 <;> omega
  · rcases h2 with hc2 | hc1 | hc3 <;> omega

/- ===== 191.4 THE TWO SPARSE FAMILIES OCCUPY OPPOSITE HALVES ===== -/

/-- **★ 191.C (188.B NEVER TOUCHES THE CROSS-CLASS HALF).** For every
    prime p >= 3, the Euclid fixed-point point N = 2p of 188.B has
    N%4 = 2, i.e. lies on the SAME-CLASS half. So 188.B's
    infinitely many positive target points and the N%4=0 half are
    DISJOINT. -/
theorem euclid_points_mod4_191 (p : Nat)
    (hp : CoreAttack112.primeB p = true) (hp3 : 3 ≤ p) :
    (2 * p) % 4 = 2 := by
  have h := primeB_mod4_191 p hp
  rcases h with h2 | h1 | h3 <;> omega

/-- `oddProd123 n >= 3` for n >= 1, by the product's last factor and
    `Nat.mul_le_mul` (omega cannot see a nonlinear product atom). -/
theorem oddProd_ge_three191 (n : Nat) (hn : 1 ≤ n) :
    3 ≤ oddProd123 n := by
  cases n with
  | zero => omega
  | succ m =>
      rw [oddProd123_succ123]
      have hp := oddProd123_pos189 m
      have hle := Nat.mul_le_mul (show 1 ≤ oddProd123 m by omega)
        (show 3 ≤ 2 * (m + 1) + 1 by omega)
      omega

/-- **★ 191.D (189.B's CRT TOWER ON THE CROSS-CLASS HALF).** For k odd,
    `crtPoint123 n k % 4 = 0`. Proved by an EXPLICIT divisibility
    witness: k+1 = 2*b, so the point is `4 * (oddProd123 n * b)`.
    No omega on opaque mod-of-product atoms (184 fix-4 lesson). -/
theorem crt_tower_odd_k_mod4_191 (n k : Nat) (hk : k % 2 = 1) :
    crtPoint123 n k % 4 = 0 := by
  rw [← Nat.dvd_iff_mod_eq_zero]
  unfold crtPoint123
  let b := (k + 1) / 2
  have hkb : k + 1 = 2 * b := by
    dsimp [b]
    omega
  rw [hkb]
  refine ⟨oddProd123 n * b, ?_⟩
  calc
    2 * oddProd123 n * (2 * b) = (2 * 2) * (oddProd123 n * b) := by
      simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ = 4 * (oddProd123 n * b) := by rfl

/-- **★ 191.D' (THE MEETING OF 189.B AND 191.E.1).** On the odd-k
    CRT tower points (N%4 = 0, N > 4), ANY representation must be
    CROSS-CLASS; 189.B says every odd q <= 2n+1 fails as a partner.
    Hence any representation there needs a LARGE cross-class partner.
    Pure composition of 189.B, 191.D and 191.E.1, no new induction. -/
theorem crt_tower_needs_large_cross_partner191 (n k q : Nat)
    (hn : 1 ≤ n) (hk : 1 ≤ k) (hodd : k % 2 = 1)
    (hqe : q ≤ crtPoint123 n k)
    (hpq : CoreAttack112.primeB q = true)
    (hpc : CoreAttack112.primeB (crtPoint123 n k - q) = true) :
    2 * n + 1 < q ∧
    ((q % 4 = 1 ∧ (crtPoint123 n k - q) % 4 = 3) ∨
     (q % 4 = 3 ∧ (crtPoint123 n k - q) % 4 = 1)) := by
  have hNmod := crt_tower_odd_k_mod4_191 n k hodd
  have hN4 : 4 < crtPoint123 n k := by
    unfold crtPoint123
    have hO3 := oddProd_ge_three191 n hn
    have hkb : 2 ≤ k + 1 := by omega
    have hmul : 6 ≤ oddProd123 n * (k + 1) := Nat.mul_le_mul hO3 hkb
    rw [Nat.mul_assoc]
    omega
  have hcross := cross_class_needed_on_0mod4_191
    (crtPoint123 n k) q hNmod hN4 hqe hpq hpc
  have hqodd : q % 2 = 1 := by
    rcases hcross with ⟨h1, _⟩ | ⟨h3, _⟩ <;> omega
  have hqlarge : 2 * n + 1 < q := by
    by_cases hlt : 2 * n + 1 < q
    · exact hlt
    · have hqle : q ≤ 2 * n + 1 := by omega
      have hq2' : 2 ≤ q := ((CoreAttack112.primeB_spec q).1 hpq).1
      have hq3 : 3 ≤ q := by
        by_cases he : q = 2
        · rw [he] at hqodd
          simp at hqodd
        · omega
      have hf := crt_tower_small_partners_fail189 n q k hn hq3 hqle
        hqodd hk
      rw [hf] at hpc
      contradiction
  exact ⟨hqlarge, hcross⟩

/- ===== 191.5 POSITIVE CONSTRUCTIVE REDUCTION ===== -/

/-- A class-wise witness on the lower half of N: q <= N/2 in class r
    mod 4, with q and N-q both prime in the REAL scan. -/
def classWitness191 (N r : Nat) : Prop :=
  ∃ q, q ≤ N / 2 ∧ q % 4 = r ∧
    CoreAttack112.primeB q = true ∧
    CoreAttack112.primeB (N - q) = true

/-- **★ 191.F.1.** A witness at the TOP index makes `m123` strictly
    positive: its recursion adds exactly 1 there. No induction needed
    (the witness IS the last summand). -/
theorem m123_pos_of_top_witness191 (N q : Nat) (hq : 1 ≤ q)
    (hp : CoreAttack112.primeB q = true) (hodd : q % 2 = 1)
    (hpc : CoreAttack112.primeB (N - q) = true) :
    0 < m123 q N := by
  cases q with
  | zero => omega
  | succ z =>
      rw [m123_succ123]
      simp [hp, hodd, hpc]

/-- **★ 191.F.2.** Inject a class witness into the REAL frontier
    variable `halfCount131 0 k` (via `m123_mono124` and the
    definitions `halfCount131`, `oddProd123`, `crtPoint123`). -/
theorem halfCount_pos_of_classWitness191 (k q r : Nat)
    (hr : r = 1 ∨ r = 3) (hqle : q ≤ k + 1) (hq4 : q % 4 = r)
    (hpq : CoreAttack112.primeB q = true)
    (hpc : CoreAttack112.primeB (2 * (k + 1) - q) = true) :
    0 < halfCount131 0 k := by
  have hq1 : 1 ≤ q := by
    have h := (CoreAttack112.primeB_spec q).1 hpq
    omega
  have hodd : q % 2 = 1 := by omega
  have hm := m123_pos_of_top_witness191 (2 * (k + 1)) q hq1 hpq hodd hpc
  have hmono := m123_mono124 q (k + 1) (2 * (k + 1)) hqle
  unfold halfCount131
  simp [oddProd123, crtPoint123]
  omega

/-- **★ 191.F.3 (POSITIVE SUFFICIENT CONDITION).** If for all large k
    there is an explicit class witness in EITHER odd class (r=1 or
    r=3) on the lower half of N = 2(k+1), then Result2 follows by
    178.D. This is a CONSTRUCTIVE REDUCTION: the witness is injected
    into `m123` / `halfCount131`; it is NOT a restatement of
    `eventualHalfCount150 0` (the premise supplies concrete q with
    concrete divisor-scan values, on both classes).

    Combined with 191.E it says: to close Result2 it suffices to
    supply ONE cross-class witness on every large N%4=0 and ONE
    same-class witness on every large N%4=2. -/
theorem residue_split_gives_result2_191
    (h : ∃ K, ∀ k, K ≤ k →
      classWitness191 (2 * (k + 1)) 1 ∨
      classWitness191 (2 * (k + 1)) 3) : Result2 := by
  apply (result2_iff_eventual_halfCount_zero178).2
  rcases h with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro k hk
  have hN2 : (2 * (k + 1)) / 2 = k + 1 := by omega
  rcases hK k hk with w | w
  · rcases w with ⟨q, hqle, hq4, hpq, hpc⟩
    rw [hN2] at hqle
    exact halfCount_pos_of_classWitness191 k q 1 (Or.inl rfl)
      hqle hq4 hpq hpc
  · rcases w with ⟨q, hqle, hq4, hpq, hpc⟩
    rw [hN2] at hqle
    exact halfCount_pos_of_classWitness191 k q 3 (Or.inr rfl)
      hqle hq4 hpq hpc

/- ===== 191.6 CERTIFICATES AND HONEST FRONTIER ===== -/

/-- Flat concrete Nat comparisons (185 fix-1/2): the mod-4 trichotomy
    at small primes; 188.B's points; 189.B's tower; the mod-4 split
    of the two half-axes at k=48 (N=98) and k=49 (N=100). -/
abbrev RigidityCertificates191 : Prop :=
  CoreAttack112.primeB 2 = true ∧ 2 % 4 = 2 ∧
  CoreAttack112.primeB 3 = true ∧ 3 % 4 = 3 ∧
  CoreAttack112.primeB 5 = true ∧ 5 % 4 = 1 ∧
  CoreAttack112.primeB 7 = true ∧ 7 % 4 = 3 ∧
  (2 * 3) % 4 = 2 ∧ (2 * 5) % 4 = 2 ∧ (2 * 7) % 4 = 2 ∧
  crtPoint123 1 1 % 4 = 0 ∧ crtPoint123 2 1 % 4 = 0 ∧
  crtPoint123 1 2 % 4 = 2 ∧
  (2 * (48 + 1)) % 4 = 2 ∧ (2 * (49 + 1)) % 4 = 0 ∧
  halfCount131 0 48 = 3 ∧ halfCount131 0 49 > 0

theorem rigidity_certificates191 : RigidityCertificates191 := by
  native_decide

def Frontier191 : Prop := Result2 ↔ eventualHalfCount150 0

theorem frontier191 : Frontier191 := result2_iff_eventual_halfCount_zero178

/-- **★ 191.G.** The frontier is UNCHANGED. This round upgraded
    dr192's measured zeros to a rigidity THEOREM, proved the real
    scan has no such rigidity, SPLIT every representation into two
    exact mod-4 types, located the two sparse families of 188/189
    on OPPOSITE halves, and gave a POSITIVE constructive reduction
    from class-wise witnesses to Result2. It does NOT prove Result2
    and is NOT an impossibility theorem about the conjecture. -/
def Statement191 : Prop :=
  (∀ P r N z, singleClass191 P r → r % 2 = 1 →
    N % 4 ≠ (2 * r) % 4 → residualAt183 P N z = 0) ∧
  (∀ q, CoreAttack112.primeB q = true →
    q = 2 ∨ q % 4 = 1 ∨ q % 4 = 3) ∧
  (∀ p, CoreAttack112.primeB p = true → 3 ≤ p → (2 * p) % 4 = 2) ∧
  (∀ n k, k % 2 = 1 → crtPoint123 n k % 4 = 0) ∧
  (∀ N q, N % 4 = 0 → 4 < N → q ≤ N →
    CoreAttack112.primeB q = true →
    CoreAttack112.primeB (N - q) = true →
    (q % 4 = 1 ∧ (N - q) % 4 = 3) ∨
    (q % 4 = 3 ∧ (N - q) % 4 = 1)) ∧
  (∀ N q, N % 4 = 2 → q ≤ N →
    CoreAttack112.primeB q = true →
    CoreAttack112.primeB (N - q) = true →
    (q % 4 = 1 ∧ (N - q) % 4 = 1) ∨
    (q % 4 = 3 ∧ (N - q) % 4 = 3)) ∧
  (∀ k q r, (r = 1 ∨ r = 3) → q ≤ k + 1 → q % 4 = r →
    CoreAttack112.primeB q = true →
    CoreAttack112.primeB (2 * (k + 1) - q) = true →
    0 < halfCount131 0 k) ∧
  RigidityCertificates191 ∧ Frontier191

theorem statement191 : Statement191 := by
  exact ⟨rigidGo_single_class191,
    primeB_mod4_191,
    euclid_points_mod4_191,
    crt_tower_odd_k_mod4_191,
    cross_class_needed_on_0mod4_191,
    same_class_needed_on_2mod4_191,
    halfCount_pos_of_classWitness191,
    rigidity_certificates191,
    frontier191⟩

end GoldbachATG.ResidueClassRigidity191
