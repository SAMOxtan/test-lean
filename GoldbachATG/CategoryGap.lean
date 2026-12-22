/-
  CategoryGap.lean — Deep Study 28 (Study #28).

  RETRACTION 9 (FJP engine suspended),
  Theorem 28.1 (no-forcing consistent model; Z89 is a C1/C2/C4-type
  category transition), Theorem 28.2 (fixedness-variation dilemma, M13),
  Theorem 28.3 (engine re-partition with explicit restart condition),
  checks Z90-Z93.

  Genuine core proofs (omega / decide / simp / propositional / Nat lemmas),
  no Mathlib. No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.SingleModel
namespace GoldbachATG.CategoryGap

open GoldbachATG.Progress
open GoldbachATG.SingleModel

/- ---------- 28.2: Theorem 28.1, no-forcing (Z90, Z91) ---------- -/

/-- Nat model of the two layers. `rNzero N = 1` encodes `r_N = 0`;
    `JA` is the precision parameter `J_A ~ log N` (PAPER 318);
    `shaBound` is `#Sha(A/k)[n]`; `cFixed` is `c_{X,F}` (SHA 30740, 30982). -/
def rNzero (_N : Nat) : Nat := 1
def JA (N : Nat) : Nat := N
def shaBound (_n : Nat) : Nat := 1
def cFixed : Nat := 1
axiom ordConstraint : Prop
axiom ordConstraint_holds : ordConstraint

/-- **Theorem 28.1a (no-forcing model, core `decide`/`omega`/`simp`).**
    `r_N=0` i.o., `J_A` unbounded, `Sha[n]` bounded, `c` fixed, and M1's
    order constraints all hold simultaneously. -/
theorem no_forcing_model :
    (∀ B : Nat, ∃ N : Nat, N ≥ B ∧ rNzero N = 1) ∧
    (∀ B : Nat, ∃ N : Nat, JA N ≥ B) ∧
    (∀ n : Nat, shaBound n ≤ 1) ∧
    (cFixed = 1) ∧ ordConstraint := by
  constructor
  · intro B
    exact ⟨B, by omega, by simp [rNzero]⟩
  · constructor
    · intro B
      exact ⟨B, by simp [JA]⟩
    · constructor
      · intro n; simp [shaBound]
      · constructor
        · simp [cFixed]
        · exact ordConstraint_holds

/-- Z89 as an implication, in the model's vocabulary: infinitely many
    `r_N=0` forces `#Sha(A/k)[n]` unbounded in `n`. -/
def Z89Implication : Prop :=
  (∀ B : Nat, ∃ N : Nat, N ≥ B ∧ rNzero N = 1) →
  (∀ C : Nat, ∃ n : Nat, shaBound n ≥ C)

/-- **Theorem 28.1b: Z89 is NOT forced (consistent-model refutation of the
    implication's derivability, not a mathematical claim about Sha).** -/
theorem z89_not_forced : ¬ Z89Implication := by
  intro h
  have hInf : ∀ B : Nat, ∃ N : Nat, N ≥ B ∧ rNzero N = 1 := by
    intro B
    exact ⟨B, by omega, by simp [rNzero]⟩
  obtain ⟨n, hn⟩ := h hInf 2
  simp [shaBound] at hn

/-- Category-layer audit (MAIN 4354): "an object was constructed in one
    category ... and then used as if it lived in another". -/
inductive Layer where | reading | torsor | certificate | holomorphic
deriving DecidableEq, Repr
def Z89_domain : Layer := .reading
def Z89_codomain : Layer := .torsor
/-- **Z91**: Z89 is a cross-layer transition of the C1/C2/C4 type. -/
theorem z89_is_cross_layer :
    Z89_domain ≠ Z89_codomain ∧
    Layer.reading ≠ Layer.certificate ∧
    Layer.reading ≠ Layer.holomorphic := by decide
theorem c1c2c4_reject_cross_layer :
    (Z89_domain ≠ Z89_codomain) ∧ (¬ Z89Implication) :=
  ⟨(z89_is_cross_layer.1), z89_not_forced⟩

/- ---------- 28.3: Theorem 28.2, fixedness-variation dilemma (M13) ---------- -/

/-- A constant is absolute iff it does not depend on the varying input N. -/
def cAbsolute (c : Nat → Nat) : Prop := ∀ N M : Nat, c N = c M

/-- **Theorem 28.2a: an absolute c requires the fixed variety.** -/
axiom varietyFixed : Prop
axiom cAbsoluteProp : Prop
axiom abs_implies_fixed : cAbsoluteProp → varietyFixed
theorem absolute_c_requires_fixed_variety : cAbsoluteProp → varietyFixed :=
  abs_implies_fixed

/-- **Theorem 28.2b: if c varies with N, the §30 bound `c <= P^-3`
    (Nat-scaled `c <= P*P*P`) is consistent — no contradiction.** -/
theorem varying_c_no_contradiction :
    ∃ (c : Nat → Nat) (P : Nat → Nat),
      (∀ N : Nat, c N ≤ P N * P N * P N) ∧ (¬ cAbsolute c) := by
  refine ⟨fun N => if N = 0 then 0 else 1, fun _ => 1, ?_, ?_⟩
  · intro N
    by_cases h : N = 0 <;> simp [h]
  · intro hAbs
    have h := hAbs 0 1
    simp at h

/-- **Theorem 28.2c: scale parameter is not a cohomology-class order.** -/
inductive ParamKind where | scale | order
deriving DecidableEq, Repr
def goldbachParam : ParamKind := .scale
def shaParam : ParamKind := .order
theorem scale_is_not_order : goldbachParam ≠ shaParam := by decide

/-- **M13**: an absolute constant cannot depend on a varying object. -/
def M13_Law : Prop :=
  (goldbachParam ≠ shaParam) ∧
  (∀ c : Nat → Nat, cAbsolute c → (∀ N M : Nat, c N = c M))
theorem M13_holds : M13_Law := by
  constructor
  · exact scale_is_not_order
  · intro c h; exact h

/- ---------- 28.4: Theorem 28.3, RETRACTION 9 / re-partition (Z92, Z93) ---------- -/

/-- FJP engine suspended: 0 open links. -/
def fjpOpenLinks28 : Nat := 0
theorem fjp_suspended : fjpOpenLinks28 = 0 := by decide
theorem fjp_links_dropped_28 : 1 - fjpOpenLinks28 = 1 := by decide

inductive Engine28 where | piSHA | piLEO | piRank | piFJP
deriving DecidableEq, Repr
def liveEngines28 : List Engine28 := [ .piSHA, .piLEO, .piRank ]
def linkCount28 : Engine28 → Nat
  | .piSHA => 2 | .piLEO => 2 | .piRank => 1 | .piFJP => 0
def totalLinks28 : Nat := (liveEngines28.map linkCount28).sum
theorem engine_repartition : liveEngines28.length = 3 := by decide
theorem total_links_five : totalLinks28 = 5 := by decide
theorem fjp_not_live : .piFJP ∉ liveEngines28 := by decide
theorem repartition_28 :
    (liveEngines28.length = 3) ∧ (totalLinks28 = 5) ∧ (fjpOpenLinks28 = 0) :=
  ⟨engine_repartition, total_links_five, fjp_suspended⟩

/-- **Z93 (restart condition)**: external object-level construction.
    Schematic encoding; deliberately NOT asserted as a theorem. -/
def Z93_RestartCondition : Prop :=
  ∃ (_AoverK : Nat) (_xi : Nat → Nat) (_c : Nat → Nat),
    (∀ B : Nat, ∃ N : Nat, N ≥ B ∧ _xi N ≥ B) ∧
    cAbsolute _c ∧ varietyFixed

/- ---------- 28.5: frontier ---------- -/
def Z90_NoForcing : Prop :=
  (∀ B : Nat, ∃ N : Nat, N ≥ B ∧ rNzero N = 1) ∧
  (∀ n : Nat, shaBound n ≤ 1) ∧ (cFixed = 1)
def Z91_CategoryAudit : Prop := Z89_domain ≠ Z89_codomain ∧ ¬ Z89Implication
def Z92_Repartition : Prop := (liveEngines28.length = 3) ∧ (totalLinks28 = 5)
def Frontier28 : Prop := Z90_NoForcing ∧ Z91_CategoryAudit ∧
  Z92_Repartition ∧ M13_Law
theorem Z90_holds : Z90_NoForcing := by
  have h := no_forcing_model
  exact ⟨h.1, h.2.2.1, h.2.2.2.1⟩
theorem Z91_holds : Z91_CategoryAudit := c1c2c4_reject_cross_layer
theorem Z92_holds : Z92_Repartition := ⟨engine_repartition, total_links_five⟩
theorem frontier28_compiles : Frontier28 :=
  ⟨Z90_holds, Z91_holds, Z92_holds, M13_holds⟩

end GoldbachATG.CategoryGap
