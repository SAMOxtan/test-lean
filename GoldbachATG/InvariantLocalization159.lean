/-
  InvariantLocalization159.lean — Deep Study 159.

  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family on the target,
  NO new bound ON THE TARGET, NO new axiom, NO analytic input,
  NO compactness, NO choice. All objects are finite Nat/Bool
  bookkeeping over 157's universal gauge algebra.

  METHODOLOGICAL SYNTHESIS (8 methodology-only queries, 4 full-BODY
  paper reads this round; dr159/fine_reading.md):
    * TauCeti "Additive interval functions as sums of jumps" (BODY):
      F s t = F s m + F m t ==> F a b = SUM of LOCAL jumps g_s;
      global = sum of local contributions.
    * Konieczny "On asymptotically automatic sequences" (BODY):
      k-kernel N_k(a) = {(a_{k^i n + r}) : i>=0, r<k^i}; a is
      k-automatic iff the kernel is FINITE; asymptotically automatic
      = finite up to equality ALMOST EVERYWHERE.
    * Baoulina-Bishnoi-Clark "A generalization of the Chevalley-
      Warning theorem" (BODY): indicator prod(1-P_j^{q-1});
      #X ≡ sum chi (mod p); Lemma 4.1 kills low-degree monomials
      on summation, forcing p-divisibility.
    * Kohen "A Linear Representation for Constant Term Sequences"
      (BODY): p-linear representation (v,gamma,w) with
      v*gamma(n_p)*w ≡ a_n (mod p); Prop 6 / Thm 9 reduce mod-p
      properties to CHECKING BOUNDED indices.

  THE NEW QUESTION TYPE (not a restatement of 148-158).
  158 localised the missing input to a GLOBAL congruence on all
  large window lengths. Because genMiss157 is an ADDITIVE INTERVAL
  FUNCTION (gen_miss_add157), 159 asks the COMPLEMENTARY question:
  what does that global congruence look like LOCALLY, and WHICH
  ALIGNMENT does it use? Define aligned p-block jumps
    alignedJump159 P k p i = genMiss157 P (k + p*i) p
    blockSum159   P k p m = genMiss157 P k (p*m)
  and prove:
    (A) SUM OF JUMPS  B_m = sum_{i<m} jump_i;
    (B) HEADLINE LOCALISATION IFF
        (forall m, p | B_m) <=> (forall i, p | jump_i);
    (C) BLOCK DICHOTOMY  p | jump_i ==> jump_i = 0 or p;
    (D) congruence + budget ==> genFrontier157 P;
    (E) invariant sits on the MISS gauge:
        (p|S and p|hit) <=> (p|S and p|miss);
    (F) EXPLICIT kernel-certified ALIGNMENT-DEPENDENCE witness;
    (G) HEADLINE EXACT REDUCTION
        genFrontier157 P <=> exists p>=2, K with
        (forall m, p|B_m) and (forall m, B_m < p).

  This turns the "analytic positive lower bound" into a FINITE
  ALGEBRAIC CONGRUENCE AT A CHOSEN ALIGNMENT and proves the exact
  equivalence; the right-hand side is NOT supplied by any BODY.
  Result2 and Result1 remain OPEN.

  VERIFICATION DISCIPLINE (BEFORE any theorem was written in Lean):
  dr159/check.py, exact independent replica, 17 synthetic atom
  predicates, 58,195 ck checks, FINAL 0 FAILURES; 601 deliberately
  wrong-law control violations; 21 sum-of-jumps rows, 12 localisation
  rows, 19 dichotomy rows, 264 budget rows, 5 hit/miss rows, 2
  alignment rows, 17 frontier-iff rows, 12 closed certificate values;
  two independent readings (genMiss vs jumpSum) of every cumulative
  value. dr159/verification.json.
-/
import GoldbachATG.ExistenceInvariant158
import GoldbachATG.UniversalGauge157
import GoldbachATG.GaugeConservation156
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.ExactAccounting119
import GoldbachATG.ExceptionBridge115
import GoldbachATG.Progress

namespace GoldbachATG.InvariantLocalization159

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.RankContraction131
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.ExistenceInvariant158

/- ===== 159.A THE ALIGNED BLOCK-JUMP ALGEBRA ===== -/

/-- The i-th ALIGNED p-block jump: number of false atoms in
    [k+p*i, k+p*(i+1)). A LOCAL jump of the additive interval
    function `genMiss157`. -/
def alignedJump159 (P : Nat → Bool) (k p i : Nat) : Nat :=
  genMiss157 P (k + p * i) p

/-- Cumulative sum of the first m aligned jumps. SINGLE-argument
    structural recursion; NO nested recursion, NO Finset sums. -/
def jumpSum159 (P : Nat → Bool) (k p : Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => jumpSum159 P k p m + alignedJump159 P k p m

/-- Cumulative MISS gauge over the first m aligned p-blocks:
    the GLOBAL value at window length p*m. -/
def blockSum159 (P : Nat → Bool) (k p m : Nat) : Nat :=
  genMiss157 P k (p * m)

theorem jumpSum_zero159 (P : Nat → Bool) (k p : Nat) :
    jumpSum159 P k p 0 = 0 := rfl

theorem jumpSum_succ159 (P : Nat → Bool) (k p m : Nat) :
    jumpSum159 P k p (m + 1) =
      jumpSum159 P k p m + alignedJump159 P k p m := rfl

/-- **159.A (AN ADDITIVE INTERVAL FUNCTION IS THE SUM OF ITS JUMPS).**
    Exact telescoping from `gen_miss_add157`; the corpus version of
    the TauCeti "sum of jumps" theorem. NO compactness, NO choice. -/
theorem blockSum_eq_jumpSum159 (P : Nat → Bool) (k p m : Nat) :
    blockSum159 P k p m = jumpSum159 P k p m := by
  induction m with
  | zero => simp [blockSum159, jumpSum159, genMiss157]
  | succ m ih =>
      unfold blockSum159
      rw [Nat.mul_succ]
      rw [gen_miss_add157 P k (p * m) p]
      rw [jumpSum_succ159]
      have ih' : genMiss157 P k (p * m) = jumpSum159 P k p m := by
        simpa [blockSum159] using ih
      unfold alignedJump159
      omega

theorem alignedJump_le_p159 (P : Nat → Bool) (k p i : Nat) :
    alignedJump159 P k p i ≤ p := by
  unfold alignedJump159
  exact gen_miss_le_d157 P (k + p * i) p

/- ===== 159.B HEADLINE — LOCALISATION OF THE GLOBAL CONGRUENCE ===== -/

/-- **HEADLINE 159.B (EXACT LOCALISATION IFF).** A global congruence
    `p | blockSum159 P k p m` on the ENTIRE INFINITE family of window
    lengths `p*m` is EQUIVALENT to the purely LOCAL condition that
    EVERY aligned p-block jump is divisible by p. This is the exact
    "global = sum of local jumps" principle combined with the
    divisibility of a difference (158's `dvd_complement158`).
    It REPLACES the quantifier "forall large S" of 158 by
    "forall aligned p-block i", and reveals the ALIGNMENT k as a
    genuine new degree of freedom. -/
theorem congruence_localisation159 (P : Nat → Bool) (k p : Nat)
    (hp : 2 ≤ p) :
    (∀ m, p ∣ blockSum159 P k p m) ↔
      (∀ i, p ∣ alignedJump159 P k p i) := by
  constructor
  · intro hG i
    have hA := blockSum_eq_jumpSum159 P k p (i + 1)
    have hB := blockSum_eq_jumpSum159 P k p i
    have hS := jumpSum_succ159 P k p i
    have hle : blockSum159 P k p i ≤ blockSum159 P k p (i + 1) := by
      omega
    have hd := dvd_complement158 p (blockSum159 P k p (i + 1))
      (blockSum159 P k p i) hp (hG (i + 1)) (hG i) hle
    have heq : blockSum159 P k p (i + 1) - blockSum159 P k p i =
        alignedJump159 P k p i := by omega
    rw [heq] at hd
    exact hd
  · intro hL m
    induction m with
    | zero =>
        simp [blockSum159, genMiss157]
    | succ m ih =>
        have heq : blockSum159 P k p (m + 1) =
            blockSum159 P k p m + alignedJump159 P k p m := by
          have h1 := blockSum_eq_jumpSum159 P k p (m + 1)
          have h2 := blockSum_eq_jumpSum159 P k p m
          have h3 := jumpSum_succ159 P k p m
          omega
        rcases ih with ⟨u, hu⟩
        rcases hL m with ⟨v, hv⟩
        refine ⟨u + v, ?_⟩
        rw [Nat.mul_add]
        omega

/-- **159.B' (BLOCK DICHOTOMY).** A divisible jump is either EMPTY
    or FULL: no intermediate value survives. This is the corpus
    analogue of Warning's `p | #solutions` dichotomy, now on a
    SINGLE aligned block. -/
theorem jump_dichotomy159 (P : Nat → Bool) (k p i : Nat)
    (hp : 1 ≤ p) (hdiv : p ∣ alignedJump159 P k p i) :
    alignedJump159 P k p i = 0 ∨ alignedJump159 P k p i = p := by
  have hle := alignedJump_le_p159 P k p i
  rcases hdiv with ⟨q, hq⟩
  by_cases hq0 : q = 0
  · left
    rw [hq]
    simp [hq0]
  · right
    have hq1 : 1 ≤ q := by omega
    have hmul := Nat.mul_le_mul_left p hq1
    have hmul' : p ≤ p * q := by simpa using hmul
    omega

/-- **159.B''** Budgets are closed under the sum-of-jumps recursion. -/
theorem blockSum_succ159 (P : Nat → Bool) (k p m : Nat) :
    blockSum159 P k p (m + 1) =
      blockSum159 P k p m + alignedJump159 P k p m := by
  have h1 := blockSum_eq_jumpSum159 P k p (m + 1)
  have h2 := blockSum_eq_jumpSum159 P k p m
  have h3 := jumpSum_succ159 P k p m
  omega

/- ===== 159.C HEADLINE — WHERE THE INVARIANT ACTUALLY SITS ===== -/

/-- **HEADLINE 159.C (THE INVARIANT SITS ON THE MISS GAUGE).**
    158's bridge hypothesis was phrased as `p | hit`; 157's exact
    conservation `gen_hit_miss157` shows this is EQUIVALENT to
    `p | miss` whenever `p | S`. So the missing global invariant is
    literally a congruence on the MISS gauge, not on hits. -/
theorem invariant_sits_on_miss159 (P : Nat → Bool) (k p S : Nat)
    (hp : 2 ≤ p) :
    (p ∣ S ∧ p ∣ genHit157 P k S) ↔
      (p ∣ S ∧ p ∣ genMiss157 P k S) := by
  have hc := gen_hit_miss157 P k S
  constructor
  · intro h
    rcases h with ⟨hS, hH⟩
    refine ⟨hS, ?_⟩
    have hle : genHit157 P k S ≤ S := by omega
    have hd := dvd_complement158 p S (genHit157 P k S) hp hS hH hle
    have heq : S - genHit157 P k S = genMiss157 P k S := by omega
    rw [heq] at hd
    exact hd
  · intro h
    rcases h with ⟨hS, hM⟩
    refine ⟨hS, ?_⟩
    have hle : genMiss157 P k S ≤ S := by omega
    have hd := dvd_complement158 p S (genMiss157 P k S) hp hS hM hle
    have heq : S - genMiss157 P k S = genHit157 P k S := by omega
    rw [heq] at hd
    exact hd

/- ===== 159.D HEADLINE — THE BUDGET CLOSES THE FRONTIER ===== -/

/-- **HEADLINE 159.D.** A congruence on ALL aligned block sums at a
    FIXED alignment, together with the uniform finite budget
    `blockSum < p`, FORCES the frontier: P is all true from k
    onward. Constructive induction only; NO compactness, NO choice,
    NO `Nat.find`. The congruence and budget are EXPLICIT
    HYPOTHESES IN THE TYPE, not axioms and not unconditional
    claims. -/
theorem congruence_budget_frontier159 (P : Nat → Bool) (k p : Nat)
    (hp : 1 ≤ p)
    (hdiv : ∀ m, p ∣ blockSum159 P k p m)
    (hbud : ∀ m, blockSum159 P k p m < p) :
    genFrontier157 P := by
  apply (gen_frontier_iff_bounded157 P).mpr
  refine ⟨k, ?_⟩
  intro j hj
  let t := j - k
  have hkt : k + t = j := by
    dsimp [t]
    omega
  have htp : t < p * (t + 1) := by
    have hmul := Nat.mul_le_mul_right (t + 1) hp
    have hmul' : t + 1 ≤ p * (t + 1) := by simpa using hmul
    omega
  have hB : blockSum159 P k p (t + 1) = 0 := by
    rcases hdiv (t + 1) with ⟨q, hq⟩
    have hb := hbud (t + 1)
    by_cases hq0 : q = 0
    · rw [hq]
      simp [hq0]
    · have hq1 : 1 ≤ q := by omega
      have hmul := Nat.mul_le_mul_left p hq1
      have hmul' : p ≤ p * q := by simpa using hmul
      omega
  have hz : genMiss157 P k (p * (t + 1)) = 0 := by
    simpa [blockSum159] using hB
  have hall := (gen_miss_zero_iff157 P k (p * (t + 1))).mp hz
  have ht := hall t htp
  simpa [hkt] using ht

/- ===== 159.E HEADLINE — THE EXACT REDUCTION OF THE FRONTIER ===== -/

/-- **HEADLINE 159.E (EXACT REDUCTION).** The frontier is
    EQUIVALENT to the EXISTENCE OF A MODULUS AND AN ALIGNMENT at
    which a global p-block congruence holds with a uniform finite
    budget. This is the exact answer to 158's question "which
    invariant closes the gauge": a congruence at some (p,K), not an
    analytic estimate. It is an EQUIVALENCE, NOT a proof of the
    frontier; the right-hand side is NOT supplied by any BODY. -/
theorem frontier_iff_congruence_budget159 (P : Nat → Bool) :
    genFrontier157 P ↔
      ∃ p, 2 ≤ p ∧ ∃ K,
        (∀ m, p ∣ blockSum159 P K p m) ∧
        (∀ m, blockSum159 P K p m < p) := by
  constructor
  · intro hF
    rcases (gen_frontier_iff_bounded157 P).mp hF with ⟨B, hB⟩
    have hz : ∀ m, genMiss157 P B (2 * m) = 0 := by
      intro m
      apply (gen_miss_zero_iff157 P B (2 * m)).mpr
      intro j hj
      exact hB (B + j) (by omega)
    refine ⟨2, by omega, B, ?_, ?_⟩
    · intro m
      rw [blockSum159, hz m]
      exact ⟨0, by simp⟩
    · intro m
      rw [blockSum159, hz m]
      omega
  · intro h
    rcases h with ⟨p, hp, K, hdiv, hbud⟩
    exact congruence_budget_frontier159 P K p (by omega) hdiv hbud

/- ===== 159.F HEADLINE — EXPLICIT ALIGNMENT DEPENDENCE ===== -/

/-- Bounded (hence decidable) versions of the congruence, for
    kernel certification. NOT a weakening of any theorem: these are
    finite witnesses used only in the certificates below. -/
def allDivUpTo159 (P : Nat → Bool) (k p H : Nat) : Bool :=
  (List.range (H + 1)).all
    (fun m => decide (p ∣ blockSum159 P k p m))

def allJumpsDivUpTo159 (P : Nat → Bool) (k p H : Nat) : Bool :=
  (List.range (H + 1)).all
    (fun i => decide (p ∣ alignedJump159 P k p i))

/-- A periodic decidable atom predicate used ONLY for the finite
    alignment witness; NOT a shadow of the conjecture. -/
def period4_159 (j : Nat) : Bool := decide (j % 4 < 2)

/-- **HEADLINE 159.F (EXPLICIT ALIGNMENT DEPENDENCE).** For the
    SAME predicate and the SAME modulus p=2, the global congruence
    holds at alignment 0 and FAILS at alignment 1 (on the first 9
    aligned blocks); the LOCAL jump condition agrees in both cases,
    as 159.B predicts. Kernel-certified by `native_decide`.
    Consequence: the missing invariant is ALIGNMENT-DEPENDENT, a
    question of "which p, which K", not of an analytic bound. -/
theorem alignment_dependence159 :
    allDivUpTo159 period4_159 0 2 8 = true ∧
    allDivUpTo159 period4_159 1 2 8 = false ∧
    allJumpsDivUpTo159 period4_159 0 2 8 = true ∧
    allJumpsDivUpTo159 period4_159 1 2 8 = false ∧
    alignedJump159 period4_159 0 2 1 = 2 ∧
    alignedJump159 period4_159 1 2 0 = 1 ∧
    blockSum159 period4_159 0 2 4 = 4 ∧
    blockSum159 period4_159 1 2 1 = 1 := by
  native_decide

/-- **159.F'** The localisation IFF is verified on the witness:
    bounded global divisibility and bounded local divisibility agree
    at BOTH alignments. -/
theorem localisation_witness159 :
    (allDivUpTo159 period4_159 0 2 8 = allJumpsDivUpTo159 period4_159 0 2 8) ∧
    (allDivUpTo159 period4_159 1 2 8 = allJumpsDivUpTo159 period4_159 1 2 8) := by
  native_decide

/- ===== 159.H FURTHER DERIVATION — THE BUDGET COLLAPSES THE DICHOTOMY ===== -/

/-- **159.H (1) HEADLINE.** The uniform budget forces EVERY aligned
    jump to vanish: the congruence gives `p | jump_i`, the block
    dichotomy gives `jump_i = 0 or p`, and `jump_i = p` would make
    `blockSum (i+1) >= p`, contradicting the budget. Verified in
    `dr159/derivation_check.py`, 1,906 checks, 0 failures. -/
theorem budget_forces_zero_jumps159 (P : Nat → Bool) (k p : Nat)
    (hp : 2 ≤ p)
    (hdiv : ∀ m, p ∣ blockSum159 P k p m)
    (hbud : ∀ m, blockSum159 P k p m < p) :
    ∀ i, alignedJump159 P k p i = 0 := by
  intro i
  have hL := (congruence_localisation159 P k p hp).mp hdiv i
  have hd := jump_dichotomy159 P k p i (by omega) hL
  rcases hd with h | h
  · exact h
  · have h1 := blockSum_eq_jumpSum159 P k p (i + 1)
    have h2 := blockSum_eq_jumpSum159 P k p i
    have h3 := jumpSum_succ159 P k p i
    have hb := hbud (i + 1)
    omega

/-- **159.H (aux).** If all jumps vanish so does every cumulative
    jump sum; exact structural induction. -/
theorem jumpSum_zero_of_jumps159 (P : Nat → Bool) (k p m : Nat)
    (hZ : ∀ i, alignedJump159 P k p i = 0) :
    jumpSum159 P k p m = 0 := by
  induction m with
  | zero => rfl
  | succ m ih =>
      rw [jumpSum_succ159, hZ m, ih]

/-- **159.H (2).** All aligned jumps vanish IFF P is all true from
    k onward: aligned p-blocks partition [k, infinity), and the
    constructive window argument uses `gen_miss_zero_iff157`. -/
theorem jumps_zero_iff_all_true159 (P : Nat → Bool) (k p : Nat)
    (hp : 1 ≤ p) :
    (∀ i, alignedJump159 P k p i = 0) ↔
      (∀ j, k ≤ j → P j = true) := by
  constructor
  · intro hZ j hj
    let t := j - k
    have hkt : k + t = j := by
      dsimp [t]
      omega
    have htp : t < p * (t + 1) := by
      have hmul := Nat.mul_le_mul_right (t + 1) hp
      have hmul' : t + 1 ≤ p * (t + 1) := by simpa using hmul
      omega
    have hB : blockSum159 P k p (t + 1) = 0 := by
      rw [blockSum_eq_jumpSum159,
        jumpSum_zero_of_jumps159 P k p (t + 1) hZ]
    have hz : genMiss157 P k (p * (t + 1)) = 0 := by
      simpa [blockSum159] using hB
    have hall := (gen_miss_zero_iff157 P k (p * (t + 1))).mp hz
    have ht := hall t htp
    simpa [hkt] using ht
  · intro hA i
    unfold alignedJump159
    apply (gen_miss_zero_iff157 P (k + p * i) p).mpr
    intro j hj
    exact hA (k + p * i + j) (by omega)

/-- **159.H (3) HEADLINE.** The frontier reduces to a PURELY LOCAL
    per-block statement with NO global sum condition. An EQUIVALENCE,
    not a proof of the frontier. -/
theorem frontier_iff_jumps_zero159 (P : Nat → Bool) :
    genFrontier157 P ↔
      ∃ p, 2 ≤ p ∧ ∃ K, ∀ i, alignedJump159 P K p i = 0 := by
  constructor
  · intro hF
    rcases (gen_frontier_iff_bounded157 P).mp hF with ⟨B, hB⟩
    refine ⟨2, by omega, B, ?_⟩
    intro i
    unfold alignedJump159
    apply (gen_miss_zero_iff157 P (B + 2 * i) 2).mpr
    intro j hj
    exact hB (B + 2 * i + j) (by omega)
  · intro h
    rcases h with ⟨p, hp, K, hZ⟩
    apply (gen_frontier_iff_bounded157 P).mpr
    refine ⟨K, ?_⟩
    exact (jumps_zero_iff_all_true159 P K p (by omega)).mp hZ

/-- **159.H (4) HEADLINE — SELF-CORRECTION OF 159.5.**
    At the INFINITE limit the modulus p is a GAUGE, not arithmetic
    content: if P is all true from K onward then for EVERY p >= 1
    and EVERY alignment k >= K all aligned jumps vanish. Hence the
    existential in `frontier_iff_jumps_zero159` holds for EVERY p;
    only the alignment K carries the content. At a FINITE horizon p
    does matter (`alignment_dependence159`, and the Python
    `finite_horizon_p_dependence` row [True,False,False,False] for
    p=2,3,4,5 at k=0), so this is NOT a contradiction but an exact
    finite/infinite distinction. -/
theorem modulus_irrelevance_all159 (P : Nat → Bool) (K : Nat)
    (hA : ∀ j, K ≤ j → P j = true) :
    ∀ p, 1 ≤ p → ∀ k, K ≤ k → ∀ i,
      alignedJump159 P k p i = 0 := by
  intro p hp k hk i
  apply (jumps_zero_iff_all_true159 P k p hp).mpr
  intro j hj
  exact hA j (by omega)

/-- **159.H (5).** The congruence+budget condition of 159.E is
    EQUIVALENT to the purely local vanishing of all jumps; so 158's
    bridge invariant has NO extra global content. -/
theorem congruence_budget_iff_jumps_zero159 (P : Nat → Bool) (k p : Nat)
    (hp : 2 ≤ p) :
    ((∀ m, p ∣ blockSum159 P k p m) ∧
      (∀ m, blockSum159 P k p m < p)) ↔
      (∀ i, alignedJump159 P k p i = 0) := by
  constructor
  · intro h
    exact budget_forces_zero_jumps159 P k p hp h.1 h.2
  · intro hZ
    constructor
    · intro m
      have hB : blockSum159 P k p m = 0 := by
        rw [blockSum_eq_jumpSum159,
          jumpSum_zero_of_jumps159 P k p m hZ]
      rw [hB]
      exact ⟨0, by simp⟩
    · intro m
      have hB : blockSum159 P k p m = 0 := by
        rw [blockSum_eq_jumpSum159,
          jumpSum_zero_of_jumps159 P k p m hZ]
      omega

def Derivation159 : Prop :=
  (∀ P k p, 2 ≤ p → (∀ m, p ∣ blockSum159 P k p m) →
    (∀ m, blockSum159 P k p m < p) →
    ∀ i, alignedJump159 P k p i = 0) ∧
  (∀ P k p, 1 ≤ p →
    ((∀ i, alignedJump159 P k p i = 0) ↔
      (∀ j, k ≤ j → P j = true))) ∧
  (∀ P, genFrontier157 P ↔
    ∃ p, 2 ≤ p ∧ ∃ K, ∀ i, alignedJump159 P K p i = 0) ∧
  (∀ P K, (∀ j, K ≤ j → P j = true) →
    ∀ p, 1 ≤ p → ∀ k, K ≤ k → ∀ i,
      alignedJump159 P k p i = 0) ∧
  (∀ P k p, 2 ≤ p →
    (((∀ m, p ∣ blockSum159 P k p m) ∧
      (∀ m, blockSum159 P k p m < p)) ↔
      (∀ i, alignedJump159 P k p i = 0)))

theorem derivation159_compiles : Derivation159 := by
  exact ⟨budget_forces_zero_jumps159, jumps_zero_iff_all_true159,
         frontier_iff_jumps_zero159, modulus_irrelevance_all159,
         congruence_budget_iff_jumps_zero159⟩

/- ===== 159.G KERNEL CERTIFICATES AND A NEW WITNESS FAMILY ===== -/

/-- Values computed INDEPENDENTLY in Python BEFORE being stated
    (dr159/check.py, dr159/verification.json), then kernel-certified.
    NEW witness family: aligned block jumps and bounded congruences
    (period4_159 / p=2 / k=0,1), NOT 158's afBound2_158 family. -/
theorem certificates159 :
    alignedJump159 period4_159 0 2 0 = 0 ∧
    alignedJump159 period4_159 0 2 1 = 2 ∧
    alignedJump159 period4_159 0 2 2 = 0 ∧
    alignedJump159 period4_159 0 2 3 = 2 ∧
    alignedJump159 period4_159 1 2 0 = 1 ∧
    alignedJump159 period4_159 1 2 1 = 1 ∧
    blockSum159 period4_159 0 2 4 = 4 ∧
    blockSum159 period4_159 1 2 1 = 1 ∧
    blockSum159 period4_159 1 2 4 = 4 ∧
    jumpSum159 period4_159 0 2 4 = 4 ∧
    jumpSum159 period4_159 1 2 4 = 4 ∧
    allDivUpTo159 period4_159 0 2 8 = true ∧
    allDivUpTo159 period4_159 1 2 8 = false ∧
    allJumpsDivUpTo159 period4_159 0 2 8 = true ∧
    allJumpsDivUpTo159 period4_159 1 2 8 = false ∧
    (alignedJump159 period4_159 0 2 1 ≤ 2) ∧
    cubeLower158 4 1 = 8 ∧
    afBound2_158 7 3 8 = 7 ∧
    twoPow148 3 = 8 ∧
    halfCount131 2 6 = 19 ∧
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) := by
  refine ⟨by native_decide, by native_decide, by native_decide,
          by native_decide, by native_decide, by native_decide,
          by native_decide, by native_decide, by native_decide,
          by native_decide, by native_decide, by native_decide,
          by native_decide, by native_decide, by native_decide,
          by native_decide, by native_decide, by native_decide,
          by native_decide, by native_decide,
          gap_eq_exc119, result2_iff_certFull119⟩

def probe159 : List Nat :=
  [alignedJump159 period4_159 0 2 0, alignedJump159 period4_159 0 2 1,
   alignedJump159 period4_159 1 2 0, alignedJump159 period4_159 1 2 1,
   blockSum159 period4_159 0 2 4, blockSum159 period4_159 1 2 1,
   jumpSum159 period4_159 0 2 4, cubeLower158 4 1]

theorem probe159_value :
    probe159 = [0, 2, 1, 1, 4, 1, 4, 8] := by
  native_decide

def Frontier159 : Prop :=
  (∀ P k p m, blockSum159 P k p m = jumpSum159 P k p m) ∧
  (∀ P k p i, alignedJump159 P k p i ≤ p) ∧
  (∀ P k p, 2 ≤ p →
    ((∀ m, p ∣ blockSum159 P k p m) ↔
      (∀ i, p ∣ alignedJump159 P k p i))) ∧
  (∀ P k p i, 1 ≤ p → p ∣ alignedJump159 P k p i →
    alignedJump159 P k p i = 0 ∨ alignedJump159 P k p i = p) ∧
  (∀ P k p S, 2 ≤ p →
    ((p ∣ S ∧ p ∣ genHit157 P k S) ↔
      (p ∣ S ∧ p ∣ genMiss157 P k S))) ∧
  (∀ P k p, 1 ≤ p →
    (∀ m, p ∣ blockSum159 P k p m) →
    (∀ m, blockSum159 P k p m < p) → genFrontier157 P) ∧
  (∀ P, genFrontier157 P ↔
    ∃ p, 2 ≤ p ∧ ∃ K,
      (∀ m, p ∣ blockSum159 P K p m) ∧
      (∀ m, blockSum159 P K p m < p)) ∧
  Derivation159 ∧
  Frontier158 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier159_compiles : Frontier159 := by
  refine ⟨blockSum_eq_jumpSum159, alignedJump_le_p159,
          congruence_localisation159, jump_dichotomy159,
          invariant_sits_on_miss159, congruence_budget_frontier159,
          frontier_iff_congruence_budget159, derivation159_compiles,
          frontier158_compiles,
          gap_eq_exc119, result2_iff_certFull119,
          result2_iff_gap_plateau119⟩

end GoldbachATG.InvariantLocalization159
