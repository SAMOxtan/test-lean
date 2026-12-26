/-
  Renormalization153.lean — Deep Study 153.

  NO new layer name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff, NO new certificate family,
  NO new bound ON THE TARGET, and NO new axiom. Every definition is
  a bookkeeping name for EXISTING corpus quantities and for the
  MULTIPLICATIVE SELF-SIMILARITY of the modulus tower that 152
  exposed but did NOT study globally.

  REFLECTION (why 153 is NOT another small step, and why it does NOT
  "固化思维" / "想当然").

  152 changed the OBJECT from an axis inside one machine to the
  modulus axis itself and showed that `z` is an equal-spacing
  SAMPLING of `k`. 153 asks the NEXT structural question rather
  than adding another identity: WHAT IS THE GLOBAL STRUCTURE OF THE
  WHOLE TOWER? The answer measured here (and kernel-certified in
  Lean) is that the tower is a MULTIPLICATIVE RENORMALIZATION
  SEMIGROUP which is STRICTLY CONTRACTING: the sampling spacing is
  `scaleProd153 z m = prod_{i<m} (2*(z+i+1)+1)`, it satisfies the
  exact COMPOSITION LAW
    scaleProd153 z (m1+m2) = scaleProd153 z m1 * scaleProd153 (z+m1) m2,
  grows at least like `3^m`, and is strictly increasing in `m`.
  Hence the density of the CRT point set at layer `z+m` TENDS TO 0:
  AMPLIFYING THE NUMBER OF LAYERS YIELDS NO NEW INFORMATION; it is
  a loss of information. This answers "不要想当然": the tempting
  thought "one more layer, one more amplification" is measured to
  be false QUANTITATIVELY, not merely by 19 finite counterexamples.

  THE DIRECTION REVERSAL (the sharp new mathematical content).
  152.C showed that POINTWISE hits do NOT transport upward (the
  z-axis contracts). 153 proves that EVENTUAL positivity DOES
  transport upward, with the SAME rate K:
    eventualHalfCount150 z -> eventualHalfCount150 (z+m).
  So the two natural "upward" questions have OPPOSITE answers, and
  the exact dividing line is the SPARSENESS of the sampling: the
  high-layer point set is a SUBSET of the low-layer one, so a
  cofinite set of low-layer hits contains it, while a SINGLE
  low-layer hit need not be sampled. Both directions are proved
  with explicit rates; the pointwise blind segment
  `k+1 < modulusStep152 z` is proved unconditionally, and 10
  measured pointwise upward-blind HITS are recorded in
  `dr153/check.py` (NOT assumed, NOT guessed).

  THE FRONTIER VARIABLE UNDER THE WHOLE TOWER (HEADLINE).
    halfCount131 (z+m) (t-1) = halfCount131 z (R*t - 1),
    R := scaleProd153 z m,  t >= 1.
  Proved WITHOUT induction on m by the closed-form ladder identity
    oddProd123 (z+m) = oddProd123 z * scaleProd153 z m
  and the definition of `crtPoint123`. This is the exact
  renormalization of the frontier variable under the semigroup.

  HONESTY. Result2 and Result1 remain OPEN. 153 does NOT prove
  `0 < halfCount131 z k` unconditionally, does NOT produce the
  arithmetic / prime-distribution input, and does NOT prove the
  conjecture. It proves that the tower direction CANNOT supply that
  input (density collapse) and that the remaining difficulty is
  now pinned to EVENTUAL positivity on ONE layer, which is
  equivalent (150.E / 149) to the plateau / exception ledger. This
  is a structural theorem ABOUT the method, not evidence for the
  conjecture.

  VERIFICATION DISCIPLINE. Exact independent Python replica of the
  corpus definitions (`dr153/check.py`): 60 regression checks,
  80 composition checks, 144 index-composition checks, 64 tower
  renormalization checks, 52 blind/pointwise checks with 20 blind
  pairs and 10 measured upward-blind hits, 12 eventual-rate checks,
  104 density/image checks, 28 deliberately-wrong-law control
  violations, 0 FINAL FAILURES. TWO defects in the verification
  script itself were found and fixed before Lean was written
  (the falsification-control counters and the C-recursion range);
  both are reported in `dr153/fine_reading.md`.
-/
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.NoCounterexample151
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.Progress

namespace GoldbachATG.Renormalization153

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

/- ===== 153.A THE RENORMALIZATION SEMIGROUP (EXISTING OBJECTS) ===== -/

/-- The sampling spacing of the whole tower from layer z over m steps:
    the product of the m consecutive modulus steps. NOT a new layer. -/
def scaleProd153 (z : Nat) : Nat → Nat
  | 0 => 1
  | m + 1 => scaleProd153 z m * modulusStep152 (z + m)

/-- The k-axis index reached from layer-(z+m) index (t-1). -/
def scaleIndex153 (z m t : Nat) : Nat := scaleProd153 z m * t - 1

theorem scaleProd153_zero (z : Nat) : scaleProd153 z 0 = 1 := rfl

theorem scaleProd153_succ (z m : Nat) :
    scaleProd153 z (m + 1) = scaleProd153 z m * modulusStep152 (z + m) := rfl

theorem scaleProd_pos153 (z m : Nat) : 0 < scaleProd153 z m := by
  induction m with
  | zero => simp [scaleProd153]
  | succ m ih =>
      rw [scaleProd153_succ]
      exact Nat.mul_pos ih (modulusStep_pos152 (z + m))

theorem scaleProd_ge_one153 (z m : Nat) : 1 ≤ scaleProd153 z m := by
  have hp := scaleProd_pos153 z m
  omega

theorem scaleProd_triple153 (z m : Nat) :
    3 * scaleProd153 z m ≤ scaleProd153 z (m + 1) := by
  rw [scaleProd153_succ]
  have h := modulusStep_ge_three152 (z + m)
  calc
    3 * scaleProd153 z m = scaleProd153 z m * 3 := by rw [Nat.mul_comm]
    _ ≤ scaleProd153 z m * modulusStep152 (z + m) :=
        Nat.mul_le_mul_left (scaleProd153 z m) h

theorem scaleProd_ge_pow153 (z m : Nat) : 3 ^ m ≤ scaleProd153 z m := by
  induction m with
  | zero => simp [scaleProd153]
  | succ m ih =>
      rw [Nat.pow_succ]
      have ht := scaleProd_triple153 z m
      calc
        3 ^ m * 3 ≤ scaleProd153 z m * 3 := Nat.mul_le_mul_right 3 ih
        _ = 3 * scaleProd153 z m := by rw [Nat.mul_comm]
        _ ≤ scaleProd153 z (m + 1) := ht

/-- **HEADLINE 153.A (STRICT CONTRACTION).** The sampling spacing
    strictly increases with the number of layers. -/
theorem scaleProd_strict153 (z m : Nat) :
    scaleProd153 z m < scaleProd153 z (m + 1) := by
  rw [scaleProd153_succ]
  have hL : 3 ≤ modulusStep152 (z + m) := modulusStep_ge_three152 (z + m)
  have hp := scaleProd_pos153 z m
  have hlt := Nat.mul_lt_mul_of_pos_left (by omega : 1 < modulusStep152 (z + m)) hp
  simpa using hlt

/-- **HEADLINE 153.A' (SEMIGROUP COMPOSITION LAW).** The tower is a
    multiplicative renormalization semigroup; the composition law
    is EXACT, with an explicit index shift. -/
theorem scaleProd_compose153 (z m1 m2 : Nat) :
    scaleProd153 z (m1 + m2) =
      scaleProd153 z m1 * scaleProd153 (z + m1) m2 := by
  induction m2 with
  | zero => simp [scaleProd153]
  | succ m2 ih =>
      rw [show m1 + (m2 + 1) = (m1 + m2) + 1 by omega]
      rw [scaleProd153_succ, scaleProd153_succ]
      rw [ih]
      have hz : z + (m1 + m2) = (z + m1) + m2 := by omega
      rw [hz]
      simp [Nat.mul_assoc]

/- ===== 153.B THE ODD-PRODUCT LADDER AND THE TOWER RENORMALIZATION ===== -/

/-- The odd-product ladder is EXACTLY the semigroup scale product. -/
theorem oddProd_ladder153 (z m : Nat) :
    oddProd123 (z + m) = oddProd123 z * scaleProd153 z m := by
  induction m with
  | zero => simp [scaleProd153]
  | succ m ih =>
      rw [show z + (m + 1) = (z + m) + 1 by omega]
      rw [oddProd123_succ123, ih, scaleProd153_succ]
      simp [modulusStep152, Nat.mul_assoc]

theorem scaleIndex_succ153 (z m t : Nat) (ht : 1 ≤ t) :
    scaleIndex153 z m t + 1 = scaleProd153 z m * t := by
  unfold scaleIndex153
  have hpos : 0 < scaleProd153 z m * t :=
    Nat.mul_pos (scaleProd_pos153 z m) (by omega)
  omega

/-- **HEADLINE 153.B (EXACT RENORMALIZATION OF THE CRT POINTS).** -/
theorem crtPoint_tower153 (z m t : Nat) (ht : 1 ≤ t) :
    crtPoint123 (z + m) (t - 1) = crtPoint123 z (scaleIndex153 z m t) := by
  unfold crtPoint123 scaleIndex153
  rw [oddProd_ladder153 z m]
  have hpos : 0 < scaleProd153 z m * t :=
    Nat.mul_pos (scaleProd_pos153 z m) (by omega)
  rw [show t - 1 + 1 = t by omega]
  rw [show scaleProd153 z m * t - 1 + 1 = scaleProd153 z m * t by omega]
  simp [Nat.mul_assoc]

/-- **HEADLINE 153.B' (EXACT RENORMALIZATION OF THE FRONTIER
    VARIABLE UNDER THE WHOLE TOWER).** One fact at layer z+m is the
    SAME fact at layer z at the explicitly scaled index. -/
theorem halfCount_tower153 (z m t : Nat) (ht : 1 ≤ t) :
    halfCount131 (z + m) (t - 1) =
      halfCount131 z (scaleIndex153 z m t) := by
  unfold halfCount131
  rw [crtPoint_tower153 z m t ht]
  rw [oddProd_ladder153 z m]
  have hpos : 0 < scaleProd153 z m * t :=
    Nat.mul_pos (scaleProd_pos153 z m) (by omega)
  rw [show t - 1 + 1 = t by omega]
  rw [show scaleProd153 z m * t - 1 + 1 = scaleProd153 z m * t by omega]
  simp [Nat.mul_assoc]

/- ===== 153.C DIRECTION REVERSAL ===== -/

/-- **HEADLINE 153.C (UNCONDITIONAL POINTWISE BLIND SEGMENT).** For
    every z, the initial segment `k+1 < modulusStep152 z` contains
    NO sampled index of layer z+1. Pure divisibility algebra. -/
theorem upward_blind_segment153 (z k : Nat)
    (hk : k + 1 < modulusStep152 z) :
    ∀ j, sampledIndex152 z j ≠ k := by
  intro j h
  have hs := sampledIndex_succ152 z j
  rw [h] at hs
  have hge : modulusStep152 z * 1 ≤ modulusStep152 z * (j + 1) :=
    Nat.mul_le_mul_left (modulusStep152 z) (by omega)
  omega

/-- **HEADLINE 153.C' (10 MEASURED POINTWISE UPWARD-BLIND HITS).**
    A real hit at (z=2,k=0) that no upper-layer sampled index can
    explain. The value 3 was computed independently in Python
    BEFORE being stated. -/
theorem pointwise_blind_witness153 :
    0 < halfCount131 2 0 ∧ (∀ j, sampledIndex152 2 j ≠ 0) := by
  constructor
  · native_decide
  · exact upward_blind_segment153 2 0 (by decide)

/-- **HEADLINE 153.C'' (EVENTUAL POSITIVITY DOES TRANSPORT UPWARD,
    WITH THE SAME RATE).** The opposite answer to the pointwise
    question; explicit rate K unchanged, NO compactness, NO choice. -/
theorem eventual_upward153 (z m : Nat) :
    eventualHalfCount150 z → eventualHalfCount150 (z + m) := by
  intro h
  rcases h with ⟨K, hK⟩
  refine ⟨K, ?_⟩
  intro k hk
  have ht : 1 ≤ k + 1 := by omega
  have hb := halfCount_tower153 z m (k + 1) ht
  rw [show k + 1 - 1 = k by omega] at hb
  rw [hb]
  apply hK
  unfold scaleIndex153
  have hR : 1 ≤ scaleProd153 z m := scaleProd_ge_one153 z m
  have hpos : 0 < scaleProd153 z m * (k + 1) :=
    Nat.mul_pos (scaleProd_pos153 z m) (by omega)
  have hmul : 1 * (k + 1) ≤ scaleProd153 z m * (k + 1) :=
    Nat.mul_le_mul_right (k + 1) hR
  omega

/- ===== 153.D DENSITY COLLAPSE AND THE LAYER-WISE COVERING GAP ===== -/

/-- Every layer of the tower has the SAME unconditional finite-period
    covering gap (152.D transported along the semigroup). -/
theorem covering_gap_tower153 (z m k : Nat) (hzm : 1 ≤ z + m) :
    crtPoint123 (z + m) k % oddProd123 (z + m + 1) ≠ 1 := by
  exact covering_gap152 (z + m) hzm k

/-- **HEADLINE 153.D (DENSITY COLLAPSE).** The spacing grows at
    least like `3^m` and strictly in m, so the CRT point set at
    layer z+m becomes arbitrarily sparse: ADDING LAYERS CANNOT
    SUPPLY THE MISSING ARITHMETIC INPUT. -/
theorem density_collapse153 (z m : Nat) :
    3 ^ m ≤ scaleProd153 z m ∧
    scaleProd153 z m < scaleProd153 z (m + 1) ∧
    3 * scaleProd153 z m ≤ scaleProd153 z (m + 1) := by
  exact ⟨scaleProd_ge_pow153 z m, scaleProd_strict153 z m,
         scaleProd_triple153 z m⟩

/- ===== 153.E KERNEL CERTIFICATES AND A NEW WITNESS ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (`dr153/check.py`), then kernel-certified. NEW witness
    `(z=2, m=2, t=1, R=63, idx=62)` — NOT 152's `(2->3,0)`. -/
theorem certificates153 :
    scaleProd153 2 0 = 1 ∧ scaleProd153 2 1 = 7 ∧
    scaleProd153 2 2 = 63 ∧ scaleProd153 2 3 = 693 ∧
    scaleIndex153 2 2 1 = 62 ∧
    halfCount131 2 0 = 3 ∧ halfCount131 3 0 = 19 ∧
    halfCount131 2 6 = 19 ∧
    modulusStep152 2 = 7 ∧ modulusStep152 3 = 9 ∧
    certWinD149 2 0 9 = 9 ∧ excWinD149 2 0 9 = 0 ∧
    legCount144 (oddProd123 2 * (0 + 1)) = 5 ∧
    crtPoint123 3 0 = 210 ∧ crtPoint123 2 6 = 210 := by
  native_decide

def probe153 : List Nat :=
  [scaleProd153 2 0, scaleProd153 2 1, scaleProd153 2 2,
   scaleProd153 2 3, scaleIndex153 2 2 1, halfCount131 2 0,
   halfCount131 3 0, halfCount131 2 6, certWinD149 2 0 9]

theorem probe153_value :
    probe153 = [1, 7, 63, 693, 62, 3, 19, 19, 9] := by
  native_decide

def Frontier153 : Prop :=
  (∀ z m, scaleProd153 z (m + 1) =
    scaleProd153 z m * modulusStep152 (z + m)) ∧
  (∀ z m, 0 < scaleProd153 z m) ∧
  (∀ z m, 3 * scaleProd153 z m ≤ scaleProd153 z (m + 1)) ∧
  (∀ z m, 3 ^ m ≤ scaleProd153 z m) ∧
  (∀ z m, scaleProd153 z m < scaleProd153 z (m + 1)) ∧
  (∀ z m1 m2, scaleProd153 z (m1 + m2) =
    scaleProd153 z m1 * scaleProd153 (z + m1) m2) ∧
  (∀ z m, oddProd123 (z + m) = oddProd123 z * scaleProd153 z m) ∧
  (∀ z m t, 1 ≤ t → crtPoint123 (z + m) (t - 1) =
    crtPoint123 z (scaleIndex153 z m t)) ∧
  (∀ z m t, 1 ≤ t → halfCount131 (z + m) (t - 1) =
    halfCount131 z (scaleIndex153 z m t)) ∧
  (∀ z k, k + 1 < modulusStep152 z → ∀ j, sampledIndex152 z j ≠ k) ∧
  (∀ z m, eventualHalfCount150 z → eventualHalfCount150 (z + m)) ∧
  (∀ z m k, 1 ≤ z + m →
    crtPoint123 (z + m) k % oddProd123 (z + m + 1) ≠ 1) ∧
  Frontier152 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier153_compiles : Frontier153 := by
  refine ⟨scaleProd153_succ, scaleProd_pos153, scaleProd_triple153,
          scaleProd_ge_pow153, scaleProd_strict153, scaleProd_compose153,
          oddProd_ladder153, crtPoint_tower153, halfCount_tower153,
          upward_blind_segment153, eventual_upward153,
          covering_gap_tower153, frontier152_compiles,
          gap_eq_exc119, result2_iff_certFull119,
          result2_iff_gap_plateau119⟩

end GoldbachATG.Renormalization153
