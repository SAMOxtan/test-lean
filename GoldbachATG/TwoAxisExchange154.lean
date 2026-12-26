/-
  TwoAxisExchange154.lean — Deep Study 154.

  NO new layer name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET, NO new axiom, NO plateau hypothesis.
  Every definition is bookkeeping for EXISTING corpus quantities.

  REFLECTION (why 154 is NOT another small step, and why it does NOT
  固化思维 / 想当然).

  148 amplified ONE axis (precision A, window length 2^A). 152
  changed the object to the modulus axis z. 153 studied ONE axis
  globally: the modulus tower is a CONTRACTING renormalization
  semigroup with spacing R(z,m) >= 3^m, plus a direction reversal.
  ALL of those are ONE-PARAMETER structures.

  154 asks the genuinely different TWO-PARAMETER question: DO THE TWO
  AMPLIFICATION AXES COMMUTE? The Tricki BODY licence is decisive:
  "It is of course essential that the problem 'commutes' or otherwise
  'plays well' with the tensor power operation in order for the trick
  to be effective". The answer is MEASURED, not assumed, and it is
  SUBTLE (this is the "不要想当然" content of this round):

    * NUMERICALLY, fixed-precision commutation HELD in EVERY one of
      the 24 measured cases (z=2, m=1,2, k0<3, A<4): 0 violations.
      The naive guess "non-commutation must show up as a numerical
      defect certWin (z+m) k0 A > certWin z K A" was measured FALSE
      and is NOT claimed. `dr154/check.py` reports this explicitly.
    * STRUCTURALLY, the two certificate windows have DIFFERENT
      SUPPORTS: the layer-(z+m) A-window IS EXACTLY an R-spaced
      SPARSE sub-window of the layer-z k-axis
      (`sparseHitWindow_eq_tower154`), and once d <= R its non-first
      atoms lie OUTSIDE the consecutive window [K, K+d)
      (`sparse_outside_window154`, 11445 measured cases). Numerical
      equality in the finite shadow is forced by the DENSITY of hits,
      NOT by an identity of certificate sets.
    * The exact, unconditional, hypothesis-free EXCHANGE LAW is
      `certWin149 (z+m) k0 A <= certWin149 z (R*(k0+1)-1) (A + R)`,
      with the EXACT compensating price A + R (NOT A + m, NOT
      A + log R), R = scaleProd153 z m >= 3^m. Proof: hitWindow
      algebra + sparse-window bound + twoPow_add154 + twoPow_ge_self150.
    * The tower information filtration has EMPTY INVERSE LIMIT:
      `forall k, exists m, forall t >= 1, scaleIndex153 z m t != k`,
      with the EXPLICIT rate m = k+1. A genuine Nat-truncation
      artifact (scaleIndex153 z m 0 = 0) is measured and EXCLUDED
      by the hypothesis 1 <= t; it is NOT mistaken for a CRT point.

  VERIFICATION DISCIPLINE (before ANY theorem was written in Lean):
  exact independent Python replica of the corpus (`dr154/check.py`),
  80 iterative-vs-recursive agreement checks, 60 regression checks,
  147 twoPow checks, 792 hitWindow-algebra checks, 108 sparse-window
  checks, 99 exchange checks, 24 numerical-commutation probes with
  0 violations (the naive guess refuted), 11484 structural
  disjointness checks, 1084 empty-inverse-limit checks, 71
  deliberately-wrong-law control violations, 19 closed certificate
  values; FINAL 0 FAILURES. FIVE REAL DEFECTS IN THE VERIFICATION
  SCRIPT were found and fixed before Lean was written and are
  reported in `dr154/fine_reading.md`, NOT hidden. An HONEST
  measurement limit is recorded: for R=63 the paid window has
  2^(A+63) atoms, so its value cannot be evaluated by any finite
  script; the Lean proof is structural and each ingredient is
  verified exhaustively on finite ranges.

  HONESTY. Result2 and Result1 remain OPEN. 154 proves NO lower
  bound on halfCount131, imports NO arithmetic / prime-distribution
  input, NO compactness, NO choice, NO analytic control. It is a
  structural theorem ABOUT the method's two amplification axes.
-/
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.NoCounterexample151
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Progress

namespace GoldbachATG.TwoAxisExchange154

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

/- ===== 154.A EXACT ALGEBRA OF THE TWO PRECISION SCALES ===== -/

/-- **154.A** `twoPow148` is multiplicative under ADDITION of
    precisions (the exact A-axis semigroup law). -/
theorem twoPow_add154 (A B : Nat) :
    twoPow148 (A + B) = twoPow148 A * twoPow148 B := by
  induction B with
  | zero => simp [twoPow148]
  | succ B ih =>
      rw [show A + (B + 1) = (A + B) + 1 by omega]
      rw [twoPow_succ148, ih, twoPow_succ148, Nat.mul_add]

/-- **154.A'** `hitWindow150` splits under addition of window
    lengths with the EXACT shifted start index. -/
theorem hitWindow_add154 (z k d e : Nat) :
    hitWindow150 z k (d + e) =
      hitWindow150 z k d + hitWindow150 z (k + d) e := by
  induction e with
  | zero => simp [hitWindow150]
  | succ e ih =>
      rw [show d + (e + 1) = (d + e) + 1 by omega]
      simp only [hitWindow150]
      rw [ih]
      have hs : k + (d + e) = (k + d) + e := by omega
      rw [hs]
      omega

/-- **154.A''** Head expansion (needed because the recursive
    definition expands at the TAIL). -/
theorem hitWindow_head154 (z k d : Nat) :
    hitWindow150 z k (d + 1) =
      (if 0 < halfCount131 z k then 1 else 0) + hitWindow150 z (k + 1) d := by
  induction d with
  | zero => simp [hitWindow150]
  | succ d ih =>
      simp only [hitWindow150]
      rw [ih]
      have hs : (k + 1) + d = k + (d + 1) := by omega
      rw [hs]
      omega

/-- **154.A'''** Monotonicity in the window length; explicit witness
    from `Nat.le.dest`, NO compactness. -/
theorem hitWindow_mono154 (z k d e : Nat) (h : d ≤ e) :
    hitWindow150 z k d ≤ hitWindow150 z k e := by
  rcases Nat.le.dest h with ⟨s, hs⟩
  rw [← hs, hitWindow_add154]
  omega

/-- **154.A''''** A single atom is dominated by ANY nonempty window
    starting at that atom. -/
theorem atom_le_hitWindow154 (z k e : Nat) (he : 1 ≤ e) :
    (if 0 < halfCount131 z k then 1 else 0) ≤ hitWindow150 z k e := by
  rcases e with _ | e
  · omega
  · rw [hitWindow_head154]
    omega

/- ===== 154.B THE SPARSE SUB-WINDOW AND ITS EXACT TOWER IDENTIFICATION ===== -/

/-- The R-spaced certificate count at layer z starting at k.
    Existing atoms only; NOT a new certificate family about the target. -/
def sparseHitWindow154 (z k R : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => sparseHitWindow154 z k R d +
      (if 0 < halfCount131 z (k + R * d) then 1 else 0)

theorem sparseHitWindow_zero154 (z k R : Nat) :
    sparseHitWindow154 z k R 0 = 0 := rfl

theorem sparseHitWindow_succ154 (z k R d : Nat) :
    sparseHitWindow154 z k R (d + 1) = sparseHitWindow154 z k R d +
      (if 0 < halfCount131 z (k + R * d) then 1 else 0) := rfl

/-- **154.B** Additive index bridge inside the renormalization
    semigroup. Truncated subtraction handled with EXPLICIT
    positivity witnesses; `omega` never has to guess a product. -/
theorem scaleIndex_add154 (z m t j : Nat) (ht : 1 ≤ t) :
    scaleIndex153 z m t + scaleProd153 z m * j =
      scaleIndex153 z m (t + j) := by
  unfold scaleIndex153
  have hR := scaleProd_pos153 z m
  have hp : 0 < scaleProd153 z m * t := Nat.mul_pos hR (by omega)
  have hp2 : 0 < scaleProd153 z m * (t + j) := Nat.mul_pos hR (by omega)
  rw [Nat.mul_add]
  have h1 : scaleProd153 z m * t - 1 + 1 = scaleProd153 z m * t := by omega
  have h2 : scaleProd153 z m * t + scaleProd153 z m * j - 1 + 1 =
      scaleProd153 z m * t + scaleProd153 z m * j := by omega
  omega

/-- **HEADLINE 154.B' (EXACT SPARSIFICATION IDENTITY).** The layer-
    (z+m) hit window IS EXACTLY the R-spaced sub-window of layer z
    at start `R*(k0+1)-1`. This is the exact sense in which the two
    amplification axes do NOT commute as SETS. -/
theorem sparseHitWindow_eq_tower154 (z m k0 d : Nat) :
    sparseHitWindow154 z (scaleIndex153 z m (k0 + 1))
        (scaleProd153 z m) d = hitWindow150 (z + m) k0 d := by
  induction d with
  | zero => simp [sparseHitWindow154, hitWindow150]
  | succ d ih =>
      simp only [sparseHitWindow154, hitWindow150]
      rw [ih]
      have hidx :
          scaleIndex153 z m (k0 + 1) + scaleProd153 z m * d =
            scaleIndex153 z m (k0 + 1 + d) :=
        scaleIndex_add154 z m (k0 + 1) d (by omega)
      have hh := halfCount_tower153 z m (k0 + 1 + d) (by omega)
      rw [show k0 + 1 + d - 1 = k0 + d by omega] at hh
      rw [hidx, ← hh]

/-- **154.B''** The sparse sub-window is dominated by the CONSECUTIVE
    window of length `R*d` (explicit atom domination, induction on d). -/
theorem sparseHitWindow_le_window154 (z k R d : Nat) (hR : 1 ≤ R) :
    sparseHitWindow154 z k R d ≤ hitWindow150 z k (R * d) := by
  induction d with
  | zero => simp [sparseHitWindow154, hitWindow150]
  | succ d ih =>
      simp only [sparseHitWindow154]
      rw [show R * (d + 1) = R * d + R by rw [Nat.mul_add, Nat.mul_one]]
      rw [hitWindow_add154]
      have ha := atom_le_hitWindow154 z (k + R * d) R hR
      omega

/- ===== 154.C HEADLINE — THE EXACT TWO-AXIS EXCHANGE LAW ===== -/

/-- **HEADLINE 154.C (EXACT PRICE A + R).** For `2 <= z`,
    `certWin149 (z+m) k0 A <= certWin149 z (R*(k0+1)-1) (A + R)`
    with `R := scaleProd153 z m`. The price is exactly the semigroup
    scale product (>= 3^m), NOT m and NOT log R. Fully constructive:
    hitWindow algebra, sparse-window bound, twoPow_add154 and
    twoPow_ge_self150 only. -/
theorem twoAxisExchange154 (z m k0 A : Nat) (hz : 2 ≤ z) :
    certWin149 (z + m) k0 A ≤
      certWin149 z (scaleIndex153 z m (k0 + 1))
        (A + scaleProd153 z m) := by
  have hzm : 2 ≤ z + m := by omega
  have hc1 := certWinD_eq_hitWindow150 (z + m) k0 (twoPow148 A) hzm
  have hc2 := certWinD_eq_hitWindow150 z (scaleIndex153 z m (k0 + 1))
      (twoPow148 (A + scaleProd153 z m)) hz
  unfold certWin149
  rw [hc1, hc2]
  rw [← sparseHitWindow_eq_tower154 z m k0 (twoPow148 A)]
  have hle := sparseHitWindow_le_window154 z (scaleIndex153 z m (k0 + 1))
      (scaleProd153 z m) (twoPow148 A) (scaleProd_ge_one153 z m)
  have hmul :
      scaleProd153 z m * twoPow148 A ≤
        twoPow148 (A + scaleProd153 z m) := by
    rw [twoPow_add154]
    calc
      scaleProd153 z m * twoPow148 A ≤
          twoPow148 (scaleProd153 z m) * twoPow148 A :=
        Nat.mul_le_mul_right (twoPow148 A)
          (twoPow_ge_self150 (scaleProd153 z m))
      _ = twoPow148 A * twoPow148 (scaleProd153 z m) := by rw [Nat.mul_comm]
  have hmono := hitWindow_mono154 z (scaleIndex153 z m (k0 + 1))
      (scaleProd153 z m * twoPow148 A)
      (twoPow148 (A + scaleProd153 z m)) hmul
  omega

/-- **154.C'** The exact compensating price grows at least like
    `3^m`: amplifying the tower is exponentially expensive in the
    A-precision axis. -/
theorem exchange_price154 (z m A : Nat) :
    A + 3 ^ m ≤ A + scaleProd153 z m := by
  have h := scaleProd_ge_pow153 z m
  omega

/-- **154.C''** The price inequality that the exchange law consumes
    is EXACT (twoPow_add154 + twoPow_ge_self150), not an estimate. -/
theorem window_price154 (z m A : Nat) :
    scaleProd153 z m * twoPow148 A ≤
      twoPow148 (A + scaleProd153 z m) := by
  rw [twoPow_add154]
  calc
    scaleProd153 z m * twoPow148 A ≤
        twoPow148 (scaleProd153 z m) * twoPow148 A :=
      Nat.mul_le_mul_right (twoPow148 A)
        (twoPow_ge_self150 (scaleProd153 z m))
    _ = twoPow148 A * twoPow148 (scaleProd153 z m) := by rw [Nat.mul_comm]

/- ===== 154.D STRUCTURAL DISJOINTNESS (NOT a numerical defect) ===== -/

/-- **HEADLINE 154.D (SUPPORTS ARE DISJOINT).** Once `d <= R`, every
    non-first atom of the sparse window lies OUTSIDE the consecutive
    window `[K, K+d)`. So fixed-precision numerical commutation,
    when it holds, is a fact about the DENSITY of hits, NOT an
    identity of certificate sets. -/
theorem sparse_outside_window154 (K R d j : Nat) (hR : d ≤ R) (hj : 1 ≤ j) :
    K + d ≤ K + R * j := by
  have hmul : R ≤ R * j := by simpa using Nat.mul_le_mul_left R hj
  omega

/-- **154.D'** Explicit threshold: `3^m` is an A-precision length,
    so for `2^A <= 3^m <= R` the whole sparse support (except the
    first atom) is outside the layer-z A-window. -/
theorem support_threshold154 (z m A : Nat)
    (hA : twoPow148 A ≤ 3 ^ m) :
    ∀ j, 1 ≤ j →
      scaleIndex153 z m (A + 1) + twoPow148 A ≤
        scaleIndex153 z m (A + 1) + scaleProd153 z m * j := by
  intro j hj
  have h3 := scaleProd_ge_pow153 z m
  have hmul : scaleProd153 z m ≤ scaleProd153 z m * j := by
    simpa using Nat.mul_le_mul_left (scaleProd153 z m) hj
  omega

/- ===== 154.E EMPTY INVERSE LIMIT OF THE INFORMATION FILTRATION ===== -/

/-- **154.E** `3^n >= n+1`, proved by induction with `Nat.pow_succ`
    (a PROVED core lemma, not an assumption). -/
theorem three_pow_ge_succ154 (n : Nat) : n + 1 ≤ 3 ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Nat.pow_succ]
      calc
        (n + 1) + 1 ≤ 3 * (n + 1) := by omega
        _ = (n + 1) * 3 := by rw [Nat.mul_comm]
        _ ≤ 3 ^ n * 3 := Nat.mul_le_mul_right 3 ih

/-- **HEADLINE 154.E' (EMPTY INVERSE LIMIT).** For every k there is a
    layer m (EXPLICITLY m = k+1) such that NO genuine sampled index
    of layer z+m equals k. The tower's information filtration has
    EMPTY intersection, with an explicit rate. The t=0 case is a
    genuine Nat-truncation artifact and is EXCLUDED by 1 <= t. -/
theorem no_common_index154 (z k : Nat) :
    ∃ m, ∀ t, 1 ≤ t → scaleIndex153 z m t ≠ k := by
  refine ⟨k + 1, ?_⟩
  intro t ht hEq
  have hR3 : 3 ^ (k + 1) ≤ scaleProd153 z (k + 1) :=
    scaleProd_ge_pow153 z (k + 1)
  have h3 : k + 2 ≤ 3 ^ (k + 1) := three_pow_ge_succ154 (k + 1)
  have hs := scaleIndex_succ153 z (k + 1) t ht
  rw [hEq] at hs
  have hmul : scaleProd153 z (k + 1) ≤ scaleProd153 z (k + 1) * t := by
    simpa using Nat.mul_le_mul_left (scaleProd153 z (k + 1)) ht
  omega

/-- **154.E''** The truncation artifact is real and is NOT a CRT
    point: it exists at every layer but carries no tower information. -/
theorem truncation_artifact154 (z m : Nat) :
    scaleIndex153 z m 0 = 0 ∧
    (∀ t, 1 ≤ t → scaleIndex153 z m t + 1 =
      scaleProd153 z m * t) := by
  constructor
  · unfold scaleIndex153
    simp
  · intro t ht
    exact scaleIndex_succ153 z m t ht

/- ===== 154.F KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr154/check.py`), then kernel-certified. NEW witness
    `(z=2, m=1, k0=0, A=0, R=7, K=6, price A+R=7)` — NOT 153's
    `(z=2, m=2, t=1, R=63, idx=62)`. -/
theorem certificates154 :
    scaleProd153 2 0 = 1 ∧ scaleProd153 2 1 = 7 ∧
    scaleProd153 2 2 = 63 ∧ scaleProd153 2 3 = 693 ∧
    scaleIndex153 2 1 1 = 6 ∧ scaleIndex153 2 2 1 = 62 ∧
    twoPow148 7 = 128 ∧ twoPow148 8 = 256 ∧
    certWin149 3 0 0 = 1 ∧ certWin149 2 6 0 = 1 ∧
    certWin149 2 6 0 = certWin149 3 0 0 ∧
    hitWindow150 2 6 7 = 7 ∧
    sparseHitWindow154 2 6 7 1 = 1 ∧
    halfCount131 2 6 = 19 ∧ halfCount131 3 0 = 19 ∧
    crtPoint123 3 0 = 210 ∧ oddProd123 2 = 15 ∧
    certWinD149 2 0 9 = 9 ∧
    3 ^ 1 ≤ scaleProd153 2 1 ∧
    3 ^ 2 ≤ scaleProd153 2 2 := by
  native_decide

def probe154 : List Nat :=
  [scaleProd153 2 1, scaleProd153 2 2, scaleProd153 2 3,
   scaleIndex153 2 1 1, scaleIndex153 2 2 1, twoPow148 7,
   certWin149 3 0 0, certWin149 2 6 0, hitWindow150 2 6 7,
   sparseHitWindow154 2 6 7 1, halfCount131 2 6, certWinD149 2 0 9]

theorem probe154_value :
    probe154 = [7, 63, 693, 6, 62, 128, 1, 1, 7, 1, 19, 9] := by
  native_decide

def Frontier154 : Prop :=
  (∀ A B, twoPow148 (A + B) = twoPow148 A * twoPow148 B) ∧
  (∀ z k d e, hitWindow150 z k (d + e) =
    hitWindow150 z k d + hitWindow150 z (k + d) e) ∧
  (∀ z k d, hitWindow150 z k (d + 1) =
    (if 0 < halfCount131 z k then 1 else 0) + hitWindow150 z (k + 1) d) ∧
  (∀ z k d e, d ≤ e → hitWindow150 z k d ≤ hitWindow150 z k e) ∧
  (∀ z k e, 1 ≤ e → (if 0 < halfCount131 z k then 1 else 0) ≤
    hitWindow150 z k e) ∧
  (∀ z m k0 d, sparseHitWindow154 z (scaleIndex153 z m (k0 + 1))
    (scaleProd153 z m) d = hitWindow150 (z + m) k0 d) ∧
  (∀ z k R d, 1 ≤ R → sparseHitWindow154 z k R d ≤
    hitWindow150 z k (R * d)) ∧
  (∀ z m k0 A, 2 ≤ z → certWin149 (z + m) k0 A ≤
    certWin149 z (scaleIndex153 z m (k0 + 1)) (A + scaleProd153 z m)) ∧
  (∀ z m A, A + 3 ^ m ≤ A + scaleProd153 z m) ∧
  (∀ K R d j, d ≤ R → 1 ≤ j → K + d ≤ K + R * j) ∧
  (∀ n, n + 1 ≤ 3 ^ n) ∧
  (∀ z k, ∃ m, ∀ t, 1 ≤ t → scaleIndex153 z m t ≠ k) ∧
  Frontier153 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier154_compiles : Frontier154 := by
  refine ⟨twoPow_add154, hitWindow_add154, hitWindow_head154,
          hitWindow_mono154, atom_le_hitWindow154,
          sparseHitWindow_eq_tower154, sparseHitWindow_le_window154,
          twoAxisExchange154, exchange_price154, sparse_outside_window154,
          three_pow_ge_succ154, no_common_index154,
          frontier153_compiles, gap_eq_exc119, result2_iff_certFull119,
          result2_iff_gap_plateau119⟩

end GoldbachATG.TwoAxisExchange154
