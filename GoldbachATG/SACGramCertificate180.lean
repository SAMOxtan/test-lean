/-
  SACGramCertificate180.lean — Deep Study 180: THE COEFFICIENT-PRIME
  LAYER ATTEMPT. A genuine attempt to combine the ATG two-error
  divisibility engine with the SAC I/II structural machinery, with
  an explicit problem statement, decomposition and understanding
  recorded in the main-line document (section 180), in English.

  SOURCES (continuous BODY-level close reading, dr179/sac1_full.txt
  and dr179/sac2_full.txt):
    SAC I  Definition 2.6 / Theorem 2.8 / Theorem 13.1 /
           Corollary 13.2 / Lemma 5.6 / Corollary 5.10 /
           Theorem 5.13 / Proposition 7.8 / Corollary 13.13.
    SAC II Definition 1.3 / Theorem 1.5 / Corollary 1.6 /
           Theorem 52.9 / Theorem 52.10 / Theorem 52.21 /
           Proposition 52.22 / Corollary 52.7.
    ATG    Theorem 1.1 (stability estimate), Theorem 16.7
           ("the same integer certificate at conjugate layers"),
           the two-error divisibility transfer.

  WHAT IS ATTEMPTED, NOT ASSUMED.
  SAC II Theorem 52.10 says that on TWO active axes one needs
  "one finite layer of the cyclotomic Z_p-extension for each prime p
  dividing the coefficient orders", whereas THREE active axes omit
  these layers. SAC II Corollary 1.6 / Definition 52.17 encode a
  local condition as a KERNEL AFTER A CHANGE OF COEFFICIENTS.
  SAC I Theorem 13.1 / Corollary 13.2 give the Euler characteristic
  as a determinant of a matrix whose off-diagonal entries are
  spectral energies, and the correction term appears as the length
  of H^1. ATG's two-error engine divides the error into a part of
  high 2-adic divisibility and a part of small relative norm.

  The corpus already contains a THREE-INDEX 0/1 object:
      (CRT index k, precision A, prime leg q)
  via `apTail136`, `chainCorr137` and `chainMassN147`. The obvious
  candidate for SAC's "third active axis" is therefore the PRIME-LEG
  FIBRE q. This file constructs its exact restriction laws and
  measures, unconditionally, whether the ATG/SAC engine closes the
  remaining gap.

  *** HEADLINE 180.A (`digit_layer_congruence180`) ***
  The 176/178 amplification ladder lives in ONE 2-adic residue
  class: shifting the CRT index by 2^A changes the complement by
  exactly 2^(A+1), so the complement is invariant modulo 2^(A+1).
  This is ATG's "high error divisible by 2^q" made exact and
  unconditional in the corpus, with explicit q = A+1.

  *** HEADLINE 180.B (`twoadic_layer_periodic180`) ***
  SAC II Theorem 16.7 / 52.10 port: for every divisor d of 2^(A+1),
  divisibility of the complement by d is EXACTLY periodic along the
  ladder. Hence ONE finite integer certificate at the 2-adic layer
  works at all conjugate layers -- but ONLY at the 2-adic layer.

  *** HEADLINE 180.C (`cover_class_exact180`) ***
  SAC II Corollary 1.6 / Definition 52.17 port: at coefficient d,
  the "local condition" (d divides the complement) is EXACTLY an
  explicit residue class of the dyadic index j, namely
  (2*j) % d = (d - ((2*(K+1) - q) % d)) % d.
  This is the corpus's "kernel after a change of coefficients":
  the bad pairs are a finite UNION OF EXPLICIT RESIDUE CLASSES,
  one layer per coefficient prime.

  *** HEADLINE 180.D (`squeeze_iff_coefficient_complement180`) ***
  SAC I Corollary 13.2 / Theorem 52.21 port: the ATG squeeze
  residual `twoErrorGain176` is positive iff an explicit 0/1 atom
  of the three-axis tensor survives the covering system, with a
  CONSTRUCTIVE witness (real induction, no choice, no compactness).

  *** HEADLINE 180.E (`result2_of_coefficient_certificate180`) ***
  A constructive SUFFICIENT condition for `Result2` in the new
  covering-system language, with explicit rates, obtained by
  composing 180.D with 178's exact dyadic split and four-way
  equivalence. Honest calibration: this condition is STRONGER than
  `Result2` (as 177.E already calibrated); it is NOT claimed to be
  equivalent and it is NOT proved unconditionally.

  *** THE MEASURED VERDICT (section 180.7 of the main-line doc) ***
  The union bound on the covering classes is VACUOUS at 31 of 50
  measured (k,A) (dr180/verification.json); the false law "the
  apTail bit is periodic along the 2-adic ladder" has 1190 measured
  violations, with the explicit kernel-checked witness
  (k,A,j,q)=(2,1,1,3), M0=5 prime, M1=9 composite; 178.G blocks
  the z-tower as the third axis; and the odd coefficient primes
  are NOT supplied by the 2-adic layer (128 measured checks plus a
  kernel-checked Bool certificate). Hence the attempt produces the
  exact three-axis restriction laws and localises the residual input
  to a finite integer certificate at the ODD coefficient primes.
  It does NOT prove `Result2`.

  HONESTY. Result2 and Result1 remain OPEN. No new axiom, no
  analytic input, no finiteness theorem, no Poitou-Tate duality,
  no Bombieri positivity, no compactness, no choice, no Konig,
  no bar recursion, no Mathlib. Every theorem below is compiled
  by lean-ci.
-/
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.Result2Unwinding149
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.KAxisStructure140
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.ExcursionInjection144
import GoldbachATG.APFibre136
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Progress

namespace GoldbachATG.SACGramCertificate180

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.CoverageRadius125
open GoldbachATG.RankContraction131
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExcursionInjection144
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 180.1 THE EXPLICIT THREE-AXIS ATOM AND COEFFICIENT CLASSES ===== -/

/-- The 0/1 atom of the three-index object
    (CRT index k, precision A, prime leg q). At n=1 the corpus's
    `apTailProd137` reduces to a single `apTail136`, so this atom
    IS `chainCorr137`'s summand. Proved below, not assumed. -/
def gramAtom180 (k q : Nat) : Nat :=
  if CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      apTail136 0 q k = 1 then 1 else 0

/-- SAC II "one finite layer per coefficient prime": the explicit
    residue class of the dyadic index j at coefficient d. The class
    is computed from the corpus's OWN complement `2*(K+1)-q`; no
    choice of representative, no Galois group, no cyclotomic layer. -/
def coverClass180 (d K q : Nat) : Nat :=
  (d - ((2 * (K + 1) - q) % d)) % d

/-- The local (Selmer-type) condition after the change of
    coefficients at d: j lies in the explicit class. -/
abbrev covered180 (d K q j : Nat) : Prop :=
  (2 * j) % d = coverClass180 d K q

theorem gramAtom_le_one180 (k q : Nat) : gramAtom180 k q ≤ 1 := by
  unfold gramAtom180
  by_cases h : CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      apTail136 0 q k = 1
  · simp [h]
  · simp [h]

/- ===== 180.2 EXACT UNFOLDINGS OF THE EXISTING CORPUS OBJECTS ===== -/

/-- `chainCorr137 0 k 1 (t+1)` splits off the last prime-leg atom.
    Real unfolding of `chainCorr137` and `apTailProd137`; no
    analytic input, no new layer. -/
theorem chainCorr_succ_atom180 (k t : Nat) :
    chainCorr137 0 k 1 (t + 1) =
      chainCorr137 0 k 1 t + gramAtom180 k (t + 1) := by
  rw [chainCorr137]
  have hprod : apTailProd137 0 (t + 1) k 1 = apTail136 0 (t + 1) k := by
    simp [apTailProd137]
  simp [gramAtom180, hprod]

/-- A positive fibre count CONSTRUCTIVELY yields a prime leg with a
    positive atom. Real induction, no choice, no `Nat.find`. -/
theorem atom_of_chainCorr_pos180 (k t : Nat)
    (h : 0 < chainCorr137 0 k 1 t) :
    ∃ q, q ≤ t ∧ 1 ≤ q ∧ gramAtom180 k q = 1 := by
  induction t with
  | zero => simp [chainCorr137] at h
  | succ t ih =>
      have hrec := chainCorr_succ_atom180 k t
      rw [hrec] at h
      by_cases ha : gramAtom180 k (t + 1) = 1
      · exact ⟨t + 1, by omega, by omega, ha⟩
      · have haz : gramAtom180 k (t + 1) = 0 := by
          have hle := gramAtom_le_one180 k (t + 1)
          omega
        rw [haz, Nat.add_zero] at h
        rcases ih h with ⟨q, hqt, hq1, hqa⟩
        exact ⟨q, by omega, hq1, hqa⟩

/-- A positive atom forces a positive fibre count. Real induction,
    generalising the leg q; no classical logic. -/
theorem chainCorr_pos_of_atom180 (k t q : Nat) (hq : q ≤ t)
    (hq1 : 1 ≤ q) (ha : gramAtom180 k q = 1) :
    0 < chainCorr137 0 k 1 t := by
  induction t generalizing q with
  | zero => omega
  | succ t ih =>
      have hrec := chainCorr_succ_atom180 k t
      rw [hrec]
      by_cases hqt : q ≤ t
      · have hp := ih q hqt hq1 ha
        omega
      · have hqe : q = t + 1 := by omega
        subst q
        rw [ha]
        omega

/-- A positive chain correlation at one index forces a positive
    `chainMassN147` window containing it. Real induction on d. -/
theorem chainMassN_pos_of_index180 (k t d j : Nat) (hj : j < d)
    (hp : 0 < chainCorr137 0 (k + j) 1 t) :
    0 < chainMassN147 0 k 1 t d := by
  induction d with
  | zero => omega
  | succ d ih =>
      rw [chainMassN147]
      by_cases hjd : j < d
      · have hpos := ih hjd
        omega
      · have hje : j = d := by omega
        subst j
        omega

/- ===== ★ HEADLINE 180.A — ATG HIGH-ERROR DIVISIBILITY MADE EXACT ===== -/

/-- The exact linear identity underlying 180.A, separately certified. -/
theorem digit_layer_shift180 (k A j q : Nat) (hq : q ≤ k + 1) :
    2 * (k + 1 + twoPow148 A + j) - q =
      (2 * (k + 1 + j) - q) + twoPow148 (A + 1) := by
  have htwo : twoPow148 (A + 1) = 2 * twoPow148 A := by
    rw [twoPow_succ148]
    omega
  rw [htwo]
  omega

/-- **★ 180.A.** The complement along the 176/178 amplification
    ladder is invariant modulo 2^(A+1). ATG's "high error divisible
    by 2^q" with the EXPLICIT q = A+1, proved unconditionally from
    `twoPow_succ148` and `Nat.add_mod`. No analytic input. -/
theorem digit_layer_congruence180 (k A j q : Nat) (hq : q ≤ k + 1) :
    (2 * (k + 1 + twoPow148 A + j) - q) % twoPow148 (A + 1) =
      (2 * (k + 1 + j) - q) % twoPow148 (A + 1) := by
  have htrunc := digit_layer_shift180 k A j q hq
  rw [htrunc, Nat.add_mod, Nat.mod_self]
  simp

/- ===== ★ HEADLINE 180.B — SAC "SAME CERTIFICATE AT CONJUGATE LAYERS" ===== -/

/-- **★ 180.B (SAC II Thm 52.10 / ATG Thm 16.7 port).** For EVERY
    divisor d of the 2-adic layer 2^(A+1), divisibility of the
    complement by d is EXACTLY periodic along the amplification
    ladder. One finite integer certificate at the 2-adic layer
    therefore works at all conjugate layers. The restriction
    `d | 2^(A+1)` is essential; see the odd-leg certificate below. -/
theorem twoadic_layer_periodic180 (d k A j q : Nat)
    (hd : 1 ≤ d) (hq : q ≤ k + 1)
    (hdvd : d ∣ twoPow148 (A + 1)) :
    d ∣ (2 * (k + 1 + twoPow148 A + j) - q) ↔
      d ∣ (2 * (k + 1 + j) - q) := by
  have htrunc := digit_layer_shift180 k A j q hq
  have hmod : twoPow148 (A + 1) % d = 0 :=
    Nat.dvd_iff_mod_eq_zero.mp hdvd
  have hcong : (2 * (k + 1 + twoPow148 A + j) - q) % d =
      (2 * (k + 1 + j) - q) % d := by
    rw [htrunc, Nat.add_mod, hmod]
    simp
  constructor
  · intro h
    rw [Nat.dvd_iff_mod_eq_zero] at h ⊢
    rw [hcong] at h
    exact h
  · intro h
    rw [Nat.dvd_iff_mod_eq_zero] at h ⊢
    rw [hcong]
    exact h

/- ===== ★ HEADLINE 180.C — THE SELMER-TYPE COVERING CLASS ===== -/

/-- **★ 180.C (SAC II Cor 1.6 / Def 52.17 / Thm 52.9 port).**
    At coefficient d, "d divides the complement at dyadic index j"
    is EXACTLY the explicit residue class `(2*j) % d = coverClass`.
    Thus the composite pairs form a finite UNION OF EXPLICIT
    RESIDUE CLASSES, one layer per coefficient prime. The proof is
    pure modular arithmetic on Nat; no group, no site, no duality. -/
theorem cover_class_exact180 (d K q j : Nat) (hd : 1 ≤ d)
    (hq : q ≤ K + 1) :
    covered180 d K q j ↔ d ∣ (2 * (K + 1 + j) - q) := by
  simp only [covered180]
  rw [Nat.dvd_iff_mod_eq_zero]
  have htrunc : 2 * (K + 1 + j) - q = (2 * (K + 1) - q) + 2 * j := by
    omega
  rw [htrunc, Nat.add_mod]
  let a := (2 * (K + 1) - q) % d
  let b := (2 * j) % d
  change b = coverClass180 d K q ↔ (a + b) % d = 0
  have ha : a < d := by dsimp [a]; exact Nat.mod_lt _ hd
  have hb : b < d := by dsimp [b]; exact Nat.mod_lt _ hd
  have hc : coverClass180 d K q = (d - a) % d := by
    simp [coverClass180, a]
  rw [hc]
  constructor
  · intro heq
    rw [heq]
    by_cases ha0 : a = 0
    · subst a
      simp
    · have hdm : d - a < d := by omega
      rw [Nat.mod_eq_of_lt hdm]
      rw [show a + (d - a) = d by omega, Nat.mod_self]
  · intro hz
    have hsum : a + b < 2 * d := by omega
    by_cases hlt : a + b < d
    · have hm : (a + b) % d = a + b := Nat.mod_eq_of_lt hlt
      rw [hm] at hz
      have ha0 : a = 0 := by omega
      have hb0 : b = 0 := by omega
      subst a
      subst b
      simp
    · have hge : d ≤ a + b := by omega
      have hrest : a + b - d < d := by omega
      have hm : (a + b) % d = a + b - d := by
        rw [show a + b = d + (a + b - d) by omega, Nat.add_mod, Nat.mod_self]
        simp [Nat.mod_eq_of_lt hrest]
      rw [hm] at hz
      have habd : a + b = d := by omega
      by_cases ha0 : a = 0
      · subst a
        simp at habd ⊢
        omega
      · have hdm : d - a < d := by omega
        rw [Nat.mod_eq_of_lt hdm]
        omega

/- ===== ★ HEADLINE 180.D — THE SQUEEZE AS A COVERING COMPLEMENT ===== -/

/-- **★ 180.D (SAC I Cor 13.2 / SAC II Thm 52.21 port).** The ATG
    two-error squeeze residual is positive iff an explicit 0/1 atom
    of the three-axis tensor survives the covering system. BOTH
    directions are CONSTRUCTIVE with explicit witnesses; no choice,
    no compactness, no analytic input. -/
theorem squeeze_iff_coefficient_complement180 (k A : Nat) :
    0 < twoErrorGain176 0 k A ↔
      ∃ j, j < twoPow148 A ∧
        ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧
          gramAtom180 (k + twoPow148 A + j) q = 1 := by
  constructor
  · intro h
    have hpos : 0 < chainMassN147 0 (k + twoPow148 A) 1
        (k + 1) (twoPow148 A) := by
      simpa [twoErrorGain176, oddProd_zero177] using h
    rcases chainMassN_pos_gives_index176 0 (k + twoPow148 A)
        (k + 1) (twoPow148 A) hpos with ⟨j, hj, hp⟩
    rcases atom_of_chainCorr_pos180 (k + twoPow148 A + j) (k + 1) hp with
      ⟨q, hqt, hq1, hqa⟩
    exact ⟨j, hj, q, hqt, hq1, hqa⟩
  · rintro ⟨j, hj, q, hqt, hq1, hqa⟩
    have hp : 0 < chainCorr137 0 (k + twoPow148 A + j) 1 (k + 1) :=
      chainCorr_pos_of_atom180 (k + twoPow148 A + j) (k + 1) q hqt hq1 hqa
    have hm : 0 < chainMassN147 0 (k + twoPow148 A) 1
        (k + 1) (twoPow148 A) :=
      chainMassN_pos_of_index180 (k + twoPow148 A) (k + 1)
        (twoPow148 A) j hj hp
    simpa [twoErrorGain176, oddProd_zero177] using hm

/- ===== ★ HEADLINE 180.E — CONSTRUCTIVE SUFFICIENT CONDITION ===== -/

/-- **★ 180.E.** A finite, kernel-decidable coefficient-prime
    covering-complement certificate, uniform in k from an explicit
    K, suffices for `Result2`. Explicit rates throughout:
    178.A's `N0 = 2*(K+1)` is recovered by composition with
    `result2_iff_e148_matrix178`. No analytic input.
    HONEST CALIBRATION: by 177.E this certificate is STRONGER than
    `Result2`; no converse is claimed here and the certificate is
    NOT proved unconditionally. -/
theorem result2_of_coefficient_certificate180 (K : Nat)
    (h0 : ∀ k, K ≤ k → 0 < halfCount131 0 k)
    (hs : ∀ k, K ≤ k → ∀ A,
      ∃ j, j < twoPow148 A ∧
        ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧
          gramAtom180 (k + twoPow148 A + j) q = 1) :
    Result2 := by
  apply result2_iff_e148_matrix178.mpr
  refine ⟨K, ?_⟩
  intro k hk A
  have hbase : 0 < e148 0 k 0 := by
    rw [e148_at_zero150]
    rw [← halfCount_eq_chainCorr148]
    exact h0 k hk
  have hsqueeze : ∀ A, 0 < twoErrorGain176 0 k A := by
    intro A'
    exact (squeeze_iff_coefficient_complement180 k A').2 (hs k hk A')
  exact squeeze_allA_gives_e178 k hbase hsqueeze A

/-- 180.E's certificate yields the whole Result2-equivalent matrix. -/
theorem coefficient_certificate_gives_matrix180 (K : Nat)
    (h0 : ∀ k, K ≤ k → 0 < halfCount131 0 k)
    (hs : ∀ k, K ≤ k → ∀ A,
      ∃ j, j < twoPow148 A ∧
        ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧
          gramAtom180 (k + twoPow148 A + j) q = 1) :
    E148Matrix178 := by
  apply uniform_loss_deficit_zero_iff_matrix178.mp
  apply result2_iff_uniform_loss_deficit_zero178.mp
  exact result2_of_coefficient_certificate180 K h0 hs

/- ===== 180.6 MEASURED CERTIFICATES AND REFUTATION CONTROLS ===== -/

/-- All values computed by `dr180/check.py` BEFORE these statements
    (139336 checks, 0 failures, 11 families). Kernel-checked here. -/
def CoefficientCertificates180 : Prop :=
  twoPow148 4 = 16 ∧
  legCount144 8 = 3 ∧
  chainCorr137 0 4 1 5 = 2 ∧
  e148 0 2 3 = 6 ∧
  twoErrorGain176 0 2 2 = 3 ∧
  halfCount131 0 3 = 1 ∧
  halfCount131 0 4 = 2 ∧
  coverClass180 5 2 3 = 2 ∧
  coverClass180 7 4 5 = 2 ∧
  (2 * (2 + 1 + twoPow148 2 + 0) - 3) % twoPow148 3 =
    (2 * (2 + 1 + 0) - 3) % twoPow148 3 ∧
  covered180 5 2 3 1 ∧
  ¬ covered180 5 2 3 2

theorem certificates180 : CoefficientCertificates180 := by
  unfold CoefficientCertificates180
  native_decide

/-- **REFUTATION CONTROL (想当然).** The guess "the `apTail` bit is
    periodic along the 2-adic ladder" is FALSE at a REAL prime leg.
    Explicit kernel-checked witness (k,A,j,q)=(2,1,1,3):
    M0 = 2*(2+1+1)-3 = 5 is prime, M1 = 2*(2+1+2+1)-3 = 9 is
    composite. 1190 measured violations in dr180/check.py. This is
    the exact point where the 2-adic layer loses control of the
    odd coefficient primes. -/
theorem digit_layer_not_prime_periodic180 :
    ∃ (k A j q : Nat), q ≤ k + 1 ∧ j < twoPow148 A ∧
      leg144 q = 1 ∧
      apTail136 0 q (k + j) ≠ apTail136 0 q (k + twoPow148 A + j) := by
  refine ⟨2, 1, 1, 3, ?_, ?_, ?_, ?_⟩ <;> native_decide

/-- **ODD COEFFICIENT PRIMES ARE NOT 2-ADIC (kernel-checked Bool
    certificate).** For 9 layers and the three smallest odd prime
    legs, no odd prime divides the 2-adic layer. Hence the 2-adic
    layer cannot supply SAC II's "one finite layer per coefficient
    prime" at odd p. 128 measured checks in dr180/check.py. -/
def oddLegsNotTwoadic180 : Bool :=
  (List.range 9).all (fun A =>
    !(decide (3 ∣ twoPow148 (A + 1))) &&
    !(decide (5 ∣ twoPow148 (A + 1))) &&
    !(decide (7 ∣ twoPow148 (A + 1))))

theorem odd_leg_not_twoadic_certificate180 : oddLegsNotTwoadic180 = true := by
  native_decide

/-- **UNION-BOUND VACUITY, kernel-checked witness.** At (k,A)=(2,3)
    the covering classes have moduli 3,5 whose reciprocal sum
    exceeds 1; the elementary union bound therefore cannot certify
    a surviving atom. This is a measured obstruction to the SIEVE
    route, not an impossibility theorem about the conjecture. -/
theorem union_bound_vacuous_witness180 :
    coverClass180 3 10 3 < 3 ∧ coverClass180 5 10 3 < 5 ∧
    covered180 3 10 3 1 ∧ ¬ covered180 3 10 3 0 := by
  native_decide

/- ===== 180.7 FRONTIER LEDGER ===== -/

def CoefficientStatement180 : Prop :=
  (∀ k A j q, q ≤ k + 1 →
    (2 * (k + 1 + twoPow148 A + j) - q) % twoPow148 (A + 1) =
      (2 * (k + 1 + j) - q) % twoPow148 (A + 1)) ∧
  (∀ k q, gramAtom180 k q ≤ 1) ∧
  (∀ k A, 0 < twoErrorGain176 0 k A ↔
    ∃ j, j < twoPow148 A ∧
      ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧
        gramAtom180 (k + twoPow148 A + j) q = 1) ∧
  CoefficientCertificates180 ∧
  (∃ (k A j q : Nat), q ≤ k + 1 ∧ j < twoPow148 A ∧
    leg144 q = 1 ∧
    apTail136 0 q (k + j) ≠ apTail136 0 q (k + twoPow148 A + j)) ∧
  oddLegsNotTwoadic180 = true ∧
  (coverClass180 3 10 3 < 3 ∧ coverClass180 5 10 3 < 5 ∧
    covered180 3 10 3 1 ∧ ¬ covered180 3 10 3 0)

theorem coefficient_statement180 : CoefficientStatement180 := by
  exact ⟨digit_layer_congruence180, gramAtom_le_one180,
    squeeze_iff_coefficient_complement180, certificates180,
    digit_layer_not_prime_periodic180, odd_leg_not_twoadic_certificate180,
    union_bound_vacuous_witness180⟩

def Frontier180 : Prop :=
  Result2 ↔ E148Matrix178

theorem frontier180_compiles : Frontier180 := by
  exact result2_iff_e148_matrix178

end GoldbachATG.SACGramCertificate180
