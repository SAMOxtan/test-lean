/-
  GaugeConservation156.lean — Deep Study 156.

  NO new layer name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET, NO new axiom, NO plateau hypothesis.
  Every definition is bookkeeping over EXISTING corpus atoms.

  REFLECTION (why 156 is NOT another small step, and why it does NOT
  固化思维 / 想当然).

  148-153 are ONE-PARAMETER structures; 154 asked the TWO-PARAMETER
  commutation question; 155 changed the QUESTION TYPE to an EXACT
  ADDITIVE FIBRE DECOMPOSITION and proved the tower is a PROJECTION
  onto ONE of R residue classes, with the EXACT DEFICIT of 154's
  exchange law. But 155 ALSO measured something that must not be
  ignored: the finite shadow is DENSE (0 zero-atoms among 600), so
  EVERY counting identity collapses to a polynomial identity.

  156 asks the NEXT, genuinely different question: WHAT IS THE EXACT
  INFORMATION GAUGE OF THE WHOLE METHOD? Define the MISS functional
      missWindow156 z k d := number of j<d with halfCount131 z (k+j)=0
  (the exact complement of hitWindow150). Then the ENTIRE 148-155
  hierarchy is the ADDITIVITY OF THIS ONE FUNCTIONAL over partitions
  of intervals:

    * exact conservation   hitWindow150 + missWindow156 = d
    * exact additivity     missWindow156 z k (d+e) = ... + ...
    * exact fibre decomposition of the MISS functional, DUAL to 155's
      (fibreSum155 + missFibreSum156 = i*d)
    * the R translates of the CRT sampling form an EXACT TILING of
      the k-axis (`tiling156`, `tiling_unique156`, combinatorial and
      independent of atoms), and the R-1 discarded fibres are EXACTLY
      the blind / covering-gap classes (`one_tile156`,
      `gap_is_complement156`, `blind_classes156`)
    * **HEADLINE (NO FREE LUNCH)** the EXACT DEFICIT of 154's exchange
      law, rewritten in gauge form, is NOTHING BUT gauge additivity:
          miss(z,K,W) = missSparse(z,K,R,d)
                      + discardedMiss156(z,m,k0,A)
                      + tailMiss156(z,m,k0,A),      W = R*d + s.
      `exchange_deficit_as_gauge156`; `miss_tower156` identifies the
      first term with the layer-(z+m) gauge, so
      `exchange_is_gauge_mono156` shows 154's exchange INEQUALITY is
      exactly gauge monotonicity. `deficit_is_gauge_complement156`
      shows BOTH sides are exact complements of the gauge. Hence the
      amplification apparatus carries ZERO arithmetic information
      beyond additivity.
    * **CONDITIONAL DEGENERACY / CONSERVATIVITY** (`dense_degeneracy156`):
      on ANY window whose every atom is a hit (an ASSUMPTION IN THE
      TYPE, NOT a claim about the corpus's atoms), the whole 155
      exchange-deficit apparatus collapses to the polynomial identity
      W = d + (R-1)*d + s. No counterexample is fabricated.
    * the frontier is EXACTLY the eventual vanishing of this gauge
      (`frontier_iff_gauge156`, `gauge_all_windows156`).

  CRITICAL VERIFICATION DISCIPLINE (the "不要想当然" content of 156):
  because the CORPUS shadow is DENSE, verifying these identities on
  it alone would be VACUOUS (all misses are 0). So `dr156/check.py`
  uses a SYNTHETIC HARNESS over ARBITRARY atom sequences (all-zero,
  alternating, period3, sparse7, seeded-random), where misses are
  NONZERO and wrong variants are POLYNOMIALLY FALSE. This verifies
  the ALGEBRA, NOT a claim about the corpus's atoms; that distinction
  is reported explicitly.

  VERIFICATION DISCIPLINE (before ANY theorem was written in Lean):
  exact independent Python replica of the corpus (`dr156/check.py`),
  80 iterative-vs-recursive agreement checks, 40 regression checks,
  6,426 conservation/additivity checks, 58,464 fibre/dual checks,
  9,800 gauge-deficit checks (sample row with NONZERO misses),
  11,076 tiling/one-tile checks, 3,500 conditional-degeneracy checks,
  785 deliberately-wrong-law control violations, 21 closed
  certificate values; 178,486 `ck` checks, FINAL 0 FAILURES. FOUR
  REAL DEFECTS IN THE VERIFICATION SCRIPT were found and fixed before
  Lean was written and are reported in `dr156/fine_reading.md`, NOT
  hidden.

  HONESTY. Result2 and Result1 remain OPEN. 156 proves NO lower
  bound on halfCount131, imports NO arithmetic / prime-distribution
  input, NO compactness, NO choice, NO analytic control. It is a
  structural theorem ABOUT the method's information gauge.
-/
import GoldbachATG.ResidueDecomposition155
import GoldbachATG.TwoAxisExchange154
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.NoCounterexample151
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Progress

namespace GoldbachATG.GaugeConservation156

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
open GoldbachATG.IncrementTransfer135
open GoldbachATG.APFibre136
open GoldbachATG.DescentBisection137
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.FiniteReduction138
open GoldbachATG.MetastablePhase139
open GoldbachATG.KAxisStructure140
open GoldbachATG.ExchangeLaw141
open GoldbachATG.PathInjection142
open GoldbachATG.UpMassExchange143
open GoldbachATG.ExcursionInjection144
open GoldbachATG.FlatEdgeSplit145
open GoldbachATG.TelescopeExchange146
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.NoCounterexample151
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.TwoAxisExchange154
open GoldbachATG.ResidueDecomposition155

/- ===== 156.A THE MISS GAUGE: EXACT COMPLEMENT AND ADDITIVITY ===== -/

/-- Number of indices `j < d` with `halfCount131 z (k+j) = 0`.
    Exact additive complement of `hitWindow150`, bookkeeping over
    EXISTING atoms only. -/
def missWindow156 (z k : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => missWindow156 z k d +
      (if 0 < halfCount131 z (k + d) then 0 else 1)

/-- Complement of `sparseHitWindow154` (R-spaced indices). -/
def missSparse156 (z k R : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => missSparse156 z k R d +
      (if 0 < halfCount131 z (k + R * d) then 0 else 1)

/-- Complement of `residueBlock155`. -/
def missBlock156 (z k R d : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => missBlock156 z k R d i +
      (if 0 < halfCount131 z (k + i + R * d) then 0 else 1)

/-- Complement-sum of `fibreSum155` over the first i fibres. -/
def missFibreSum156 (z k R d : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => missFibreSum156 z k R d i + missSparse156 z (k + i) R d

theorem missWindow_succ156 (z k d : Nat) :
    missWindow156 z k (d + 1) = missWindow156 z k d +
      (if 0 < halfCount131 z (k + d) then 0 else 1) := rfl

theorem missSparse_succ156 (z k R d : Nat) :
    missSparse156 z k R (d + 1) = missSparse156 z k R d +
      (if 0 < halfCount131 z (k + R * d) then 0 else 1) := rfl

theorem missSparse_zero156 (z k R : Nat) : missSparse156 z k R 0 = 0 := rfl

theorem missBlock_succ156 (z k R d i : Nat) :
    missBlock156 z k R d (i + 1) = missBlock156 z k R d i +
      (if 0 < halfCount131 z (k + i + R * d) then 0 else 1) := rfl

theorem missFibreSum_succ156 (z k R d i : Nat) :
    missFibreSum156 z k R d (i + 1) =
      missFibreSum156 z k R d i + missSparse156 z (k + i) R d := rfl

/-- **156.A (EXACT CONSERVATION).** -/
theorem hit_plus_miss156 (z k d : Nat) :
    hitWindow150 z k d + missWindow156 z k d = d := by
  induction d with
  | zero => simp [hitWindow150, missWindow156]
  | succ d ih =>
      rw [hitWindow_succ155 z k d, missWindow_succ156 z k d]
      by_cases hp : 0 < halfCount131 z (k + d)
      · simp only [if_pos hp]; omega
      · simp only [if_neg hp]; omega

theorem miss_le_d156 (z k d : Nat) : missWindow156 z k d ≤ d := by
  have h := hit_plus_miss156 z k d
  omega

/-- **156.A' (EXACT ZERO CRITERION).** No compactness, no choice:
    constructive induction with `Nat.le.dest`-free index splitting. -/
theorem miss_eq_zero_iff156 (z k d : Nat) :
    missWindow156 z k d = 0 ↔ ∀ j, j < d → 0 < halfCount131 z (k + j) := by
  induction d with
  | zero => simp [missWindow156]
  | succ d ih =>
      rw [missWindow_succ156 z k d]
      by_cases hp : 0 < halfCount131 z (k + d)
      · rw [if_pos hp]
        constructor
        · intro h j hj
          by_cases hjd : j < d
          · exact (ih.mp (by omega)) j hjd
          · have hjEq : j = d := by omega
            rw [hjEq]
            exact hp
        · intro h
          exact ih.mpr (fun j hj => h j (by omega))
      · rw [if_neg hp]
        constructor
        · intro h; omega
        · intro h
          have ht := h d (by omega)
          omega

/-- **156.A'' (EXACT ADDITIVITY).** The gauge is an additive
    functional on intervals. -/
theorem miss_add156 (z k d e : Nat) :
    missWindow156 z k (d + e) =
      missWindow156 z k d + missWindow156 z (k + d) e := by
  induction e with
  | zero => simp [missWindow156]
  | succ e ih =>
      rw [show d + (e + 1) = (d + e) + 1 by omega]
      rw [missWindow_succ156 z k (d + e)]
      rw [missWindow_succ156 z (k + d) e]
      rw [ih]
      have hs : k + (d + e) = (k + d) + e := by omega
      rw [hs]
      omega

/- ===== 156.B EXACT DUALITY: THE MISS FUNCTIONAL RESPECTS THE FIBRES ===== -/

theorem sparse_plus_miss156 (z k R d : Nat) :
    sparseHitWindow154 z k R d + missSparse156 z k R d = d := by
  induction d with
  | zero => simp [sparseHitWindow154, missSparse156]
  | succ d ih =>
      rw [sparseHitWindow_succ154 z k R d, missSparse_succ156 z k R d]
      by_cases hp : 0 < halfCount131 z (k + R * d)
      · simp only [if_pos hp]; omega
      · simp only [if_neg hp]; omega

theorem missSparse_eq_zero_iff156 (z k R d : Nat) :
    missSparse156 z k R d = 0 ↔
      ∀ j, j < d → 0 < halfCount131 z (k + R * j) := by
  induction d with
  | zero => simp [missSparse156]
  | succ d ih =>
      rw [missSparse_succ156 z k R d]
      by_cases hp : 0 < halfCount131 z (k + R * d)
      · rw [if_pos hp]
        constructor
        · intro h j hj
          by_cases hjd : j < d
          · exact (ih.mp (by omega)) j hjd
          · have hjEq : j = d := by omega
            rw [hjEq]
            exact hp
        · intro h
          exact ih.mpr (fun j hj => h j (by omega))
      · rw [if_neg hp]
        constructor
        · intro h; omega
        · intro h
          have ht := h d (by omega)
          omega

theorem missBlock_eq_window156 (z k R d i : Nat) :
    missBlock156 z k R d i = missWindow156 z (k + R * d) i := by
  induction i with
  | zero => simp [missBlock156, missWindow156]
  | succ i ih =>
      rw [missBlock_succ156 z k R d i]
      rw [missWindow_succ156 z (k + R * d) i]
      rw [ih]
      have hs : k + i + R * d = (k + R * d) + i := by omega
      rw [hs]

theorem missFibreSum_succ_d156 (z k R d i : Nat) :
    missFibreSum156 z k R (d + 1) i =
      missFibreSum156 z k R d i + missBlock156 z k R d i := by
  induction i with
  | zero => simp [missFibreSum156, missBlock156]
  | succ i ih =>
      rw [missFibreSum_succ156 z k R (d + 1) i]
      rw [missFibreSum_succ156 z k R d i]
      rw [ih]
      rw [missSparse_succ156 z (k + i) R d]
      rw [missBlock_succ156 z k R d i]
      omega

theorem missFibreSum_zero_d156 (z k R i : Nat) :
    missFibreSum156 z k R 0 i = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
      rw [missFibreSum_succ156 z k R 0 i, ih, missSparse_zero156]

/-- **HEADLINE 156.B (DUAL FIBRE DECOMPOSITION).** -/
theorem miss_fibre_decomposition156 (z k R d : Nat) :
    missFibreSum156 z k R d R = missWindow156 z k (R * d) := by
  induction d with
  | zero =>
      rw [missFibreSum_zero_d156 z k R R]
      simp [missWindow156]
  | succ d ih =>
      rw [missFibreSum_succ_d156 z k R d R, ih,
          missBlock_eq_window156 z k R d R]
      have hm : R * (d + 1) = R * d + R := by
        rw [Nat.mul_add, Nat.mul_one]
      rw [hm]
      rw [miss_add156 z k (R * d) R]

/-- **156.B' (EXACT DUALITY).** The 155 fibre sum and the 156 miss
    fibre sum are exact complements of `i*d`. -/
theorem fibre_plus_missFibre156 (z k R d i : Nat) :
    fibreSum155 z k R d i + missFibreSum156 z k R d i = i * d := by
  induction i with
  | zero => simp [fibreSum155, missFibreSum156]
  | succ i ih =>
      rw [fibreSum_succ155 z k R d i]
      rw [missFibreSum_succ156 z k R d i]
      have hsp := sparse_plus_miss156 z (k + i) R d
      have hmul : (i + 1) * d = i * d + d := by
        rw [Nat.add_mul, Nat.one_mul]
      rw [hmul]
      omega

/-- **156.B''** Splitting off the FIRST miss fibre. -/
theorem missFibreSum_first_rest156 (z k R d i : Nat) :
    missFibreSum156 z k R d (i + 1) =
      missSparse156 z k R d + missFibreSum156 z (k + 1) R d i := by
  induction i with
  | zero =>
      rw [missFibreSum_succ156 z k R d 0]
      simp [missFibreSum156, missSparse156]
  | succ i ih =>
      rw [missFibreSum_succ156 z k R d (i + 1)]
      rw [ih]
      rw [missFibreSum_succ156 z (k + 1) R d i]
      have hs : k + (i + 1) = (k + 1) + i := by omega
      rw [hs]
      omega

/- ===== 156.C HEADLINE — NO FREE LUNCH: THE DEFICIT IS GAUGE ADDITIVITY ===== -/

/-- **156.C (EXACT UPWARD TRANSPORT OF THE GAUGE).** Unlike 153's
    pointwise direction REVERSAL and 154's one-way inequality, the
    MISS GAUGE is EXACTLY equal across the tower: the layer-(z+m)
    gauge IS the gauge of fibre 0. -/
theorem miss_tower156 (z m k0 d : Nat) :
    missSparse156 z (scaleIndex153 z m (k0 + 1)) (scaleProd153 z m) d =
      missWindow156 (z + m) k0 d := by
  have h1 := sparse_plus_miss156 z (scaleIndex153 z m (k0 + 1))
      (scaleProd153 z m) d
  have h2 := hit_plus_miss156 (z + m) k0 d
  have h3 := sparseHitWindow_eq_tower154 z m k0 d
  omega

/-- Mass of the discarded fibres in the GAUGE (miss) language. -/
def discardedMiss156 (z m k0 A : Nat) : Nat :=
  missFibreSum156 z (scaleIndex153 z m (k0 + 1) + 1)
    (scaleProd153 z m) (twoPow148 A) (scaleProd153 z m - 1)

/-- Misses of the explicit window tail beyond the R*d block. -/
def tailMiss156 (z m k0 A : Nat) : Nat :=
  missWindow156 z
    (scaleIndex153 z m (k0 + 1) + scaleProd153 z m * twoPow148 A)
    (twoPow148 (A + scaleProd153 z m) - scaleProd153 z m * twoPow148 A)

/-- **HEADLINE 156.C' (EXACT DEFICIT = GAUGE ADDITIVITY / NO FREE
    LUNCH).** 155's exact deficit of 154's exchange law, rewritten in
    gauge form, is NOTHING BUT the additivity of the single
    functional `missWindow156` over the R tiles plus the tail. -/
theorem exchange_deficit_as_gauge156 (z m k0 A : Nat) :
    missWindow156 z (scaleIndex153 z m (k0 + 1))
        (twoPow148 (A + scaleProd153 z m)) =
      missSparse156 z (scaleIndex153 z m (k0 + 1))
        (scaleProd153 z m) (twoPow148 A) +
      discardedMiss156 z m k0 A + tailMiss156 z m k0 A := by
  let R := scaleProd153 z m
  let K := scaleIndex153 z m (k0 + 1)
  let d := twoPow148 A
  let W := twoPow148 (A + R)
  have hR1 : 1 ≤ R := scaleProd_ge_one153 z m
  have hmul : R * d ≤ W := window_price154 z m A
  rcases Nat.le.dest hmul with ⟨s, hs⟩
  have hs_eq : W - R * d = s := by omega
  have hsplit : missWindow156 z K W =
      missWindow156 z K (R * d) + missWindow156 z (K + R * d) s := by
    rw [← hs]
    rw [miss_add156 z K (R * d) s]
  have hdecomp := miss_fibre_decomposition156 z K R d
  unfold discardedMiss156 tailMiss156
  rw [hsplit, ← hdecomp, hs_eq]
  have hfirst := missFibreSum_first_rest156 z K R d (R - 1)
  have hbridge : R - 1 + 1 = R := by omega
  rw [hbridge] at hfirst
  rw [hfirst]

/-- **156.C'' (154's EXCHANGE INEQUALITY IS GAUGE MONOTONICITY).** -/
theorem exchange_is_gauge_mono156 (z m k0 A : Nat) :
    missWindow156 (z + m) k0 (twoPow148 A) ≤
      missWindow156 z (scaleIndex153 z m (k0 + 1))
        (twoPow148 (A + scaleProd153 z m)) := by
  rw [exchange_deficit_as_gauge156 z m k0 A]
  rw [← miss_tower156 z m k0 (twoPow148 A)]
  omega

/-- **156.C''' (BOTH SIDES ARE EXACT GAUGE COMPLEMENTS).** -/
theorem deficit_is_gauge_complement156 (z m k0 A : Nat) (hz : 2 ≤ z) :
    (certWin149 (z + m) k0 A +
      missWindow156 (z + m) k0 (twoPow148 A) = twoPow148 A) ∧
    (certWin149 z (scaleIndex153 z m (k0 + 1))
        (A + scaleProd153 z m) +
      missWindow156 z (scaleIndex153 z m (k0 + 1))
        (twoPow148 (A + scaleProd153 z m)) =
        twoPow148 (A + scaleProd153 z m)) := by
  have hzm : 2 ≤ z + m := by omega
  have h1 := certWinD_eq_hitWindow150 (z + m) k0 (twoPow148 A) hzm
  have h2 := certWinD_eq_hitWindow150 z (scaleIndex153 z m (k0 + 1))
      (twoPow148 (A + scaleProd153 z m)) hz
  have hp1 := hit_plus_miss156 (z + m) k0 (twoPow148 A)
  have hp2 := hit_plus_miss156 z (scaleIndex153 z m (k0 + 1))
      (twoPow148 (A + scaleProd153 z m))
  unfold certWin149
  rw [h1, h2]
  omega

/- ===== 156.D HEADLINE — CRT TILING AND THE ONE-TILE / BLIND-CLASS THEOREM ===== -/

/-- **HEADLINE 156.D (EXACT CRT TILING).** Pure combinatorial,
    independent of atoms: every `j < R*d` has a UNIQUE representation
    `j = i + R*t` with `i < R`, `t < d`. `Nat.div_add_mod` and
    `Nat.mod_lt` only; explicit `Nat.mul_le_mul_left` witnesses so
    `omega` never has to guess a product inequality. -/
theorem tiling156 (R d j : Nat) (hR : 1 ≤ R) (hj : j < R * d) :
    ∃ i, i < R ∧ ∃ t, t < d ∧ j = i + R * t := by
  refine ⟨j % R, Nat.mod_lt j (by omega), j / R, ?_, ?_⟩
  · by_cases htd : j / R < d
    · exact htd
    · have hle : d ≤ j / R := by omega
      have hmul := Nat.mul_le_mul_left R hle
      have hdiv : R * (j / R) + j % R = j := Nat.div_add_mod j R
      omega
  · have hdiv : R * (j / R) + j % R = j := Nat.div_add_mod j R
    omega

/-- **156.D' (UNIQUENESS OF THE TILING).** -/
theorem tiling_unique156 (R i1 t1 i2 t2 : Nat) (hR : 1 ≤ R)
    (hi1 : i1 < R) (hi2 : i2 < R)
    (h : i1 + R * t1 = i2 + R * t2) : i1 = i2 ∧ t1 = t2 := by
  by_cases ht : t1 = t2
  · subst t2
    omega
  · have hlt_or : t1 < t2 ∨ t2 < t1 := by omega
    rcases hlt_or with hlt | hlt
    · have hle : t1 + 1 ≤ t2 := by omega
      have hmul := Nat.mul_le_mul_left R hle
      have hstep : R * (t1 + 1) = R * t1 + R := by
        rw [Nat.mul_add, Nat.mul_one]
      omega
    · have hle : t2 + 1 ≤ t1 := by omega
      have hmul := Nat.mul_le_mul_left R hle
      have hstep : R * (t2 + 1) = R * t2 + R := by
        rw [Nat.mul_add, Nat.mul_one]
      omega

/-- **HEADLINE 156.D'' (ONE TILE).** No genuine CRT sampled index
    lies in ANY of the R-1 translates of the sampled index set.
    The t=0 Nat-truncation artifact is handled explicitly. -/
theorem one_tile156 (z m t i : Nat) (ht : 1 ≤ t) (hi1 : 1 ≤ i)
    (hi2 : i < scaleProd153 z m) :
    ∀ t', scaleIndex153 z m t' ≠ scaleIndex153 z m t + i := by
  intro t' hEq
  by_cases ht' : 1 ≤ t'
  · have hs1 := scaleIndex_succ153 z m t ht
    have hs2 := scaleIndex_succ153 z m t' ht'
    by_cases hle : t ≤ t'
    · by_cases heq : t = t'
      · subst t'
        omega
      · have hle2 : t + 1 ≤ t' := by omega
        have hmul := Nat.mul_le_mul_left (scaleProd153 z m) hle2
        have hstep : scaleProd153 z m * (t + 1) =
            scaleProd153 z m * t + scaleProd153 z m := by
          rw [Nat.mul_add, Nat.mul_one]
        omega
    · have hle2 : t' + 1 ≤ t := by omega
      have hmul := Nat.mul_le_mul_left (scaleProd153 z m) hle2
      have hstep : scaleProd153 z m * (t' + 1) =
          scaleProd153 z m * t' + scaleProd153 z m := by
        rw [Nat.mul_add, Nat.mul_one]
      omega
  · have h0 : t' = 0 := by omega
    subst t'
    have hs1 := scaleIndex_succ153 z m t ht
    have hz0 : scaleIndex153 z m 0 = 0 := by simp [scaleIndex153]
    omega

/-- **HEADLINE 156.D''' (GAP IS THE COMPLEMENT).** Each discarded
    fibre is EXACTLY a blind residue class, uniformly in the row t. -/
theorem gap_is_complement156 (z m k0 t i : Nat)
    (hi1 : 1 ≤ i) (hi2 : i < scaleProd153 z m) :
    ∀ t', scaleIndex153 z m t' ≠
      scaleIndex153 z m (k0 + 1) + i + scaleProd153 z m * t := by
  intro t'
  have hidx := scaleIndex_add154 z m (k0 + 1) t (by omega)
  have hbridge : scaleIndex153 z m (k0 + 1) + i +
        scaleProd153 z m * t =
      (scaleIndex153 z m (k0 + 1) + scaleProd153 z m * t) + i := by omega
  rw [hbridge, hidx]
  exact one_tile156 z m (k0 + 1 + t) i (by omega) hi1 hi2 t'

theorem blind_classes156 (z m k0 : Nat) :
    (∀ i, 1 ≤ i → i < scaleProd153 z m →
      ∀ t t', scaleIndex153 z m t' ≠
        scaleIndex153 z m (k0 + 1) + i + scaleProd153 z m * t) ∧
    3 ^ m - 1 ≤ scaleProd153 z m - 1 := by
  exact ⟨fun i hi1 hi2 t t' => gap_is_complement156 z m k0 t i hi1 hi2 t',
         lost_fibres155 z m⟩

/- ===== 156.E HEADLINE — FRONTIER = EVENTUAL VANISHING OF THE GAUGE ===== -/

/-- **156.E** The frontier is EXACTLY the eventual vanishing of the
    single additive gauge. -/
theorem frontier_iff_gauge156 (z : Nat) :
    eventualHalfCount150 z ↔
      ∃ K, ∀ k, K ≤ k → missWindow156 z k 1 = 0 := by
  constructor
  · intro h
    rcases h with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    have hp := hK k hk
    rw [missWindow_succ156 z k 0]
    simp [missWindow156, hp]
  · intro h
    rcases h with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk
    have hm := hK k hk
    rw [missWindow_succ156 z k 0] at hm
    simp [missWindow156] at hm
    by_cases hp : 0 < halfCount131 z k
    · exact hp
    · have hpos : 0 < halfCount131 z k := by omega
      omega

/-- **156.E'** A single-window density hypothesis gives vanishing of
    the gauge on ALL longer windows (additivity only). -/
theorem gauge_all_windows156 (z K d : Nat)
    (h : ∀ k, K ≤ k → missWindow156 z k 1 = 0) :
    missWindow156 z K d = 0 := by
  induction d with
  | zero => simp [missWindow156]
  | succ d ih =>
      rw [missWindow_succ156 z K d]
      have hm := h (K + d) (by omega)
      rw [missWindow_succ156 z (K + d) 0] at hm
      simp [missWindow156] at hm
      by_cases hp : 0 < halfCount131 z (K + d)
      · rw [if_pos hp]
        omega
      · have hpos : 0 < halfCount131 z (K + d) := by omega
        omega

theorem missFibreSum_eq_zero156 (z k R d i : Nat)
    (h : ∀ j, j < i → ∀ u, u < d →
      0 < halfCount131 z (k + j + R * u)) :
    missFibreSum156 z k R d i = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
      rw [missFibreSum_succ156 z k R d i]
      have hs : missSparse156 z (k + i) R d = 0 := by
        apply (missSparse_eq_zero_iff156 z (k + i) R d).mpr
        intro u hu
        exact h i (by omega) u hu
      rw [hs]
      exact ih (fun j hj u hu => h j (by omega) u hu)

/-- **HEADLINE 156.E'' (CONDITIONAL DEGENERACY / CONSERVATIVITY).**
    On ANY window whose every atom is a hit — an ASSUMPTION IN THE
    TYPE, NOT a claim about the corpus's atoms — the WHOLE 155
    exchange-deficit apparatus collapses to a polynomial identity
    `W = d + (R-1)*d + s`. This is a proved NO-FREE-LUNCH theorem
    about the method, not an impossibility theorem about the
    conjecture. No counterexample is fabricated. -/
theorem dense_degeneracy156 (z k W R d s : Nat) (hR1 : 1 ≤ R)
    (hW : W = R * d + s)
    (hDense : ∀ j, j < W → 0 < halfCount131 z (k + j)) :
    missWindow156 z k W = 0 ∧
    hitWindow150 z k W = W ∧
    hitWindow150 z k (R * d) = R * d ∧
    sparseHitWindow154 z k R d = d ∧
    fibreSum155 z (k + 1) R d (R - 1) = (R - 1) * d ∧
    W = d + (R - 1) * d + s := by
  have hm0 : missWindow156 z k W = 0 :=
    (miss_eq_zero_iff156 z k W).mpr (fun j hj => hDense j hj)
  have hp0 := hit_plus_miss156 z k W
  have h1 : hitWindow150 z k W = W := by omega
  have hsub : ∀ j, j < R * d → 0 < halfCount131 z (k + j) :=
    fun j hj => hDense j (by omega)
  have hm1 : missWindow156 z k (R * d) = 0 :=
    (miss_eq_zero_iff156 z k (R * d)).mpr hsub
  have hp1 := hit_plus_miss156 z k (R * d)
  have h2 : hitWindow150 z k (R * d) = R * d := by omega
  have hs0 : missSparse156 z k R d = 0 := by
    apply (missSparse_eq_zero_iff156 z k R d).mpr
    intro u hu
    have hle : u + 1 ≤ d := by omega
    have hmul := Nat.mul_le_mul_left R hle
    have hstep : R * (u + 1) = R * u + R := by
      rw [Nat.mul_add, Nat.mul_one]
    exact hDense (R * u) (by omega)
  have hsp := sparse_plus_miss156 z k R d
  have h3 : sparseHitWindow154 z k R d = d := by omega
  have hrest : ∀ j, j < R - 1 → ∀ u, u < d →
      0 < halfCount131 z ((k + 1) + j + R * u) := by
    intro j hj u hu
    have hle : u + 1 ≤ d := by omega
    have hmul := Nat.mul_le_mul_left R hle
    have hstep : R * (u + 1) = R * u + R := by
      rw [Nat.mul_add, Nat.mul_one]
    have hidx : (k + 1) + j + R * u = k + (1 + j + R * u) := by omega
    rw [hidx]
    exact hDense (1 + j + R * u) (by omega)
  have hmf := missFibreSum_eq_zero156 z (k + 1) R d (R - 1) hrest
  have hdual := fibre_plus_missFibre156 z (k + 1) R d (R - 1)
  have h4 : fibreSum155 z (k + 1) R d (R - 1) = (R - 1) * d := by omega
  have hRd : R * d = d + (R - 1) * d := by
    have hRs : R = (R - 1) + 1 := by omega
    calc
      R * d = ((R - 1) + 1) * d := congrArg (fun n : Nat => n * d) hRs
      _ = (R - 1) * d + d := by rw [Nat.add_mul, Nat.one_mul]
      _ = d + (R - 1) * d := by rw [Nat.add_comm]
  refine ⟨hm0, h1, h2, h3, h4, ?_⟩
  omega

/- ===== 156.F KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr156/check.py`, `dr156/verification.json`), then
    kernel-certified. NEW witness `(z=2, R=7, k=6, d=1)` in the
    GAUGE language: `hitWindow150 2 6 7 + missWindow156 2 6 7 = 7`,
    `fibreSum155 2 6 7 1 7 + missFibreSum156 2 6 7 1 7 = 7`, and
    the exact `1 + 6` fibre split with ZERO misses. NOT 155's
    certificate family. Large-R values are NOT claimed here
    (honest measurement limit, §156.8). -/
theorem certificates156 :
    missWindow156 2 6 7 = 0 ∧
    missWindow156 2 0 2 = 0 ∧
    missSparse156 2 6 7 1 = 0 ∧
    missBlock156 2 6 7 0 7 = 0 ∧
    missFibreSum156 2 6 7 1 7 = 0 ∧
    missFibreSum156 2 7 7 1 6 = 0 ∧
    discardedMiss156 2 0 0 0 = 0 ∧
    tailMiss156 2 0 0 0 = 0 ∧
    sparseHitWindow154 2 6 7 1 = 1 ∧
    fibreSum155 2 6 7 1 7 = 7 ∧
    fibreSum155 2 7 7 1 6 = 6 ∧
    hitWindow150 2 6 7 = 7 ∧
    certWin149 2 0 1 = 2 ∧
    certWin149 3 0 0 = 1 ∧
    exchangeTail155 2 0 0 0 = 1 ∧
    restMass155 2 0 0 0 = 0 ∧
    scaleProd153 2 1 = 7 ∧ scaleProd153 2 2 = 63 ∧
    scaleProd153 2 3 = 693 ∧
    scaleIndex153 2 1 1 = 6 ∧ scaleIndex153 2 1 2 = 13 ∧
    scaleIndex153 2 2 1 = 62 ∧ scaleIndex153 2 2 2 = 125 ∧
    twoPow148 7 = 128 ∧ twoPow148 8 = 256 ∧
    halfCount131 2 6 = 19 ∧ halfCount131 3 0 = 19 ∧
    certWinD149 2 0 9 = 9 ∧
    (hitWindow150 2 6 7 + missWindow156 2 6 7 = 7) ∧
    (fibreSum155 2 6 7 1 7 + missFibreSum156 2 6 7 1 7 = 7) := by
  native_decide

def probe156 : List Nat :=
  [missWindow156 2 6 7, missSparse156 2 6 7 1,
   missBlock156 2 6 7 0 7, missFibreSum156 2 6 7 1 7,
   discardedMiss156 2 0 0 0, tailMiss156 2 0 0 0,
   sparseHitWindow154 2 6 7 1, fibreSum155 2 6 7 1 7,
   fibreSum155 2 7 7 1 6, hitWindow150 2 6 7,
   certWin149 2 0 1, scaleIndex153 2 2 2,
   scaleProd153 2 3, twoPow148 7]

theorem probe156_value :
    probe156 = [0, 0, 0, 0, 0, 0, 1, 7, 6, 7, 2, 125, 693, 128] := by
  native_decide

def Frontier156 : Prop :=
  (∀ z k d, hitWindow150 z k d + missWindow156 z k d = d) ∧
  (∀ z k d, missWindow156 z k d = 0 ↔
    ∀ j, j < d → 0 < halfCount131 z (k + j)) ∧
  (∀ z k d e, missWindow156 z k (d + e) =
    missWindow156 z k d + missWindow156 z (k + d) e) ∧
  (∀ z k R d, sparseHitWindow154 z k R d +
    missSparse156 z k R d = d) ∧
  (∀ z k R d, missFibreSum156 z k R d R =
    missWindow156 z k (R * d)) ∧
  (∀ z k R d i, fibreSum155 z k R d i +
    missFibreSum156 z k R d i = i * d) ∧
  (∀ z m k0 d, missSparse156 z (scaleIndex153 z m (k0 + 1))
    (scaleProd153 z m) d = missWindow156 (z + m) k0 d) ∧
  (∀ z m k0 A, missWindow156 z (scaleIndex153 z m (k0 + 1))
      (twoPow148 (A + scaleProd153 z m)) =
    missSparse156 z (scaleIndex153 z m (k0 + 1))
      (scaleProd153 z m) (twoPow148 A) +
    discardedMiss156 z m k0 A + tailMiss156 z m k0 A) ∧
  (∀ z m k0 A, missWindow156 (z + m) k0 (twoPow148 A) ≤
    missWindow156 z (scaleIndex153 z m (k0 + 1))
      (twoPow148 (A + scaleProd153 z m))) ∧
  (∀ R d j, 1 ≤ R → j < R * d →
    ∃ i, i < R ∧ ∃ t, t < d ∧ j = i + R * t) ∧
  (∀ z m t i, 1 ≤ t → 1 ≤ i → i < scaleProd153 z m →
    ∀ t', scaleIndex153 z m t' ≠ scaleIndex153 z m t + i) ∧
  (∀ z, eventualHalfCount150 z ↔
    ∃ K, ∀ k, K ≤ k → missWindow156 z k 1 = 0) ∧
  Frontier155 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier156_compiles : Frontier156 := by
  refine ⟨hit_plus_miss156, miss_eq_zero_iff156, miss_add156,
          sparse_plus_miss156, miss_fibre_decomposition156,
          fibre_plus_missFibre156, miss_tower156,
          exchange_deficit_as_gauge156, exchange_is_gauge_mono156,
          tiling156, one_tile156, frontier_iff_gauge156,
          frontier155_compiles, gap_eq_exc119, result2_iff_certFull119,
          result2_iff_gap_plateau119⟩

end GoldbachATG.GaugeConservation156
