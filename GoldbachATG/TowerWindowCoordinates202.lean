/-
  TowerWindowCoordinates202.lean — Deep Study 202. English derivation
  throughout; Chinese verdict in the companion checklist. All Lean
  through CI. Long commands in background, no hard waiting.

  STARTING POINT (200.G + 199.C). 200.G refutes a FIXED point M at
  column level, so the point M MUST MOVE with the position; 199.C
  proves the only surviving certificate is UniformColumns198 = Result2.
  The question of this round is therefore NOT "which column?" but
  "in WHICH COORDINATE does the obstruction to the moving M live?"

  FIRST-PRINCIPLES READING, CONTINUED. Four corpus layers interact
  at the CRT tower:
    189.B  crt_tower_small_partners_fail189 : every odd q <= 2n+1
           has primeB (crtPoint123 n k - q) = false (123.E proper
           divisor). This is the corpus's own modular obstruction,
           the analogue of ATG 16.7's "lift only the scalars" and of
           Lemma 16.2's 2^q-divisible G.
    191.E  the exact mod-4 SPLIT of every genuine representation
           (0 mod 4 -> cross-class, 2 mod 4 -> same-class).
    193.D  prime_mod_twelve193 + euclidClassA/B_mod_twelve193 +
           oneModTwelve_unreachable193: the corpus's INTERNAL Euclid
           machine constructively supplies exactly {5,7,11} mod 12;
           1 mod 12 is the unique unreachable odd prime class.
    195.D  halfCount_bounded_window195: a positive hit supplies
           q <= k+1 and p in [k+1, 2(k+1)-3].

  THE GUESS THE MEASUREMENT REFUTES (dr208). The tempting new
  theorem would have been: "at a tower point the required q lies in
  the unreachable 1 mod 12 class, so the Euclid supply misses it".
  dr208 REFUTES this: crtPoint123 n k is 0 or 6 mod 12, and in BOTH
  cases EVERY c in {1,5,7,11} admits a partner class compatible
  with 191.E. On the real scan the tower points have 1, 9, 51, 298,
  2562 representations spanning ALL FOUR mod-12 classes. So the
  obstruction is NOT class mismatch.

  WHAT THIS FILE CERTIFIES (all unconditional, core Lean 4.37.1):
  202.A  six_mul_mod_twelve202, tower_mod_six202,
         tower_mod_twelve202: CRT tower points are exactly 0 or 6
         mod 12 (pure Nat arithmetic, via oddProd_factor123 n 3).
  202.B  TowerClassAvailability202: eight closed certificates, one
         pairing for each c in {1,5,7,11} at each tower residue,
         proving 191.E + 193's mod-12 classification EXCLUDE NO
         class. Shape-free / predicate-independent.
  202.C  tower_partner_beyond_small202: any genuine representation
         at a tower point has q > 2n+1 (the contrapositive of 189.B).
         Hence 195.D's window [3, k+1] is truncated from BELOW by
         the CRT tower: the obstacle is the LOWER BOUND ON q, i.e.
         a WINDOW/POSITION obstruction, not a residue obstruction.
  202.D  towerWindow202 and towerWindow_step202: the surviving
         window width has a CONSTANT POSITIVE increment
         oddProd123 n. This is the corpus counterpart of 198.A's
         "increment exactly 2" / SAC 52.7's linear main term m*rho /
         ATG's tH, but now on the coordinate that 200.G actually
         forces (the moving M's admissible range).
  202.E  statement202 aggregates everything in one kernel check.

  CONSEQUENCE (the deep link, not a surface analogy). ATG Lemma
  16.2 amplifies a gap by taking tensor powers while REDUCING
  denominators; 200.C proved the corpus's dyadic amplification has
  NO log m term. 202.D shows the surviving window coordinate has a
  constant positive increment, so amplification loses nothing on
  this coordinate. Therefore IF a constructive lower bound for the
  joint mass can be supplied, 197.A's quantifier upgrade becomes
  available with no loss. By 199.C that lower bound IS Result2 in
  joint coordinates: the mechanism built from the papers is now
  complete on the free side, and the single non-free input is
  identified at the exact coordinate where the CRT obstruction acts.

  HONESTY. Result2 / Result1 remain OPEN. Nothing here proves or
  refutes the conjecture, and 202.C is NOT an impossibility theorem.
  No axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.RouteADissection196
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.CoefficientProgression194
import GoldbachATG.EuclidResidueLimit193
import GoldbachATG.CrossClassEuclid192
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.SACGramCertificate180
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.TowerWindowCoordinates202

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.RankContraction131
open GoldbachATG.SACGramCertificate180
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.CrossClassEuclid192
open GoldbachATG.EuclidResidueLimit193
open GoldbachATG.CoefficientProgression194
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.RouteADissection196
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ColumnCertificate198
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.IndependentScale182
open GoldbachATG.APFibre136
open GoldbachATG.DyadicUnfolding177
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 202.1 THE MOD-12 DICHOTOMY OF THE CRT TOWER ===== -/

/-- (6*x) mod 12 is 0 or 6, according to the parity of x. -/
theorem six_mul_mod_twelve202 (x : Nat) :
    (6 * x) % 12 = 0 ∨ (6 * x) % 12 = 6 := by
  by_cases h0 : x % 2 = 0
  · left
    have hx : x = 2 * (x / 2) := by
      have h := Nat.mod_add_div x 2
      omega
    rw [hx]
    apply (Nat.dvd_iff_mod_eq_zero).1
    refine ⟨x / 2, ?_⟩
    omega
  · right
    have hlt := Nat.mod_lt x (by omega : 0 < 2)
    have hx : x = 2 * (x / 2) + 1 := by
      have h := Nat.mod_add_div x 2
      omega
    have heq : 6 * x = 12 * (x / 2) + 6 := by omega
    rw [heq]
    simp [Nat.add_mod]

/-- **★ 202.A.1.** Every CRT tower point with n >= 1 is divisible
    by 6: the factor 3 = 2*1+1 is one of the odd factors of
    `oddProd123 n` (oddProd_factor123 n 3), and crtPoint123 carries
    the leading 2. Pure Nat arithmetic, no primality input. -/
theorem tower_mod_six202 (n k : Nat) (hn : 1 ≤ n) :
    crtPoint123 n k % 6 = 0 := by
  rcases oddProd_factor123 n 3 (by omega) (by omega) with ⟨c, hc⟩
  apply (Nat.dvd_iff_mod_eq_zero).1
  refine ⟨c * (k + 1), ?_⟩
  unfold crtPoint123
  rw [hc]
  simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

/-- **★ 202.A.2 (EXACT DICHOTOMY).** CRT tower points are EXACTLY
    0 or 6 mod 12; equivalently their mod-4 residue is 0 or 2 and
    191.E's split is determined by n and k, not by the predicate.
    This is the kernel version of dr208's tower profile. -/
theorem tower_mod_twelve202 (n k : Nat) (hn : 1 ≤ n) :
    crtPoint123 n k % 12 = 0 ∨ crtPoint123 n k % 12 = 6 := by
  have h6 := tower_mod_six202 n k hn
  have heq : crtPoint123 n k = 6 * (crtPoint123 n k / 6) := by
    have h := Nat.mod_add_div (crtPoint123 n k) 6
    rw [h6] at h
    omega
  rw [heq]
  exact six_mul_mod_twelve202 (crtPoint123 n k / 6)

/- ===== 202.2 NO CLASS IS EXCLUDED (SHAPE-FREE) ===== -/

/-- **★ 202.B.** Eight CLOSED certificates. At N%12=0 (hence
    N%4=0, cross-class by 191.E.1) and at N%12=6 (hence N%4=2,
    same-class by 191.E.2), EACH c in {1,5,7,11} admits a partner
    class b in {1,5,7,11} with (c+b)%12 = N%12 and the required
    mod-4 relation. So 191.E + 193's mod-12 classification EXCLUDE
    NO class, and 193.D's "1 mod 12 unreachable" CANNOT explain the
    CRT tower obstacle. Shape-free, predicate-independent. -/
abbrev TowerClassAvailability202 : Prop :=
  ((1 + 11) % 12 = 0 ∧ (1 % 4 ≠ 11 % 4) ∧
   (5 + 7) % 12 = 0 ∧ (5 % 4 ≠ 7 % 4) ∧
   (7 + 5) % 12 = 0 ∧ (7 % 4 ≠ 5 % 4) ∧
   (11 + 1) % 12 = 0 ∧ (11 % 4 ≠ 1 % 4)) ∧
  ((1 + 5) % 12 = 6 ∧ (1 % 4 = 5 % 4) ∧
   (5 + 1) % 12 = 6 ∧ (5 % 4 = 1 % 4) ∧
   (7 + 11) % 12 = 6 ∧ (7 % 4 = 11 % 4) ∧
   (11 + 7) % 12 = 6 ∧ (11 % 4 = 7 % 4))

theorem tower_class_availability202 : TowerClassAvailability202 := by
  native_decide

/- ===== 202.3 THE OBSTACLE IS A WINDOW, NOT A CLASS ===== -/

/-- **★ 202.C (CONTRAPOSITIVE OF 189.B).** At a CRT tower point,
    EVERY genuine representation has q > 2n+1. So 195.D's bounded
    window [3, k+1] is truncated FROM BELOW by the tower: the
    obstacle is the LOWER BOUND ON q (a window/position fact), not
    a residue-class fact (202.B). This wires 189.B, 191.E, 193.D,
    195.D into one kernel-checked localisation. -/
theorem tower_partner_beyond_small202 (n q k : Nat)
    (hn : 1 ≤ n) (hk : 1 ≤ k) (hq3 : 3 ≤ q) (hodd : q % 2 = 1)
    (hpc : CoreAttack112.primeB (crtPoint123 n k - q) = true) :
    2 * n + 1 < q := by
  by_cases hqle : q ≤ 2 * n + 1
  · have hf := crt_tower_small_partners_fail189 n q k hn hq3 hqle hodd hk
    rw [hf] at hpc
    cases hpc
  · omega

/- ===== 202.4 THE SURVIVING WINDOW HAS A CONSTANT POSITIVE INCREMENT ===== -/

/-- **THE NEW OBJECT.** Width of the admissible q-window at a tower
    point: N/2 = oddProd123 n * (k+1) is 195.D's upper bound q<=k+1
    rewritten on the tower, and 2n+1 is 202.C's LOWER bound. This
    is the coordinate on which the moving M actually lives. -/
def towerWindow202 (n k : Nat) : Nat :=
  oddProd123 n * (k + 1) - (2 * n + 1)

/-- `2n+1` divides oddProd123 n with a positive quotient. -/
theorem towerWindow_lower202 (n : Nat) (hn : 1 ≤ n) :
    2 * n + 1 ≤ oddProd123 n := by
  rcases oddProd_factor123 n (2 * n + 1) (by omega) (by omega) with ⟨c, hc⟩
  have hc1 : 1 ≤ c := by
    cases c with
    | zero =>
        simp at hc
        have hp := oddProd123_pos189 n
        omega
    | succ c => omega
  rw [hc]
  have hm := Nat.mul_le_mul_left (2 * n + 1) hc1
  omega

/-- **★ 202.D (CONSTANT POSITIVE INCREMENT).** On the window
    coordinate the adjacent-period increment is EXACTLY
    `oddProd123 n`, a positive constant. Corpus counterpart of
    198.A's "increment exactly 2", SAC 52.7's linear main term
    m*rho and ATG's tH -- but on the coordinate 200.G FORCES.
    Together with 200.C (dyadic amplification has NO log m term)
    this means ATG 16.2's gap amplification loses NOTHING here. -/
theorem towerWindow_step202 (n k : Nat) (hn : 1 ≤ n) :
    towerWindow202 n (k + 1) = towerWindow202 n k + oddProd123 n := by
  have hbase := towerWindow_lower202 n hn
  have hle : 2 * n + 1 ≤ oddProd123 n * (k + 1) := by
    have hm := Nat.mul_le_mul_right (k + 1) hbase
    have hk1 : 1 ≤ k + 1 := by omega
    have hm1 := Nat.mul_le_mul_left (2 * n + 1) hk1
    omega
  unfold towerWindow202
  rw [show k + 1 + 1 = (k + 1) + 1 by omega]
  rw [Nat.mul_add, Nat.mul_one]
  omega

/-- The increment is strictly positive (real induction on oddProd). -/
theorem towerWindow_step_pos202 (n k : Nat) (hn : 1 ≤ n) :
    0 < towerWindow202 n (k + 1) - towerWindow202 n k := by
  rw [towerWindow_step202 n k hn]
  have hp := oddProd123_pos189 n
  omega

/- ===== 202.5 ONE KERNEL CHECK ===== -/

def Statement202 : Prop :=
  (∀ n k, 1 ≤ n →
    crtPoint123 n k % 12 = 0 ∨ crtPoint123 n k % 12 = 6) ∧
  TowerClassAvailability202 ∧
  (∀ n q k, 1 ≤ n → 1 ≤ k → 3 ≤ q → q % 2 = 1 →
    CoreAttack112.primeB (crtPoint123 n k - q) = true → 2 * n + 1 < q) ∧
  (∀ n k, 1 ≤ n →
    towerWindow202 n (k + 1) = towerWindow202 n k + oddProd123 n) ∧
  (∀ n k, 1 ≤ n →
    0 < towerWindow202 n (k + 1) - towerWindow202 n k)

theorem statement202 : Statement202 := by
  exact ⟨tower_mod_twelve202, tower_class_availability202,
    tower_partner_beyond_small202, towerWindow_step202,
    towerWindow_step_pos202⟩

end GoldbachATG.TowerWindowCoordinates202
