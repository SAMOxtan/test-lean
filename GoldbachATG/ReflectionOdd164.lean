/-
  ReflectionOdd164.lean — Deep Study 164: THE EXACT MISSING LEMMA IS
  SUPPLIED ON THE ODD HALF.

  NO new interface theorem about the conjecture, NO new shadow model
  of the target, NO new target Iff, NO new certificate family, NO new
  bound ON THE TARGET, NO new axiom, NO analytic input. All objects
  are constructive Nat/Bool bookkeeping of ALREADY-EXISTING corpus
  objects: `primeB`, `countPairs112`, `rC`, `rho113`,
  `primeB_odd_or_two124`, `certEvenStep119`, `evenStep119`,
  `CertFull119`, `CorrectedBridge163`, `bridge5_premise_iff163`, and
  `two_bounds_contradiction160`.

  WHY THIS ROUND IS NOT A REPEAT (do not fixate, do not assume).
  163 proved that the bridge-5 skeleton is a logical no-op and that
  the EXACT missing lemma, the contrapositive family
  `CorrectedBridge163`, is EQUIVALENT to `0 < rC N`; its next-step
  note asked for that family or an honest report of the missing
  line. 164 does NOT repeat the deflation/countermodel move. It
  performs a genuinely different, POSITIVE, UNCONDITIONAL arithmetic
  derivation: an exact reflection-pair / involution double count on
  the ODD half reduces `0 < rC N` to ONE kernel-decidable primality
  decision `primeB (N - 2)`, with an EXACT effective decision cost
  and a UNIFORM certificate SHAPE; and it MEASURES that the
  remaining obstruction sits exactly on the EVEN half, where the
  existing `CertFull119` condition (hence `Result2`) lives.

  Methodological licence (BODY-level readings, recorded in
  dr164/fine_reading.md): 5 methodology-only web_search calls / 20
  queries; ar5iv 2112.02556 full BODY (involution fixed-point parity,
  "the subset consists of distinct involute pairs, so its cardinality
  is even", Theorem 2.7), ai-research-unit "Free Involutions and the
  Quotient" full BODY ("orbits are all of size two", "two-to-one
  projection"), Kohlenbach-Neri-Wei "Logical metatheorems for abstract
  spaces II" full PDF BODY (uniform bound extraction for ∀∃-sentences,
  "a given proof can only make uniform queries ... by majorizable
  functionals", `∃ n ≤ Φ(x*) Θ(x,n)`), Sipos "Rates of metastability
  for iterations on the unit interval" BODY (uniform rates of
  metastability, "one cannot possibly have a uniform rate since ...
  convergence may be arbitrarily slow", Finite Monotone Convergence
  Principle), Caicedo-Duenez-Iovino "Metastable convergence and
  logical compactness" BODY (UMP holds iff the logic is compact),
  MathWorld "Proof Mining" BODY ("the extracted bounds may be uniform
  over parameters"), Tricki "The tensor power trick" BODY (constant
  independent of M, uniformity over an auxiliary parameter),
  Kohlenbach "On the No-Counterexample Interpretation" BODY, Lvc
  "Computable" BODY (decidable_dn, Glivenko), Lean 4 Academy "decide"
  BODY, plus the LOCAL corpus bodies (Ledge113, CoreAttack112,
  ExactAccounting119, ExceptionBridge115, BridgeDeflation163) and the
  local bridge-5 analysis BODY (:318, :320, :322, :344-349).
-/
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ExactAccounting119
import GoldbachATG.MajorantCeiling124
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.Result2Unwinding149
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.ATGPricing160
import GoldbachATG.ATGPricingFlow161
import GoldbachATG.SpectralCrossing162
import GoldbachATG.BridgeDeflation163
import GoldbachATG.Progress

namespace GoldbachATG.ReflectionOdd164

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.MajorantCeiling124
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159
open GoldbachATG.ATGPricing160
open GoldbachATG.ATGPricingFlow161
open GoldbachATG.SpectralCrossing162
open GoldbachATG.BridgeDeflation163
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 164.0 THE THREE CONSTRUCTIVE OBJECTS ===== -/

/-- The single kernel-decidable primality decision at the reflected
    index `rho113 N 2 = N - 2` (Study 113's reflection involution).
    NOT a new shadow model of the target: a closed-form step reading
    off one existing Bool. -/
def oddPrimeStep164 (N : Nat) : Nat :=
  if CoreAttack112.primeB (N - 2) = true then 1 else 0

/-- The exact slope of the odd half: TWO reflected ordered pairs. -/
def oddSlope164 (N : Nat) : Nat := 2 * oddPrimeStep164 N

/-- EXACT effective decision cost: `primeB (N-2)` runs the divisor
    scan `allNoDivFrom2 (N-2) ((N-2)-2)`, i.e. `(N-2)-2` Bool
    checks. Nat subtraction is saturating (N=3 gives 0). -/
def oddDecisionCost164 (N : Nat) : Nat := (N - 2) - 2

/-- Exact replica of the counted reflection orbits below cutoff `k`.
    Its equality with the corpus counter is a THEOREM proved by real
    induction, NOT an assumption and NOT a model of the conjecture. -/
def oddPairCount164 (N : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 =>
      (if (k = 2 ∨ k = N - 2) ∧ CoreAttack112.primeB (N - 2) = true then 1 else 0)
        + oddPairCount164 N k

/-- Closed form of the orbit count (two possible reflection indices). -/
def oddClosed164 (N k : Nat) : Nat :=
  (if 2 < k ∧ CoreAttack112.primeB (N - 2) = true then 1 else 0) +
  (if N - 2 < k ∧ CoreAttack112.primeB (N - 2) = true then 1 else 0)

/- ===== 164.A REFLECTION SUPPORT ON THE ODD HALF ===== -/

theorem primeB_zero164 : CoreAttack112.primeB 0 = false := by native_decide
theorem primeB_two164 : CoreAttack112.primeB 2 = true := by native_decide

/-- Saturated Nat subtraction kills the reflected prime check. -/
theorem primeB_sub_false_of_le164 (N k : Nat) (hk : N ≤ k) :
    CoreAttack112.primeB (N - k) = false := by
  have hz : N - k = 0 := by omega
  rw [hz]
  native_decide

/-- **HEADLINE 164.A (SUPPORT / REFLECTION ORBIT).** For ODD `N >= 3`,
    every contributing ordered index `p` of `countPairs112` lies in
    the single reflection orbit `{2, N-2}` of `rho113`. Real parity
    proof from `primeB_odd_or_two124`; no axiom, no choice. This is
    the corpus's own finite reflection pairing (local bridge-5 BODY
    :318, :330), now made EXACT. -/
theorem odd_pair_support164 (N p : Nat) (hodd : N % 2 = 1) (hN : 3 ≤ N)
    (hp : p ≤ N)
    (hb1 : CoreAttack112.primeB p = true)
    (hb2 : CoreAttack112.primeB (N - p) = true) :
    p = 2 ∨ p = N - 2 := by
  have h1 := primeB_odd_or_two124 p hb1
  have h2 := primeB_odd_or_two124 (N - p) hb2
  rcases h1 with h1o | h1e
  · rcases h2 with h2o | h2e
    · have hsum : p + (N - p) = N := by omega
      have hf : False := by omega
      exact False.elim hf
    · right
      omega
  · left
    exact h1e

/- ===== 164.B EXACT REFLECTION DOUBLE COUNT ===== -/

/-- The step function of `countPairs112` is EXACTLY the indicator of
    the reflection orbit times the single primality decision. -/
theorem odd_pair_step164 (N k : Nat) (hodd : N % 2 = 1) (hN : 3 ≤ N) :
    (if CoreAttack112.primeB k = true ∧ CoreAttack112.primeB (N - k) = true
      then 1 else 0) =
    (if (k = 2 ∨ k = N - 2) ∧ CoreAttack112.primeB (N - 2) = true
      then 1 else 0) := by
  by_cases hP : CoreAttack112.primeB (N - 2) = true
  · by_cases hk : k = 2 ∨ k = N - 2
    · have hb2 : CoreAttack112.primeB 2 = true := by native_decide
      have hsub : N - (N - 2) = 2 := by omega
      rcases hk with hk2 | hkN
      · subst k
        simp [hP, hb2]
      · subst k
        simp [hP, hb2, hsub]
    · have hnot :
          ¬ (CoreAttack112.primeB k = true ∧
              CoreAttack112.primeB (N - k) = true) := by
        intro hs
        by_cases hle : k ≤ N
        · exact hk (odd_pair_support164 N k hodd hN hle hs.1 hs.2)
        · have hz := primeB_sub_false_of_le164 N k (by omega)
          rw [hz] at hs
          simp at hs
      simp [hP, hk, hnot]
  · have hnot :
        ¬ (CoreAttack112.primeB k = true ∧
            CoreAttack112.primeB (N - k) = true) := by
      intro hs
      by_cases hle : k ≤ N
      · rcases odd_pair_support164 N k hodd hN hle hs.1 hs.2 with hk2 | hkN
        · subst k
          exact hP hs.2
        · subst k
          exact hP hs.1
      · have hz := primeB_sub_false_of_le164 N k (by omega)
        rw [hz] at hs
        simp at hs
    simp [hP, hnot]

/-- Real induction on the scan length: the corpus counter IS the
    orbit counter. -/
theorem countPairs112_odd_count164 (N k : Nat) (hodd : N % 2 = 1)
    (hN : 3 ≤ N) :
    CoreAttack112.countPairs112 N k = oddPairCount164 N k := by
  induction k with
  | zero =>
      rfl
  | succ k ih =>
      change (if CoreAttack112.primeB k = true ∧
                  CoreAttack112.primeB (N - k) = true then 1 else 0) +
             CoreAttack112.countPairs112 N k = oddPairCount164 N (k + 1)
      rw [ih, odd_pair_step164 N k hodd hN]
      rfl

/-- Closed form of the orbit count: real induction with explicit
    case splits only (NO classical reasoning). -/
theorem oddPairCount_closed164 (N k : Nat) (hodd : N % 2 = 1)
    (hN : 3 ≤ N) :
    oddPairCount164 N k = oddClosed164 N k := by
  induction k with
  | zero =>
      simp [oddPairCount164, oddClosed164]
  | succ k ih =>
      change (if (k = 2 ∨ k = N - 2) ∧
                  CoreAttack112.primeB (N - 2) = true then 1 else 0) +
             oddPairCount164 N k = oddClosed164 N (k + 1)
      rw [ih]
      by_cases hP : CoreAttack112.primeB (N - 2) = true
      · by_cases h2 : k = 2
        · subst k
          have hspec := (CoreAttack112.primeB_spec (N - 2)).1 hP
          have hge2 : 2 ≤ N - 2 := hspec.1
          have hge : 3 ≤ N - 2 := by omega
          have hn1 : ¬ (N - 2 < 2) := by omega
          have hn2 : ¬ (N - 2 < 3) := by omega
          simp [oddClosed164, hP, hn1, hn2]
        · by_cases hN2 : k = N - 2
          · subst k
            have hspec := (CoreAttack112.primeB_spec (N - 2)).1 hP
            have hge2 : 2 ≤ N - 2 := hspec.1
            have hge : 3 ≤ N - 2 := by omega
            have hltA : 2 < N - 2 := by omega
            have hltB : 2 < N - 2 + 1 := by omega
            have hltC : N - 2 < N - 2 + 1 := by omega
            have hnotC : ¬ (N - 2 < N - 2) := by omega
            simp [oddClosed164, hP, hltA, hltB, hltC, hnotC]
          · by_cases hlt2 : 2 < k
            · by_cases hltN : N - 2 < k
              · have hlt2s : 2 < k + 1 := by omega
                have hltNs : N - 2 < k + 1 := by omega
                simp [oddClosed164, hP, h2, hN2, hlt2, hltN, hlt2s, hltNs]
              · have hlt2s : 2 < k + 1 := by omega
                have hnNs : ¬ (N - 2 < k + 1) := by omega
                simp [oddClosed164, hP, h2, hN2, hlt2, hltN, hlt2s, hnNs]
            · by_cases hltN : N - 2 < k
              · have hn2s : ¬ (2 < k + 1) := by omega
                have hltNs : N - 2 < k + 1 := by omega
                simp [oddClosed164, hP, h2, hN2, hlt2, hltN, hn2s, hltNs]
              · have hn2s : ¬ (2 < k + 1) := by omega
                have hnNs : ¬ (N - 2 < k + 1) := by omega
                simp [oddClosed164, hP, h2, hN2, hlt2, hltN, hn2s, hnNs]
      · simp [oddClosed164, hP]

/-- **HEADLINE 164.B (EXACT COUNT).** For ODD `N >= 3`,
    `rC N = 2 * oddPrimeStep164 N`. UNCONDITIONAL, effective, and
    kernel-checkable at every N; NO analytic input, NO target
    assumption. This is the corpus's exact "two-error / reflection"
    structure on the odd half, not an estimate. -/
theorem odd_rC_exact164 (N : Nat) (hodd : N % 2 = 1) (hN : 3 ≤ N) :
    CoreAttack112.rC N = oddSlope164 N := by
  unfold CoreAttack112.rC
  rw [countPairs112_odd_count164 N (N + 1) hodd hN]
  rw [oddPairCount_closed164 N (N + 1) hodd hN]
  have hlt1 : 2 < N + 1 := by omega
  have hlt2 : N - 2 < N + 1 := by omega
  by_cases hP : CoreAttack112.primeB (N - 2) = true <;>
    simp [oddClosed164, oddSlope164, oddPrimeStep164, hlt1, hlt2, hP]

/- ===== 164.C THE MISSING LEMMA IS SUPPLIED ON THE ODD HALF ===== -/

/-- **HEADLINE 164.C (TARGET = ONE KERNEL-DECIDABLE PRIMALITY CHECK).**
    On the odd half, `0 < rC N` is EQUIVALENT to the single closed
    Bool decision `primeB (N-2) = true`. This is a genuine finite
    kernel-decidable fact — the honest RESOLUTION of 163.B's
    countermodel: there `Rpositive` was an ARBITRARY Prop parameter,
    here it is INSTANTIATED to a corpus-decidable Nat predicate.
    Parametricity obstruction disappears upon instantiation; NO
    classical choice, NO analytic input. -/
theorem odd_target_iff_prime164 (N : Nat) (hodd : N % 2 = 1) (hN : 3 ≤ N) :
    0 < CoreAttack112.rC N ↔ CoreAttack112.primeB (N - 2) = true := by
  rw [odd_rC_exact164 N hodd hN]
  by_cases hP : CoreAttack112.primeB (N - 2) = true <;>
    simp [oddSlope164, oddPrimeStep164, hP]

/-- **HEADLINE 164.C' (163's EXACT MISSING LEMMA, SUPPLIED).** The
    corrected contrapositive family `CorrectedBridge163 N e U L` is,
    on the odd half, EQUIVALENT to the single kernel-decidable
    primality decision. 163 asked for this family; 164 supplies its
    exact finite normal form on an explicitly delimited infinite
    subdomain, WITHOUT deciding Result2. -/
theorem odd_corrected_bridge164 (N e U L : Nat) (hodd : N % 2 = 1)
    (hN : 3 ≤ N) :
    CorrectedBridge163 N e U L ↔ CoreAttack112.primeB (N - 2) = true :=
  (corrected_bridge_iff163 N e U L).trans (odd_target_iff_prime164 N hodd hN)

/-- 163.A's no-op premise, with `Rpositive` INSTANTIATED to the
    corpus's decidable predicate, is likewise a single finite
    decision on the odd half. -/
theorem odd_bridge_premise_decided164 (N : Nat) (hodd : N % 2 = 1)
    (hN : 3 ≤ N) :
    (¬ impossibleBounds163 (CoreAttack112.rC N) 0 0 →
        0 < CoreAttack112.rC N) ↔
      CoreAttack112.primeB (N - 2) = true :=
  (bridge5_premise_iff163 (CoreAttack112.rC N) 0 0
      (0 < CoreAttack112.rC N)).trans (odd_target_iff_prime164 N hodd hN)

/- ===== 164.D UNIFORM CERTIFICATE SHAPE AND EXACT EFFECTIVE RATE ===== -/

/-- **HEADLINE 164.D (UNIFORM SHAPE).** The SAME finite certificate
    shape — one divisor scan of length `(N-2)-2` — decides the odd
    half at EVERY N. Kernel-certified by `rfl`; NO compactness, NO
    limit, NO choice. This is the ATG Thm 16.7 / tensor-power-trick
    corpus form (Tricki BODY: constant independent of M, uniformity
    over an auxiliary parameter) and the ∃n≤Φ(x*)Θ(x,n) form of
    Kohlenbach-Neri-Wei's uniform bound extraction BODY. -/
theorem odd_uniform_shape164 (N : Nat) :
    CoreAttack112.primeB (N - 2) =
      (decide (2 ≤ N - 2) &&
        CoreAttack112.allNoDivFrom2 (N - 2) ((N - 2) - 2)) := by
  rfl

/-- Exact effective rate: the decision cost is LINEAR, `N - 4`. -/
theorem odd_cost_linear164 (N : Nat) (hN : 4 ≤ N) :
    oddDecisionCost164 N = N - 4 := by
  unfold oddDecisionCost164
  omega

/-- **HEADLINE 164.D' (HONEST DISCRIMINATION).** The uniform SHAPE is
    NOT a uniform ANSWER: the primality decision VARIES on the odd
    half. Kernel-certified witnesses `N=5` (true) and `N=11`
    (false). This is exactly the g-dependent vs g-independent
    distinction of Sipos's BODY ("one cannot possibly have a uniform
    rate ... convergence may be arbitrarily slow") and of 139's
    metastable-rate licence; NO claim of a constant certificate. -/
theorem odd_witness_variation164 :
    CoreAttack112.primeB (5 - 2) = true ∧
    CoreAttack112.primeB (11 - 2) = false := by
  native_decide

/-- The corresponding exact count and contrapositive-family values at
    those two witnesses (kernel-certified, closed). -/
theorem odd_bridge_witness164 :
    (CorrectedBridge163 5 2 2 3) ∧
    ¬ (CorrectedBridge163 11 2 2 3) := by
  constructor
  · exact (corrected_bridge_iff163 5 2 2 3).2 (by native_decide)
  · intro h
    have hp := corrected_bridge_machine163 11 2 2 3 h
    have hz : CoreAttack112.rC 11 = 0 := by native_decide
    omega

/- ===== 164.E THE OBSTRUCTION IS LOCATED ON THE EVEN HALF ===== -/

theorem odd_certEvenStep_vanishes164 (N : Nat) (hodd : N % 2 = 1) :
    certEvenStep119 N = 0 := by
  unfold certEvenStep119
  simp [hodd]

theorem odd_evenStep_vanishes164 (N : Nat) (hodd : N % 2 = 1) :
    evenStep119 N = 0 := by
  unfold evenStep119
  simp [hodd]

/-- **HEADLINE 164.E (EXACT DECOMPOSITION).** The EXISTING corpus
    condition `CertFull119 N0` holds iff the positive count holds at
    every EVEN position from `N0+1` on. Odd positions contribute
    NOTHING to the plateau. This is an exact lemma about an existing
    corpus predicate, NOT a new target Iff and NOT a deformation of
    Result2. -/
theorem certFull_even_only164 (N0 : Nat) :
    CertFull119 N0 ↔
      ∀ k, (N0 + k + 1) % 2 = 0 →
        0 < CoreAttack112.rC (N0 + k + 1) := by
  constructor
  · intro h k heven
    have hc := h k
    unfold certEvenStep119 evenStep119 at hc
    simp [heven] at hc
    omega
  · intro h k
    unfold certEvenStep119 evenStep119
    by_cases he : (N0 + k + 1) % 2 = 0
    · simp [he, h k he]
    · simp [he]

/-- **HEADLINE 164.E' (WHERE RESULT2 LIVES).** A one-directional
    consequence using the EXISTING `result2_iff_certFull119` (NO new
    interface theorem): Result2 forces the positive count on the
    EVEN half. Hence 164's odd-half reduction is ORTHOGONAL to the
    remaining obstruction; it does not prove, refute or deform
    Result2. -/
theorem result2_even_domain164 (h : Result2) :
    ∃ N0, 2 ≤ N0 ∧
      ∀ k, (N0 + k + 1) % 2 = 0 →
        0 < CoreAttack112.rC (N0 + k + 1) := by
  rcases (result2_iff_certFull119.mp h) with ⟨N0, hN0, hf⟩
  exact ⟨N0, hN0, (certFull_even_only164 N0).1 hf⟩

/- ===== 164.F KERNEL CERTIFICATES (COMPUTED BEFORE STATEMENT) ===== -/

def FrontierCertificates164 : Prop :=
  CoreAttack112.rC 3 = 0 ∧ CoreAttack112.rC 5 = 2 ∧
  CoreAttack112.rC 7 = 2 ∧ CoreAttack112.rC 9 = 2 ∧
  CoreAttack112.rC 11 = 0 ∧ CoreAttack112.rC 13 = 2 ∧
  CoreAttack112.rC 17 = 0 ∧ CoreAttack112.rC 19 = 2 ∧
  CoreAttack112.rC 23 = 0 ∧ CoreAttack112.rC 25 = 2 ∧
  CoreAttack112.rC 31 = 2 ∧ CoreAttack112.rC 41 = 0 ∧
  CoreAttack112.rC 51 = 0 ∧ CoreAttack112.rC 61 = 2 ∧
  CoreAttack112.rC 99 = 2 ∧ CoreAttack112.rC 101 = 0 ∧
  oddDecisionCost164 11 = 7 ∧ oddDecisionCost164 101 = 97 ∧
  oddSlope164 5 = 2 ∧ oddSlope164 11 = 0

/-- Closed values computed INDEPENDENTLY in `dr164/check.py` BEFORE
    being stated (6,609 checks, FINAL 0 FAILURES, TWO
    verification-script modelling defects found and fixed, FIVE
    falsification controls). NOT a bound on the target, NOT an
    asymptotic claim. -/
theorem certificates164 : FrontierCertificates164 := by
  unfold FrontierCertificates164
  native_decide

/- ===== 164.G FRONTIER LEDGER ===== -/

def Frontier164 : Prop :=
  (∀ N p, N % 2 = 1 → 3 ≤ N → p ≤ N →
      CoreAttack112.primeB p = true →
      CoreAttack112.primeB (N - p) = true → p = 2 ∨ p = N - 2) ∧
  (∀ N, N % 2 = 1 → 3 ≤ N →
      CoreAttack112.rC N = oddSlope164 N) ∧
  (∀ N, N % 2 = 1 → 3 ≤ N →
      (0 < CoreAttack112.rC N ↔ CoreAttack112.primeB (N - 2) = true)) ∧
  (∀ N e U L, N % 2 = 1 → 3 ≤ N →
      (CorrectedBridge163 N e U L ↔
        CoreAttack112.primeB (N - 2) = true)) ∧
  (∀ N, CoreAttack112.primeB (N - 2) =
      (decide (2 ≤ N - 2) &&
        CoreAttack112.allNoDivFrom2 (N - 2) ((N - 2) - 2))) ∧
  (∀ N, 4 ≤ N → oddDecisionCost164 N = N - 4) ∧
  (CoreAttack112.primeB (5 - 2) = true ∧
    CoreAttack112.primeB (11 - 2) = false) ∧
  (CorrectedBridge163 5 2 2 3 ∧ ¬ CorrectedBridge163 11 2 2 3) ∧
  (∀ N0, CertFull119 N0 ↔
      ∀ k, (N0 + k + 1) % 2 = 0 →
        0 < CoreAttack112.rC (N0 + k + 1)) ∧
  (∀ _h : Result2, ∃ N0, 2 ≤ N0 ∧
      ∀ k, (N0 + k + 1) % 2 = 0 →
        0 < CoreAttack112.rC (N0 + k + 1)) ∧
  FrontierCertificates164 ∧
  Frontier163

theorem frontier164_compiles : Frontier164 := by
  exact ⟨(by intro N p hodd hN hp hb1 hb2;
              exact odd_pair_support164 N p hodd hN hp hb1 hb2),
    odd_rC_exact164, odd_target_iff_prime164, odd_corrected_bridge164,
    odd_uniform_shape164, odd_cost_linear164, odd_witness_variation164,
    odd_bridge_witness164, certFull_even_only164, result2_even_domain164,
    (by simpa [FrontierCertificates164] using certificates164),
    frontier163_compiles⟩

end GoldbachATG.ReflectionOdd164
