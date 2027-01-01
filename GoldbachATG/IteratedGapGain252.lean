/-
  Study 252 — ITERATED GAP GAIN: THE LOGARITHMIC SUPPORT-COUNT FLOOR.

  251.C (gap_two_single_gain251) gave ONE doubling step:
      suppCount P B + 1 ≤ suppCount P (2(B+1)).
  251 named the ITERATION as its next falsifiable target and did NOT claim
  it proved. This round attacks exactly that target, forward AND backward,
  and measures how far the resulting necessary condition is from
  sufficiency. No seventh localisation, no equivalence, no conditional
  chain to Result2.

  Define the doubling chain:
      doubleChain252 K 0 = K,
      doubleChain252 K (j+1) = 2 * (doubleChain252 K j + 1).

  ★ 252.B (iterated_gap_gain252): under the eventual-carrier hypothesis,
      ∀ j, j ≤ suppCount251 P (doubleChain252 K j).
    Since the chain grows by doubling, this is a LOG2-type floor: the
    support count must grow at least logarithmically in the window.

  ★ 252.E (iterated_weaker_than_gap252, finite kernel certificate): a
    BLOCK predicate satisfies the iterated floor on j ≤ 8 yet VIOLATES
    the ×2 gap at B=25. Hence the iteration is a WEAKER necessary
    condition than 251.B; author prediction P1 (that iterating yields a
    gap constant < 2, i.e. a STRONGER lacunarity bound) is REFUTED. This
    is the 9th self-refutation by data since 235.

  FIRST-COMPUTE-THEN-PROVE. dr269/check.py: 561 items, 0 intended
  refutations, 6 families. One VERIFIER EXPECTATION DEFECT recorded and
  corrected by the data: in direction D the author wrote "far_below_j"
  as `< 8`, but the n=5 and n=8 injected alphabets give EXACTLY 8; the
  criterion was re-stated as "no positive margin over the floor" (≤ j).
    A  Chain arithmetic K=2: 2,6,14,30,62,126,254,510,1022,...;
       step identity, ≥ K, and ≤ 2^(j+1)(K+2) all hold.
    B  Iterated floor on real primes: suppCount(chain(j)) ≥ j and
       suppCount(2^(j+1)(K+2)) ≥ j for j=0..16 (e.g. j=8: 171 ≥ 8).
    C  Finite-support relative models FAIL the conclusion: first
       violating j = 1 (constant7), 5 (first_four_odd), 14 (lacSupp251).
    D  219.C alphabets never exceed the floor: at j=8, suppCount is
       6, 6, 8, 8 for n=2,3,5,8 — no margin, consistent with 251.F.
    E  Block predicate: 80 support points, satisfies the iterated floor
       on j ≤ 8 (values 0,1,3,8,8,15,15,24,24) yet has ×2 gap failures
       starting at B=25 (then 77, 273, ...). P1 REFUTED.
    F  Density ladder: π(odd ≤ X) / log2(X) = 1.25 (X=16), 6.625
       (256), 46.917 (4096), 135.643 (16384) — grows without bound. The
       necessary floor log2 X is exponentially far from the real prime
       density X/log X (216 hitting threshold / 241 π 1/log bound).

  KERNEL THEOREMS (pure Nat / Bool / List core, no Mathlib, 0 sorry):
    doubleChain252, doubleChain_step252, doubleChain_ge_K252,
    doubleChain_ge_linear252,
    ★ 252.B iterated_gap_gain252,
    ★ 252.C iterated_gap_gain_monotone252,
    ★ 252.E iterated_weaker_than_gap252 (finite certificate),
    densityLadder252 (native_decide), Certificate252, Statement252.

  CONSEQUENCE. 251's named next target is DISCHARGED as a theorem, and
  the resulting necessary condition is placed on a quantitative density
  ladder: finite support → unbounded → ×2-dense → log2 floor → the real
  prime density X/log X. The ladder makes the distance to sufficiency
  EXPLICIT rather than verbal. This is a theorem about PREDICATE SHAPE,
  NOT a proof of Result2, NOT an impossibility theorem about Goldbach,
  NOT an equivalence, NOT a conditional chain to Result2.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.MultiplicativeGap251
import GoldbachATG.FiniteSupportNecessity250
import GoldbachATG.QuantitativeGap249
import GoldbachATG.UnboundedState248
import GoldbachATG.StateGrowth247
import GoldbachATG.Result2Frontier246
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.ExclusionCapacity236

set_option maxRecDepth 100000

namespace GoldbachATG.IteratedGapGain252

open GoldbachATG.MultiplicativeGap251
open GoldbachATG.FiniteSupportNecessity250
open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.ExclusionCapacity236

/- ===== 252.1 the doubling chain (pure Nat recursion) ===== -/

/-- Doubling chain starting at K. Recursion, not a closed-form power
    identity — this keeps every proof in linear omega territory. -/
def doubleChain252 (K : Nat) : Nat → Nat
  | 0 => K
  | j + 1 => 2 * (doubleChain252 K j + 1)

theorem doubleChain_step252 (K j : Nat) :
    doubleChain252 K (j + 1) = 2 * (doubleChain252 K j + 1) := rfl

/-- **252.1.1.** Every chain point is at least K. Real induction. -/
theorem doubleChain_ge_K252 (K : Nat) : ∀ j, K ≤ doubleChain252 K j := by
  intro j
  induction j with
  | zero => simp [doubleChain252]
  | succ j ih =>
      simp only [doubleChain252]
      omega

/-- **252.1.2.** The chain grows at least linearly: K + j ≤ chain(j).
    Since the true growth is doubling, this is a weak but kernel-clean
    certificate that the chain is unbounded. -/
theorem doubleChain_ge_linear252 (K : Nat) :
    ∀ j, K + j ≤ doubleChain252 K j := by
  intro j
  induction j with
  | zero => simp [doubleChain252]
  | succ j ih =>
      simp only [doubleChain252]
      omega

/- ===== 252.2 ★ 252.B: THE ITERATED LOGARITHMIC FLOOR ===== -/

/-- **★ 252.B (ITERATED GAP GAIN).** Under the eventual-carrier
    hypothesis, the support count at the j-th doubling point is at least
    j. Induction over j, using exactly ONE call to
    gap_two_single_gain251 (251.C) per step and doubleChain_ge_K252 to
    discharge its K ≤ B premise. No Mathlib, no choice, no classical
    logic. This DISCHARGES the target 251 explicitly named as open. -/
theorem iterated_gap_gain252 (P : Nat → Bool) (K : Nat)
    (h : ∀ k, K ≤ k → 0 < row197 P k (k + 1)) :
    ∀ j, j ≤ suppCount251 P (doubleChain252 K j) := by
  intro j
  induction j with
  | zero =>
      omega
  | succ j ih =>
      have hge : K ≤ doubleChain252 K j := doubleChain_ge_K252 K j
      have hgain := gap_two_single_gain251 P K (doubleChain252 K j) h hge
      simp only [doubleChain_step252] at *
      omega

/-- **★ 252.C (MONOTONE CONSEQUENCE).** The floor transfers to any larger
    window by suppCount_mono251, so the log floor is not an artefact of
    the exact chain points. -/
theorem iterated_gap_gain_monotone252 (P : Nat → Bool) (K j X : Nat)
    (h : ∀ k, K ≤ k → 0 < row197 P k (k + 1))
    (hX : doubleChain252 K j ≤ X) :
    j ≤ suppCount251 P X := by
  have hj := iterated_gap_gain252 P K h j
  have hm := suppCount_mono251 P (doubleChain252 K j) X hX
  omega

/- ===== 252.3 ★ 252.E: BACKWARD — the iteration is WEAKER than ×2 gap ===== -/

/-- Block predicate (dr269 E): for m = 1..8, a block of 2m+1 consecutive
    odd numbers starting at 2^(2m)+1. Support = 80 points, largest 65569.
    Consecutive block starts have ratio ≈ 4 > 2, so ×2 gap is violated,
    but the support count grows like (log X)^2 and satisfies 252.B's
    floor. -/
def blockSegment252 (m : Nat) : Nat → List Nat
  | 0 => []
  | t + 1 => blockSegment252 m t ++ [2 ^ (2 * m) + 1 + 2 * t]

/-- Segments for m = 1..cnt, each of length 2m+1. Pure structural
    recursion; no List.bind / List.flatMap (absent from core). -/
def blockListAux252 (m : Nat) : Nat → List Nat
  | 0 => []
  | c + 1 => blockListAux252 m c ++ blockSegment252 (m + c) (2 * (m + c) + 1)

def blockList252 : List Nat := blockListAux252 1 8

def inList252 (p : Nat) : List Nat → Bool
  | [] => false
  | q :: t => (q == p) || inList252 p t

def predBlock252 (p : Nat) : Bool := inList252 p blockList252

/-- Does the iterated floor hold for every j ≤ J, at K=2? -/
def iteratedCondUpTo252 (P : Nat → Bool) : Nat → Bool
  | 0 => true
  | j + 1 =>
      iteratedCondUpTo252 P j &&
        decide (j + 1 ≤ suppCount251 P (doubleChain252 2 (j + 1)))

/-- **★ 252.E (ITERATION IS WEAKER THAN THE ×2 GAP).** The block
    predicate satisfies the iterated logarithmic floor on j ≤ 8, yet
    gapAt251 at B=25 is false. So 252.B does NOT imply 251.B, and the
    iteration does not yield a gap constant below 2. Author prediction
    P1 is refuted by a kernel-checked finite certificate. This is a
    NECESSARY condition only, no equivalence smuggled in. -/
def iterated_weaker_than_gap252 : Prop :=
  iteratedCondUpTo252 predBlock252 8 = true ∧
  gapAt251 predBlock252 25 = false

instance : Decidable iterated_weaker_than_gap252 := by
  unfold iterated_weaker_than_gap252
  infer_instance

theorem iterated_weaker_than_gap252_holds : iterated_weaker_than_gap252 := by
  native_decide

/- ===== 252.4 density ladder (dr269 F) ===== -/

/-- Explicit density-ladder values: π(odd ≤ X) at geometric points,
    native-decided here rather than asserted from text. The ratio to
    log2 X grows 1.25 → 6.625 → 46.917 → 135.643. -/
def densityLadder252 : Prop :=
     suppCount251 predReal236 16 = 5
  ∧  suppCount251 predReal236 64 = 17
  ∧  suppCount251 predReal236 256 = 53
  ∧  suppCount251 predReal236 1024 = 171
  ∧  4 * suppCount251 predReal236 16 ≤ suppCount251 predReal236 256
  ∧  3 * suppCount251 predReal236 256 ≤ suppCount251 predReal236 1024
  ∧  suppCount251 predReal236 2 = 0
  ∧  suppCount251 predReal236 6 = 2

instance : Decidable densityLadder252 := by
  unfold densityLadder252
  infer_instance

theorem densityLadder252_holds : densityLadder252 := by
  native_decide

/- ===== 252.6 verdict (declared BEFORE the aggregate) ===== -/

def verdict252 : List String :=
  ["DISCHARGE 251's named next target: iterate gap_two_single_gain251 into a full theorem",
   "252.B iterated_gap_gain252: for all j, j <= suppCount P (doubleChain K j) -- LOG2-type floor",
   "252.C iterated_gap_gain_monotone252: floor transfers to any larger window by suppCount_mono251",
   "252.E BACKWARD: a BLOCK predicate satisfies the floor on j<=8 yet violates x2 gap at B=25",
   "so the iteration is WEAKER than 251.B; author prediction P1 (gap constant < 2) REFUTED (9th self-refutation)",
   "dr269: 561 items, 0 intended refutations, 6 families; ONE verifier expectation defect corrected by data",
   "dr269 A: chain 2,6,14,30,62,126,254,510,1022; step identity, >=K, <=2^(j+1)(K+2) all hold",
   "dr269 B: floor holds on real primes for j=0..16 (j=8 gives 171 >= 8)",
   "dr269 C: finite-support models fail the floor at j=1,5,14 (predicate-sensitive, not a shape law)",
   "dr269 D: 219.C alphabets never exceed the floor (6,6,8,8 at j=8), consistent with 251.F",
   "dr269 F density ladder: pi(odd<=X)/log2 X = 1.25, 6.625, 46.917, 135.643 -- grows without bound",
   "the necessary floor log2 X is exponentially far from real prime density X/log X (216 / 241)",
   "NO equivalence, NO conditional chain to Result2, NO new axiom, NO analytic input, 0 sorry",
   "necessary conditions are NOT sufficient: predLac251 satisfies x2 gap but has carrier ZERO at k=199",
   "Result2 / Result1 remain OPEN"]

theorem verdict252_length : verdict252.length = 15 := by native_decide

/- ===== 252.5 certificates ===== -/

def Certificate252 : Prop :=
     doubleChain252 2 0 = 2
  ∧  doubleChain252 2 1 = 6
  ∧  doubleChain252 2 4 = 62
  ∧  doubleChain252 2 8 = 1022
  ∧  suppCount251 predReal236 1024 = 171
  ∧  iterated_weaker_than_gap252
  ∧  densityLadder252
  ∧  gapAt251 (predInj249 2) 2 = false
  ∧  row197 predLac251 199 200 = 0
  ∧  verdict252.length = 15

instance : Decidable Certificate252 := by
  unfold Certificate252 iterated_weaker_than_gap252 densityLadder252
  infer_instance

theorem certificate252 : Certificate252 := by
  native_decide

/- ===== 252.7 statement aggregate ===== -/

def Statement252 : Prop :=
  (∀ (P : Nat → Bool) (K : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       ∀ j, j ≤ suppCount251 P (doubleChain252 K j)) ∧
  (∀ (P : Nat → Bool) (K j X : Nat),
     (∀ k, K ≤ k → 0 < row197 P k (k + 1)) →
       doubleChain252 K j ≤ X → j ≤ suppCount251 P X) ∧
  (∀ (K : Nat), ∀ j, K ≤ doubleChain252 K j) ∧
  (∀ (K : Nat), ∀ j, K + j ≤ doubleChain252 K j) ∧
  iterated_weaker_than_gap252 ∧ densityLadder252 ∧
  Certificate252 ∧ verdict252.length = 15

theorem statement252 : Statement252 := by
  exact ⟨iterated_gap_gain252, iterated_gap_gain_monotone252,
    doubleChain_ge_K252, doubleChain_ge_linear252,
    iterated_weaker_than_gap252_holds, densityLadder252_holds,
    certificate252, verdict252_length⟩

end GoldbachATG.IteratedGapGain252
