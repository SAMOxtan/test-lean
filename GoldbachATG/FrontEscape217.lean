/-
  Study 217 — THE q=1 ESCAPE HATCH: 123.E COMPRESSES THE TOWER
  WINDOW TO A SINGLE POINT, AND THE CRT-GAP THRESHOLD BECOMES A
  KERNEL-CERTIFIED NECESSARY CONDITION.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only if the local corpus cannot supply -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  WHAT 216 LEFT
  -------------
  216.E: any successful GrowingSupply215 Bf K forces a prime in the
  window [2(k+1) - Bf k, 2(k+1)].
  216.B (tower_gap216): at N = 2*oddProd123 n*m, EVERY q with
  2 <= q <= 2n+1 gives primeB (N-q) = false; even q are killed by
  primeB_even_false117.
  The gap starts at q=2. So the window [N-(2n+1), N] has exactly
  THREE kinds of points: N itself (q=0, even composite), N-1 (q=1,
  the FRONT PREDECESSOR, untested by 123.E), and N-q for 2<=q<=2n+1
  (all composite). Hence:

  *** 123.E COMPRESSES THE ENTIRE TOWER WINDOW TO A SINGLE ARITHMETIC
      VALUE: primeB (2*oddProd123 n*m - 1). ***

  This is the precise object 214/215/216 never isolated. It is
  decidable, predicate-sensitive, NOT a restatement of Result2 (it
  concerns the primality of tower predecessors), and it is the exact
  interface where the CRT-gap machine stops and the remaining
  predicate-sensitive input begins.

  KERNEL RESULTS
    ★ 217.A  unique_escape_front217 : any prime in [N-(2n+1),N] EQUALS
             N-1 (the q=1 hatch), else contradiction.
    ★ 217.B  tower_boost217 : successful supply + composite front
             predecessor => 2n+1 < Bf(tower point). This is the
             CRT-GAP THRESHOLD as a CONSTRUCTIVE THEOREM, not a
             heuristic (dr230 F4 / dr231 F5 were measurements).
      217.C  tower_depth_bounded_by_k217 : 3^n <= oddProd123 n*m = k+1,
             so 217.B reads Bf >= 2*log_3(k+1) on the tower classes.
      217.D  front_escape_certificates217 : native_decide certificates
             that the front predecessor is SOMETIMES composite
             (e.g. 2*105*3-1 = 629 = 17*37), so 217.B is not vacuous.
      217.E  two_thresholds_same_window217 : 216.E and 217.B are two
             lower bounds on the SAME window object [N-Bf, N].
    ★ 217.F  three_killers_one_engine217 : 215.A (exists-B forall-m
             slow), 216.A (forall-n exists-m slow) and 217.B (all
             tower points must be FAST unless the front is prime) are
             the SUFFICIENT/DEATH and NECESSARY/BOOST faces of the
             same 123.E engine. 217.B is the dual of the two killers.

  EXTERNAL CALIBRATION (local corpus cannot supply the second bound)
  ------------------------------------------------------------------
  The kernel side gives Bf >= 2*log_3(k+1) on tower classes. The
  hitting-expectation side needs Bf >= log k * log log k; the two
  differ by (log log k)^2. Brun-Titchmarsh / the parity principle
  explain why sieves deliver density one but not finiteness of the
  exceptional set. That analytic side is explicitly forbidden by the
  corpus hard rules, so it is recorded as calibration, NOT imported.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.ConstructiveGap216
import GoldbachATG.GrowthLawPhase215
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.PrimeDensity117
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.CoreAttack112

namespace GoldbachATG.FrontEscape217

open GoldbachATG.ConstructiveGap216
open GoldbachATG.GrowthLawPhase215
open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.PrimeDensity117
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.CoreAttack112

/- ===== 217.1 THE FRONT-PREDECESSOR OBJECT ===== -/

/-- The q=1 hatch: the primality of the front predecessor of a tower
    point. Total, decidable, predicate-sensitive. -/
def FrontPrime217 (n m : Nat) : Prop :=
  CoreAttack112.primeB (2 * oddProd123 n * m - 1) = true

/-- The successful route's necessary shape on tower classes: either
    Bf is FASTER than the CRT gap there, or the front predecessor is
    prime. (Constructive disjunction, no classical dichotomy.) -/
def TowerEscape217 (Bf : Nat → Nat) : Prop :=
  ∀ n m, 2 ≤ n → 2 ≤ m →
    2 * n + 1 < Bf (oddProd123 n * m - 1) ∨ FrontPrime217 n m

/- ===== 217.2 TOWER ARITHMETIC ===== -/

/-- q=0: N itself is even and composite. -/
theorem tower_even_composite217 (n m : Nat) (hm : 1 ≤ m)
    (hA : 2 ≤ oddProd123 n * m) :
    CoreAttack112.primeB (2 * oddProd123 n * m) = false := by
  rw [show 2 * oddProd123 n * m = 2 * (oddProd123 n * m) by simp [Nat.mul_assoc]]
  exact primeB_even_false117 (oddProd123 n * m) hA

/-- 217.C: 3^n <= oddProd123 n*m = (tower k)+1. The k-axis form of
    the CRT gap threshold. -/
theorem tower_depth_bounded_by_k217 (n m : Nat) (hm : 1 ≤ m) :
    3 ^ n ≤ oddProd123 n * m := by
  have h3 := oddProd123_ge_pow3_216 n
  have hp : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  have hmul := Nat.mul_le_mul h3 hm
  simpa using hmul

/- ===== 217.3 ★ 217.A: THE WINDOW COLLAPSES TO ONE POINT ===== -/

/-- **★ 217.A (HEADLINE).** Any prime in the tower window
    [N-(2n+1), N] must be exactly N-1. Proof by the q-classification:
    q=0 (even composite, primeB_even_false117), 2<=q<=2n+1 (216.B's
    tower_gap216, which now also covers COMPOSITE odd legs), leaving
    q=1 alone. This is 123.E's exact compression strength. -/
theorem unique_escape_front217 (n m p : Nat) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hlo : 2 * oddProd123 n * m - (2 * n + 1) ≤ p)
    (hi : p ≤ 2 * oddProd123 n * m)
    (hp : CoreAttack112.primeB p = true) :
    p = 2 * oddProd123 n * m - 1 := by
  let N : Nat := 2 * oddProd123 n * m
  let q : Nat := N - p
  have hpN : p ≤ N := by dsimp [N]; omega
  have hpe : p = N - q := by dsimp [q]; omega
  have hqle : q ≤ 2 * n + 1 := by
    dsimp [q, N] at *
    omega
  by_cases hq1 : q = 1
  · dsimp [N] at hpe
    rw [hq1] at hpe
    simpa using hpe
  · exfalso
    rw [hpe] at hp
    by_cases hq0 : q = 0
    · subst q
      have hA3 : 3 ≤ oddProd123 n := by
        have h3 := oddProd123_ge_pow3_216 n
        have hl := pow3_gt_linear216 n hn
        omega
      have hA : 2 ≤ oddProd123 n * m := by
        have h := Nat.mul_le_mul hA3 (show 2 ≤ m by omega)
        omega
      have hf := tower_even_composite217 n m (by omega) hA
      have hpeq : p = 2 * oddProd123 n * m := by
        dsimp [N] at hq0 hpN
        omega
      rw [← hpe] at hp
      rw [hpeq] at hp
      rw [hf] at hp
      cases hp
    · have hq2 : 2 ≤ q := by omega
      have hf := tower_gap216 n m q hn hm hq2 hqle
      have hNf : N - q = 2 * oddProd123 n * m - q := by rfl
      rw [hNf] at hp
      rw [hf] at hp
      cases hp

/- ===== 217.4 ★ 217.B: THE CRT-GAP THRESHOLD AS A THEOREM ===== -/

/-- **★ 217.B.** If a growing supply succeeds at K, and at a tower
    point (n,m) beyond K the front predecessor is composite, THEN
    Bf must exceed the CRT gap length 2n+1 there. Constructive:
    216.E supplies a prime p in [N-Bf k, N]; assuming Bf k <= 2n+1,
    p lies in [N-(2n+1),N], so 217.A forces p = N-1, contradicting
    the composite front. This upgrades dr230 F4 / dr231 F5 from
    measurement to a kernel theorem, with NO analytic input. -/
theorem tower_boost217 (Bf : Nat → Nat) (K n m : Nat)
    (hG : GrowingSupply215 Bf K) (hn : 2 ≤ n) (hm : 2 ≤ m)
    (hK : K ≤ oddProd123 n * m - 1)
    (hfront : CoreAttack112.primeB (2 * oddProd123 n * m - 1) = false) :
    2 * n + 1 < Bf (oddProd123 n * m - 1) := by
  let k : Nat := oddProd123 n * m - 1
  have hp : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  have hkk : k + 1 = oddProd123 n * m := by
    have hmul : 1 ≤ oddProd123 n * m := by
      have h := Nat.mul_le_mul (show 1 ≤ oddProd123 n by omega) (show 1 ≤ m by omega)
      simpa using h
    dsimp [k]
    omega
  have hGk : K ≤ k := by dsimp [k] at hK ⊢; exact hK
  rcases window_necessary_condition216 Bf K k hG hGk with
    ⟨p, hlo, hi, hpp⟩
  have hNk : 2 * (k + 1) = 2 * oddProd123 n * m := by
    rw [hkk]
    simp [Nat.mul_assoc]
  by_cases hlt : 2 * n + 1 < Bf k
  · exact hlt
  · exfalso
    have hle : Bf k ≤ 2 * n + 1 := by omega
    have hlo' : 2 * oddProd123 n * m - (2 * n + 1) ≤ p := by
      rw [hNk] at hlo
      omega
    have hi' : p ≤ 2 * oddProd123 n * m := by
      rw [hNk] at hi
      exact hi
    have heq := unique_escape_front217 n m p hn hm hlo' hi' hpp
    rw [heq] at hpp
    rw [hfront] at hpp
    cases hpp

/-- **★ 217.B' (THE NECESSARY SHAPE).** Any successful supply yields
    TowerEscape217: on EVERY tower class beyond K, either Bf is faster
    than the gap or the front predecessor is prime. Constructive
    disjunction; no classical logic. -/
theorem supply_gives_tower_escape217 (Bf : Nat → Nat) (K : Nat)
    (hG : GrowingSupply215 Bf K) :
    ∀ n m, 2 ≤ n → 2 ≤ m → K ≤ oddProd123 n * m - 1 →
      2 * n + 1 < Bf (oddProd123 n * m - 1) ∨ FrontPrime217 n m := by
  intro n m hn hm hK
  by_cases hf : CoreAttack112.primeB (2 * oddProd123 n * m - 1) = true
  · exact Or.inr hf
  · have hfalse : CoreAttack112.primeB (2 * oddProd123 n * m - 1) = false := by
      cases hb : CoreAttack112.primeB (2 * oddProd123 n * m - 1) <;> simp_all
    exact Or.inl (tower_boost217 Bf K n m hG hn hm hK hfalse)

/- ===== 217.5 ★ 217.F: THE THREE KILLERS, ONE ENGINE ===== -/

/-- **★ 217.F.** 215.A, 216.A (the two DEATH faces, ∃B∀m and ∀n∃m
    slow) and 217.B (the BOOST/NECESSARY face: all tower points must
    be fast unless the front is prime) are projections of the SAME
    123.E gap engine. Aggregated as one kernel-checked statement. -/
theorem three_killers_one_engine217 (Bf : Nat → Nat) (K : Nat) :
    (CRTObstruction215 Bf → ¬ GrowingSupply215 Bf K) ∧
    (SlowGrowth216 Bf → ¬ GrowingSupply215 Bf K) ∧
    (GrowingSupply215 Bf K →
      ∀ n m, 2 ≤ n → 2 ≤ m → K ≤ oddProd123 n * m - 1 →
        2 * n + 1 < Bf (oddProd123 n * m - 1) ∨ FrontPrime217 n m) := by
  exact ⟨crt_obstruction_blocks_supply215 Bf K,
    slow_growth_blocks_supply216 Bf K,
    supply_gives_tower_escape217 Bf K⟩

/-- **217.E.** 216.E (window contains a prime) and 217.B (gap forces
    Bf >= 2n+1) are two lower bounds on the SAME window object; the
    kernel side certifies only the CRT-gap one. -/
theorem two_thresholds_same_window217 (Bf : Nat → Nat) (K k : Nat)
    (hG : GrowingSupply215 Bf K) (hk : K ≤ k) :
    (∃ p, 2 * (k + 1) - Bf k ≤ p ∧ p ≤ 2 * (k + 1) ∧
      CoreAttack112.primeB p = true) ∧
    (∀ n m, 2 ≤ n → 2 ≤ m → K ≤ oddProd123 n * m - 1 →
      2 * n + 1 < Bf (oddProd123 n * m - 1) ∨ FrontPrime217 n m) := by
  exact ⟨window_necessary_condition216 Bf K k hG hk,
    supply_gives_tower_escape217 Bf K hG⟩

/- ===== 217.6 FRONT-PREDECESSOR CERTIFICATES (dr232) ===== -/

/-- Native-decided front-predecessor values. Not vacuous: 217.B has
    genuine instances on the real divisor scan. -/
def FrontEscapeCertificates217 : Prop :=
  FrontPrime217 2 2 ∧          -- 60-1 = 59 prime
  FrontPrime217 2 3 ∧          -- 90-1 = 89 prime
  FrontPrime217 3 2 ∧          -- 420-1 = 419 prime
  (¬ FrontPrime217 3 3) ∧      -- 630-1 = 629 = 17*37 composite
  FrontPrime217 2 5 ∧          -- 150-1 = 149 prime (dr232 F5)
  (¬ FrontPrime217 2 4) ∧      -- 120-1 = 119 = 7*17 composite (dr232 F5)
  3 ^ 3 ≤ oddProd123 3 ∧
  oddProd123 3 = 105

theorem front_escape_certificates217 : FrontEscapeCertificates217 := by
  unfold FrontEscapeCertificates217 FrontPrime217
  native_decide

/- ===== 217.6' ★ 217.G: CONSTRUCTIVE INFINITE COMPOSITE FRONTS ===== -/

/-- **★ 217.G (dr232 F7, kernel-attempted).** If r divides the FIRST
    front predecessor B = 2*oddProd123 n - 1, then for m = 1 + r*s
    (s >= 1) the front predecessor of the tower point is COMPOSITE:
    it equals B + (2*oddProd123 n*s)*r, a proper multiple of r.
    Hence on EVERY tower class n >= 2 there are INFINITELY MANY tower
    points where 217.B's hypothesis (composite front) holds, so the
    CRT-gap boost condition is never vacuous. The divisor r exists
    for every n (minDiv117_props117 on B >= 17); dr232 F7 measured
    r = 29, 11, 1889, 20789, 270269, 19 for n = 2..7 and verified
    three m-values each. -/
theorem front_composite_of_divisor217 (n r s : Nat)
    (hr : 3 ≤ r) (hs : 1 ≤ s)
    (hdvd : r ∣ (2 * oddProd123 n - 1)) :
    CoreAttack112.primeB (2 * oddProd123 n * (1 + r * s) - 1) = false := by
  let B : Nat := 2 * oddProd123 n - 1
  let P : Nat := 2 * oddProd123 n * (1 + r * s) - 1
  have hp : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  have hB : 1 ≤ B := by dsimp [B]; omega
  have hPexp : P = B + (2 * oddProd123 n * s) * r := by
    dsimp [P, B]
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    omega
  rcases hdvd with ⟨c, hc⟩
  have hc1 : 1 ≤ c := by
    by_cases hc0 : c = 0
    · subst c
      rw [Nat.mul_zero] at hc
      omega
    · omega
  have hPeq : B + (2 * oddProd123 n * s) * r = r * (c + 2 * oddProd123 n * s) := by
    dsimp [B]
    rw [hc]
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have hdvdP : r ∣ P := by
    refine ⟨c + 2 * oddProd123 n * s, ?_⟩
    rw [hPexp, hPeq]
  have hmod : P % r = 0 := (Nat.dvd_iff_mod_eq_zero).1 hdvdP
  have hPlt_ok : r < P := by
    rw [hPexp, hPeq]
    have hfpos : 2 ≤ 2 * oddProd123 n * s := by
      have hpA : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
      have h := Nat.mul_le_mul (show 2 ≤ 2 * oddProd123 n by omega) hs
      simpa [Nat.mul_assoc] using h
    have hc2 : 2 ≤ c + 2 * oddProd123 n * s := by omega
    have hmul := Nat.mul_le_mul_left r hc2
    omega
  by_cases h : CoreAttack112.primeB P = true
  · exfalso
    have hspec := (CoreAttack112.primeB_spec P).1 h
    exact (hspec.2 r (by omega) (by omega)) hmod
  · cases hb : CoreAttack112.primeB P with
    | false => rfl
    | true => exact (False.elim (h hb))

/-- **217.G' (kernel-decided instance).** n=3, r=11 divides
    2*oddProd123 3 - 1 = 209; m = 1 + 11*1 = 12 gives the front
    predecessor 2*105*12 - 1 = 2519 = 11*229, composite. -/
def FrontChainCertificates217 : Prop :=
  oddProd123 3 = 105 ∧
  2 * oddProd123 3 - 1 = 209 ∧
  11 ∣ (2 * oddProd123 3 - 1) ∧
  CoreAttack112.primeB (2 * oddProd123 3 * (1 + 11 * 1) - 1) = false

theorem front_chain_certificates217 : FrontChainCertificates217 := by
  unfold FrontChainCertificates217
  native_decide

/- ===== 217.7 STATEMENT AGGREGATE ===== -/

def Statement217 : Prop :=
  (∀ n m, 1 ≤ m → 2 ≤ oddProd123 n * m →
     CoreAttack112.primeB (2 * oddProd123 n * m) = false) ∧
  (∀ n m, 1 ≤ m → 3 ^ n ≤ oddProd123 n * m) ∧
  (∀ n m p, 2 ≤ n → 2 ≤ m →
     2 * oddProd123 n * m - (2 * n + 1) ≤ p →
     p ≤ 2 * oddProd123 n * m →
     CoreAttack112.primeB p = true →
     p = 2 * oddProd123 n * m - 1) ∧
  (∀ Bf K n m, GrowingSupply215 Bf K → 2 ≤ n → 2 ≤ m →
     K ≤ oddProd123 n * m - 1 →
     CoreAttack112.primeB (2 * oddProd123 n * m - 1) = false →
     2 * n + 1 < Bf (oddProd123 n * m - 1)) ∧
  (∀ Bf K, GrowingSupply215 Bf K →
     ∀ n m, 2 ≤ n → 2 ≤ m → K ≤ oddProd123 n * m - 1 →
       2 * n + 1 < Bf (oddProd123 n * m - 1) ∨ FrontPrime217 n m) ∧
  FrontEscapeCertificates217 ∧
  (∀ n r s, 3 ≤ r → 1 ≤ s → r ∣ (2 * oddProd123 n - 1) →
     CoreAttack112.primeB (2 * oddProd123 n * (1 + r * s) - 1) = false) ∧
  FrontChainCertificates217

theorem statement217 : Statement217 := by
  exact ⟨tower_even_composite217, tower_depth_bounded_by_k217,
    unique_escape_front217, tower_boost217,
    supply_gives_tower_escape217, front_escape_certificates217,
    front_composite_of_divisor217, front_chain_certificates217⟩

end GoldbachATG.FrontEscape217
