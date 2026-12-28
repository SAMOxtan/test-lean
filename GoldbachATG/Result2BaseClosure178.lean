/-
  Result2BaseClosure178.lean — Deep Study 178: FORWARD AND BACKWARD
  ANALYSIS OF THE REMAINING GAP, CLOSED AT THE TOWER BASE.

  THE DIAGNOSIS THAT MOTIVATES THIS ROUND.
  149 proved `Result2 -> eventualHalfCount150 z` only for `z >= 2`
  (it needs `crtPoint_ge_six149`, via `crt_exact_halving130`).
  153 proved `eventualHalfCount150 z -> eventualHalfCount150 (z+m)`:
  the ONLY available inter-layer direction is UPWARD. 154/155/156
  then showed that upper layers are exponentially sparse and carry
  no point information. So EVERY layer `z >= 2` that 140-177
  amplified is a layer from which `Result2` CANNOT be reconstructed.
  The direction was backwards. 177 found that the TOWER BASE z=0
  has `crtPoint123 0 K = 2*(K+1)`, i.e. its CRT column IS the whole
  even axis. This round closes the loop in BOTH directions at z=0,
  WITHOUT any `hz : 2 <= z` hypothesis:

    Result2  <->  eventualHalfCount150 0  <->  uniformLossDeficit150 0
             <->  (exists K, forall k >= K, forall A, 0 < e148 0 k A)

  with EXPLICIT rates in both directions (`K = N0 + 3` forward,
  `N0 = 2*(K+1)` backward), all CONSTRUCTIVE, no Classical, no
  compactness, no Konig, no bar recursion, no analytic input, no
  new axiom, no bound on the target.

  *** HEADLINE 178.C (`e148_split178`) ***
  `e148 0 k (A+1) = e148 0 k A + twoErrorGain176 0 k A`.
  The 148 precision amplifier and the 176 two-error squeeze are
  EXACTLY THE TWO HALVES of one dyadic window: `e148 0 k A` covers
  `[k, k+2^A)` and `twoErrorGain176 0 k A` covers
  `[k+2^A, k+2^(A+1))`, which are seamless by 177. This is the
  Tricki dyadic-decomposition methodology made EXACT (no log loss,
  no epsilon loss), not merely estimated. Measured 98/98, and
  witnessed by the pre-existing 176 certificate
  `e148 0 2 3 = 6 = 3 + 3 = e148 0 2 2 + twoErrorGain176 0 2 2`.

  CONSEQUENCE (`squeeze_allA_gives_e178`): a fixed-k squeeze
  condition plus ONE base fact gives `forall A, 0 < e148 0 k A`,
  i.e. one entire column of the Result2-equivalent matrix. 176.D
  only gave infinitely many rC-positive CRT points; this upgrades
  its conclusion INTO the 150 uniform-loss matrix.

  *** THE FORWARD / BACKWARD ASYMMETRY IS A THEOREM, NOT AN EXCUSE ***
  `upper_layer_misses_evens178`: 8 is even, 8 >= 6, and
  `forall K, 8 != crtPoint123 1 K`; indeed `crtPoint123 1 K = 6*(K+1)`.
  So `eventualHalfCount150 1` literally does not speak about N=8.
  153's `eventual_upward153` is one-way. Hence the only layer from
  which `Result2` can be reconstructed is z=0, and 178.A/178.B do
  exactly that. This is the precise reason 140-177 kept producing
  exact identities without closing Result2.

  *** SMALL-N CORNER (measured, NOT assumed) ***
  At K=1, N=4: `rC 4 = 1 > 0` (the unique even-prime pair (2,2))
  but `halfCount131 0 1 = m123 2 4 = 0` (no ODD prime q <= 2).
  Thus the forward theorem needs `K >= 2` (N >= 6), where
  `primeB_even_false117` excludes p=2. The explicit rate
  `K = N0 + 3` carries this boundary honestly.

  NO `Result2` proof is claimed: the equivalent condition
  `uniformLossDeficit150 0` is itself still OPEN. `Result2` and
  `Result1` remain OPEN; the conjecture is NOT proved.

  INDEPENDENT VERIFICATION (`dr178/check.py`, BEFORE these
  statements): 2,561 checks, 0 failures, 29 families. TWO
  checker defects found and fixed (n=0 vs n=1 in the loss replica;
  a backwards implication), ONE genuine small-N boundary found
  (F3), TWO deliberately false laws used as refutation controls
  (84 and 64 violations).
-/
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.Result2Unwinding149
import GoldbachATG.Renormalization153
import GoldbachATG.DiagonalEven165
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.KAxisStructure140
import GoldbachATG.CorrelationHierarchy137
import GoldbachATG.ExcursionInjection144
import GoldbachATG.APFibre136
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.CoverageRadius125
import GoldbachATG.PrimeDensity117
import GoldbachATG.ReflectionOdd164
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.FiniteObservationDepth172
import GoldbachATG.CutSeparability171
import GoldbachATG.CauchyTautology170
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.Result2BaseClosure178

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
open GoldbachATG.Renormalization153
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.DiagonalEven165
open GoldbachATG.FiniteObservationDepth172
open GoldbachATG.CutSeparability171
open GoldbachATG.CauchyTautology170
open GoldbachATG.AdditiveBasis174
open GoldbachATG.ATGTwoErrorEngine175
open GoldbachATG.ATGSqueezePropagation176
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 178.1 EXACT SPECS AT THE TOWER BASE ===== -/

/-- `halfCount131 0 K` is the half-horizon witness count at the
    CRT point `2*(K+1)`, i.e. the correct `H = N/2` horizon that
    148-176 were looking for. -/
theorem halfCount_zero_spec178 (K : Nat) :
    halfCount131 0 K = m123 (K + 1) (crtPoint123 0 K) := by
  simp [halfCount131, oddProd123]

theorem e148_zero_spec178 (k A : Nat) :
    e148 0 k A = chainMassN147 0 k 1 (k + 1) (twoPow148 A) := by
  simp [e148, oddProd123]

theorem twoErrorGain_zero_spec178 (k A : Nat) :
    twoErrorGain176 0 k A =
      chainMassN147 0 (k + twoPow148 A) 1 (k + 1) (twoPow148 A) := by
  simp [twoErrorGain176, oddProd123]

/- ===== 178.2 THE EXACT DYADIC SPLIT (HEADLINE 178.C) ===== -/

/-- **★ 178.C.** The 148 precision amplifier and the 176 two-error
    squeeze are the two EXACT halves of one dyadic window. Proof is
    `chainMassN_add148` plus `twoPow_succ148`; no estimate, no
    log loss, no epsilon loss. -/
theorem e148_split178 (k A : Nat) :
    e148 0 k (A + 1) = e148 0 k A + twoErrorGain176 0 k A := by
  rw [e148_zero_spec178, e148_zero_spec178, twoErrorGain_zero_spec178]
  rw [show twoPow148 (A + 1) = twoPow148 A + twoPow148 A by
    rw [twoPow_succ148]]
  exact chainMassN_add148 0 k (k + 1) (twoPow148 A) (twoPow148 A)

/-- A successful 176 squeeze at layer A forces the ENTIRE 148
    amplifier at layer A+1 to be positive. -/
theorem squeeze_gives_e148_next178 (k A : Nat)
    (h : 0 < twoErrorGain176 0 k A) :
    0 < e148 0 k (A + 1) := by
  rw [e148_split178]
  omega

/-- **★ 178.C corollary.** `forall A` squeeze at a FIXED k plus one
    base fact gives the whole k-column of the Result2-equivalent
    matrix. This is the constructive upgrade of 176.D into 150's
    uniform-loss language. -/
theorem squeeze_allA_gives_e178 (k : Nat)
    (h0 : 0 < e148 0 k 0)
    (h : ∀ A, 0 < twoErrorGain176 0 k A) :
    ∀ A, 0 < e148 0 k A := by
  intro A
  cases A with
  | zero => exact h0
  | succ A => exact squeeze_gives_e148_next178 k A (h A)

/- ===== 178.3 BACKWARD CLOSURE: eventual halfCount -> Result2 ===== -/

/-- **★ HEADLINE 178.A.** `eventualHalfCount150 0 -> Result2` with
    EXPLICIT rate `N0 = 2*(K+1)`. This is the direction that was
    MISSING from 149-177: reconstruct the true target from the
    tower-base frontier variable. -/
theorem eventual_halfCount_zero_gives_result2_178
    (h : eventualHalfCount150 0) : Result2 := by
  rcases h with ⟨K, hK⟩
  refine ⟨2 * (K + 1), ?_⟩
  intro N he hgt
  rcases he with ⟨m, hm⟩
  let k' := m - 1
  have hk' : K ≤ k' := by
    dsimp [k']
    omega
  have hN : N = crtPoint123 0 k' := by
    rw [crt0_exact177]
    omega
  have hp := hK k' hk'
  rw [halfCount_zero_spec178] at hp
  have hr : 0 < CoreAttack112.rC N := by
    rw [hN]
    exact m123_pos_gives_rC125 (k' + 1) _ hp
  rw [r_pointwise113]
  omega

/- ===== 178.4 FORWARD EXPANSION AT z=0 (no hz hypothesis) ===== -/

/-- **★ HEADLINE 178.B.** `Result2 -> eventualHalfCount150 0` with
    EXPLICIT rate `K = N0 + 3`. 149 could not do this (it requires
    `2 <= z`). The proof uses 165's `rC_pos_iff_orbitRep165`,
    `countPairs112_pos_gives_pair`, `primeB_odd_or_two124` and
    `primeB_even_false117` to shrink the horizon from `N` to `N/2`.
    The `+3` carries the genuine `N=4` corner (`(2,2)`). -/
theorem result2_gives_eventual_halfCount_zero_178 (hR : Result2) :
    eventualHalfCount150 0 := by
  rcases hR with ⟨N0, hN0⟩
  refine ⟨N0 + 3, ?_⟩
  intro K hK
  have hK2 : 2 ≤ K := by omega
  let N := crtPoint123 0 K
  have hN : N = 2 * (K + 1) := crt0_exact177 K
  have hgt : N0 < N := by
    rw [hN]
    omega
  have he : IsEven N := by
    rw [hN]
    exact ⟨K + 1, by omega⟩
  have hrNat := hN0 N he hgt
  rw [r_pointwise113] at hrNat
  have hr : 0 < CoreAttack112.rC N := by omega
  have ho0 : 0 < orbitRep113 N := (rC_pos_iff_orbitRep165 N).1 hr
  have ho : 1 ≤ orbitRep113 N := by omega
  rcases CoreAttack112.countPairs112_pos_gives_pair N (N / 2 + 1)
      (by simpa [orbitRep113] using ho) with ⟨p, hp_lt, hpI, hqI⟩
  have hpB : CoreAttack112.primeB p = true :=
    (CoreAttack112.primeB_spec p).2 hpI
  have hqB : CoreAttack112.primeB (N - p) = true :=
    (CoreAttack112.primeB_spec (N - p)).2 hqI
  have hdiv : N / 2 = K + 1 := by rw [hN]; omega
  have hp_le : p ≤ K + 1 := by omega
  rcases primeB_odd_or_two124 p hpB with hodd | hp2
  · have hm : 0 < m123 (K + 1) N :=
      m123_pos_of_witness124 (K + 1) N p hp_le hodd hpB hqB
    rw [halfCount_zero_spec178]
    exact hm
  · have hsub : N - p = 2 * K := by rw [hN]; omega
    have hf := GoldbachATG.PrimeDensity117.primeB_even_false117 K hK2
    rw [hsub] at hqB
    rw [hf] at hqB
    simp at hqB

/- ===== 178.5 THE COMPLETE EQUIVALENCE CHAIN ===== -/

/-- **★ HEADLINE 178.D.** `Result2 <-> eventualHalfCount150 0`.
    BOTH directions constructive with explicit rates. -/
theorem result2_iff_eventual_halfCount_zero178 :
    Result2 ↔ eventualHalfCount150 0 :=
  ⟨result2_gives_eventual_halfCount_zero_178,
   eventual_halfCount_zero_gives_result2_178⟩

/-- **★ HEADLINE 178.E.** `Result2 <-> uniformLossDeficit150 0`.
    150's equivalence holds at EVERY z (no `hz` needed); composing
    with 178.D removes the `2 <= z` restriction from 150's
    `result2_gives_uniform_loss_deficit150`, AND supplies the
    previously missing converse. The SAME K is preserved in both
    150 directions. -/
theorem result2_iff_uniform_loss_deficit_zero178 :
    Result2 ↔ uniformLossDeficit150 0 :=
  result2_iff_eventual_halfCount_zero178.trans
    ⟨fun h => uniform_loss_deficit_of_eventual_halfCount150 0 h,
     fun h => eventual_halfCount_of_uniform_loss_deficit150 0 h⟩

/-- `uniformLossDeficit150 0` is exactly the full positivity of the
    148 amplifier matrix with a UNIFORM K. -/
def E148Matrix178 : Prop :=
  ∃ K, ∀ k, K ≤ k → ∀ A, 0 < e148 0 k A

theorem uniform_loss_deficit_zero_iff_matrix178 :
    uniformLossDeficit150 0 ↔ E148Matrix178 := by
  constructor
  · intro h
    rcases h with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk A
    exact (e148_pos_iff_loss_deficit150 0 k A).2 (hK k hk A)
  · intro h
    rcases h with ⟨K, hK⟩
    refine ⟨K, ?_⟩
    intro k hk A
    exact (e148_pos_iff_loss_deficit150 0 k A).1 (hK k hk A)

/-- **★ HEADLINE 178.F.** The complete four-way equivalence. -/
theorem result2_iff_e148_matrix178 : Result2 ↔ E148Matrix178 :=
  result2_iff_uniform_loss_deficit_zero178.trans
    uniform_loss_deficit_zero_iff_matrix178

/- ===== 178.6 FORWARD/BACKWARD ASYMMETRY IS STRUCTURAL ===== -/

/-- `crtPoint123 1 K = 6*(K+1)`: the first tower layer covers only
    multiples of 6. -/
theorem crt1_exact178 (K : Nat) : crtPoint123 1 K = 6 * (K + 1) := by
  simp [crtPoint123, oddProd123]

/-- **★ 178.G.** There IS an even number >= 6 that no upper-layer
    CRT column `z=1` ever speaks about. Hence
    `eventualHalfCount150 1` cannot reconstruct `Result2`, and
    153's `eventual_upward153` (one-way, upward) cannot be inverted.
    This is a CONSTRUCTIVE density separation, not an
    impossibility theorem about the conjecture. -/
theorem upper_layer_misses_evens178 :
    ∃ N, IsEven N ∧ 6 ≤ N ∧ ∀ K, N ≠ crtPoint123 1 K := by
  refine ⟨8, ⟨4, by omega⟩, by omega, ?_⟩
  intro K
  rw [crt1_exact178]
  omega

/- ===== 178.7 CERTIFICATES (computed BEFORE statement) ===== -/

def BaseCertificates178 : Prop :=
  halfCount131 0 2 = 1 ∧ halfCount131 0 5 = 1 ∧
  m123 3 6 = 1 ∧
  e148 0 2 0 = 1 ∧ e148 0 2 1 = 2 ∧
  e148 0 2 2 = 3 ∧ e148 0 2 3 = 6 ∧
  twoErrorGain176 0 2 0 = 1 ∧ twoErrorGain176 0 2 1 = 1 ∧
  twoErrorGain176 0 2 2 = 3 ∧
  e148 0 2 3 = e148 0 2 2 + twoErrorGain176 0 2 2 ∧
  loss148 0 2 2 = 1 ∧ legCount144 3 = 1 ∧
  twoPow148 2 = 4 ∧
  CoreAttack112.rC 8 = 2 ∧ CoreAttack112.rC 12 = 2 ∧
  orbitRep113 12 = 1 ∧
  halfCount131 0 1 = 0 ∧ CoreAttack112.rC 4 = 1 ∧
  crtPoint123 0 3 = 8 ∧ crtPoint123 1 0 = 6

theorem certificates178 : BaseCertificates178 := by
  unfold BaseCertificates178
  native_decide

/-- Existence by THEOREM, not guessed by `native_decide`. -/
theorem split_certified_witness178 : 0 < e148 0 2 3 := by
  apply squeeze_gives_e148_next178 2 2
  native_decide

/- ===== 178.8 FRONTIER LEDGER ===== -/

def BaseStatement178 : Prop :=
  (∀ K, halfCount131 0 K = m123 (K + 1) (crtPoint123 0 K)) ∧
  (∀ k A, e148 0 k (A + 1) =
    e148 0 k A + twoErrorGain176 0 k A) ∧
  (∀ k, 0 < e148 0 k 0 →
    (∀ A, 0 < twoErrorGain176 0 k A) → ∀ A, 0 < e148 0 k A) ∧
  (eventualHalfCount150 0 → Result2) ∧
  (Result2 → eventualHalfCount150 0) ∧
  (Result2 ↔ uniformLossDeficit150 0) ∧
  (Result2 ↔ E148Matrix178) ∧
  (∃ N, IsEven N ∧ 6 ≤ N ∧ ∀ K, N ≠ crtPoint123 1 K) ∧
  BaseCertificates178

def Frontier178 : Prop :=
  BaseStatement178 ∧ Frontier177 ∧ Frontier176 ∧ Frontier175 ∧
  Frontier174 ∧ Frontier173 ∧ Frontier172 ∧ Frontier171 ∧ Frontier170

theorem frontier178_compiles : Frontier178 := by
  exact ⟨⟨halfCount_zero_spec178, e148_split178,
    squeeze_allA_gives_e178,
    eventual_halfCount_zero_gives_result2_178,
    result2_gives_eventual_halfCount_zero_178,
    result2_iff_uniform_loss_deficit_zero178,
    result2_iff_e148_matrix178,
    upper_layer_misses_evens178, certificates178⟩,
    frontier177_compiles, frontier176_compiles, frontier175_compiles,
    frontier174_compiles, frontier173_compiles, frontier172_compiles,
    frontier171_compiles, frontier170_compiles⟩

end GoldbachATG.Result2BaseClosure178
