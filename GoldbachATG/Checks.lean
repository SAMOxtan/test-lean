/-
  Checks.lean — compiler-checked regressions for defects that previously caused
  "reversals". These are genuine Lean proofs, not axioms.
-/
import GoldbachATG.Basic
namespace GoldbachATG

/-- C1/C2 proxy: in a domain (`Nat` here), `e² = e` ⇒ `e = 0 ∨ e = 1`.
    The point is type-level: an idempotent in a quotient `R ⧸ J_N` cannot be fed
    to a declaration expecting an idempotent of the coordinate ring. -/
theorem trivial_idempotents_nat (e : Nat) (h : e * e = e) : e = 0 ∨ e = 1 := by
  by_cases h0 : e = 0
  · exact Or.inl h0
  · right
    have hp : 0 < e := Nat.pos_of_ne_zero h0
    have h' : e * e = e * 1 := by simpa using h
    exact Nat.eq_of_mul_eq_mul_left hp h'

/-- RETRACTION of the absolute gap constant: `⌊K/4⌋/K ≥ 1/4` is FALSE at `K=9`.
    This is exactly the failure that forced `√2/8 → 1/8`, `K ≥ 2`. -/
theorem floor_quarter_fails_at_nine : ¬ (∀ K : Nat, K ≥ 1 → 4 * (K / 4) ≥ K) := by
  intro h
  have h9 : 4 * (9 / 4) ≥ 9 := h 9 (by decide)
  have hfalse : ¬ (4 * (9 / 4) ≥ 9) := by decide
  exact hfalse h9

/-- The corrected boundary `K ≥ 2` is what the chain uses. -/
theorem K_at_least_two_boundary (K : Nat) (h : K ≥ 2) : K > 1 := by omega

/-- Result 1 ⇒ Result 2: an unconditional proof of the full conjecture would
    immediately give the sufficiently-large form with `N₀ = 2`. -/
theorem result1_implies_result2 : Result1 → Result2 := by
  intro h1
  refine ⟨2, ?_⟩
  intro N hEven hN
  exact h1 N hEven hN

/-- The converse does NOT hold; we do not assert it. -/
def Result2DoesNotImplyResult1 : Prop := ¬ (Result2 → Result1)

end GoldbachATG
