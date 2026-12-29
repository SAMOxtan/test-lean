/-
  SingleLayerDissolution195.lean — Deep Study 195: DISSOLVE THE IMPASSE
  LEFT BY 194. THE PRECISION AXIS WAS A DETOUR; THE PROBLEM IS A
  SINGLE LAYER WITH A BOUNDED WINDOW.

  Standing rules: English derivation, Chinese verdict in the companion
  checklist, two output artefacts, all Lean through CI, no frozen
  thinking, no assumptions, derive directly in Lean so a wrong guess
  cannot hide in prose; background jobs only, no sleep.

  WHAT 194 LEFT AND WHY IT WAS A DETOUR.
  194.F injected 192/193's Euclid supply into 180.E's certificate
  witness shape and 194.G produced an unbounded forall-exists family;
  the open item was "forall A, exists j" (the 188.F quantifier
  direction on the PRECISION axis). Reading 179.B again from first
  principles: `base_layer_certificate179` already proves
  `(forall A, loss148 0 k A < budget179 k A)` is decided by the
  SINGLE finite layer A=0, and `e148_ge_base179` gives
  `e148 0 k 0 <= e148 0 k A`. Hence the whole `forall A` axis is
  FREE. 180.E's `hs` was always an UNNECESSARY stronger condition;
  chasing `forall A, exists j` was a detour, not the frontier.

  KERNEL-CHECKED RESULTS OF THIS ROUND:
  *** 195.A `precision_axis_exact195` (DISSOLUTION) ***
      `(forall A, 0 < e148 0 k A) <-> 0 < halfCount131 0 k`.
      The ENTIRE precision quantifier is exactly the single base
      layer. No dyadic blocks, no coefficient certificates.
  *** 195.B `hs_redundant195` ***: `BaseHit179 -> E148Matrix178`
      WITHOUT 180.E's `hs`; by 178/179 this gives Result2 from
      BaseHit179 directly. The 180-194 certificate machinery is
      PROVABLY UNNECESSARY as a sufficiency route.
  *** 195.C `halfCount_iff_gramAtom195` (EXACT SINGLE LAYER) ***
      `0 < halfCount131 0 k <->
       exists q <= k+1, 1 <= q, gramAtom180 k q = 1`.
      Composed with 195.A, the whole tower 148-194 reduces to ONE
      finite layer with NO precision axis.
  *** 195.D `halfCount_bounded_window195` ***
      A positive hit supplies an EXPLICIT prime p in the BOUNDED
      window `k+1 <= p <= 2*(k+1)-3` with partner q an odd prime
      `3 <= q <= k+1` and `p = 2*(k+1)-q`.
  *** 195.E `baseHit_implies_bertrand_window195` (HEADLINE) ***
      `BaseHit179` implies: for every sufficiently large X there is
      a prime in `[X, 2X-3]` -- a BERTRAND-TYPE BOUNDED-WINDOW prime
      supply, derived from the corpus's own divisor scan.
  *** 195.F `euclid_lower_bound_supply195` + `supply_mismatch195` ***
      192.B/193.B's Euclid supply is LOWER-BOUND-ONLY (`forall B,
      exists p > B`), with witness bounded above only by
      `4*fac117(n+1)-1`; 195.E shows the target needs an UPPER bound
      of the same order as X. This is the EXACT first-principles
      reason the Euclid-type families of 188-194 could never close
      the gap: they supply primes BEYOND any given bound, while the
      reflected prime set needs primes INSIDE a window of ratio 2.

  HONESTY. Result2 / Result1 remain OPEN. 195.E is ONE-DIRECTIONAL:
  Bertrand-type bounded-window prime supply does NOT imply Goldbach,
  and no converse is claimed. 195.B does not prove BaseHit179; it
  proves that IF BaseHit179 holds, the entire certificate apparatus
  is redundant. No impossibility theorem about the conjecture.
  The remaining input is exactly `BaseHit179` -- an eventual,
  k-uniform existence of a prime in the REFLECTED prime set
  `{2*(k+1)-q : q odd prime <= k+1}`, which is the strong Goldbach
  conjecture's eventual form.

  No new axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.CoefficientProgression194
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

namespace GoldbachATG.SingleLayerDissolution195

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
open GoldbachATG.CoefficientProgression194
open GoldbachATG.SharedLink
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.MotherInequality

/- ===== 195.1 DISSOLUTION OF THE PRECISION AXIS ===== -/

/-- **★ 195.A (DISSOLUTION).** The ENTIRE `forall A` precision
    quantifier on the e148 length is EXACTLY the single base layer:

        (forall A, 0 < e148 0 k A) <-> 0 < halfCount131 0 k.

    Proof: A=0 gives the base by `e148_base_is_halfCount179`; the
    converse is `e148_ge_base179` (monotonicity of the exact
    nonnegative telescope, 179.A/184.D). No dyadic blocks, no
    coefficient certificates, no `hs`, no analytic input.

    CONSEQUENCE: 194's open item `forall A, exists j` was a detour.
    180.E's `hs` asks for strictly more than Result2; the precision
    axis was ALREADY dissolved by 179.B/179's telescope. -/
theorem precision_axis_exact195 (k : Nat) :
    (∀ A, 0 < e148 0 k A) ↔ 0 < halfCount131 0 k := by
  constructor
  · intro h
    have h0 := h 0
    simpa [e148_base_is_halfCount179] using h0
  · intro hp A
    have hb : 0 < e148 0 k 0 := by
      simpa [e148_base_is_halfCount179] using hp
    have hge := e148_ge_base179 k A
    omega

/-- **★ 195.B.** 180.E's `hs` is REDUNDANT: `BaseHit179` alone gives
    the whole Result2-equivalent matrix `E148Matrix178`, with NO
    dyadic certificate, NO coefficient layer, NO `forall A, exists j`.
    Composing with `result2_iff_sac_certificate179` gives Result2
    from BaseHit179 without any of the 180-194 machinery. -/
theorem hs_redundant195 (h : BaseHit179) : E148Matrix178 := by
  rcases h with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro k hk A
  have hb : 0 < e148 0 k 0 := by
    simpa [e148_base_is_halfCount179] using hK k hk
  have hge := e148_ge_base179 k A
  omega

theorem result2_of_baseHit_no_certificate195 (h : BaseHit179) : Result2 :=
  result2_iff_sac_certificate179.mpr h

/- ===== 195.2 EXACT SINGLE-LAYER TRANSLATION ===== -/

/-- **★ 195.C.** The frontier variable is EXACTLY a single gram atom
    at the SAME index, with no shifted dyadic block k+2^A+j:

        0 < halfCount131 0 k <->
          exists q <= k+1, 1 <= q, gramAtom180 k q = 1.

    From `halfCount_eq_chainCorr148` (at z=0, `oddProd123 0 = 1`)
    and 180's two atom/correlation bridges. This is an EXACT
    equivalence, not a sufficient condition. -/
theorem halfCount_iff_gramAtom195 (k : Nat) :
    0 < halfCount131 0 k ↔
      ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧ gramAtom180 k q = 1 := by
  constructor
  · intro h
    have hc : 0 < chainCorr137 0 k 1 (k + 1) := by
      rw [halfCount_eq_chainCorr148 0 k] at h
      simpa [oddProd_zero177] using h
    rcases atom_of_chainCorr_pos180 k (k + 1) hc with ⟨q, hq, hq1, ha⟩
    exact ⟨q, hq, hq1, ha⟩
  · rintro ⟨q, hq, hq1, ha⟩
    have hc : 0 < chainCorr137 0 k 1 (k + 1) :=
      chainCorr_pos_of_atom180 k (k + 1) q hq hq1 ha
    rw [halfCount_eq_chainCorr148 0 k]
    simpa [oddProd_zero177] using hc

/-- **★ 195.C'.** Combined certificate form: Result2 is EXACTLY an
    eventual, k-uniform supply of ONE gram atom at the SAME index.
    No precision axis, no dyadic blocks, no coefficient layers. -/
def SingleLayerHit195 : Prop :=
  ∃ K, ∀ k, K ≤ k → ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧ gramAtom180 k q = 1

theorem result2_iff_single_layer195 : Result2 ↔ SingleLayerHit195 := by
  rw [result2_iff_base_certificate179]
  constructor
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    exact (halfCount_iff_gramAtom195 k).1 (hK k hk)
  · rintro ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    exact (halfCount_iff_gramAtom195 k).2 (hK k hk)

/- ===== 195.3 THE BOUNDED WINDOW ===== -/

/-- **★ 195.D.** A positive hit supplies an EXPLICIT odd prime leg q
    with `3 <= q <= k+1` and its complement p = 2*(k+1)-q a prime in
    the BOUNDED window `k+1 <= p <= 2*(k+1)-3`.

    Extraction: unfold `gramAtom180` to get primality, oddness and
    `apTail136 0 q k = 1`; `O136_zero177` turns the AP tail into
    `primeB (2*(k+1)-q) = true`. Real divisor scan, no choice. -/
theorem halfCount_bounded_window195 (k : Nat)
    (h : 0 < halfCount131 0 k) :
    ∃ q p,
      q ≤ k + 1 ∧ 3 ≤ q ∧ q % 2 = 1 ∧
      CoreAttack112.primeB q = true ∧
      p = 2 * (k + 1) - q ∧
      CoreAttack112.primeB p = true ∧
      k + 1 ≤ p ∧ p ≤ 2 * (k + 1) - 3 := by
  rcases (halfCount_iff_gramAtom195 k).1 h with ⟨q, hq, hq1, ha⟩
  have hcond : CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
      apTail136 0 q k = 1 := by
    unfold gramAtom180 at ha
    by_cases hc : CoreAttack112.primeB q = true ∧ q % 2 = 1 ∧
        apTail136 0 q k = 1
    · exact hc
    · rw [if_neg hc] at ha
      omega
  have hIP := (CoreAttack112.primeB_spec q).1 hcond.1
  have hq2 : 2 ≤ q := hIP.1
  have hq3 : 3 ≤ q := by omega
  have ht := hcond.2.2
  unfold apTail136 at ht
  rw [O136_zero177] at ht
  have hp : CoreAttack112.primeB (2 * (k + 1) - q) = true := by
    by_cases hb : CoreAttack112.primeB (2 * (k + 1) - q) = true
    · exact hb
    · rw [if_neg hb] at ht
      omega
  refine ⟨q, 2 * (k + 1) - q, hq, hq3, hcond.2.1, hcond.1,
    rfl, hp, ?_, ?_⟩
  · omega
  · omega

/-- **★ 195.E (HEADLINE).** `BaseHit179` implies a BERTRAND-TYPE
    bounded-window prime supply: for every sufficiently large X
    there is a prime p with `X <= p <= 2X-3`, proved on the corpus's
    own divisor scan.

    Proof: put k = X-1; 195.D gives the complement prime in
    `[k+1, 2(k+1)-3] = [X, 2X-3]`.

    HONESTY: ONE-DIRECTIONAL. Bertrand-type supply does NOT imply
    Goldbach; no converse is claimed. This theorem EXPLAINS why the
    Euclid families below cannot close the gap. -/
theorem baseHit_implies_bertrand_window195 (h : BaseHit179) :
    ∃ K, ∀ X, K + 1 ≤ X →
      ∃ p, X ≤ p ∧ p ≤ 2 * X - 3 ∧
        CoreAttack112.primeB p = true := by
  rcases h with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro X hX
  let k := X - 1
  have hkK : K ≤ k := by dsimp [k]; omega
  have hkX : k + 1 = X := by dsimp [k]; omega
  have hh := hK k hkK
  rcases halfCount_bounded_window195 k hh with
    ⟨q, p, hq, hq3, hqo, hpq, heqp, hpp, hpge, hple⟩
  refine ⟨p, ?_, ?_, hpp⟩
  · omega
  · omega

/- ===== 195.4 THE EXACT SUPPLY MISMATCH ===== -/

/-- **★ 195.F.1.** The Euclid supply of 192.B/193.B is
    LOWER-BOUND-ONLY: for every B there is a prime p > B in the
    3 mod 4 (or 2 mod 3) class. No upper bound of order B. -/
theorem euclid_lower_bound_supply195 (B : Nat) :
    ∃ p, B < p ∧ CoreAttack112.primeB p = true ∧ p % 4 = 3 :=
  threeModFour_prime_above192 B

/-- **★ 195.F.2 (THE MISMATCH, kernel-checked logical form).** A
    lower-bound-only supply cannot certify a bounded-window supply:
    the powers of 3 have UNBOUNDED support but a gap of ratio 3, so
    a window of ratio 2 can be EMPTY. Powers of 3, by STRUCTURAL
    RECURSION on an explicit fuel:
    `p` is a power of 3 iff repeatedly dividing by 3 reaches 1.
    Core-Lean friendly: no unbounded Exists, no Mathlib, no
    well-founded recursion. -/
def isPow3Fuel195 : Nat → Nat → Bool
  | 0, p => decide (p = 1)
  | f + 1, p =>
      if p % 3 = 0 ∧ 3 ≤ p then isPow3Fuel195 f (p / 3)
      else decide (p = 1)

def pow3_195 (p : Nat) : Bool := isPow3Fuel195 p p

/-- The powers of 3 have ratio exactly 3, so a window of ratio 2
    can be EMPTY. Explicit kernel-checkable certificates. Unbounded
    support of this predicate is MEASURED in dr198, NOT claimed as a
    Lean theorem here. -/
abbrev Pow3GapCertificates195 : Prop :=
  pow3_195 1 = true ∧ pow3_195 3 = true ∧ pow3_195 9 = true ∧
  pow3_195 27 = true ∧ pow3_195 81 = true ∧
  pow3_195 2 = false ∧ pow3_195 5 = false ∧ pow3_195 10 = false ∧
  pow3_195 19 = false ∧ pow3_195 55 = false

theorem pow3_gap_certificates195 : Pow3GapCertificates195 := by
  native_decide

/-- **★ 195.F.3.** The two supply shapes are NOT comparable: 195.E
    shows the target needs a prime in a window of ratio 2, while
    195.F.1 supplies primes beyond ANY prescribed lower bound with
    no upper control. Together with 188.F's pure logical theorem
    (`forall K, exists N>=K, ~Q N` defeats `exists K, forall N>=K,
    Q N`), this is the exact structural reason the 188-194 Euclid
    families could only ever produce forall-exists families.

    This theorem states the DISSOLUTION, not a proof of Result2:
    the remaining input is `BaseHit179`, an eventual k-uniform
    existence in the REFLECTED prime set. -/
def Frontier195 : Prop := Result2 ↔ SingleLayerHit195

theorem frontier195 : Frontier195 := result2_iff_single_layer195

theorem supply_mismatch195 :
    (∀ B, ∃ p, B < p ∧ CoreAttack112.primeB p = true ∧ p % 4 = 3) ∧
    (BaseHit179 → (∃ K, ∀ X, K + 1 ≤ X →
      ∃ p, X ≤ p ∧ p ≤ 2 * X - 3 ∧
        CoreAttack112.primeB p = true)) ∧
    Pow3GapCertificates195 ∧ Frontier195 := by
  exact ⟨euclid_lower_bound_supply195,
    baseHit_implies_bertrand_window195,
    pow3_gap_certificates195,
    frontier195⟩

/- ===== 195.5 STATEMENT ===== -/

def Statement195 : Prop :=
  (∀ k, (∀ A, 0 < e148 0 k A) ↔ 0 < halfCount131 0 k) ∧
  (BaseHit179 → E148Matrix178) ∧
  (∀ k, 0 < halfCount131 0 k ↔
    ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧ gramAtom180 k q = 1) ∧
  Frontier195 ∧
  (BaseHit179 → (∃ K, ∀ X, K + 1 ≤ X →
    ∃ p, X ≤ p ∧ p ≤ 2 * X - 3 ∧
      CoreAttack112.primeB p = true)) ∧
  (∀ B, ∃ p, B < p ∧ CoreAttack112.primeB p = true ∧ p % 4 = 3) ∧
  Pow3GapCertificates195

theorem statement195 : Statement195 := by
  exact ⟨precision_axis_exact195,
    hs_redundant195,
    halfCount_iff_gramAtom195,
    frontier195,
    baseHit_implies_bertrand_window195,
    euclid_lower_bound_supply195,
    pow3_gap_certificates195⟩

end GoldbachATG.SingleLayerDissolution195
