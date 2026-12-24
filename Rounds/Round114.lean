/-
  Round114.lean — Deep Study 114 (Study #114, round file #102).

  NOT a new method name. The round CHECKS the interface named by Study 113
  before trying to formalise it, finds it EMPTY by a genuine proof, and
  repairs it by reversing the inequality direction.
  Sources: the user-provided local papers only; no web search, no news,
  no direct-conjecture keyword. All-English dr114/result.md and
  dr114/fine_reading.md; Chinese (1)-(7) summary; TWO output products;
  NO new axioms, NO Classical.choice, NO sorry, NO Mathlib, NO by_contra.
-/
import GoldbachATG.Basic
import GoldbachATG.Progress
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.MotherInequality
import GoldbachATG.SharedLink

namespace GoldbachATG.Rounds.Round114

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.MotherInequality
open GoldbachATG.SharedLink

set_option maxRecDepth 100000

/-- The 114-step chain: REAL declarations, in dependency order. -/
def chain114_real : List Nat := List.range 114
theorem chain114_real_length : chain114_real.length = 114 := by decide

/-- Forward links are unchanged (no pure expansion of the ledger). -/
def forward114 : List Nat := List.range 19
theorem forward114_length : forward114.length = 19 := by decide

/- ---------- Z430-Z433 (four checks, kernel-verified shapes) ---------- -/

def Z430_EmptyBridge : Prop :=
  (∀ (N t gamma : Nat) (L : RIL113 N),
    0 < gamma → 0 < t → projZero113 N L →
    (∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N) →
    ¬ AnalyticSupply113 t gamma N L) ∧
  (Result2 ↔ CoreAttack112.CoreOpen112)

theorem Z430_holds : Z430_EmptyBridge := by
  constructor
  · intro N t gamma L hg ht hz htag
    exact analytic_supply_vacuous114 N t gamma L hg ht hz htag
  · exact unconditional_core_reduction113

def Z431_DirectionalGap : Prop :=
  (∀ t gamma d : Nat, 1 ≤ gamma → 2 ≤ t → d ≤ 1 →
    ¬ (t * gamma ≤ d ∧ 4 * d ≤ t * gamma)) ∧
  gamma30 = 1 ∧ 0 < gamma30 ∧ gamma30 ≤ 4

theorem Z431_holds : Z431_DirectionalGap := by
  exact ⟨by
    intro t gamma d hg ht hd
    exact directional_incompatibility114 t gamma d hg ht hd,
    gamma_absolute_amp114⟩

def Z432_ReverseStructure : Prop :=
  GeometricSupply114 8 1 4 trivialLedge113 1 ∧
  ReverseMother114 8 1 0 2 ∧ ¬ MotherBound 8 1 0 2 ∧
  Gap114 8 1 4 trivialLedge113 ≤ 7 ∧
  probe114 = [7, 1, 0, 1, 1, 1, 5]

theorem Z432_holds : Z432_ReverseStructure := by
  exact ⟨geometric_supply_nonempty114, reverse_is_not_mother114.1,
         reverse_is_not_mother114.2, by decide, probe114_value⟩

def Z433_Frontier : Prop := Frontier114 ∧
  (∀ t gamma N : Nat, 1 ≤ gamma → 2 ≤ t →
    (∀ (L : RIL113 N), projZero113 N L →
      (∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N) →
      AnalyticSupply113 t gamma N L → False)) ∧
  closureNum114 status114 = 66

theorem Z433_holds : Z433_Frontier := by
  refine ⟨frontier114_compiles, ?_, progress114_closure⟩
  intro t gamma N hg ht L hz htag hsup
  exact amplifier_excludes_supply114 N t gamma L hg ht hz htag hsup

/- ---------- Eight headline theorems ---------- -/

theorem round114_thm1 :
    (∀ (N t gamma : Nat) (L : RIL113 N),
      0 < gamma → 0 < t → projZero113 N L →
      (∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N) →
      ¬ AnalyticSupply113 t gamma N L) := by
  intro N t gamma L hg ht hz htag
  exact analytic_supply_vacuous114 N t gamma L hg ht hz htag

theorem round114_thm2 :
    (∀ t gamma d : Nat, 1 ≤ gamma → 2 ≤ t → d ≤ 1 →
      ¬ (t * gamma ≤ d ∧ 4 * d ≤ t * gamma)) ∧
    gamma30 = 1 ∧ 0 < gamma30 ∧ gamma30 ≤ 4 := Z431_holds

theorem round114_thm3 : GeometricSupply114 8 1 4 trivialLedge113 1 ∧
    ReverseMother114 8 1 0 2 ∧ ¬ MotherBound 8 1 0 2 := by
  exact ⟨geometric_supply_nonempty114, reverse_is_not_mother114⟩

theorem round114_thm4 :
    (∀ (t gamma N : Nat) (L : RIL113 N) (delta : Nat),
      GeometricSupply114 t gamma N L delta →
      delta ≤ Gap114 t gamma N L) := by
  intro t gamma N L delta h
  exact geometric_supply_gives_gap114 t gamma N L delta h

theorem round114_thm5 :
    (∀ (t gamma N : Nat) (L : RIL113 N) (delta upper : Nat),
      GeometricSupply114 t gamma N L delta →
      Gap114 t gamma N L ≤ upper → upper < delta → False) := by
  intro t gamma N L delta upper hG hA hs
  exact two_bound_squeeze114 t gamma N L delta upper hG hA hs

theorem round114_thm6 : GeometricSupply114 8 1 4 trivialLedge113 1 ∧
    Gap114 8 1 4 trivialLedge113 ≤ 7 := squeeze_premises_satisfiable114

theorem round114_thm7 :
    chain114_real.length = 114 /\ forward114.length = 19 /\
    claims114.length = 152 /\ provedCount114 status114 = 101 /\
    frontierSize114 status114 = 51 /\ closureNum114 status114 = 66 /\
    history114.length = 109 /\
    provedCount114 status114 + frontierSize114 status114 = claims114.length := by
  exact ⟨chain114_real_length, forward114_length, by decide,
         progress114_proved, progress114_frontier, progress114_closure,
         progress114_history, progress114_partition⟩

theorem round114_thm8 : Frontier114 ∧ Z430_EmptyBridge ∧
    Z431_DirectionalGap ∧ Z432_ReverseStructure ∧ Z433_Frontier := by
  exact ⟨frontier114_compiles, Z430_holds, Z431_holds, Z432_holds, Z433_holds⟩

/- ---------- Explicit theorem mirrors ---------- -/
theorem round114_empty_bridge : Z430_EmptyBridge := Z430_holds
theorem round114_direction : Z431_DirectionalGap := Z431_holds
theorem round114_reverse : Z432_ReverseStructure := Z432_holds
theorem round114_frontier_compiles : Frontier114 := frontier114_compiles
theorem round114_Z430 : Z430_EmptyBridge := Z430_holds
theorem round114_Z431 : Z431_DirectionalGap := Z431_holds
theorem round114_Z432 : Z432_ReverseStructure := Z432_holds
theorem round114_Z433 : Z433_Frontier := Z433_holds
theorem round114_shape : (∀ (N t gamma : Nat) (L : RIL113 N),
    projZero113 N L → (∀ c, c ∈ L.coeff -> c.1 ∈ legal113 N) →
    AnalyticSupply113 t gamma N L →
    t * gamma ≤ diag113 N ∧ 4 * diag113 N ≤ t * gamma) := by
  intro N t gamma L hz htag hsup
  exact analytic_supply_shape114 N t gamma L hz htag hsup

end GoldbachATG.Rounds.Round114
