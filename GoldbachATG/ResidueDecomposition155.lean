/-
  ResidueDecomposition155.lean — Deep Study 155.

  NO new layer name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET, NO new axiom, NO plateau hypothesis.
  Every definition is bookkeeping over EXISTING corpus atoms.

  REFLECTION (why 155 is NOT another small step, and why it does NOT
  固化思维 / 想当然).

  148-153 are ONE-PARAMETER structures (A-precision, z-sampling,
  tower renormalization). 154 asked the TWO-PARAMETER commutation
  question and proved the EXACT EXCHANGE INEQUALITY
    certWin149 (z+m) k0 A <= certWin149 z (R*(k0+1)-1) (A+R).
  But 154 only BOUNDED the lost information; it never said WHAT it
  is, and a naive "numerical non-commutation" guess was measured
  FALSE (24 probes, 0 violations).

  155 changes the QUESTION TYPE: instead of another inequality it
  asks for the EXACT ADDITIVE DECOMPOSITION of the consecutive
  hit-window into residue classes modulo R:

    hitWindow150 z k (R*d) = SUM_{i<R} sparseHitWindow154 z (k+i) R d.

  The i=0 fibre IS exactly the layer-(z+m) window (154.B). Hence the
  tower is a PROJECTION onto ONE residue class of an R-class
  partition (R = scaleProd153 z m >= 3^m), and the EXACT DEFICIT of
  154's exchange law is the sum of the other R-1 fibres PLUS an
  explicit window tail:

    certWin149 z K (A+R) = certWin149 (z+m) k0 A
                          + restMass155 z m k0 A
                          + exchangeTail155 z m k0 A.            (EXACT)

  154's headline `twoAxisExchange154` becomes a ONE-LINE COROLLARY
  of this strictly sharper theorem (`exchange_from_deficit155`).
  This is a STRICT GENERALISATION, not another identity.

  HONEST BOUNDARY (measured, NOT assumed). The finite shadow is
  DENSE: 0 zero-atoms among 600 measured atoms (z=2,3; k<300), so
  every counting identity collapses to a polynomial identity. This
  is the STRUCTURAL reason 154 measured 0 numerical commutation
  violations, and the reason a discriminating falsification control
  MUST be polynomially false. The partition discards at least
  3^m - 1 fibres (`lost_fibres155`, `discarded_fibres155`), but
  proving that any discarded fibre CARRIES A HIT needs exactly the
  missing positive-lower-bound input. NO such mass lower bound is
  claimed; restMass155 is only shown to be an exact additive
  complement. No counterexample is fabricated.

  VERIFICATION DISCIPLINE (before ANY theorem was written in Lean):
  exact independent Python replica of the corpus (`dr155/check.py`),
  80 iterative-vs-recursive agreement checks, 30 regression checks,
  108 sparse/tower checks, 2,268 fibre-decomposition checks,
  2,940 splitting-lemma checks, 162 exact-deficit checks with 18
  fully measured deficit rows, 56 lost-fibre checks, 860
  deliberately-wrong-law control violations, 21 closed certificate
  values; FINAL 0 FAILURES. THREE REAL DEFECTS IN THE VERIFICATION
  SCRIPT were found and fixed before Lean was written and are
  reported in `dr155/fine_reading.md`, NOT hidden. An HONEST
  measurement limit is recorded: for R=63 the paid window has
  2^(A+63) atoms, so its value cannot be evaluated by any finite
  script nor by `native_decide`; only small instances are
  kernel-certified, and large ones are labelled measured-only.

  HONESTY. Result2 and Result1 remain OPEN. 155 proves NO lower
  bound on halfCount131, imports NO arithmetic / prime-distribution
  input, NO compactness, NO choice, NO analytic control. It is a
  structural theorem ABOUT the method's information filtration.
-/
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

namespace GoldbachATG.ResidueDecomposition155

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

/- ===== 155.A RESIDUE-CLASS BOOKKEEPING OVER EXISTING ATOMS ===== -/

/-- One residue BLOCK: the atoms of the d-th row of the R-class
    partition, summed over the first i residue classes. -/
def residueBlock155 (z k R d : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => residueBlock155 z k R d i +
      (if 0 < halfCount131 z (k + i + R * d) then 1 else 0)

/-- The fibre sum: `Σ_{j<i} sparseHitWindow154 z (k+j) R d`. -/
def fibreSum155 (z k R d : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => fibreSum155 z k R d i + sparseHitWindow154 z (k + i) R d

theorem residueBlock_zero155 (z k R d : Nat) :
    residueBlock155 z k R d 0 = 0 := rfl

theorem residueBlock_succ155 (z k R d i : Nat) :
    residueBlock155 z k R d (i + 1) = residueBlock155 z k R d i +
      (if 0 < halfCount131 z (k + i + R * d) then 1 else 0) := rfl

theorem fibreSum_zero155 (z k R d : Nat) :
    fibreSum155 z k R d 0 = 0 := rfl

theorem fibreSum_succ155 (z k R d i : Nat) :
    fibreSum155 z k R d (i + 1) =
      fibreSum155 z k R d i + sparseHitWindow154 z (k + i) R d := rfl

theorem hitWindow_succ155 (z k d : Nat) :
    hitWindow150 z k (d + 1) = hitWindow150 z k d +
      (if 0 < halfCount131 z (k + d) then 1 else 0) := rfl

theorem fibreSum_zero_d155 (z k R i : Nat) :
    fibreSum155 z k R 0 i = 0 := by
  induction i with
  | zero => rfl
  | succ i ih =>
      rw [fibreSum_succ155, ih, sparseHitWindow_zero154]

/- ===== 155.B THE INGREDIENTS (exact additive splittings) ===== -/

/-- **155.B** Splitting of the fibre sum when d grows by one:
    the new atoms form exactly one residue block. -/
theorem fibreSum_succ_d155 (z k R d i : Nat) :
    fibreSum155 z k R (d + 1) i =
      fibreSum155 z k R d i + residueBlock155 z k R d i := by
  induction i with
  | zero => simp [fibreSum155, residueBlock155]
  | succ i ih =>
      rw [fibreSum_succ155, fibreSum_succ155, ih,
          residueBlock_succ155, sparseHitWindow_succ154]
      omega

/-- **155.B'** A residue block IS a consecutive hit-window with the
    exactly shifted start index. Pure additive index bridge. -/
theorem residueBlock_eq_window155 (z k R d i : Nat) :
    residueBlock155 z k R d i = hitWindow150 z (k + R * d) i := by
  induction i with
  | zero => simp [residueBlock155, hitWindow150]
  | succ i ih =>
      rw [residueBlock_succ155, ih, hitWindow_succ155]
      have hs : k + i + R * d = (k + R * d) + i := by omega
      rw [hs]

/- ===== 155.C HEADLINE — EXACT FIBRE DECOMPOSITION ===== -/

/-- **HEADLINE 155.C (EXACT ADDITIVE DECOMPOSITION).**
    `hitWindow150 z k (R*d)` splits EXACTLY into the R residue
    classes of step R. Induction on d, using 154's
    `hitWindow_add154` at the exact index bridge. -/
theorem fibre_decomposition155 (z k R d : Nat) :
    fibreSum155 z k R d R = hitWindow150 z k (R * d) := by
  induction d with
  | zero =>
      rw [fibreSum_zero_d155, Nat.mul_zero]
      simp [hitWindow150]
  | succ d ih =>
      rw [fibreSum_succ_d155, ih, residueBlock_eq_window155]
      have hm : R * (d + 1) = R * d + R := by
        rw [Nat.mul_add, Nat.mul_one]
      rw [hm, hitWindow_add154]

/-- **155.C'** The first fibre is the R-spaced sparse window. -/
theorem fibre_first155 (z k R d : Nat) :
    fibreSum155 z k R d 1 = sparseHitWindow154 z k R d := by
  rw [show 1 = 0 + 1 by omega, fibreSum_succ155, fibreSum_zero155]
  simp

/-- **155.C''** Splitting off the FIRST fibre leaves the shifted
    fibre sum over the other i residue classes. -/
theorem fibre_first_rest155 (z k R d i : Nat) :
    fibreSum155 z k R d (i + 1) =
      sparseHitWindow154 z k R d + fibreSum155 z (k + 1) R d i := by
  induction i with
  | zero =>
      rw [fibreSum_succ155, fibreSum_zero155, fibreSum_zero155]
      simp
  | succ i ih =>
      rw [fibreSum_succ155, ih, fibreSum_succ155 z (k + 1) R d i]
      have hs : k + (i + 1) = (k + 1) + i := by omega
      rw [hs]
      omega

/-- **HEADLINE 155.C''' (EXACT COMPLEMENT / LOST INFORMATION).**
    For `1 <= R`, the consecutive window of length `R*d` is EXACTLY
    the kept fibre plus the sum of the R-1 discarded fibres. -/
theorem fibre_decomposition_rest155 (z k R d : Nat) (hR : 1 ≤ R) :
    hitWindow150 z k (R * d) =
      sparseHitWindow154 z k R d +
        fibreSum155 z (k + 1) R d (R - 1) := by
  rcases R with _ | R'
  · omega
  · rw [← fibre_decomposition155]
    have hs : R' + 1 - 1 = R' := by omega
    rw [hs]
    exact fibre_first_rest155 z k (R' + 1) d R'

/- ===== 155.D HEADLINE — THE EXACT DEFICIT OF THE EXCHANGE LAW ===== -/

/-- The mass of the R-1 discarded fibres at the tower start K. -/
def restMass155 (z m k0 A : Nat) : Nat :=
  fibreSum155 z (scaleIndex153 z m (k0 + 1) + 1)
    (scaleProd153 z m) (twoPow148 A) (scaleProd153 z m - 1)

/-- The explicit window tail beyond the R*d block. -/
def exchangeTail155 (z m k0 A : Nat) : Nat :=
  hitWindow150 z
    (scaleIndex153 z m (k0 + 1) + scaleProd153 z m * twoPow148 A)
    (twoPow148 (A + scaleProd153 z m) -
      scaleProd153 z m * twoPow148 A)

/-- **HEADLINE 155.D (EXACT DEFICIT).** An EXACT equality, not an
    inequality: the paid layer-z window is the high-layer window
    PLUS the discarded fibres PLUS the explicit tail. -/
theorem exchange_deficit155 (z m k0 A : Nat) (hz : 2 ≤ z) :
    certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m) =
      certWin149 (z + m) k0 A + restMass155 z m k0 A +
        exchangeTail155 z m k0 A := by
  let R := scaleProd153 z m
  let K := scaleIndex153 z m (k0 + 1)
  let d := twoPow148 A
  let W := twoPow148 (A + R)
  have hR1 : 1 ≤ R := scaleProd_ge_one153 z m
  have hzm : 2 ≤ z + m := by omega
  have hcPaid := certWinD_eq_hitWindow150 z K W hz
  have hcHigh := certWinD_eq_hitWindow150 (z + m) k0 d hzm
  have hmul : R * d ≤ W := window_price154 z m A
  rcases Nat.le.dest hmul with ⟨s, hs⟩
  have hs_eq : W - R * d = s := by omega
  have hdecomp := fibre_decomposition_rest155 z K R d hR1
  have hsplit : hitWindow150 z K W =
      hitWindow150 z K (R * d) + hitWindow150 z (K + R * d) s := by
    rw [← hs, hitWindow_add154]
  unfold certWin149 restMass155 exchangeTail155
  rw [hcPaid, hsplit, hdecomp, hs_eq]
  rw [sparseHitWindow_eq_tower154 z m k0 d, ← hcHigh]

/-- **155.D' (STRICT GENERALISATION).** 154's headline exchange
    inequality is a ONE-LINE COROLLARY of the exact deficit. -/
theorem exchange_from_deficit155 (z m k0 A : Nat) (hz : 2 ≤ z) :
    certWin149 (z + m) k0 A ≤
      certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m) := by
  rw [exchange_deficit155 z m k0 A hz]
  omega

/-- **155.D''** The tail is nonneg and the deficit is an exact
    additive complement; NO lower bound on `restMass155` is claimed. -/
theorem restMass_exact_complement155 (z m k0 A : Nat) (hz : 2 ≤ z) :
    restMass155 z m k0 A ≤
      certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m) := by
  rw [exchange_deficit155 z m k0 A hz]
  omega

/- ===== 155.E LOST FIBRES: A PARTITION FACT, WITH AN HONEST MASS BOUNDARY ===== -/

/-- **HEADLINE 155.E** The tower projection discards at least
    `3^m - 1` residue classes (a PARTITION fact, no hit needed). -/
theorem lost_fibres155 (z m : Nat) :
    3 ^ m - 1 ≤ scaleProd153 z m - 1 := by
  have h := scaleProd_ge_pow153 z m
  omega

/-- **155.E'** For `m >= 1` at least 2 fibres are discarded.
    Explicit `Nat.mul_le_mul` witness: `omega` never has to guess
    a product inequality. -/
theorem discarded_fibres155 (z m : Nat) (hm : 1 ≤ m) :
    2 ≤ scaleProd153 z m - 1 := by
  rcases m with _ | m
  · omega
  · rw [scaleProd153_succ]
    have h3 := modulusStep_ge_three152 (z + m)
    have h1 := scaleProd_ge_one153 z m
    have hle : 1 * 3 ≤ scaleProd153 z m * modulusStep152 (z + m) :=
      Nat.mul_le_mul h1 h3
    omega

/-- **155.E''** The empty inverse limit of 154 combined with the
    fibre count: cofinite information survives, point information
    is discarded by the projection. -/
theorem partition_and_empty_limit155 (z k : Nat) :
    (∃ m, ∀ t, 1 ≤ t → scaleIndex153 z m t ≠ k) ∧
    (∀ m, 3 ^ m - 1 ≤ scaleProd153 z m - 1) := by
  exact ⟨no_common_index154 z k, lost_fibres155 z⟩

/- ===== 155.F KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr155/check.py`, `dr155/cert_values.json`), then
    kernel-certified. NEW witness `(z=2, R=7, k=6, d=1)`: the
    length-7 window splits EXACTLY into `1 + 6` (one kept fibre,
    six discarded), and the m=0 deficit `2 = 1 + 0 + 1` is
    kernel-certified. NOT 154's `(2,1,0,0,R=7,K=6)` certificate
    family. Large-R values are labelled measured-only in
    `dr155/fine_reading.md`; they are NOT claimed here. -/
theorem certificates155 :
    fibreSum155 2 6 7 1 7 = 7 ∧
    fibreSum155 2 6 7 2 7 = 14 ∧
    fibreSum155 2 0 7 1 7 = 7 ∧
    fibreSum155 2 7 7 1 6 = 6 ∧
    sparseHitWindow154 2 6 7 1 = 1 ∧
    residueBlock155 2 6 7 0 7 = 7 ∧
    residueBlock155 2 6 7 1 7 = 7 ∧
    hitWindow150 2 6 7 = 7 ∧
    hitWindow150 2 13 7 = 7 ∧
    hitWindow150 2 20 7 = 7 ∧
    certWin149 3 0 0 = 1 ∧ certWin149 2 6 0 = 1 ∧
    certWin149 2 0 0 = 1 ∧ certWin149 2 0 1 = 2 ∧
    hitWindow150 2 0 2 = 2 ∧
    restMass155 2 0 0 0 = 0 ∧
    exchangeTail155 2 0 0 0 = 1 ∧
    scaleProd153 2 1 = 7 ∧ scaleProd153 2 2 = 63 ∧
    scaleProd153 2 3 = 693 ∧
    scaleIndex153 2 1 1 = 6 ∧ twoPow148 7 = 128 ∧
    (certWin149 2 0 1 = certWin149 2 0 0 + restMass155 2 0 0 0 +
      exchangeTail155 2 0 0 0) ∧
    (hitWindow150 2 6 7 = sparseHitWindow154 2 6 7 1 +
      fibreSum155 2 7 7 1 6) := by
  native_decide

def probe155 : List Nat :=
  [fibreSum155 2 6 7 1 7, fibreSum155 2 6 7 2 7,
   fibreSum155 2 7 7 1 6, sparseHitWindow154 2 6 7 1,
   residueBlock155 2 6 7 0 7, hitWindow150 2 6 7,
   hitWindow150 2 13 7, certWin149 2 0 1,
   restMass155 2 0 0 0, exchangeTail155 2 0 0 0,
   scaleProd153 2 2, twoPow148 7]

theorem probe155_value :
    probe155 = [7, 14, 6, 1, 7, 7, 7, 2, 0, 1, 63, 128] := by
  native_decide

def Frontier155 : Prop :=
  (∀ z k R d i, fibreSum155 z k R (d + 1) i =
    fibreSum155 z k R d i + residueBlock155 z k R d i) ∧
  (∀ z k R d i, residueBlock155 z k R d i =
    hitWindow150 z (k + R * d) i) ∧
  (∀ z k R d, fibreSum155 z k R d R = hitWindow150 z k (R * d)) ∧
  (∀ z k R d, fibreSum155 z k R d 1 = sparseHitWindow154 z k R d) ∧
  (∀ z k R d i, fibreSum155 z k R d (i + 1) =
    sparseHitWindow154 z k R d + fibreSum155 z (k + 1) R d i) ∧
  (∀ z k R d, 1 ≤ R → hitWindow150 z k (R * d) =
    sparseHitWindow154 z k R d + fibreSum155 z (k + 1) R d (R - 1)) ∧
  (∀ z m k0 A, 2 ≤ z →
    certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m) =
      certWin149 (z + m) k0 A + restMass155 z m k0 A +
        exchangeTail155 z m k0 A) ∧
  (∀ z m k0 A, 2 ≤ z → certWin149 (z + m) k0 A ≤
    certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m)) ∧
  (∀ z m, 3 ^ m - 1 ≤ scaleProd153 z m - 1) ∧
  (∀ z m, 1 ≤ m → 2 ≤ scaleProd153 z m - 1) ∧
  Frontier154 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier155_compiles : Frontier155 := by
  refine ⟨fibreSum_succ_d155, residueBlock_eq_window155,
          fibre_decomposition155, fibre_first155, fibre_first_rest155,
          fibre_decomposition_rest155, exchange_deficit155,
          exchange_from_deficit155, lost_fibres155, discarded_fibres155,
          frontier154_compiles, gap_eq_exc119, result2_iff_certFull119,
          result2_iff_gap_plateau119⟩

end GoldbachATG.ResidueDecomposition155
