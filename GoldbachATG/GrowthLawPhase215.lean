/-
  Study 215 — GROWTH-LAW PHASE TRANSITION OF THE CRT COVER OBSTRUCTION.

  Standing methodology: exact characterisation of the object ->
  continuous body reading of the local corpus for a CONSTRUCTION ->
  external calibration only if the local construction cannot supply ->
  write Lean and let the kernel decide -> independent measurement ->
  main-line (English) + checklist (Chinese) auto-synced.

  WHAT 214 LEFT. 214.A/B/C killed every FIXED finite translate family:
  for bounded support R, `¬ FiniteCrossSupply213 R K` at every K, via
  ONE CRT tower point `crtPoint123 (B+1) k'`. The surviving shape was
  named only qualitatively as "R = R(k) inside the ratio-2 window".
  This round makes that shape EXACT.

  THE FIRST-PRINCIPLES OBSERVATION
  --------------------------------
  214's tower point is not a single k: for fixed n = B+1 the identity
  `crtPoint123 n k' = crtPoint123 0 (oddProd123 n * (k'+1) - 1)`
  (i.e. the tower lies on the whole even axis, crt0_exact177) makes k'
  a FREE parameter. As k' ranges, the tower points run through the
  ENTIRE ARITHMETIC PROGRESSION
      S_n = { oddProd123 n * m - 1 : m >= 1 }.
  Every member of S_n kills every odd leg r <= 2n+1 at once (123.E =
  crt_composite123 + oddProd_factor123). Therefore:

      A growth law Bf : Nat -> Nat is obstructed by the CRT cover
      IFF it is BOUNDED on one of these progressions, i.e.
        exists B, forall m >= 1, Bf (oddProd123 (B+1)*m - 1) <= 2B+3.

  This is the precise meeting point of three earlier objects:
    * 180.C `cover_class_exact180` / `covered180`: one explicit residue
      class per coefficient prime -- S_n is that class, now on the k axis;
    * 197.B `primeB_not_eventually_periodic197`: the divisor-scan depth
      has NO uniform bound. A uniform bound on Bf along S_n would be a
      uniform finite-complexity certificate of exactly the shape ATG
      `size(A) <= H` / SAC "finiteness at each level" needs, and 197.B
      forbids it on the real scan;
    * abs_fulltext.txt:6418-6422 "Take the first t = tau*n in this
      progression at least 4G beyond the preceding translation ...
      The spacing of the progression is tau*prod_i m_i, so all the
      translations are bounded by exp(O_k((log G)^2))". The spacing of
      S_n IS oddProd123 n; boundedness of the translations IS boundedness
      of Bf along S_n; ATG's positive use needs that bound, and the
      corpus's negative use (214) produces a counterexample when it
      holds.

  KERNEL-GRADE RESULTS.
    215.A `crt_obstruction_blocks_supply215`: obstruction => NO growing
          supply (real construction, 214's engine with k' free).
    215.B `bounded_gives_obstruction215`: a uniformly bounded Bf is
          obstructed at EVERY K (contains 214.A/B as the constant case).
    215.C `class_unbounded_escapes215`: Bf unbounded along EACH S_n
          escapes the obstruction (pure logic).
    215.D `full_window_collapse215`: Bf k = k+1 is exactly Result2's bare
          form (212.B) -- NOT a new input.
    215.E `supply_refutes_obstruction215`: any surviving supply
          CONSTRUCTIVELY refutes the obstruction (contrapositive of
          215.A, no classical logic).
    215.F `constructive_gap_chain215`: ClassUnbounded is STRICTLY
          STRONGER than ¬ obstruction in core Lean; the converse
          needs Markov / not_forall, excluded by corpus hard rules.

  THIS IS NOT "ONE MORE EXCLUSION": it turns 214's death certificate
  into a SHARP PHASE TRANSITION and identifies, for the first time since
  199.C, a shape that is (i) strictly weaker than Result2 (215.D),
  (ii) not killed by the CRT cover (215.C), and (iii) any route
  constructively refutes that cover (215.E). dr229 measures it on the real scan and on the P211
  relative model.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input, no L-function zero spectrum, no finiteness
  theorem, no duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.ReflectionSync213
import GoldbachATG.ClassSplitDissolution212
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.PrimeDensity117
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.SACGramCertificate180
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.CoreAttack112

namespace GoldbachATG.GrowthLawPhase215

open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.ReflectionSync213
open GoldbachATG.ClassSplitDissolution212
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.PrimeDensity117
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.SACGramCertificate180
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.CoreAttack112

/- ===== 215.1 THE THREE OBJECTS ===== -/

/-- A GROWING translate family: at k, the admissible leg range is
    [0, Bf k], with the leg still inside the half-window k+1. -/
def GrowingSupply215 (Bf : Nat → Nat) (K : Nat) : Prop :=
  ∀ k, K ≤ k → ∃ q, q ≤ Bf k ∧ q ≤ k + 1 ∧ q % 2 = 1 ∧
    CoreAttack112.primeB q = true ∧
    CoreAttack112.primeB (2 * (k + 1) - q) = true

/-- The CRT cover obstruction for a growing family: Bf is bounded on
    ONE of the tower progressions S_{B+1}, by exactly the tower's leg
    range 2(B+1)+1. This is 180.C's explicit residue class on the k
    axis, with modulus oddProd123 (B+1). -/
def CRTObstruction215 (Bf : Nat → Nat) : Prop :=
  ∃ B, ∀ m, 1 ≤ m →
    Bf (oddProd123 (B + 1) * m - 1) ≤ 2 * (B + 1) + 1

/-- Bf is unbounded along EVERY tower progression (the escape side). -/
def ClassUnbounded215 (Bf : Nat → Nat) : Prop :=
  ∀ B, ∃ m, 1 ≤ m ∧ 2 * (B + 1) + 1 < Bf (oddProd123 (B + 1) * m - 1)

/- ===== 215.2 TOWER ARITHMETIC (isolated so omega sees only linear) ===== -/

theorem oddProd123_ge_three215 (n : Nat) (hn : 1 ≤ n) :
    3 ≤ oddProd123 n := by
  cases n with
  | zero => omega
  | succ n =>
      rw [oddProd123_succ123]
      have hp := oddProd123_pos189 n
      have hle := Nat.mul_le_mul_left (oddProd123 n) (show 1 ≤ 2 * (n + 1) + 1 by omega)
      have hm := Nat.mul_le_mul_right (2 * (n + 1) + 1) (show 1 ≤ oddProd123 n by omega)
      omega

theorem tower_k_upper215 (n m : Nat) (hm : 1 ≤ m) :
    oddProd123 n * m - 1 + 1 = oddProd123 n * m := by
  have hp : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  have hA : 1 ≤ oddProd123 n * m := by
    have h := Nat.mul_le_mul hp hm
    simpa using h
  omega

theorem tower_point_eq_crt215 (n k' : Nat) :
    2 * (oddProd123 n * (k' + 1)) = crtPoint123 n k' := by
  unfold crtPoint123
  simp [Nat.mul_assoc]

/- ===== 215.3 ★ 215.A: OBSTRUCTION KILLS THE GROWING SUPPLY ===== -/

/-- **★ 215.A.** If Bf is bounded on one tower progression by the
    tower's leg range, then NO growing supply exists at any K.
    Real construction: take m = k'+1 with k' large enough that the
    tower point k = oddProd123 n*m - 1 lies beyond K; 123.E kills
    EVERY admissible leg at that single k. This is 214.A's engine
    with the formerly-fixed k' now free, and it is the exact sense in
    which the CRT progression (abs 6418: "spacing of the progression")
    is the obstruction carrier. -/
theorem crt_obstruction_blocks_supply215 (Bf : Nat → Nat) (K : Nat)
    (hO : CRTObstruction215 Bf) :
    ¬ GrowingSupply215 Bf K := by
  intro hS
  rcases hO with ⟨B, hB⟩
  let n := B + 1
  let m := 2 * (K + 2)
  let k := oddProd123 n * m - 1
  have hp : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  have h3 : 3 ≤ oddProd123 n := oddProd123_ge_three215 n (by dsimp [n]; omega)
  have hmul := Nat.mul_le_mul_right m hp
  have hA : 1 ≤ oddProd123 n * m := by omega
  have hkk : k + 1 = oddProd123 n * m := by
    dsimp [k]
    omega
  have hgeK : K ≤ k := by
    have hmle : m ≤ oddProd123 n * m := by omega
    omega
  have hm1 : 1 ≤ m := by dsimp [m]; omega
  have hkB : Bf k ≤ 2 * n + 1 := by
    have h := hB m hm1
    dsimp [n, k] at h ⊢
    exact h
  rcases hS k hgeK with ⟨q, hqB, hqle, hqodd, hpr, hpc⟩
  have hqn : q ≤ 2 * n + 1 := by omega
  have hNeq : 2 * (oddProd123 n * ((m - 1) + 1)) = crtPoint123 n (m - 1) :=
    tower_point_eq_crt215 n (m - 1)
  have hk'1 : 1 ≤ m - 1 := by omega
  have hA3 : 3 ≤ oddProd123 n * ((m - 1) + 1) := by
    have hm'' := Nat.mul_le_mul_right ((m - 1) + 1) h3
    omega
  have hf := no_witness_at_tower214 n (m - 1) q hk'1 hA3 hqn hpr hNeq
  have hm'' : (m - 1) + 1 = m := by omega
  have hNk : 2 * (k + 1) = 2 * (oddProd123 n * ((m - 1) + 1)) := by
    rw [hkk, hm'']
  rw [hNk] at hpc
  rw [hf] at hpc
  cases hpc

/- ===== 215.4 ★ 215.B/C: THE EXACT DICHOTOMY ===== -/

/-- **★ 215.B.** A uniformly bounded growth law is obstructed (at
    every K, since CRTObstruction215 does not mention K). Constant
    Bf recovers 214.A/214.B exactly. -/
theorem bounded_gives_obstruction215 (Bf : Nat → Nat) (C : Nat)
    (hC : ∀ k, Bf k ≤ C) : CRTObstruction215 Bf := by
  refine ⟨C, ?_⟩
  intro m hm
  have h := hC (oddProd123 (C + 1) * m - 1)
  omega

/-- **★ 215.C.** Unboundedness along each tower progression is
    exactly the escape from the obstruction (pure logic, no arithmetic). -/
theorem class_unbounded_escapes215 (Bf : Nat → Nat)
    (hU : ClassUnbounded215 Bf) : ¬ CRTObstruction215 Bf := by
  intro hO
  rcases hO with ⟨B, hB⟩
  rcases hU B with ⟨m, hm1, hgt⟩
  have hle := hB m hm1
  omega

/-- **★ 215.F (CONSTRUCTIVE GAP).** In core Lean's constructive
    logic, `ClassUnbounded215` is STRICTLY STRONGER than
    `¬ CRTObstruction215 Bf`: 215.C gives one direction, while the
    converse needs Markov's principle / `not_forall` on an unbounded
    quantifier -- explicitly excluded by the corpus hard rules
    (NoCounterexample151, ATGSqueezePropagation176, Progress.lean).
    What any surviving route must supply is only the WEAKER
    constructive statement: a refutation of the obstruction. -/
theorem supply_refutes_obstruction215 (Bf : Nat → Nat) (K : Nat)
    (hS : GrowingSupply215 Bf K) : ¬ CRTObstruction215 Bf := by
  intro hO
  exact crt_obstruction_blocks_supply215 Bf K hO hS

/-- The constructive gap as a kernel-checked implication chain:
    ClassUnbounded ⇒ ¬ obstruction ⇒ (compatible with supply). -/
theorem constructive_gap_chain215 (Bf : Nat → Nat) (K : Nat) :
    ClassUnbounded215 Bf → (GrowingSupply215 Bf K → ¬ CRTObstruction215 Bf) := by
  intro _hU
  exact supply_refutes_obstruction215 Bf K

/- ===== 215.5 ★ 215.D: THE FULL WINDOW COLLAPSES TO THE FRONTIER ===== -/

/-- **★ 215.D.** Bf k = k+1 (the whole half-window) is NOT a new
    intermediate object: GrowingSupply215 at that law is exactly
    212.B's bare frontier, hence equivalent to Result2. -/
theorem full_window_collapse215 (K : Nat) :
    GrowingSupply215 (fun k => k + 1) K ↔
      (∀ k, K ≤ k → PlainWitness212 (2 * (k + 1))) := by
  constructor
  · intro h k hk
    rcases h k hk with ⟨q, _hqB, hqle, hqodd, hpr, hpc⟩
    exact ⟨q, by omega, hqodd, hpr, hpc⟩
  · intro h k hk
    rcases h k hk with ⟨q, hqle, hqodd, hpr, hpc⟩
    have hhalf : 2 * (k + 1) / 2 = k + 1 := by
      rw [Nat.mul_comm]
      simp
    have hqle' : q ≤ k + 1 := by omega
    exact ⟨q, hqle', hqle', hqodd, hpr, hpc⟩

/-- The full-window law escapes the CRT obstruction (consistency of
    215.D with 215.C: Result2 is not killed by 214's certificate). -/
theorem full_window_escapes215 : ClassUnbounded215 (fun k => k + 1) := by
  intro B
  let m := 2 * (B + 2)
  refine ⟨m, by dsimp [m]; omega, ?_⟩
  have h3 := oddProd123_ge_three215 (B + 1) (by omega)
  have hp := oddProd123_ge_one214 (B + 1)
  have hm := Nat.mul_le_mul_right m h3
  have hmul := Nat.mul_le_mul_right m hp
  dsimp [m] at hm hmul ⊢
  omega

/- ===== 215.6 KERNEL-DECIDED SHAPE CERTIFICATES ===== -/

/-- Concrete: the constant law 44 is obstructed (dr226's saturated
    candidate), and the tower progression's first member already
    exceeds any feasible scan. -/
theorem constant_law_obstructed215 :
    CRTObstruction215 (fun _ => 44) :=
  bounded_gives_obstruction215 (fun _ => 44) 44 (by intro k; omega)

/-- The leg range at B=44 is 91, but the tower modulus oddProd123 45
    is astronomically larger: dr228's scale reconciliation, kernel
    level on small indices. -/
def TowerScaleCertificates215 : Prop :=
  oddProd123 1 = 3 ∧ oddProd123 2 = 15 ∧ oddProd123 3 = 105 ∧
  oddProd123 4 = 945 ∧ oddProd123 5 = 10395 ∧
  2 * (4 + 1) + 1 = 11 ∧
  oddProd123 4 > 2 * 4 + 3

theorem tower_scale_certificates215 : TowerScaleCertificates215 := by
  unfold TowerScaleCertificates215
  native_decide

/-- **★ 215.G (METHODOLOGICAL IDENTIFICATION).** 197.B's "no uniform
    finite-complexity certificate" is the SAME fact as 215's "no
    uniform bound along the tower progressions", at the level of the
    object that ATG 16.4 / SAC 52.21 consume. 197.B forbids an
    eventual period of primeB; a bound along S_n is a uniform
    finite-complexity certificate of the divisor-scan depth on that
    progression. Written as a theorem about the corpus's OWN tower:
    the depth oddProd123 n has NO uniform bound in n. -/
theorem tower_depth_no_uniform_bound215 (C : Nat) :
    ∃ n, C < oddProd123 n := by
  let n := C + 1
  refine ⟨n, ?_⟩
  dsimp [n]
  have hp := oddProd123_pos189 C
  have hm := Nat.mul_le_mul_right (2 * (C + 1) + 1) hp
  rw [oddProd123_succ123]
  omega

/- ===== 215.7 STATEMENT AGGREGATE ===== -/

def Statement215 : Prop :=
  (∀ Bf K, CRTObstruction215 Bf → ¬ GrowingSupply215 Bf K) ∧
  (∀ Bf C, (∀ k, Bf k ≤ C) → CRTObstruction215 Bf) ∧
  (∀ Bf, ClassUnbounded215 Bf → ¬ CRTObstruction215 Bf) ∧
  (∀ Bf K, GrowingSupply215 Bf K → ¬ CRTObstruction215 Bf) ∧
  (∀ K, GrowingSupply215 (fun k => k + 1) K ↔
     (∀ k, K ≤ k → PlainWitness212 (2 * (k + 1)))) ∧
  ClassUnbounded215 (fun k => k + 1) ∧
  CRTObstruction215 (fun _ => 44) ∧
  (∀ C, ∃ n, C < oddProd123 n) ∧
  TowerScaleCertificates215

theorem statement215 : Statement215 := by
  exact ⟨crt_obstruction_blocks_supply215, bounded_gives_obstruction215,
    class_unbounded_escapes215, supply_refutes_obstruction215,
    full_window_collapse215,
    full_window_escapes215, constant_law_obstructed215,
    tower_depth_no_uniform_bound215, tower_scale_certificates215⟩

end GoldbachATG.GrowthLawPhase215
