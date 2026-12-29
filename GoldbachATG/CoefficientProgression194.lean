/-
  CoefficientProgression194.lean — Deep Study 194: "PRESCRIBING INTEGRAL
  CONGRUENCES FIRST LEAVES AN ARITHMETIC PROGRESSION" — THE CORPUS VERSION,
  AND THE FIRST INJECTION OF EUCLID SUPPLY INTO THE 180.E CERTIFICATE SHAPE.

  Standing rules: English derivation, Chinese verdict in the companion
  checklist, two output artefacts, all Lean through CI, no frozen
  thinking, no assumptions, derive directly in Lean so a wrong guess
  cannot hide in prose; background jobs only, no sleep.

  READING-DRIVEN FIRST PRINCIPLES (continuous close reading this round):
  * ATG (16.4), immediately after the size definition:
    "For K = Q, prescribing integral congruences first leaves an
    arithmetic progression. A real interval long enough to meet every
    translate of this progression permits a simultaneous choice."
    180.C's `covered180 d K q j` IS the prescribed integral congruence;
    the dyadic window `j < twoPow148 A` IS the real interval.
  * AR 3.3: "Any shortfall in the entropy of the digits is subtracted
    only once at this prime, however many such intervals there are".
    Cor 3.5: the constant is independent of the list length and of
    ALL moving labels; the error is quadratic in the amplitudes.
  * SAC II Cor 1.6 / Thm 52.21: a SINGLE layer equality against an
    INDEPENDENT lower bound certifies spanning. "There is no uniform
    precision at which the original list's Kummer classes alone decide
    spanning" ((0) and (p^N x) agree through level N).
  * ATG Lemma 16.2 / Thm 16.7: one common variable, common denominator
    counted once, the SAME integer certificate at conjugate parameters.

  WHAT THIS ROUND PROVES (all unconditional, core Lean 4.37.1):
  *** 194.A `dyadic_window_escapes_coefficient194` ***: for any d>=3
      with d <= 2^A, EXPLICIT j (0 or 1) escapes `covered180 d K q j`.
      This is the ATG (16.4) "interval long enough" statement in the
      corpus's own vocabulary, with a CONSTRUCTIVE witness, no
      pigeonhole, no compactness.
  *** 194.B `odd_q_two_never_covers194` ***: for odd q, the d=2
      coefficient layer NEVER covers: `¬ covered180 2 K q j`.
  *** 194.C `four_coefficient_escape194` ***: one explicit j=1
      escapes the four coefficient layers d=3,4,7,11 simultaneously
      whenever 8 <= 2^A. dr197 measured 8 such j by 2^A>=16.
  *** 194.D `euclid_supply_not_covered194` (HEADLINE) ***: 193.E
      GENERALISED TO THE WHOLE COEFFICIENT LAYER: if the constructive
      Euclid supply is p = 2*(K+1+j)-5 with p a real prime, then
      `¬ covered180 d K 5 j` for EVERY d >= 2 with d != p. Proof uses
      `cover_class_exact180` plus `primeB_spec`: a prime's only
      divisors >= 2 are itself.
  *** 194.E `self_coefficient_covers194` (THE ANGLE POINT) ***:
      d = p DOES cover. Hence 180.C's covering system has exactly ONE
      covering coefficient at a genuine supply point, namely the
      trivial divisor d = p of the complement; any certificate built
      from `covered180` must restrict to PROPER divisors d < p. This
      is a real boundary of the corpus's own definition, found by
      combining ATG's "common denominator counted once" with 180.C.
  *** 194.F `supply_gives_gramAtom194` + `supply_gives_certificate_shape194`
      (HEADLINE, FIRST SUPPLY -> CERTIFICATE WIRING) ***: each 192/193
      Euclid supply point p >= 7 gives an EXPLICIT dyadic slot
      (A, j) with j < 2^A, k = 4, q = 5 <= k+1, such that
      `gramAtom180 (4 + 2^A + j) 5 = 1` — the exact witness SHAPE of
      180.E's certificate `hs`. The slot comes from 177's constructive
      `dyadicCoord177`, not a search, not choice.
  *** 194.G `supply_certificate_infinite194` ***: forall B there is
      such a slot with 4 + 2^A + j >= B. FORALL-EXISTS, honestly
      calibrated: 180.E needs `forall A, exists j`, i.e. the 188.F
      quantifier direction. NOT a proof of Result2.
  *** 194.H `frontier194` *** UNCHANGED.

  HONESTY ABOUT INFORMATION. 194.A/B/C are PURE modular arithmetic —
  they hold for ANY predicate (dr197 F6: `covered180` does not depend
  on primeB). That is exactly why they are the ATG (16.4) STRUCTURAL
  counterpart and carry ZERO prime information, in line with 170 and
  181.B'. The prime-carrying content is 194.D/F/G, which USE
  `primeB_spec` and 192.B's unbounded constructive supply. This
  distinction is stated explicitly rather than hidden.

  No new axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.EuclidResidueLimit193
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
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.MajorantCeiling124
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.APFibre136
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.CoefficientProgression194

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.APFibre136
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ChainLengthRenewal147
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
open GoldbachATG.EuclidResidueLimit193
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 194.1 ATG (16.4) IN THE CORPUS'S OWN VOCABULARY ===== -/

/-- **★ 194.A (ATG (16.4) CORPUS VERSION).** For any coefficient d>=3
    whose modulus fits the dyadic window (`d <= 2^A`), there is an
    EXPLICIT j in the window escaping that coefficient's prescribed
    congruence: `¬ covered180 d K q j`.

    Constructive witness: c = `coverClass180 d K q`. If c != 0 take
    j=0 (then (2j)%d = 0 != c). If c=0 take j=1 (then (2j)%d = 2,
    and d>=3 gives 2 != 0). Both j are < 2^A because 3<=d<=2^A.
    NO pigeonhole, NO compactness, NO choice. -/
theorem dyadic_window_escapes_coefficient194 (d K q A : Nat)
    (hd : 3 ≤ d) (hA : d ≤ twoPow148 A) :
    ∃ j, j < twoPow148 A ∧ ¬ covered180 d K q j := by
  let c := coverClass180 d K q
  by_cases hc : c = 0
  · refine ⟨1, by omega, ?_⟩
    unfold covered180
    change (2 * 1) % d ≠ c
    rw [hc]
    have h2 : 2 % d = 2 := Nat.mod_eq_of_lt (by omega)
    rw [h2]
    omega
  · refine ⟨0, by have hp := twoPow_pos148 A; omega, ?_⟩
    unfold covered180
    change (2 * 0) % d ≠ c
    simpa using (Ne.symm hc)

/-- **★ 194.B.** For ODD q, the coefficient layer d=2 NEVER covers:
    `coverClass180 2 K q = 1` while `(2*j)%2 = 0` for every j. This
    joins 180.C's coefficient layer to 191.E's odd-class structure by
    pure modular arithmetic. -/
theorem odd_q_two_never_covers194 (K q j : Nat) (hq : q % 2 = 1)
    (hqle : q ≤ 2 * (K + 1)) :
    ¬ covered180 2 K q j := by
  unfold covered180 coverClass180
  have hmod : (2 * (K + 1) - q) % 2 = 1 := by omega
  rw [hmod]
  have hzero : (2 * j) % 2 = 0 := by omega
  rw [hzero]
  omega

/-- **★ 194.C (MULTI-LAYER ESCAPE).** One explicit j=1 escapes FOUR
    coefficient layers d=3,4,7,11 simultaneously whenever 8 <= 2^A.
    This is "an interval long enough to meet every translate" for a
    finite admissible set of coefficients, in the corpus's vocabulary.
    Each conjunct is a FLAT kernel-decidable Nat certificate. -/
theorem four_coefficient_escape194 (A : Nat) (hA : 8 ≤ twoPow148 A) :
    ∃ j, j < twoPow148 A ∧
      (∀ d, d = 3 ∨ d = 4 ∨ d = 7 ∨ d = 11 → ¬ covered180 d 0 5 j) := by
  refine ⟨1, by omega, ?_⟩
  intro d hd
  rcases hd with rfl | rfl | rfl | rfl
  · native_decide
  · native_decide
  · native_decide
  · native_decide

/- ===== 194.2 THE WHOLE COEFFICIENT LAYER, AND THE ANGLE POINT ===== -/

/-- **★ 194.D (HEADLINE, 193.E GENERALISED TO EVERY COEFFICIENT).** If
    the constructive Euclid supply is p = 2*(K+1+j)-5 with p a REAL
    prime, then NO coefficient d >= 2 other than p itself covers:
    `¬ covered180 d K 5 j`.

    Proof: `cover_class_exact180` turns `covered180` into `d | p`;
    `primeB_spec` says no e with 2<=e<p divides p; `Nat.le_of_dvd`
    gives d <= p, so d != p forces d < p. This discharges 193's
    "extend 193.E to d=4,7,11" in one theorem rather than three. -/
theorem euclid_supply_not_covered194 (d K j p : Nat)
    (hd : 2 ≤ d) (hK : 5 ≤ K + 1) (hdp : d ≠ p)
    (hp : CoreAttack112.primeB p = true)
    (heq : 2 * (K + 1 + j) - 5 = p) :
    ¬ covered180 d K 5 j := by
  intro hc
  have hdvd : d ∣ p := by
    have h := (cover_class_exact180 d K 5 j (by omega) (by omega)).1 hc
    rw [heq] at h
    exact h
  rcases hdvd with ⟨b, hb⟩
  have hIP := (CoreAttack112.primeB_spec p).1 hp
  have hdle : d ≤ p := Nat.le_of_dvd (by omega) ⟨b, hb⟩
  have hdlt : d < p := by omega
  exact (hIP.2 d hd hdlt) ((Nat.dvd_iff_mod_eq_zero).1 ⟨b, hb⟩)

/-- **★ 194.E (THE ANGLE POINT).** The ONE exception is d = p itself:
    `covered180 p K 5 j` DOES hold, because p divides the complement
    p. So at a genuine supply point the covering system of 180.C has
    exactly one covering coefficient, the trivial divisor. Any
    certificate built from `covered180` must restrict coefficients to
    PROPER divisors d < p; otherwise even a prime complement is
    declared "covered". This is a real boundary of the corpus's own
    definition, exposed by combining ATG's "a denominator common to
    several entries is counted only once" with 180.C. -/
theorem self_coefficient_covers194 (K j p : Nat)
    (hK : 5 ≤ K + 1) (hp2 : 2 ≤ p)
    (heq : 2 * (K + 1 + j) - 5 = p) :
    covered180 p K 5 j := by
  apply (cover_class_exact180 p K 5 j (by omega) (by omega)).2
  rw [heq]
  exact ⟨1, by simp⟩

/-- The two theorems together: EXACTLY d = p covers, among all
    coefficients d >= 2, at a genuine prime supply point. -/
theorem supply_coefficient_exact194 (d K j p : Nat)
    (hd : 2 ≤ d) (hK : 5 ≤ K + 1)
    (hp : CoreAttack112.primeB p = true)
    (heq : 2 * (K + 1 + j) - 5 = p) :
    covered180 d K 5 j ↔ d = p := by
  constructor
  · intro hc
    by_cases hdp : d = p
    · exact hdp
    · exact False.elim ((euclid_supply_not_covered194 d K j p hd hK hdp hp heq) hc)
  · intro hdp
    rw [hdp]
    exact self_coefficient_covers194 K j p hK
      (((CoreAttack112.primeB_spec p).1 hp).1) heq

/- ===== 194.3 FIRST INJECTION OF EUCLID SUPPLY INTO 180.E'S SHAPE ===== -/

/-- **★ 194.F.1.** A Euclid supply point p = 2*(K+1+j)-5 gives
    `gramAtom180 (K+j) 5 = 1`: the q=5 leg is an odd prime and the
    complement `O136 0*((K+j)+1)-5 = 2*(K+1+j)-5 = p` is prime.
    `O136_zero177` makes the AP-fibre explicit. -/
theorem supply_gives_gramAtom194 (K j p : Nat)
    (hp : CoreAttack112.primeB p = true)
    (heq : 2 * (K + 1 + j) - 5 = p) :
    gramAtom180 (K + j) 5 = 1 := by
  have heq' : O136 0 * ((K + j) + 1) - 5 = p := by
    rw [O136_zero177]
    omega
  have ht : apTail136 0 5 (K + j) = 1 := by
    unfold apTail136
    rw [heq', hp]
    rfl
  have h5 : CoreAttack112.primeB 5 = true := by native_decide
  unfold gramAtom180
  rw [if_pos ⟨h5, by omega, ht⟩]

/-- **★ 194.F.2 (HEADLINE, FIRST SUPPLY -> CERTIFICATE WIRING).** For
    every real prime p >= 7 there is an EXPLICIT dyadic slot (A,j)
    with j < 2^A such that, at k = 4 and q = 5 (so q <= k+1), the
    180.E certificate's witness atom is exactly 1:

        gramAtom180 (4 + twoPow148 A + j) 5 = 1.

    The slot is CONSTRUCTIVE: `dyadicCoord177 (k'-5)` with
    k' = (5+p)/2 - 1 gives `k' = 4 + 2^A + j` by
    `dyadicCoord_spec177`. No search, no choice, no analytic input.
    This is the FIRST theorem placing 192/193's constructive Euclid
    supply inside 180.E's certificate `hs` witness shape. -/
theorem supply_gives_certificate_shape194 (p : Nat)
    (hp : CoreAttack112.primeB p = true) (hp7 : 7 ≤ p) :
    ∃ A j, j < twoPow148 A ∧
      4 + twoPow148 A + j = (5 + p) / 2 - 1 ∧
      gramAtom180 (4 + twoPow148 A + j) 5 = 1 := by
  let k' := (5 + p) / 2 - 1
  rcases hc : dyadicCoord177 (k' - 5) with ⟨A, j⟩
  have hs := dyadicCoord_spec177 (k' - 5)
  simp [hc] at hs
  have hk5 : 5 ≤ k' := by
    dsimp [k']
    omega
  have hkj : k' = 4 + twoPow148 A + j := by
    dsimp [k'] at hs ⊢
    omega
  have heven : 5 + p = 2 * ((5 + p) / 2) := by
    have h4 := primeB_mod4_191 p hp
    omega
  have heq : 2 * (0 + 1 + k') - 5 = p := by
    dsimp [k']
    omega
  have hg : gramAtom180 k' 5 = 1 := by
    simpa using (supply_gives_gramAtom194 0 k' p hp (by omega))
  refine ⟨A, j, hs.1, by omega, ?_⟩
  rw [← hkj]
  exact hg

/-- **★ 194.G (UNBOUNDED FAMILY, HONEST QUANTIFIER CALIBRATION).**
    For every B there is such a certificate-shape slot with
    `B <= 4 + 2^A + j`. Uses 192.B's constructive unbounded 3 mod 4
    primes as the supply, so the family is genuinely prime-carrying.

    HONESTY: this is FORALL-EXISTS in (A,j). 180.E's `hs` requires
    `forall A, exists j` (uniform in the precision A), i.e. the
    188.F quantifier direction. This theorem does NOT discharge it,
    does NOT prove `hs`, and does NOT prove Result2. -/
theorem supply_certificate_infinite194 (B : Nat) :
    ∃ A j, j < twoPow148 A ∧ B ≤ 4 + twoPow148 A + j ∧
      gramAtom180 (4 + twoPow148 A + j) 5 = 1 := by
  let nb := 2 * (B + 5)
  rcases threeModFour_prime_above192 nb with ⟨p, hpgt, hp, hp3⟩
  have hp7 : 7 ≤ p := by omega
  rcases supply_gives_certificate_shape194 p hp hp7 with ⟨A, j, hj, heqk, hg⟩
  refine ⟨A, j, hj, ?_, hg⟩
  have h4 := primeB_mod4_191 p hp
  have heven : 5 + p = 2 * ((5 + p) / 2) := by omega
  dsimp [nb] at hpgt
  omega

/- ===== 194.4 CERTIFICATES AND HONEST FRONTIER ===== -/

abbrev ProgressionCertificates194 : Prop :=
  covered180 2 0 5 0 ∧ covered180 2 0 5 1 ∧
  (¬ covered180 3 0 5 1) ∧ (¬ covered180 4 0 5 1) ∧
  (¬ covered180 7 0 5 1) ∧ (¬ covered180 11 0 5 1) ∧
  (¬ covered180 7 0 5 5) ∧
  gramAtom180 5 5 = 1 ∧ gramAtom180 7 5 = 1 ∧
  CoreAttack112.primeB 7 = true ∧ CoreAttack112.primeB 11 = true

theorem progression_certificates194 : ProgressionCertificates194 := by
  native_decide

def Frontier194 : Prop := Result2 ↔ eventualHalfCount150 0

theorem frontier194 : Frontier194 := result2_iff_eventual_halfCount_zero178

/-- **★ 194.H.** The frontier is UNCHANGED. This round imported ATG
    (16.4)'s "congruences first, then a long interval" as four
    constructive theorems on the corpus's own coefficient layer,
    generalised 193.E to EVERY coefficient with an exact single
    exception (the trivial divisor), and for the FIRST TIME injected
    192/193's constructive Euclid supply into 180.E's certificate
    witness shape. It does NOT prove Result2 or `hs`; the remaining
    quantifier direction is 188.F's. NOT an impossibility theorem. -/
def Statement194 : Prop :=
  (∀ d K q A, 3 ≤ d → d ≤ twoPow148 A →
    ∃ j, j < twoPow148 A ∧ ¬ covered180 d K q j) ∧
  (∀ K q j, q % 2 = 1 → q ≤ 2 * (K + 1) → ¬ covered180 2 K q j) ∧
  (∀ d K j p, 2 ≤ d → 5 ≤ K + 1 → d ≠ p →
    CoreAttack112.primeB p = true → 2 * (K + 1 + j) - 5 = p →
    ¬ covered180 d K 5 j) ∧
  (∀ d K j p, 2 ≤ d → 5 ≤ K + 1 →
    CoreAttack112.primeB p = true → 2 * (K + 1 + j) - 5 = p →
    (covered180 d K 5 j ↔ d = p)) ∧
  (∀ p, CoreAttack112.primeB p = true → 7 ≤ p →
    ∃ A j, j < twoPow148 A ∧
      4 + twoPow148 A + j = (5 + p) / 2 - 1 ∧
      gramAtom180 (4 + twoPow148 A + j) 5 = 1) ∧
  (∀ B, ∃ A j, j < twoPow148 A ∧ B ≤ 4 + twoPow148 A + j ∧
    gramAtom180 (4 + twoPow148 A + j) 5 = 1) ∧
  ProgressionCertificates194 ∧ Frontier194

theorem statement194 : Statement194 := by
  exact ⟨dyadic_window_escapes_coefficient194,
    odd_q_two_never_covers194,
    euclid_supply_not_covered194,
    supply_coefficient_exact194,
    supply_gives_certificate_shape194,
    supply_certificate_infinite194,
    progression_certificates194,
    frontier194⟩

end GoldbachATG.CoefficientProgression194
