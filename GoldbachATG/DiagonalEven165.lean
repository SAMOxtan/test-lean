/-
  DiagonalEven165.lean — Deep Study 165: THE EXACT REFLECTION
  DECOMPOSITION ON BOTH HALVES; THE DIAGONAL IS THE ONLY ODD PART
  OF THE ORDERED COUNT.

  NO new interface theorem about the conjecture, NO new shadow model
  of the target, NO new target Iff, NO new certificate family, NO new
  bound ON THE TARGET, NO new axiom, NO analytic input. All objects
  are constructive Nat/Bool bookkeeping of ALREADY-EXISTING corpus
  objects: `CoreAttack112.primeB`, `countPairs112`, `rC`,
  `Ledge113.rho113`, `diag113`, `orbitRep113`, `rho_fixed_is_half113`,
  `good_sym113`, `ParitySplit116.half_self_sub116`,
  `ExactAccounting119.CertFull119`, and the Study 164 odd-half
  reduction.

  WHY THIS ROUND IS NOT A REPEAT (do not fixate, do not assume).
  164 measured the obstruction to sit on the EVEN half and named
  "push the exact reflection count from the odd half to the even
  half" as the only contentful next move. 165 does NOT simply accept
  "even half = the conjecture" and does NOT re-prove 116's
  `diag_one_implies_rep116` (already in the corpus). It proves the
  EXACT orbit decomposition that the corpus has NEVER proved:
  `rC N + diag113 N = 2 * orbitRep113 N` for EVERY N. Study 113 only
  claimed in a COMMENT that the ordered count "loses at most one
  unit relative to double the orbit-representative count"; that
  claim is here turned into an unconditional THEOREM of real
  induction, by a down-from-the-right reflection accumulator.

  UNEXPECTED FINDING (checked, not assumed). The decomposition was
  expected to hold only on the even half, because `diag113` is the
  unique fixed point of `rho113` there. Independent verification
  (`dr165/check.py`, 210,267 checks) showed it holds on the ODD
  half as well, where `diag113 = 0` and the reflection has NO fixed
  point. So 165 proves the STRONGER all-N statement and EXPLAINS
  the odd half through `orbitRep113 N = oddPrimeStep164 N` for odd
  `N >= 3`, linking the two halves rather than partitioning them by
  decree.

  Methodological licence (BODY-level readings, recorded verbatim in
  dr165/fine_reading.md): FIVE methodology-only web_search calls /
  20 queries, NO direct-conjecture keyword, NO news, PAPERS / full
  BODY only. Full-body readings: Pommerening "On Sums of Two Squares
  (Zagier's One-Sentence Proof)" (Lemma 1: "The cardinalities of S
  and of the fixed point set of phi have the same parity",
  "n = n_1 + 2 n_2"), Sagan "Chromatic Symmetric Functions and
  Sign-Reversing Involutions" ("all cycles of iota are of length 1
  or 2", sum over signed set = # fixed points), Massarenti
  "Fermat's Two-Squares Theorem" (Proposition 2 "Counting in pairs"),
  Pommerening "The Number of Orbits of Finite Group Actions" and
  Rutgers/Burnside BODY (orbit-stabilizer double count), Kohlenbach
  "Herbrand's theorem and extractive proof theory" FULL PDF BODY
  (Proposition 1.1: logically valid forall-exists-forall sentence
  with DECIDABLE matrix and NO computable bound; Theorem 1.4;
  Corollary 1.12 Tao's finite convergence principle), Zenodo
  "Structured Residual Minorants and Finite Certificates" BODY
  ("separates an exact small-prime layer from a residual layer",
  "These computations are included as finite validation and do not
  constitute a proof of Goldbach", "Universal Certificate Positivity
  Problem as the next frontier"), Lingenic "Proof Mining" BODY
  ("A classical proof of a forall-exists statement supplies no
  witness, but it does supply a bound", Specker 1949 limitation),
  Kohlenbach-Neri-Wei "Logical metatheorems for abstract spaces II"
  FULL PDF BODY, Neri-Pischke "Proof mining and probability theory"
  BODY, Afshari-Enqvist-Leigh "Herbrand Schemes for Cyclic Proofs"
  BODY, Jeff Erickson "Boolean Decision Trees" BODY (1-certificate),
  Cornell "Structural induction" BODY, LeanMath "Inductive types and
  recursors" BODY, plus the LOCAL corpus bodies (Ledge113,
  CoreAttack112, ParitySplit116, ExactAccounting119,
  ReflectionOdd164) and the local bridge-5 analysis BODY.
-/
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.ParitySplit116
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
import GoldbachATG.ReflectionOdd164
import GoldbachATG.Progress

namespace GoldbachATG.DiagonalEven165

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ParitySplit116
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
open GoldbachATG.ReflectionOdd164
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

/- ===== 165.0 THE TWO CONSTRUCTIVE ACCUMULATORS ===== -/

/-- The step of `countPairs112` written as a named Nat function. It is
    DEFINITIONALLY the step of the corpus counter (no new model). -/
def step165 (N k : Nat) : Nat :=
  if CoreAttack112.primeB k = true ∧ CoreAttack112.primeB (N - k) = true then 1 else 0

/-- Down-from-the-right accumulator: `downFrom165 N s k` sums
    `step165 N` at indices `s, s-1, ..., s-k+1`. This is the corpus's
    reflection `rho113` read as a scan order, NOT a shadow model. -/
def downFrom165 (N s : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => step165 N (s - k) + downFrom165 N s k

/- ===== 165.A REFLECTION SYMMETRY OF THE STEP ===== -/

/-- **HEADLINE 165.A (STEP SYMMETRY).** `step165` is invariant under
    `rho113 N p = N - p` on `[0,N]`. Real arithmetic from Nat
    subtraction (`N - (N - k) = k` when `k ≤ N`); NO axiom, NO
    choice. This is the pointwise form of `good_sym113`. -/
theorem step_reflect165 (N k : Nat) (hk : k ≤ N) :
    step165 N k = step165 N (N - k) := by
  unfold step165
  have h : N - (N - k) = k := by omega
  rw [h]
  simp [and_comm]

/- ===== 165.B THE SPLIT LEMMA AND THE DOWN-FROM IDENTITY ===== -/

/-- **HEADLINE 165.B (REFLECTION SPLIT).** Splitting the prefix scan
    at `a` converts the remaining `b` steps into the down-from-the-
    right accumulator at the reflected start `N - a`. REAL induction
    on `b`; the step symmetry supplies exactly the missing equality.
    This is the constructive "count the same finite set twice"
    identity, not an analytic estimate. -/
theorem count_split_reflect165 (N a b : Nat) (h : a + b ≤ N + 1) :
    CoreAttack112.countPairs112 N (a + b) =
      CoreAttack112.countPairs112 N a + downFrom165 N (N - a) b := by
  revert h
  induction b with
  | zero =>
      intro h
      simp [downFrom165]
  | succ b ih =>
      intro h
      have ihb : a + b ≤ N + 1 := by omega
      have hle : a + b ≤ N := by omega
      have href := step_reflect165 N (a + b) hle
      have hsub : (N - a) - b = N - (a + b) := by omega
      change step165 N (a + b) + CoreAttack112.countPairs112 N (a + b) =
        CoreAttack112.countPairs112 N a +
          (step165 N ((N - a) - b) + downFrom165 N (N - a) b)
      rw [hsub, ← href, ih ihb]
      omega

/-- The down-from accumulator equals the prefix counter with the
    correct shift: REAL induction on `k`. Additive form so that no
    Nat subtraction of two counters is needed. -/
theorem downFrom_split165 (N s k : Nat) (hk : k ≤ s + 1) :
    downFrom165 N s k + CoreAttack112.countPairs112 N (s + 1 - k) =
      CoreAttack112.countPairs112 N (s + 1) := by
  revert hk
  induction k with
  | zero =>
      intro hk
      simp [downFrom165]
  | succ k ih =>
      intro hk
      have ihk : k ≤ s + 1 := by omega
      have h1 : s + 1 - (k + 1) = s - k := by omega
      have h2 : s + 1 - k = (s - k) + 1 := by omega
      change step165 N (s - k) + downFrom165 N s k +
             CoreAttack112.countPairs112 N (s + 1 - (k + 1)) =
             CoreAttack112.countPairs112 N (s + 1)
      rw [h1]
      have ih' := ih ihk
      rw [h2] at ih'
      have hstep :
          CoreAttack112.countPairs112 N ((s - k) + 1) =
            step165 N (s - k) + CoreAttack112.countPairs112 N (s - k) := by
        rfl
      rw [hstep] at ih'
      omega

/- ===== 165.C THE DIAGONAL GAP IN THE EXISTING orbitRep113 ===== -/

/-- **HEADLINE 165.C (EXACT GAP).** The existing `orbitRep113 N` is
    the existing lower-half counter PLUS the existing `diag113 N`.
    On the even half this is the unique fixed point of `rho113`; on
    the odd half `diag113 N = 0` and the two indices coincide. This
    turns Study 113's UNPROVED comment into a THEOREM. -/
theorem orbitRep_gap165 (N : Nat) :
    CoreAttack112.countPairs112 N (N - N / 2) + diag113 N =
      CoreAttack112.countPairs112 N (N / 2 + 1) := by
  by_cases he : N % 2 = 0
  · have hhalf : N - N / 2 = N / 2 := half_self_sub116 N he
    have hdiag : diag113 N = step165 N (N / 2) := by
      unfold diag113 step165
      simp [he, hhalf]
    rw [hhalf, hdiag]
    change CoreAttack112.countPairs112 N (N / 2) + step165 N (N / 2) =
      step165 N (N / 2) + CoreAttack112.countPairs112 N (N / 2)
    omega
  · have hdiag : diag113 N = 0 := by
      unfold diag113
      simp [he]
    rw [hdiag]
    have hidx : N - N / 2 = N / 2 + 1 := by omega
    rw [hidx]
    omega

/- ===== 165.D THE EXACT DECOMPOSITION (ALL N) ===== -/

/-- **HEADLINE 165.D (EXACT REFLECTION DECOMPOSITION).** For EVERY N,
    `rC N + diag113 N = 2 * orbitRep113 N`. UNCONDITIONAL, real
    induction, kernel-checkable at every N; NO analytic input, NO
    target assumption, NO compactness, NO choice. This is Zagier's
    "n = n_1 + 2 n_2" parity-of-fixed-points principle made an EXACT
    Nat identity on the corpus's own ordered counter, on BOTH halves. -/
theorem rC_orbit_decomp165 (N : Nat) :
    CoreAttack112.rC N + diag113 N = 2 * orbitRep113 N := by
  by_cases hN : 2 ≤ N
  · unfold CoreAttack112.rC orbitRep113
    have hsplit := count_split_reflect165 N (N / 2 + 1) (N - N / 2) (by omega)
    have hab : (N / 2 + 1) + (N - N / 2) = N + 1 := by omega
    rw [hab] at hsplit
    have hdown : downFrom165 N (N - (N / 2 + 1)) (N - N / 2) =
        CoreAttack112.countPairs112 N (N - N / 2) := by
      have h := downFrom_split165 N (N - (N / 2 + 1)) (N - N / 2) (by omega)
      have hz : (N - (N / 2 + 1)) + 1 - (N - N / 2) = 0 := by omega
      have ho : (N - (N / 2 + 1)) + 1 = N - N / 2 := by omega
      rw [hz, ho] at h
      have hz0 : CoreAttack112.countPairs112 N 0 = 0 := rfl
      rw [hz0] at h
      omega
    rw [hdown] at hsplit
    have hgap := orbitRep_gap165 N
    omega
  · have hsmall : N = 0 ∨ N = 1 := by omega
    rcases hsmall with rfl | rfl <;> native_decide

/-- **HEADLINE 165.D' (PARITY OF THE ORDERED COUNT).** `rC N` is odd
    IFF `diag113 N = 1`, i.e. IFF `N` is even and `N/2` is prime.
    A kernel-decidable invariant of the ordered count on BOTH halves,
    proved from the exact decomposition. NO estimate, NO target Iff. -/
theorem rC_odd_iff_diag165 (N : Nat) :
    CoreAttack112.rC N % 2 = diag113 N := by
  have h := rC_orbit_decomp165 N
  have hd := diag_le_one113 N
  by_cases h0 : diag113 N = 0
  · rw [h0]
    omega
  · have h1 : diag113 N = 1 := by omega
    rw [h1]
    omega

/- ===== 165.E THE MISSING LEMMA SUPPLIED ON A KERNEL SUBDOMAIN ===== -/

/-- **HEADLINE 165.E (DIAGONAL DOMAIN SUPPLIES THE TARGET).** For even
    `N >= 4`, `primeB (N/2) = true` UNCONDITIONALLY forces
    `0 < rC N`. The witness is the unique fixed point `N/2` of
    `rho113` (via `rho_fixed_is_half113`), and the conclusion follows
    from the exact decomposition; NO analytic input, NO Result2
    assumption. HONESTY: Study 116's `diag_one_implies_rep116` already
    supplies this direction; 165 does NOT claim it as new, it
    EXPLAINS it as the `diag113` term of the exact decomposition. -/
theorem diag_le_rC165 (N : Nat) : diag113 N ≤ CoreAttack112.rC N := by
  have h := rC_orbit_decomp165 N
  have hd := diag_le_one113 N
  omega

/-- **HEADLINE 165.E (DIAGONAL DOMAIN SUPPLIES THE TARGET).** For N
    with `diag113 N = 1`, the exact decomposition gives
    `rC N = 2 * orbitRep113 N - 1 > 0`, UNCONDITIONALLY and with the
    unique fixed point `N/2` as the witness. NO analytic input, NO
    Result2 assumption. HONESTY: Study 116's
    `diag_one_implies_rep116` already supplies this direction; 165
    does NOT claim it as new, it EXPLAINS it as the `diag113` term of
    the exact decomposition, and gives the sharp equality as well. -/
theorem diag_supplies_pos165 (N : Nat) (hd : diag113 N = 1) :
    0 < CoreAttack112.rC N ∧
      CoreAttack112.rC N + 1 = 2 * orbitRep113 N := by
  have h := rC_orbit_decomp165 N
  constructor <;> omega

/-- The exact decomposition SPECIALISES Study 164's odd-half count:
    for odd `N >= 3`, the existing `orbitRep113` IS 164's single
    kernel-decidable primality decision. This LINKS the two halves
    instead of treating the even half as a monolithic obstruction. -/
theorem odd_orbitRep_is_step164 (N : Nat) (hodd : N % 2 = 1)
    (hN : 3 ≤ N) :
    orbitRep113 N = oddPrimeStep164 N := by
  have h164 := odd_rC_exact164 N hodd hN
  have h165 := rC_orbit_decomp165 N
  have hd : diag113 N = 0 := by
    unfold diag113
    simp [hodd]
  unfold oddSlope164 at h164
  omega

/- ===== 165.F THE RESIDUAL IS LOCATED, NOT REMOVED ===== -/

/-- **HEADLINE 165.F (EXACT RESIDUAL).** `0 < rC N` holds IFF the
    existing orbit-representative counter is positive; the diagonal
    term is the ONLY part of the ordered count that is unconditionally
    kernel-decidable on the even half. The remaining disjunct is the
    even-half Goldbach representation itself, measured by the
    EXISTING `excStep115` / `certEvenStep119` conservation. -/
theorem rC_pos_iff_orbitRep165 (N : Nat) :
    0 < CoreAttack112.rC N ↔ 0 < orbitRep113 N := by
  constructor
  · intro hp
    have h := rC_orbit_decomp165 N
    have hd := diag_le_one113 N
    omega
  · intro hp
    have h := rC_orbit_decomp165 N
    have hd := diag_le_one113 N
    omega

/-- The even-half obstruction in EXISTING corpus vocabulary: `CertFull119`
    iff `orbitRep113` is positive at every even position. NO new
    target Iff, NO deformation of Result2. -/
theorem certFull_orbitRep165 (N0 : Nat) :
    CertFull119 N0 ↔
      ∀ k, (N0 + k + 1) % 2 = 0 →
        0 < orbitRep113 (N0 + k + 1) := by
  rw [certFull_even_only164]
  constructor
  · intro h k he
    exact (rC_pos_iff_orbitRep165 (N0 + k + 1)).1 (h k he)
  · intro h k he
    exact (rC_pos_iff_orbitRep165 (N0 + k + 1)).2 (h k he)

/- ===== 165.G KERNEL CERTIFICATES (COMPUTED BEFORE STATEMENT) ===== -/

def FrontierCertificates165 : Prop :=
  CoreAttack112.rC 4 = 1 ∧ diag113 4 = 1 ∧ orbitRep113 4 = 1 ∧
  CoreAttack112.rC 8 = 2 ∧ diag113 8 = 0 ∧ orbitRep113 8 = 1 ∧
  CoreAttack112.rC 10 = 3 ∧ diag113 10 = 1 ∧ orbitRep113 10 = 2 ∧
  CoreAttack112.rC 12 = 2 ∧ diag113 12 = 0 ∧ orbitRep113 12 = 1 ∧
  CoreAttack112.rC 20 = 4 ∧ diag113 20 = 0 ∧ orbitRep113 20 = 2 ∧
  CoreAttack112.rC 22 = 5 ∧ diag113 22 = 1 ∧ orbitRep113 22 = 3 ∧
  CoreAttack112.rC 98 = 6 ∧ diag113 98 = 0 ∧ orbitRep113 98 = 3 ∧
  CoreAttack112.rC 100 = 12 ∧ diag113 100 = 0 ∧ orbitRep113 100 = 6 ∧
  oddPrimeStep164 5 = 1 ∧ oddPrimeStep164 11 = 0 ∧
  downFrom165 10 5 3 = 2

/-- Closed values computed INDEPENDENTLY in `dr165/check.py` BEFORE
    being stated (210,267 checks, FINAL 0 FAILURES, SEVEN
    falsification controls, ONE unexpected finding recorded rather
    than hidden). NOT a bound on the target, NOT an asymptotic
    claim. -/
theorem certificates165 : FrontierCertificates165 := by
  unfold FrontierCertificates165
  native_decide

/- ===== 165.H FRONTIER LEDGER ===== -/

def Frontier165 : Prop :=
  (∀ N k, k ≤ N → step165 N k = step165 N (N - k)) ∧
  (∀ N a b, a + b ≤ N + 1 →
      CoreAttack112.countPairs112 N (a + b) =
        CoreAttack112.countPairs112 N a + downFrom165 N (N - a) b) ∧
  (∀ N s k, k ≤ s + 1 →
      downFrom165 N s k + CoreAttack112.countPairs112 N (s + 1 - k) =
        CoreAttack112.countPairs112 N (s + 1)) ∧
  (∀ N, CoreAttack112.countPairs112 N (N - N / 2) + diag113 N =
      CoreAttack112.countPairs112 N (N / 2 + 1)) ∧
  (∀ N, CoreAttack112.rC N + diag113 N = 2 * orbitRep113 N) ∧
  (∀ N, CoreAttack112.rC N % 2 = diag113 N) ∧
  (∀ N, diag113 N ≤ CoreAttack112.rC N) ∧
  (∀ N, diag113 N = 1 →
      0 < CoreAttack112.rC N ∧ CoreAttack112.rC N + 1 = 2 * orbitRep113 N) ∧
  (∀ N, N % 2 = 1 → 3 ≤ N →
      orbitRep113 N = oddPrimeStep164 N) ∧
  (∀ N, 0 < CoreAttack112.rC N ↔ 0 < orbitRep113 N) ∧
  (∀ N0, CertFull119 N0 ↔
      ∀ k, (N0 + k + 1) % 2 = 0 → 0 < orbitRep113 (N0 + k + 1)) ∧
  FrontierCertificates165 ∧
  Frontier164 ∧
  Frontier163

theorem frontier165_compiles : Frontier165 := by
  exact ⟨(by intro N k hk; exact step_reflect165 N k hk),
    (by intro N a b h; exact count_split_reflect165 N a b h),
    (by intro N s k h; exact downFrom_split165 N s k h),
    orbitRep_gap165, rC_orbit_decomp165, rC_odd_iff_diag165,
    diag_le_rC165,
    (by intro N hd; exact diag_supplies_pos165 N hd),
    (by intro N hodd hN; exact odd_orbitRep_is_step164 N hodd hN),
    rC_pos_iff_orbitRep165, certFull_orbitRep165,
    (by simpa [FrontierCertificates165] using certificates165),
    frontier164_compiles, frontier163_compiles⟩

end GoldbachATG.DiagonalEven165
