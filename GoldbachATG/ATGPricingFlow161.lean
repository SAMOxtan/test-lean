/-
  ATGPricingFlow161.lean — Deep Study 161: ATG AMPLIFICATION ON THE
  CORPUS PRECISION AXIS (Study 161, after the 160 pricing-skeleton round).

  NO new interface theorem about the conjecture, NO new shadow
  model, NO new target Iff, NO new certificate family, NO new bound
  ON THE TARGET, NO new axiom, NO analytic input. All objects are
  finite Nat bookkeeping of ATG's OWN pricing grammar, now mounted
  on the corpus precision ladder twoPow148 (148/150).

  THE NEW QUESTION (not a restatement of 160). 160 integerised
  ATG's pricing skeleton but left `two_error_contradiction160`
  needing THREE inputs: `hstab`, `hgap : 49*h <= gap`, `hC : C <= h`.
  161 asks whether ATG's OWN amplification mechanism SUPPLIES the
  latter two when `gap` and `C` are placed on the corpus precision
  axis A -> twoPow148 A, i.e. ATG's "A -> infinity / digit count ->
  infinity instead of N -> infinity". Answer: YES, with an EXPLICIT
  finite precision rate A + c + u + 15 and an EXPLICIT tensor
  multiplier g >= 98. Thus the contradiction needs only the
  stability estimate plus c >= 1 and a positive format cost.
-/
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.ATGPricing160

namespace GoldbachATG.ATGPricingFlow161

open GoldbachATG.Progress
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.UniversalGauge157
open GoldbachATG.GaugeConservation156
open GoldbachATG.ExistenceInvariant158
open GoldbachATG.InvariantLocalization159
open GoldbachATG.ATGPricing160

set_option maxRecDepth 100000

/- ===== 161.A THE PRECISION-AXIS PRICING OBJECTS ===== -/

/-- ATG's tensor-power gap at finite precision A: g * 2^A. -/
def atgGap161 (g A : Nat) : Nat := g * twoPow148 A

/-- ATG's polynomial format/certificate cost at finite precision A. -/
def atgCost161 (u c A : Nat) : Nat := u + c * A

/-- The EXPLICIT finite precision at which ATG amplification wins. -/
def atgAmplifiedPrecision161 (A c u : Nat) : Nat := A + c + u + 15

/- ===== 161.B EXACT RECURSIONS ON THE PRECISION AXIS ===== -/

theorem atgGap_succ161 (g A : Nat) :
    atgGap161 g (A + 1) = 2 * atgGap161 g A := by
  simp only [atgGap161, twoPow_succ148]
  rw [Nat.mul_add]
  omega

theorem atgCost_succ161 (u c A : Nat) :
    atgCost161 u c (A + 1) = atgCost161 u c A + c := by
  simp only [atgCost161, Nat.mul_succ]
  omega

theorem atgGap_pos161 (g A : Nat) (hg : 1 ≤ g) : 1 ≤ atgGap161 g A := by
  have hp := twoPow_pos148 A
  dsimp [atgGap161]
  exact Nat.mul_pos hg hp

/- ===== 161.C TWO REAL INDUCTIONS ON twoPow148 ===== -/

/-- Monotonicity of the precision ladder (real induction on B). -/
theorem twoPow_mono161 (A B : Nat) (h : A ≤ B) :
    twoPow148 A ≤ twoPow148 B := by
  induction B generalizing A with
  | zero =>
      have hA : A = 0 := by omega
      subst A
      exact le_refl _
  | succ B ih =>
      by_cases hA : A ≤ B
      · rw [twoPow_succ148]
        have hi := ih A hA
        have hp := twoPow_pos148 B
        omega
      · have hA' : A = B + 1 := by omega
        subst A
        exact le_refl _

/-- **161.C HEADLINE (power beats the linear coefficient).**
    `c * B <= 2^(B+c)` for ALL c,B, by a REAL induction on c.
    This is ATG Lemma 16.2's "t = ceil(J^B)" in the exact finite
    form needed on the corpus precision axis. -/
theorem twoPow_mul_le161 (c B : Nat) : c * B ≤ twoPow148 (B + c) := by
  induction c with
  | zero => simp
  | succ c ih =>
      have hge := twoPow_ge_self150 (B + c)
      have hB : B ≤ twoPow148 (B + c) := by omega
      have hidx : B + (c + 1) = (B + c) + 1 := by omega
      rw [hidx, twoPow_succ148]
      have hmul : (c + 1) * B = c * B + B := by
        simp [Nat.add_mul]
      rw [hmul]
      omega

/- ===== 161.D HEADLINE — ATG AMPLIFICATION SUPPLIES hgap ===== -/

/-- **HEADLINE 161.D (ATG GAP DOMINATES 49 x FORMAT COST).**
    For every tensor multiplier `g >= 98` and EVERY finite precision
    A, the EXPLICIT amplified precision `A+c+u+15` makes
    `49 * atgCost161 u c A <= atgGap161 g (A+c+u+15)`.
    This is precisely the `hgap : 49*h <= gap` input of 160's
    `two_error_contradiction160`, now SUPPLIED by ATG's own
    amplification (161.C) instead of assumed. All inequalities are
    Nat-linear with explicit `Nat.mul_le_mul_left` /
    `Nat.mul_le_mul_right` witnesses; `omega` never infers a
    product inequality. -/
theorem atg_gap_dominates_49_cost161 (g u c A : Nat) (hg : 98 ≤ g) :
    49 * atgCost161 u c A ≤ atgGap161 g (A + c + u + 15) := by
  have hmul := twoPow_mul_le161 c (A + u + 15)
  have hidx : (A + u + 15) + c = A + c + u + 15 := by omega
  rw [hidx] at hmul
  have hcA : c * A ≤ c * (A + u + 15) := Nat.mul_le_mul_left c (by omega)
  have hcA' : c * A ≤ twoPow148 (A + c + u + 15) := le_trans hcA hmul
  have hgeB := twoPow_ge_self150 (A + c + u + 15)
  have hu : u ≤ twoPow148 (A + c + u + 15) := by omega
  have hcost : atgCost161 u c A ≤
      twoPow148 (A + c + u + 15) + twoPow148 (A + c + u + 15) := by
    dsimp [atgCost161]
    omega
  have h49 : 49 * atgCost161 u c A ≤ 98 * twoPow148 (A + c + u + 15) := by
    have hw := Nat.mul_le_mul_left 49 hcost
    omega
  have hg' := Nat.mul_le_mul_right (twoPow148 (A + c + u + 15)) hg
  dsimp [atgGap161]
  omega

/- ===== 161.E HEADLINE — TWO-ERROR ABSURDITY ON THE CORPUS AXIS ===== -/

/-- **HEADLINE 161.E (THE CONTRADICTION NEEDS ONLY STABILITY).**
    If ATG's two-error stability estimate holds at the amplified
    precision with a genuine denominator `c >= 1`, a genuine tensor
    multiplier `g >= 98`, and a positive format cost, then FALSE.
    `hC` is reflexivity (`h = C`); `hgap` comes from 161.D. So of
    160's three inputs ONLY `hstab` remains an analytic assumption.
    NOT a claim about the conjecture: `hstab` is an explicit
    HYPOTHESIS, not a theorem. -/
theorem atg_two_error_absurd161 (c r u g A : Nat)
    (hc : 1 ≤ c) (hg : 98 ≤ g) (hh : 1 ≤ atgCost161 u c A)
    (hstab : twoErrorLHS160 c r (atgGap161 g (A + c + u + 15)) ≤
             twoErrorRHS160 c (atgCost161 u c A)) : False := by
  have hgap := atg_gap_dominates_49_cost161 g u c A hg
  exact two_error_contradiction160 c r (atgCost161 u c A)
    (atgGap161 g (A + c + u + 15)) (atgCost161 u c A)
    hstab hgap (le_refl _) hh hc

/- ===== 161.F KERNEL-CERTIFIED FALSIFICATION CONTROL ===== -/

/-- **161.F (AMPLIFICATION IS NOT DECORATIVE).** At the UN-amplified
    precision A the dominance FAILS for the explicit witness
    (u,c,A,g) = (5,7,3,98): 1274 > 784, while at the amplified
    precision it holds. Computed independently in
    `dr161/check.py` BEFORE being stated. -/
theorem no_amplification_fails161 :
    ¬ (49 * atgCost161 5 7 3 ≤ atgGap161 98 3) ∧
    (49 * atgCost161 5 7 3 ≤ atgGap161 98 (3 + 7 + 5 + 15)) := by
  native_decide

/-- Closed certificate values, all computed independently in
    Python BEFORE being stated. -/
theorem certificates161 :
    twoPow148 15 = 32768 ∧
    atgCost161 2 3 4 = 14 ∧
    atgGap161 98 15 = 3211264 ∧
    (7 * 9 ≤ twoPow148 (9 + 7)) ∧
    (49 * atgCost161 5 7 3 = 1274) ∧
    (atgGap161 98 3 = 784) ∧
    (784 < 1274) ∧
    (49 * atgCost161 5 7 3 ≤ atgGap161 98 (3 + 7 + 5 + 15)) ∧
    (atgGap161 98 (3 + 7 + 5 + 15) = 105226698752) := by
  native_decide

/- ===== 161.G FRONTIER LEDGER ===== -/

def Frontier161 : Prop :=
  (∀ g A, atgGap161 g (A + 1) = 2 * atgGap161 g A) ∧
  (∀ u c A, atgCost161 u c (A + 1) = atgCost161 u c A + c) ∧
  (∀ A B, A ≤ B → twoPow148 A ≤ twoPow148 B) ∧
  (∀ c B, c * B ≤ twoPow148 (B + c)) ∧
  (∀ g u c A, 98 ≤ g →
    49 * atgCost161 u c A ≤ atgGap161 g (A + c + u + 15)) ∧
  (∀ c r u g A, 1 ≤ c → 98 ≤ g → 1 ≤ atgCost161 u c A →
    twoErrorLHS160 c r (atgGap161 g (A + c + u + 15)) ≤
      twoErrorRHS160 c (atgCost161 u c A) → False) ∧
  (¬ (49 * atgCost161 5 7 3 ≤ atgGap161 98 3) ∧
    (49 * atgCost161 5 7 3 ≤ atgGap161 98 (3 + 7 + 5 + 15))) ∧
  Frontier160

theorem frontier161_compiles : Frontier161 := by
  exact ⟨atgGap_succ161, atgCost_succ161, twoPow_mono161,
    twoPow_mul_le161, atg_gap_dominates_49_cost161,
    atg_two_error_absurd161, no_amplification_fails161,
    frontier160_compiles⟩

end GoldbachATG.ATGPricingFlow161
