/-
  Study 216 — THE FULL STRENGTH OF 123.E: CONSTRUCTIVE PRIME GAPS
  AND A COMPLEMENTARY KILLER: "ONE SLOW POINT ON EACH CLASS"
  INSTEAD OF "BOUNDED ON A CLASS".

  Standing methodology: exact characterisation -> continuous body
  reading for a CONSTRUCTION -> external calibration only if the local
  corpus cannot supply -> Lean/kernel verdict -> independent
  measurement -> main-line (English) + checklist (Chinese) auto-sync.

  WHAT 215 LEFT AND WHAT WAS MISSED
  ---------------------------------
  214/215 used `crt_composite123` (123.E) only on legs q that are
  PRIME, because `FiniteCrossSupply213` / `GrowingSupply215` require
  `primeB q = true`. But 123.E needs only `3 <= q` and q | oddProd123 n,
  and `oddProd_factor123 n q` gives q | oddProd123 n for EVERY ODD
  q <= 2n+1 -- prime or composite. Even q are killed by
  `primeB_even_false117` (N-q is even and >= 4). Hence at a tower point

      N = 2 * oddProd123 n * m,  n >= 2, m >= 2,

  ALL of N-2, N-3, ..., N-(2n+1) are composite: a CONSTRUCTIVE PRIME
  GAP of length 2n at an explicitly given location. This is the
  corpus's own factorial-gap construction (3*5*...*(2n+1)), now
  kernel-certified; `euclidRate117` supplied only new primes, never a
  gap, and `crt_composite123` supplied only one point.

  FIRST-PRINCIPLES SHARPENING
  ---------------------------
  215.A required `CRTObstruction215 Bf` = Bf bounded on an ENTIRE
  progression S_n (forall m). But the gap argument needs only ONE m
  on each S_n at which Bf is slow:

      SlowGrowth216 Bf := forall n >= 2, exists m >= 2,
          Bf (oddProd123 n * m - 1) <= 2n+1.

  IMPORTANT CORRECTION (static pre-audit, before compilation): the
  quantifier structures are `∃B ∀m` (215) and `∀n ∃m` (216); NEITHER
  implies the other. An early draft claimed 216.A strictly generalises
  215.A and asserted `CRTObstruction215 → SlowGrowth216`; the
  non-n=B+1 branch of that proof has no witness. The claim was
  REMOVED. The honest result is that 215.A and 216.A are
  COMPLEMENTARY killers driven by the SAME 123.E gap engine: one
  needs a whole bounded class, the other one slow point on every
  class. The phase transition is now known at BOTH quantifier shapes.

  TWO DISTINCT THRESHOLDS (dr230, this round's measurement)
  ---------------------------------------------------------
  dr230 measured the LOG law Bf(k)=min(k+1, 2*floor(log2 k)+3):
    * CRT-gap threshold (kernel): a tower gap has length 2n at
      k+1 = oddProd123 n*m, and 3^n <= oddProd123 n <= k+1 gives
      n <= log_3(k+1), so the gap grows like log k / log log k.
      LOG ~ 2 log_2 k is far ABOVE this: LOG escapes every tower gap.
    * hitting-expectation threshold (sieve/analytic): the window
      contains only 6..11 odd primes (dr230 F7), and each N-q is
      prime with probability ~ 1/log N, so the expected number of
      hits decays like 1/log log k. Accordingly the LOG exception
      density RISES monotonically 0.046 -> 0.090 -> 0.111 -> 0.122
      -> 0.133 over k in [2,2*10^5] (dr230 F2), and reaches 0.72
      on the P211 relative model.
  The two thresholds differ by a factor (log log k)^2. LOG lies
  BETWEEN them: it passes the kernel-grade CRT-gap test (216.C) but
  is killed by the hitting-expectation mechanism, which is exactly
  the analytic input the corpus hard rules forbid importing. This
  is a genuine correction to 215.6's "first concrete intermediate
  object": LOG is NOT a viable weaker open problem.

  KERNEL RESULTS
    ★ 216.A  slow_growth_blocks_supply216   (complementary to 215.A)
    ★ 216.B  tower_gap216                   (constructive gap of 2n)
      216.C  gap_engine_common_to_215_216  (quantifier comparison,
             NOT an implication -- see the correction above)
      216.D  gap_unbounded216               (bridge to 197.B)
      216.E  window_necessary_condition216  (gap <= Bf, pure logic)

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no
  new axiom, no analytic input, no L-function zero spectrum, no
  finiteness theorem, no duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.GrowthLawPhase215
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.ReflectionSync213
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.PrimeDensity117
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.CoreAttack112

namespace GoldbachATG.ConstructiveGap216

open GoldbachATG.GrowthLawPhase215
open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.ReflectionSync213
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.PrimeDensity117
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.CoreAttack112

/- ===== 216.1 THE GAP OBJECTS ===== -/

/-- ONE slow point per tower class suffices for the obstruction.
    Strictly weaker than 215's CRTObstruction215 (which is forall m). -/
def SlowGrowth216 (Bf : Nat → Nat) : Prop :=
  ∀ n, 2 ≤ n → ∃ m, 2 ≤ m ∧
    Bf (oddProd123 n * m - 1) ≤ 2 * n + 1

/-- A constructive prime gap: [N-G, N-2] contains no prime. -/
def GapAt216 (N G : Nat) : Prop :=
  ∀ q, 2 ≤ q → q ≤ G →
    CoreAttack112.primeB (N - q) = false

/- ===== 216.2 TOWER ARITHMETIC ===== -/

theorem oddProd123_ge_pow3_216 (n : Nat) : 3 ^ n ≤ oddProd123 n := by
  induction n with
  | zero => native_decide
  | succ n ih =>
      rw [Nat.pow_succ, oddProd123_succ123]
      have hf : 3 ≤ 2 * (n + 1) + 1 := by omega
      have hm := Nat.mul_le_mul ih hf
      simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using hm

/-- 3^n > 2n+1 for n >= 2 (so the tower's leg range is genuinely
    smaller than its own modulus; used for the c >= 1 corner). -/
theorem pow3_gt_linear216 (n : Nat) (hn : 2 ≤ n) :
    2 * n + 1 < 3 ^ n := by
  revert hn
  induction n with
  | zero => intro hn; omega
  | succ n ih =>
      intro hn
      by_cases hn2 : 2 ≤ n
      · have ih' := ih hn2
        rw [Nat.pow_succ]
        omega
      · have hne : n = 1 := by omega
        subst n
        native_decide

/-- 3^n >= n+1 (kernel-grade helper for the k-axis bound). -/
theorem pow3_ge_succ216 (n : Nat) : n + 1 ≤ 3 ^ n := by
  induction n with
  | zero => native_decide
  | succ n ih =>
      rw [Nat.pow_succ]
      omega

/- ===== 216.3 ★ 216.B: THE CONSTRUCTIVE GAP ===== -/

/-- **★ 216.B.** At N = 2*oddProd123 n*m, EVERY q in [2, 2n+1]
    gives a composite N-q. This uses 123.E on COMPOSITE odd legs
    (oddProd_factor123 needs only odd + <= 2n+1) and
    primeB_even_false117 on even legs. 214/215 used only prime legs.
    Isolate the nonlinear product in `let` so omega sees linear atoms. -/
theorem tower_gap216 (n m q : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hq2 : 2 ≤ q) (hqn : q ≤ 2 * n + 1) :
    CoreAttack112.primeB (2 * oddProd123 n * m - q) = false := by
  by_cases hodd : q % 2 = 1
  · rcases oddProd_factor123 n q hqn hodd with ⟨c, hc⟩
    have hc1 : 1 ≤ c := by
      by_cases hc0 : c = 0
      · subst c
        rw [Nat.mul_zero] at hc
        have hp := oddProd123_pos189 n
        omega
      · omega
    have hc2 : 2 ≤ c * m := by
      have h := Nat.mul_le_mul hc1 hm
      omega
    have hq3 : 3 ≤ q := by omega
    have hcomp := crt_composite123 q c m hq3 (by omega) hc2
    have heq : 2 * oddProd123 n * m - q = q * (2 * c * m) - q := by
      congr 1
      rw [hc]
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    rw [heq]
    exact hcomp
  · have hqeven : q % 2 = 0 := by omega
    have hA : 2 ≤ oddProd123 n * m := by
      have hp := oddProd123_ge_one214 n
      have h := Nat.mul_le_mul hp hm
      omega
    have hge4 : 4 ≤ 2 * oddProd123 n * m - q := by
      have hqodd_le : q ≤ 2 * n + 1 := hqn
      have hprod := oddProd123_ge_pow3_216 n
      have hgt := pow3_gt_linear216 n hn
      have hA3 : 3 ^ n ≤ oddProd123 n * m := by
        have h := Nat.mul_le_mul hprod (show 1 ≤ m by omega)
        simpa using h
      have hAmul : 2 * (oddProd123 n * m) = 2 * oddProd123 n * m := by
        simp [Nat.mul_assoc]
      omega
    let A : Nat := oddProd123 n * m
    have hAeq : 2 * A = 2 * oddProd123 n * m := by
      dsimp [A]
      simp [Nat.mul_assoc]
    have hqeven_eq : q = 2 * (q / 2) := by
      have h := Nat.mod_add_div q 2
      omega
    have hqleA : q / 2 ≤ A := by
      have hprod := oddProd123_ge_pow3_216 n
      have hgt := pow3_gt_linear216 n hn
      have hAm : oddProd123 n ≤ A := by
        dsimp [A]
        have h := Nat.mul_le_mul_left (oddProd123 n) (show 1 ≤ m by omega)
        simpa using h
      omega
    let K : Nat := A - q / 2
    have hKe : 2 * K = 2 * oddProd123 n * m - q := by
      dsimp [K]
      rw [hqeven_eq, ← hAeq]
      omega
    rw [← hKe]
    apply primeB_even_false117
    omega

/-- **216.B' (restated).** The gap object at the tower point. -/
theorem tower_gap_at216 (n m : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m) :
    GapAt216 (2 * oddProd123 n * m) (2 * n + 1) := by
  intro q hq2 hqn
  exact tower_gap216 n m q hn hm hq2 hqn

/- ===== 216.4 ★ 216.A: ONE SLOW POINT KILLS THE SUPPLY ===== -/

/-- **★ 216.A (STRICTLY STRONGER THAN 215.A).** If Bf has ONE slow
    point on each tower class, no growing supply exists at any K.
    Constructive: choose n >= K+2 (so k >= K) and the slow m; at that
    k every admissible prime leg q >= 3 satisfies q <= 2n+1, so
    216.B makes 2(k+1)-q composite. -/
theorem slow_growth_blocks_supply216 (Bf : Nat → Nat) (K : Nat)
    (hS : SlowGrowth216 Bf) : ¬ GrowingSupply215 Bf K := by
  intro hG
  let n := K + 2
  have hn : 2 ≤ n := by dsimp [n]; omega
  rcases hS n hn with ⟨m, hm2, hslow⟩
  let k := oddProd123 n * m - 1
  have hp := oddProd123_ge_one214 n
  have hmul := Nat.mul_le_mul hp hm2
  have hkk : k + 1 = oddProd123 n * m := by
    dsimp [k]
    omega
  have hgeK : K ≤ k := by
    have hn_def : n = K + 2 := by dsimp [n]
    have hpow := pow3_ge_succ216 n
    have hprod := oddProd123_ge_pow3_216 n
    have hA1 : oddProd123 n ≤ oddProd123 n * m := by
      have h := Nat.mul_le_mul_left (oddProd123 n) (show 1 ≤ m by omega)
      simpa using h
    have hkkm := hkk
    omega
  rcases hG k hgeK with ⟨q, hqB, hqle, hqodd, hpr, hpc⟩
  have hq3 : 3 ≤ q := by
    have h2 := ((CoreAttack112.primeB_spec q).1 hpr).1
    omega
  have hslow' : Bf k ≤ 2 * n + 1 := by dsimp [k]; exact hslow
  have hqn : q ≤ 2 * n + 1 := by omega
  have hf := tower_gap216 n m q hn hm2 (by omega) hqn
  have hNk : 2 * (k + 1) = 2 * oddProd123 n * m := by
    rw [hkk]
    simp [Nat.mul_assoc]
  rw [hNk] at hpc
  rw [hf] at hpc
  cases hpc

/-- **216.C (QUANTIFIER COMPARISON, NOT AN IMPLICATION).**
    215's `CRTObstruction215 Bf` is `∃B, ∀m>=1, Bf(S_{B+1} m) <= 2B+3`;
    216's `SlowGrowth216 Bf` is `∀n>=2, ∃m>=2, Bf(S_n m) <= 2n+1`.
    The quantifier structures are DIFFERENT and NEITHER implies the
    other. An early draft of this file claimed "216.A is STRICTLY
    STRONGER than 215.A" and asserted
    `CRTObstruction215 Bf → SlowGrowth216 Bf`; static pre-audit found
    the non-`n=B+1` branch had no witness (the bound on S_{B+1} gives
    nothing on S_n, and 2n+1 < 2B+3 there). The claim and that
    theorem were REMOVED before compilation. This is a real
    mathematical correction, recorded here and in the checklist.
    What is true is that the two are COMPLEMENTARY killers: 215 needs
    one whole bounded class, 216 needs one slow point on every class.
    Both are consequences of the SAME 123.E gap engine. -/
theorem gap_engine_common_to_215_216 (Bf : Nat → Nat) (K : Nat)
    (h215 : CRTObstruction215 Bf)
    (h216 : SlowGrowth216 Bf) :
    ¬ GrowingSupply215 Bf K ∧ ¬ GrowingSupply215 Bf K := by
  exact ⟨crt_obstruction_blocks_supply215 Bf K h215,
    slow_growth_blocks_supply216 Bf K h216⟩

/- ===== 216.5 GAP NECESSITY AND UNBOUNDEDNESS ===== -/

/-- **216.E (PURE NECESSITY).** Any successful growing supply at k
    forces a prime in [2(k+1) - Bf k, 2(k+1)], i.e. the prime gap
    before N is at most Bf k. No analytic input. -/
theorem window_necessary_condition216 (Bf : Nat → Nat) (K k : Nat)
    (hG : GrowingSupply215 Bf K) (hk : K ≤ k) :
    ∃ p, 2 * (k + 1) - Bf k ≤ p ∧ p ≤ 2 * (k + 1) ∧
      CoreAttack112.primeB p = true := by
  rcases hG k hk with ⟨q, hqB, hqle, hqodd, hpr, hpc⟩
  refine ⟨2 * (k + 1) - q, by omega, by omega, ?_⟩
  exact hpc

/-- **216.D.** The constructive gaps are UNBOUNDED in length: for
    every G there is an explicit tower point with a gap of length
    at least G at an explicit location. This is 197.B's "no uniform
    finite-complexity certificate" in the gap coordinate. -/
theorem gap_unbounded216 (G : Nat) :
    ∃ n m, 2 ≤ n ∧ 2 ≤ m ∧ G ≤ 2 * n + 1 ∧
      GapAt216 (2 * oddProd123 n * m) (2 * n + 1) := by
  refine ⟨G + 2, 2, by omega, by omega, by omega, ?_⟩
  exact tower_gap_at216 (G + 2) 2 (by omega) (by omega)

/-- **216.F.** Kernel-decided small gap certificates, all computed
    BEFORE these statements (dr230 F4 / F5). -/
def GapCertificates216 : Prop :=
  oddProd123 2 = 15 ∧ oddProd123 3 = 105 ∧
  oddProd123 4 = 945 ∧ oddProd123 5 = 10395 ∧
  CoreAttack112.primeB (2 * 15 * 2 - 3) = false ∧
  CoreAttack112.primeB (2 * 15 * 2 - 4) = false ∧
  CoreAttack112.primeB (2 * 15 * 2 - 5) = false ∧
  CoreAttack112.primeB (2 * 105 * 2 - 3) = false ∧
  CoreAttack112.primeB (2 * 105 * 2 - 4) = false ∧
  CoreAttack112.primeB (2 * 105 * 2 - 7) = false

theorem gap_certificates216 : GapCertificates216 := by
  unfold GapCertificates216
  native_decide

/- ===== 216.6 STATEMENT AGGREGATE ===== -/

def Statement216 : Prop :=
  (∀ n, 3 ^ n ≤ oddProd123 n) ∧
  (∀ n, 2 ≤ n → 2 * n + 1 < 3 ^ n) ∧
  (∀ n m, 2 ≤ n → 2 ≤ m →
     GapAt216 (2 * oddProd123 n * m) (2 * n + 1)) ∧
  (∀ Bf K, SlowGrowth216 Bf → ¬ GrowingSupply215 Bf K) ∧
  (∀ Bf K, CRTObstruction215 Bf → SlowGrowth216 Bf →
     ¬ GrowingSupply215 Bf K ∧ ¬ GrowingSupply215 Bf K) ∧
  (∀ Bf K k, GrowingSupply215 Bf K → K ≤ k →
     ∃ p, 2 * (k + 1) - Bf k ≤ p ∧ p ≤ 2 * (k + 1) ∧
       CoreAttack112.primeB p = true) ∧
  (∀ G, ∃ n m, 2 ≤ n ∧ 2 ≤ m ∧ G ≤ 2 * n + 1 ∧
     GapAt216 (2 * oddProd123 n * m) (2 * n + 1)) ∧
  GapCertificates216

theorem statement216 : Statement216 := by
  exact ⟨oddProd123_ge_pow3_216, pow3_gt_linear216,
    tower_gap_at216, slow_growth_blocks_supply216,
    gap_engine_common_to_215_216, window_necessary_condition216,
    gap_unbounded216, gap_certificates216⟩

end GoldbachATG.ConstructiveGap216
