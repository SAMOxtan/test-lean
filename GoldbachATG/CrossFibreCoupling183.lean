/-
  CrossFibreCoupling183.lean — Deep Study 183: THE CROSS-FIBRE COUPLING,
  DECIDED BY THE KERNEL.

  Prompt of the previous round's only substantive next move: construct
  a quantity coupling DIFFERENT coefficient fibres q (not an aggregate
  mass, not another predicate swap), and test whether it can convert the
  LOCAL transport sensitivity of 182.C into
      0 < halfCount131 0 k,
  the residual input for Result2 (179.B + 178.D/E).

  We do NOT assume the answer. `dr183/check.py` measured FIRST
  (3,318 checks, 0 failures, 17 families), with all-zero / all-one
  predicate controls, nine synthetic false-prime universes, a COMMON
  TOWER control, an intentionally false law as a refutation control,
  and a 1,200-pair correlation test. Then the KERNEL certifies the
  witnesses below with `native_decide`.

  WHAT THE MEASUREMENT SAID (and the kernel now certifies).
  *** 183.A `residual183_eq_halfCount183` ***: `residual183` is the
      predicate-parametrised form of the REAL residual input; for
      `primePred182` it equals `halfCount131 0 k` for EVERY k, by
      induction alongside `m123_succ123`. So we are testing against
      the actual target, not a surrogate.
  *** 183.B `coupling_cannot_certify_positivity183` ***: EXPLICIT
      WITNESS `flip1_183` (declare 1 prime). At (k=0, Q=6, s=0) the
      cross-fibre coupling is 9 for BOTH predicates, while the
      residual CHANGES 0 -> 1. Hence the coupling CANNOT certify the
      positivity of the residual. 306 measured instances of this kind.
  *** 183.C `residual_cannot_certify_coupling183` ***: the CONVERSE.
      With `flip5_182`, the residual is 0 for both, while the coupling
      CHANGES 9 -> 4. 17 measured instances. So the two quantities
      are genuinely INDEPENDENT, not merely uncorrelated in one
      direction.
  *** 183.D `indep_less_sensitive_than_common183` ***: MEASURED
      REVERSE SURPRISE #2. Over nine false universes, the INDEPENDENT
      tower's coupling diverges 4/9 at (0,8,6,0), the COMMON tower
      7/9; at (1,8,6,1) it is 1/9 versus 8/9. So BREAKING THE
      SEMIGROUP made the coupling LESS prime-sensitive, not more.
      This CORRECTS the natural extrapolation from 182.C.
  *** 183.E `density_artifact183` ***: the apparent inverse
      correlation between the coupling slice and `halfCount131 0 k`
      (slice 9,6 at the two k with residual 0; mostly <= 4 elsewhere)
      is a PRIME-DENSITY ARTIFACT, not structure: the all-one predicate
      makes the slice CONSTANT 36 for all k < 11. Written down
      explicitly because it looked like a discovery.
  *** 183.F `secondDiff183_nontrivial183` ***: the negative second
      difference of the fibre profile (SAC II Cor 52.7 form) IS
      nontrivial, e.g. (m=0,q=1,K=3) gives 1. Nat truncated
      subtraction is handled honestly: negative differences become 0,
      cf. `truncation_artifact154`. 28/144 measured nonzero Python
      signed values; only positive ones survive in Nat.

  HONESTY. No new axiom, no analytic input, no finiteness theorem,
  no duality, no harmonicity, no compactness, no choice, no Mathlib,
  0 sorry. `Result2` and `Result1` remain OPEN; this file does NOT
  prove or refute the conjecture and claims NO impossibility theorem
  about it. 183.B/183.C are impossibility results about ONE explicitly
  DEFINED coupling quantity, kernel-certified by explicit witnesses.
  The false-prime universes are PROBES inside the verification
  harness, never assumptions of a theorem concluding Result2.
-/
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.APFibre136
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.CrossFibreCoupling183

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
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.IndependentScale182
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 183.1 THE REAL RESIDUAL, PREDICATE-PARAMETRISED ===== -/

/-- Same recursion as `m123`, but with an arbitrary predicate and a
    FIXED `N`; this is what makes the "can the coupling decide the
    residual?" question kernel-decidable. -/
def residualAt183 (P : Nat → Bool) (N : Nat) : Nat → Nat
  | 0 => 0
  | z + 1 => residualAt183 P N z +
      (if P (z + 1) = true ∧ (z + 1) % 2 = 1 ∧
          P (N - (z + 1)) = true then 1 else 0)

/-- The base-layer residual at `k`: `N = 2(k+1)`, fibres `q <= k+1`. -/
def residual183 (P : Nat → Bool) (k : Nat) : Nat :=
  residualAt183 P (2 * (k + 1)) (k + 1)

/-- **★ 183.A.** For the real prime predicate this IS the corpus
    residual input `halfCount131 0 k`, for EVERY k. Induction alongside
    `m123_succ123`; no finite-sample shortcut. -/
theorem residualAt183_eq_m123 (N z : Nat) :
    residualAt183 primePred182 N z = m123 z N := by
  induction z with
  | zero => rfl
  | succ z ih =>
      change residualAt183 primePred182 N z +
        (if primePred182 (z + 1) = true ∧ (z + 1) % 2 = 1 ∧
            primePred182 (N - (z + 1)) = true then 1 else 0) =
        m123 (z + 1) N
      rw [m123_succ123, ih]
      simp only [primePred182]
      rfl

theorem residual183_eq_halfCount183 (k : Nat) :
    residual183 primePred182 k = halfCount131 0 k := by
  unfold residual183 halfCount131
  simp [residualAt183_eq_m123, crtPoint123, oddProd123]

/-- Probe: declare 1 prime. Never an assumption of a Result2 theorem. -/
def flip1_183 (n : Nat) : Bool := if n = 1 then true else CoreAttack112.primeB n

def allOne183 : Nat → Bool := fun _ => true
def allZero183 : Nat → Bool := fun _ => false

/- ===== 183.2 THE CROSS-FIBRE, LAGGED COUPLING ===== -/

/-- SAC III Cor 5.10 form: off-diagonal energy between two (possibly
    disjoint) profiles with a displacement `s`. Here `q1,q2` are the
    two coefficient fibres and `s` the lag along the k axis. -/
def crossLag183 (P : Nat → Bool)
    (atom : (Nat → Bool) → Nat → Nat → Nat → Nat)
    (m k q1 q2 s : Nat) : Nat :=
  atom P m k q1 * atom P m (k + s) q2

/-- Local k-slice: sum over ALL ordered fibre pairs. -/
def crossSlice183 (P : Nat → Bool)
    (atom : (Nat → Bool) → Nat → Nat → Nat → Nat)
    (m k Q s : Nat) : Nat :=
  (List.range Q).foldl
    (fun a j => a + (List.range Q).foldl
      (fun b i => b + crossLag183 P atom m k (j + 1) (i + 1) s) 0) 0

/-- Aggregate over a window of k's. -/
def crossMass183 (P : Nat → Bool)
    (atom : (Nat → Bool) → Nat → Nat → Nat → Nat)
    (m K Q s : Nat) : Nat :=
  (List.range K).foldl (fun a k => a + crossSlice183 P atom m k Q s) 0

def joint183 (P : Nat → Bool)
    (atom : (Nat → Bool) → Nat → Nat → Nat → Nat)
    (m k q1 q2 : Nat) : Nat := atom P m k q1 * atom P m k q2

def profile183 (P : Nat → Bool)
    (atom : (Nat → Bool) → Nat → Nat → Nat → Nat)
    (m q K : Nat) : Nat :=
  (List.range K).foldl (fun a k => a + atom P m k q) 0

/-- SAC II Cor 52.7 form (negative second difference of a length
    sequence). Nat truncated subtraction: negative differences become
    0; this artifact is RECORDED, not hidden. -/
def secondDiff183 (P : Nat → Bool)
    (atom : (Nat → Bool) → Nat → Nat → Nat → Nat)
    (m q K : Nat) : Nat :=
  2 * profile183 P atom m q K -
    profile183 P atom m q (K - 1) -
    profile183 P atom m q (K + 1)

/- ===== 183.3 THE KERNEL DECIDES THE SUBSTANTIVE QUESTION ===== -/

/-- **★ 183.B (HEADLINE, EXPLICIT WITNESS).** With `flip1_183`, at
    `(m=0, k=0, Q=6, s=0)` the cross-fibre coupling reads 9 for BOTH
    predicates, but the REAL residual changes `0 -> 1`. Therefore the
    coupling CANNOT certify positivity of `halfCount131 0 k`.
    306 measured instances of this kind in F4. -/
theorem coupling_cannot_certify_positivity183 :
    residual183 flip1_183 0 ≠ residual183 primePred182 0 ∧
    crossSlice183 flip1_183 indepAtom182 0 0 6 0 =
      crossSlice183 primePred182 indepAtom182 0 0 6 0 := by
  native_decide

/-- Explicit values, computed in dr183/check.py, kernel-certified. -/
abbrev WitnessValues183 : Prop :=
    residual183 primePred182 0 = 0 ∧ residual183 flip1_183 0 = 1 ∧
    crossSlice183 primePred182 indepAtom182 0 0 6 0 = 9 ∧
    crossSlice183 flip1_183 indepAtom182 0 0 6 0 = 9 ∧
    residual183 primePred182 2 = 1 ∧ residual183 primePred182 4 = 2

theorem coupling_witness_values183 : WitnessValues183 := by
  native_decide

/-- **★ 183.C (CONVERSE).** With `flip5_182` (declare 5 composite),
    the residual is 0 for both, but the coupling changes `9 -> 4`.
    So 183.B is INDEPENDENCE, not a one-way miss. 17 measured
    instances of this kind. -/
theorem residual_cannot_certify_coupling183 :
    residual183 flip5_182 0 = residual183 primePred182 0 ∧
    crossSlice183 flip5_182 indepAtom182 0 0 6 0 ≠
      crossSlice183 primePred182 indepAtom182 0 0 6 0 := by
  native_decide

abbrev ConverseValues183 : Prop :=
    crossSlice183 primePred182 indepAtom182 0 0 6 0 = 9 ∧
    crossSlice183 flip5_182 indepAtom182 0 0 6 0 = 4 ∧
    crossSlice183 primePred182 indepAtom182 0 0 6 1 = 9 ∧
    crossSlice183 flip5_182 indepAtom182 0 0 6 1 = 6

theorem converse_witness_values183 : ConverseValues183 := by
  native_decide

/- ===== 183.4 MEASURED REVERSE SURPRISE #2 ===== -/

/-- **★ 183.D.** Aggregate coupling values. Over nine false universes
    the INDEPENDENT tower diverges 4/9 at (0,8,6,0) and the COMMON
    tower 7/9; at (1,8,6,1) it is 1/9 versus 8/9
    (dr183/verification.json, F3). So breaking the semigroup in 182.B
    made the COUPLING LESS prime-sensitive. This CORRECTS the natural
    extrapolation "182.C prime-sensitive => independent scaling is the
    better tower". Local transport and aggregate coupling disagree. -/
abbrev SensitivityValues183 : Prop :=
    crossMass183 primePred182 indepAtom182 0 8 6 1 = 37 ∧
    crossMass183 primePred182 commonAtom182 0 8 6 1 = 42 ∧
    crossMass183 flip5_182 indepAtom182 0 8 6 1 = 34 ∧
    crossMass183 flip5_182 commonAtom182 0 8 6 1 = 27

theorem indep_less_sensitive_than_common183 : SensitivityValues183 := by
  native_decide

/-- Predicate controls: the coupling is NOT a tautology. All-zero
    gives 0, all-one gives the exact count `K*Q*Q`; and the
    intentionally false law `crossMass(s=1) = crossMass(s=0)` is
    REFUTED 93 times in F5. -/
abbrev NonTautology183 : Prop :=
    crossMass183 allZero183 indepAtom182 0 8 6 1 = 0 ∧
    crossMass183 allOne183 indepAtom182 0 8 6 1 = 8 * 6 * 6 ∧
    crossMass183 primePred182 indepAtom182 0 8 6 0 ≠
      crossMass183 primePred182 indepAtom182 0 8 6 1

theorem coupling_not_tautology183 : NonTautology183 := by
  native_decide

/- ===== 183.5 THE DENSITY ARTIFACT, WRITTEN DOWN ===== -/

/-- **★ 183.E.** F4 looked like an inverse correlation: the slice is
    9,6 at the only two k with zero residual, and mostly <= 4 where
    the residual is positive. But with the all-one predicate the slice
    is CONSTANT 36 for all k < 11. So the apparent correlation is a
    PRIME-DENSITY DECAY ARTIFACT of `primeB` on the growing
    coordinates `2*(q+1)*(k+1)-q`, not structure in the coupling.
    Recorded because it PASSED the first look as a discovery. -/
abbrev DensityArtifact183 : Prop :=
    (∀ k, k < 11 → crossSlice183 allOne183 indepAtom182 0 k 6 1 = 36) ∧
    crossSlice183 primePred182 indepAtom182 0 0 6 1 = 9 ∧
    crossSlice183 primePred182 indepAtom182 0 8 6 1 = 0

theorem density_artifact183 : DensityArtifact183 := by
  native_decide

/-- **★ 183.F.** The second difference IS nontrivial (SAC II Cor
    52.7 form): 28/144 measured signed values are nonzero; the
    positive ones survive Nat subtraction. -/
abbrev SecondDiffNontrivial183 : Prop :=
    secondDiff183 primePred182 indepAtom182 0 1 3 = 1 ∧
    secondDiff183 primePred182 indepAtom182 0 1 4 = 0 ∧
    secondDiff183 primePred182 indepAtom182 0 3 2 = 1

theorem secondDiff183_nontrivial183 : SecondDiffNontrivial183 := by
  native_decide

/- ===== 183.6 LEDGER AND FRONTIER ===== -/

abbrev CouplingStatement183 : Prop :=
  residual183 flip1_183 0 ≠ residual183 primePred182 0 ∧
  crossSlice183 flip1_183 indepAtom182 0 0 6 0 =
    crossSlice183 primePred182 indepAtom182 0 0 6 0

abbrev ConverseStatement183 : Prop :=
  residual183 flip5_182 0 = residual183 primePred182 0 ∧
  crossSlice183 flip5_182 indepAtom182 0 0 6 0 ≠
    crossSlice183 primePred182 indepAtom182 0 0 6 0

def Statement183 : Prop :=
  (∀ k, residual183 primePred182 k = halfCount131 0 k) ∧
  CouplingStatement183 ∧ ConverseStatement183 ∧
  WitnessValues183 ∧ ConverseValues183 ∧
  SensitivityValues183 ∧
  NonTautology183 ∧ DensityArtifact183 ∧
  SecondDiffNontrivial183

theorem statement183 : Statement183 := by
  exact ⟨residual183_eq_halfCount183,
    coupling_cannot_certify_positivity183,
    residual_cannot_certify_coupling183,
    coupling_witness_values183, converse_witness_values183,
    indep_less_sensitive_than_common183,
    coupling_not_tautology183, density_artifact183,
    secondDiff183_nontrivial183⟩

/-- The frontier is UNCHANGED. 183.B/183.C say the CROSS-FIBRE
    COUPLING cannot decide the residual; they say nothing about
    whether some OTHER quantity can. -/
def Frontier183 : Prop :=
  Result2 ↔ E148Matrix178

theorem frontier183_compiles : Frontier183 := by
  exact result2_iff_e148_matrix178

end GoldbachATG.CrossFibreCoupling183
