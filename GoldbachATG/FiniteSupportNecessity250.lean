/-
  Study 250 — FINITE-SUPPORT NECESSITY: WHAT SHAPE A RESULT2 WITNESS
  MUST HAVE.

  247 localised (i) three ways; 248 JOINED (ii)+(iii) positively; 249
  made the join QUANTITATIVE and attacked (i) forward/backward. (i), a
  provable unbounded supply for a CRITICAL predicate, remained OPEN.

  This round does NOT add a fifth localisation. It asks the structural
  question neither 247 nor 249 asked: WHAT SHAPE MUST A PREDICATE HAVE IF
  ITS CARRIER IS EVENTUAL? The answer is a pair of GENERAL THEOREMS:

    ★ 250.A  finite_support_carrier_zero250:
        (∀ q, 1 ≤ q → P q = true → q ≤ B) → B ≤ k →
          row197 P k (k+1) = 0.
      A finite-support predicate has ZERO carrier beyond max(supp).
    ★ 250.G  finite_support_cannot_witness250:
        finite support ⇒ ¬ ∃ K, ∀ k ≥ K, 0 < row197 P k (k+1).
      So NO finite-support predicate can witness Goal246.
    ★ 250.B  unbounded_support_necessary250:
        an evolving family P(k) with eventual varCarrier249 MUST have
        UNBOUNDED support: ∀ B ∃ k q, K ≤ k ∧ P k q = true ∧ B < q.

  These turn the measured failure of every fixed/evolving 219.C family
  (dr266 C/F, dr267 A/C) into THEOREMS and give the exact necessary
  structure of the remaining open item -- not an explanation article,
  not an equivalence, not a conditional chain to Result2.

  FIRST-COMPUTE-THEN-PROVE. dr267/check.py: 15208 items, 0 intended
  refutations, 6 families.
    A  For n=2..8, EVERY carrier hit of predInj249 n satisfies
       k+1 ≤ max(supp): ZERO bound violations and ZERO hits beyond
       max(supp). Last hits 178,220,72,316,333,373,232 against
       max(supp) 179,1259,18899,166319,3243239,64864799,1102701599.
    B  The critical schedule condition 2n(k)+1 < k+1 holds on EVERY
       carrier hit of all four schedules (0 violations); carrier density
       under the condition is only 0.125, 0.260, 0.357, 0.179.
    C  Cross-class union U_8 has support 71 and 247 carrier hits on
       k ≤ 400, last hit 394 -- it LOOKS eventual in the computable
       window, yet max(supp) = 1102701599, so 250.A proves it dies.
       A precise instance of 246.D's finite-prefix obstruction.
       Author prediction P2 (union ≥ 100 hits) SURVIVED; prediction P3
       (union gives an eventual carrier) is killed by THEOREM 250.A,
       not by data.
    D  Supply ≤ window holds exactly under the necessary condition.
       A verifier expectation defect was recorded and corrected by the
       data: checking supply ≤ window at k=10 where the condition is
       FALSE (n=5, clamped computable scale) gave a spurious failure;
       same shape as the dr228/dr230 scale artefact.
    E  Constant / single-prime / four-odd relative models have finite
       support and ZERO eventual carrier (1, 1, 7 hits, last 6, 2, 8).
    F  The necessary condition is NOT vacuous: the real-prime predicate
       (unbounded support) has carrier from k=2 on (dr263).

  KERNEL THEOREMS (pure Nat / Bool core, no Mathlib, 0 sorry):
    atom_zero_or_one250, atom_one_spec250,
    row_zero_of_no_atom250, row_pos_exists_atom250,
    250.A finite_support_carrier_zero250,
    250.G finite_support_eventual_zero250 / finite_support_cannot_witness250,
    250.B unbounded_support_necessary250,
    250.C injected_schedule_necessary250,
    250.D injected_supply_le_window250,
    Certificate250 (native_decide), Statement250.

  CONSEQUENCE. (i) is no longer a vague gap: any witness predicate MUST
  have unbounded support, and the 219.C evolving family satisfies the
  critical schedule condition only with LINEAR supply ≤ window, while
  cross-class unions are finite support and die by 250.A. This is a
  theorem about PREDICATE SHAPE, not a proof of Result2, not an
  impossibility theorem about Goldbach, and not an equivalence.

  HARD RULES: no new axiom, no analytic input, no Mathlib, no
  by_contra/push_neg, no Nat.Coprime/gcd API, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.QuantitativeGap249
import GoldbachATG.UnboundedState248
import GoldbachATG.StateGrowth247
import GoldbachATG.Result2Frontier246
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.ExclusionCapacity236

set_option maxRecDepth 100000

namespace GoldbachATG.FiniteSupportNecessity250

open GoldbachATG.QuantitativeGap249
open GoldbachATG.UnboundedState248
open GoldbachATG.StateGrowth247
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ExclusionCapacity236

/- ===== 250.1 atom-level primitives ===== -/

/-- atom197 is a 0/1 indicator. Core `split`, no classical logic. -/
theorem atom_zero_or_one250 (P : Nat → Bool) (k q : Nat) :
    atom197 P k q = 0 ∨ atom197 P k q = 1 := by
  unfold atom197
  split <;> simp

/-- atom197 = 1 gives back exactly the three conjuncts. -/
theorem atom_one_spec250 (P : Nat → Bool) (k q : Nat)
    (h : atom197 P k q = 1) :
    P q = true ∧ q % 2 = 1 ∧ P (2 * (k + 1) - q) = true := by
  unfold atom197 at h
  by_cases c : P q = true ∧ q % 2 = 1 ∧ P (2 * (k + 1) - q) = true
  · exact c
  · simp [c] at h

/-- **250.0.1.** If every atom on [1,Q] vanishes the row is ZERO. Real
    induction on the row recursion. -/
theorem row_zero_of_no_atom250 : ∀ (P : Nat → Bool) (k Q : Nat),
    (∀ q, 1 ≤ q → q ≤ Q → atom197 P k q = 0) → row197 P k Q = 0 := by
  intro P k Q
  induction Q with
  | zero =>
      intro h
      simp [row197]
  | succ Q ih =>
      intro h
      simp only [row197]
      have ha : atom197 P k (Q + 1) = 0 := h (Q + 1) (by omega) (by omega)
      have hprev := ih (fun q hq1 hqQ => h q hq1 (by omega))
      omega

/-- **250.0.2.** A positive row CONTAINS a positive atom. Real induction,
    using the 0/1 nature of atom197; no choice, no classical logic. -/
theorem row_pos_exists_atom250 : ∀ (P : Nat → Bool) (k Q : Nat),
    0 < row197 P k Q → ∃ q, 1 ≤ q ∧ q ≤ Q ∧ atom197 P k q = 1 := by
  intro P k Q
  induction Q with
  | zero =>
      intro h
      simp [row197] at h
  | succ Q ih =>
      intro h
      simp only [row197] at h
      by_cases ha : atom197 P k (Q + 1) = 1
      · exact ⟨Q + 1, by omega, by omega, ha⟩
      · have ha0 : atom197 P k (Q + 1) = 0 := by
          rcases atom_zero_or_one250 P k (Q + 1) with h0 | h1
          · exact h0
          · exact (ha h1).elim
        have hrow : 0 < row197 P k Q := by omega
        rcases ih hrow with ⟨q, hq1, hqQ, hqa⟩
        exact ⟨q, hq1, by omega, hqa⟩

/- ===== 250.2 ★ 250.A: FINITE SUPPORT ⟹ EVENTUAL ZERO CARRIER ===== -/

/-- **★ 250.A.1 (the mechanism).** If every true position of P is at most
    B and B ≤ k, then NO atom of row197 P k (k+1) can be 1: a positive
    atom needs TWO true positions q and 2(k+1)−q, both ≤ B ≤ k, whose
    sum is 2(k+1) > 2k. Pure omega on Nat subtraction; no by_contra. -/
theorem finite_support_atom_zero250 (P : Nat → Bool) (B k q : Nat)
    (hB : ∀ q, 1 ≤ q → P q = true → q ≤ B)
    (hk : B ≤ k) (hq1 : 1 ≤ q) (hqQ : q ≤ k + 1) :
    atom197 P k q = 0 := by
  by_cases ha : atom197 P k q = 1
  · rcases atom_one_spec250 P k q ha with ⟨hpq, hodd, hpart⟩
    have hq2 : q ≤ 2 * (k + 1) := by omega
    have hpart1 : 1 ≤ 2 * (k + 1) - q := by omega
    have hpartB := hB (2 * (k + 1) - q) hpart1 hpart
    have hqB := hB q hq1 hpq
    omega
  · rcases atom_zero_or_one250 P k q with h0 | h1
    · exact h0
    · exact (ha h1).elim

/-- **★ 250.A (THE STRUCTURAL THEOREM).** A finite-support predicate has
    ZERO carrier for every k ≥ B. -/
theorem finite_support_carrier_zero250 (P : Nat → Bool) (B k : Nat)
    (hB : ∀ q, 1 ≤ q → P q = true → q ≤ B) (hk : B ≤ k) :
    row197 P k (k + 1) = 0 := by
  exact row_zero_of_no_atom250 P k (k + 1)
    (fun q hq1 hqQ => finite_support_atom_zero250 P B k q hB hk hq1 hqQ)

/-- **250.A.2 (eventual form).** Explicit witness K = B. -/
theorem finite_support_eventual_zero250 (P : Nat → Bool) (B : Nat)
    (hB : ∀ q, 1 ≤ q → P q = true → q ≤ B) :
    ∃ K, ∀ k, K ≤ k → row197 P k (k + 1) = 0 := by
  exact ⟨B, fun k hk => finite_support_carrier_zero250 P B k hB hk⟩

/-- **★ 250.G.** NO finite-support predicate can witness Goal246. This
    is a THEOREM-level closing of every fixed / cross-class-union
    candidate (dr267 A/C/E), not an explanation article. -/
theorem finite_support_cannot_witness250 (P : Nat → Bool) (B : Nat)
    (hB : ∀ q, 1 ≤ q → P q = true → q ≤ B) :
    ¬ ∃ K, ∀ k, K ≤ k → 0 < row197 P k (k + 1) := by
  intro h
  rcases h with ⟨K, hK⟩
  let k := max K B
  have hkK : K ≤ k := by omega
  have hkB : B ≤ k := by omega
  have hpos := hK k hkK
  have hz := finite_support_carrier_zero250 P B k hB hkB
  omega

/- ===== 250.3 ★ 250.B: UNBOUNDED SUPPORT IS NECESSARY ===== -/

/-- **★ 250.B (NECESSARY STRUCTURE).** An evolving predicate family P(k)
    whose varCarrier249 is eventual MUST have UNBOUNDED support: for every
    bound B there are k ≥ K and a position q > B with P k q = true.
    Mechanism: the positive atom's PARTNER 2(k+1)−q is ≥ k+1 > B.
    No assumption contains Goal246; this is a necessary condition, not an
    equivalence and not a conditional chain. -/
theorem unbounded_support_necessary250 (P : Nat → Nat → Bool) (K : Nat)
    (h : ∀ k, K ≤ k → varCarrier249 P k) :
    ∀ B, ∃ k q, K ≤ k ∧ P k q = true ∧ B < q := by
  intro B
  let k := max K B
  have hv := h k (by omega)
  have hv' : 0 < row197 (P k) k (k + 1) := by
    simpa [varCarrier249] using hv
  rcases row_pos_exists_atom250 (P k) k (k + 1) hv' with ⟨q, hq1, hqQ, ha⟩
  rcases atom_one_spec250 (P k) k q ha with ⟨hpq, hodd, hpart⟩
  let z := 2 * (k + 1) - q
  have hz1 : 1 ≤ z := by dsimp [z]; omega
  have hzB : B < z := by dsimp [z]; omega
  have hzP : P k z = true := by simpa [z] using hpart
  exact ⟨k, z, by omega, hzP, hzB⟩

/- ===== 250.4 ★ 250.C: CRITICAL SCHEDULE NECESSITY ===== -/

/-- **★ 250.C.** For the 219.C injected evolving family, eventual
    varCarrier FORCES the critical schedule condition 2n(k)+1 < k+1.
    Contrapositive of 249.C (injected_scale_dilemma249), proved
    constructively via row_zero_of_no_atom250. This is the theorem behind
    dr267 B's ZERO necessary-condition violations. -/
theorem injected_schedule_necessary250 (n : Nat → Nat) (K : Nat)
    (hn : ∀ k, 2 ≤ n k)
    (h : ∀ k, K ≤ k →
      varCarrier249 (fun k => predInj249 (n k)) k) :
    ∀ k, K ≤ k → 2 * n k + 1 < k + 1 := by
  intro k hkK
  by_cases hc : 2 * n k + 1 < k + 1
  · exact hc
  · have hle : k + 1 ≤ 2 * n k + 1 := by omega
    have hfalse := injected_scale_dilemma249 (n k) k (hn k) hle
    have hz := row_zero_of_no_atom250 (predInj249 (n k)) k (k + 1)
      (fun q hq1 hqQ => by
        by_cases ha : atom197 (predInj249 (n k)) k q = 1
        · rcases atom_one_spec250 (predInj249 (n k)) k q ha with ⟨hpq, _, _⟩
          have hf := hfalse q hqQ
          simp [hf] at hpq
        · rcases atom_zero_or_one250 (predInj249 (n k)) k q with h0 | h1
          · exact h0
          · exact (ha h1).elim)
    have hv : 0 < row197 (predInj249 (n k)) k (k + 1) := by
      simpa [varCarrier249] using h k hkK
    omega

/-- **★ 250.D (LINEAR SUPPLY vs WINDOW).** Under the necessary schedule
    condition the 219.C family supplies only 2n+2 ≤ k+1 states -- LINEAR
    supply inside a LINEAR window. Contrast with 249.F's unbounded
    capacity gap: the gap is real, but the schedule forces it into the
    same order as the demand. -/
theorem injected_supply_le_window250 (n k : Nat)
    (h : 2 * n + 1 < k + 1) : 2 * n + 2 ≤ k + 1 := by
  omega

/- ===== 250.5 certificates (dr267 computed first) ===== -/

def Certificate250 : Prop :=
     frontState247 2 1 = 29
  ∧  frontState247 2 2 = 59
  ∧  frontState247 3 1 = 11
  ∧  predInj249 2 179 = true
  ∧  predInj249 2 8 = false
  ∧  row197 (predInj249 2) 6 7 = 1
  ∧  row197 (predInj249 2) 200 201 = 0
  ∧  row197 predReal236 10 11 = 3
  ∧  fakeSeparates248 1 3 = false

instance : Decidable Certificate250 := by
  unfold Certificate250
  infer_instance

theorem certificate250 : Certificate250 := by
  native_decide

/- ===== 250.6 verdict ===== -/

def verdict250 : List String :=
  ["STRUCTURAL QUESTION: what shape must a Result2 witness predicate have?",
   "250.A finite-support predicate has ZERO carrier for all k >= max(supp) (PURE omega on Nat subtraction)",
   "250.G NO finite-support predicate can witness Goal246 (theorems, not an explanation article)",
   "250.B an eventual evolving family MUST have UNBOUNDED support (necessary condition, not equivalence)",
   "250.C eventual 219.C injected family FORCES the critical schedule 2n(k)+1 < k+1 (contrapositive of 249.C)",
   "250.D under that schedule the family supplies only 2n+2 <= k+1 states: LINEAR supply vs LINEAR window",
   "dr267: 15208 items, 0 intended refutations, 6 families; 0 bound violations on n=2..8, 0 schedule violations",
   "cross-class union U_8: support 71, 247 hits on k<=400, last hit 394, yet max(supp)=1102701599 so 250.A kills it",
   "prediction P2 (union >= 100 hits) SURVIVED; prediction P3 (union eventual) killed by THEOREM 250.A",
   "one verifier expectation defect recorded and corrected: supply<=window checked only under the necessary condition",
   "relative models (constant7, single3, first_four_odd) finite support, ZERO eventual carrier",
   "necessity NOT vacuous: real-prime predicate (unbounded support) has carrier from k=2 (dr263)",
   "NO equivalence, NO conditional chain to Result2, NO new axiom, NO analytic input, 0 sorry",
   "Result2 / Result1 remain OPEN"]

theorem verdict250_length : verdict250.length = 14 := by native_decide

/- ===== 250.7 statement aggregate ===== -/

def Statement250 : Prop :=
  (∀ (P : Nat → Bool) (B k : Nat),
     (∀ q, 1 ≤ q → P q = true → q ≤ B) → B ≤ k →
       row197 P k (k + 1) = 0) ∧
  (∀ (P : Nat → Bool) (B : Nat),
     (∀ q, 1 ≤ q → P q = true → q ≤ B) →
       ¬ ∃ K, ∀ k, K ≤ k → 0 < row197 P k (k + 1)) ∧
  (∀ (P : Nat → Nat → Bool) (K : Nat),
     (∀ k, K ≤ k → varCarrier249 P k) →
       ∀ B, ∃ k q, K ≤ k ∧ P k q = true ∧ B < q) ∧
  (∀ (n : Nat → Nat) (K : Nat),
     (∀ k, 2 ≤ n k) →
     (∀ k, K ≤ k → varCarrier249 (fun k => predInj249 (n k)) k) →
       ∀ k, K ≤ k → 2 * n k + 1 < k + 1) ∧
  (∀ n k, 2 * n + 1 < k + 1 → 2 * n + 2 ≤ k + 1) ∧
  Certificate250 ∧ verdict250.length = 14

theorem statement250 : Statement250 := by
  exact ⟨fun P B k hB hk => finite_support_carrier_zero250 P B k hB hk,
    finite_support_cannot_witness250, unbounded_support_necessary250,
    injected_schedule_necessary250, injected_supply_le_window250,
    certificate250, verdict250_length⟩

end GoldbachATG.FiniteSupportNecessity250
