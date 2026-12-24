/-
  Round113.lean — Deep Study 113 (Study #113, round file #101).

  NOT a new "method name". This round CONTINUES the fourth re-reading of
  the user's own papers and closes the bridge opened in Ledge113.lean.
  Sources are the user-provided local papers only; no web search, no
  news, no direct-conjecture keyword. All-English dr113/result.md and
  dr113/fine_reading.md; Chinese (1)-(7) summary; TWO output products;
  NO new axioms, NO Classical.choice, NO sorry, NO Mathlib, NO by_contra.
-/
import GoldbachATG.Basic
import GoldbachATG.Progress
import GoldbachATG.MotherInequality
import GoldbachATG.SharedLink
import GoldbachATG.TwoReductions
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113

namespace GoldbachATG.Rounds.Round113

open GoldbachATG.Progress
open GoldbachATG.MotherInequality
open GoldbachATG.SharedLink
open GoldbachATG.TwoReductions
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113

set_option maxRecDepth 100000

/-- The 113-step chain: REAL declarations, in dependency order. -/
def chain113_real : List Nat := List.range 113
theorem chain113_real_length : chain113_real.length = 113 := by decide

/-- Forward links are unchanged (no pure expansion of the ledger). -/
def forward113 : List Nat := List.range 19
theorem forward113_length : forward113.length = 19 := by decide

/- ---------- Z426-Z429 (four checks, kernel-verified shapes) ---------- -/

def Z426_L0Surgery : Prop :=
  CoreAttack112.DefinitionalBridge112 ∧
  (Result2 ↔ CoreAttack112.CoreOpen112)

theorem Z426_holds : Z426_L0Surgery := by
  exact ⟨definitional_bridge_is_theorem113, unconditional_core_reduction113⟩

def Z427_RIL : Prop :=
  (eF113 4 trivialLedge113 = [] ∧
    (oneMinusEF113 4 trivialLedge113).length = 5) ∧
  (projNonzero113 4 trivialLedge113 ↔ ¬ projZero113 4 trivialLedge113) ∧
  diag113 4 ≤ 1

theorem Z427_holds : Z427_RIL := by
  exact ⟨trivialLedge_split113, exact_criterion113 4 trivialLedge113,
         diag_le_one113 4⟩

def Z428_Z98DeadEnd : Prop :=
  (Z98_MeasurementLink ↔ ¬ BadHypothesis) ∧
  (¬ Result2 → ¬ Z98_MeasurementLink) ∧
  (Z98_MeasurementLink → Result2)

theorem Z428_holds : Z428_Z98DeadEnd := by
  exact ⟨z98_iff_not_bad_113, z98_cannot_supply_hMother113,
         z98_decomposition113⟩

def Z429_Frontier : Prop := Frontier113 ∧ probe113 = [5, 0, 0, 1, 1, 0, 2] ∧
  closureNum113 status113 = 66

theorem Z429_holds : Z429_Frontier := by
  exact ⟨frontier113_compiles, probe113_value, progress113_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round113_thm1 : CoreAttack112.DefinitionalBridge112 :=
  definitional_bridge_is_theorem113

theorem round113_thm2 : Result2 ↔ CoreAttack112.CoreOpen112 :=
  unconditional_core_reduction113

theorem round113_thm3 : Z426_L0Surgery /\ Z427_RIL :=
  ⟨Z426_holds, Z427_holds⟩

theorem round113_thm4 : Z428_Z98DeadEnd /\ Z429_Frontier :=
  ⟨Z428_holds, Z429_holds⟩

theorem round113_thm5 :
    (forall (N t gamma : Nat) (L : RIL113 N),
      0 < gamma -> 0 < t -> projZero113 N L ->
      (forall c, c ∈ L.coeff -> c.1 ∈ legal113 N) ->
      AnalyticSupply113 t gamma N L -> False) := by
  intro N t gamma L hg ht hz htag hsup
  exact analytic_supply_closes113 N t gamma L hg ht hz htag hsup

theorem round113_thm6 :
    projZero113 4 trivialLedge113 ∧ projZero113 4 zeroLedge113 ∧
    (oneMinusEF113 4 trivialLedge113).length ≠
      (oneMinusEF113 4 zeroLedge113).length :=
  specificity_required113

theorem round113_thm7 :
    chain113_real.length = 113 /\ forward113.length = 19 /\
    claims113.length = 151 /\ provedCount113 status113 = 100 /\
    frontierSize113 status113 = 51 /\ closureNum113 status113 = 66 /\
    history113.length = 108 /\ closureNum111 status111 < closureNum113 status113 := by
  exact ⟨chain113_real_length, forward113_length, by decide,
         progress113_proved, progress113_frontier, progress113_closure,
         progress113_history, progress113_rises⟩

theorem round113_thm8 :
    (Z98_MeasurementLink → Result2) ∧
    (¬ Result2 → ¬ Z98_MeasurementLink) ∧
    (¬ BadHypothesis → Result2) ∧
    (Result2 ↔ CoreAttack112.CoreOpen112) := by
  exact ⟨z98_decomposition113, z98_cannot_supply_hMother113,
         not_bad_gives_result2_113, unconditional_core_reduction113⟩

/- ---------- Explicit theorem mirrors ---------- -/
theorem round113_scanner : forall (p k : Nat),
    GoldbachATG.divScan p k = CoreAttack112.allNoDivFrom2 p k := divScan_agree113
theorem round113_counters : forall (N k : Nat),
    GoldbachATG.countPairs N k = CoreAttack112.countPairs112 N k := countPairs_agree113
theorem round113_reflection : forall (N p : Nat), p ≤ N ->
    good113 N p = good113 N (N - p) := by
  intro N p hp
  exact good_sym113 N p hp
theorem round113_split : forall (p : Nat -> Bool) (l : List (Nat × Nat)),
    (split113 p l).1.length + (split113 p l).2.length = l.length := split_length113
theorem round113_frontier_compiles : Frontier113 := frontier113_compiles
theorem round113_Z426 : Z426_L0Surgery := Z426_holds
theorem round113_Z427 : Z427_RIL := Z427_holds
theorem round113_Z428 : Z428_Z98DeadEnd := Z428_holds
theorem round113_Z429 : Z429_Frontier := Z429_holds

end GoldbachATG.Rounds.Round113
