/-
  Round115.lean — Deep Study 115 (Study #115, round file #103).

  NOT a new method name and NOT an execution of Study 114 section 7's
  suggestion. The round DEFORMS the target: it replaces the unsolved
  unconditional statement by an exact equivalence with eventual
  constancy of a computable exception counter, then proves that the
  ERH two-bound engine cannot be transported onto it with only the
  unconditionally available upper bounds.

  Sources: user's local papers only (dr115/fine_reading.md), no web
  search, no news, no direct-conjecture keyword. All-English
  dr115/result.md; Chinese (1)-(7) summary; TWO output products.
  No new axioms, no Classical.choice, no sorry, no Mathlib.
-/
import GoldbachATG.Basic
import GoldbachATG.Progress
import GoldbachATG.CoreAttack112
import GoldbachATG.Ledge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round115

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.Ledge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain115_real : List Nat := List.range 115
theorem chain115_real_length : chain115_real.length = 115 := by decide
def forward115 : List Nat := List.range 19
theorem forward115_length : forward115.length = 19 := by decide

/- ---------- Z434-Z437 ---------- -/

def Z434_Deformation : Prop :=
  (Result2 ↔ StableExc115) ∧
  (StableExc115 ↔ CoreAttack112.CoreOpen112) ∧
  (∀ N, excCount115 N ≤ N + 1)

theorem Z434_holds : Z434_Deformation := by
  exact ⟨result2_iff_stable_exc115, stable_iff_core115, excCount115_le_succ115⟩

def Z435_ArithmeticDirectionalGap : Prop :=
  ExcUpper115 (fun N => N + 1) ∧
  (∀ (f : Nat -> Nat), ExcRate115 f → ∀ B, B ≤ f B + 1) ∧
  (∀ (f : Nat -> Nat), ExcRate115 f → ExcUpper115 (fun N => N + 1) →
     (∀ B, (fun N => N + 1) (f B) < B) → False)

theorem Z435_holds : Z435_ArithmeticDirectionalGap := by
  refine ⟨excUpper_succ_satisfiable115, ?_, ?_⟩
  · intro f hr
    exact rate_lower_bound_on_position115 f hr
  · intro f hr hu hk
    exact trivial_upper_cannot_kill_rate115 f hr hu hk

def Z436_ClosingThreshold : Prop :=
  (∀ (f : Nat -> Nat) (err : Nat -> Nat) (a b : Nat), 0 < a →
     (∀ B, a * B ≤ b * excCount115 (f B)) →
     (∀ N, b * excCount115 N ≤ err N) →
     (∀ B, err (f B) < a * B) → False) ∧
  (excCount115 32 = 1 ∧ rC 2 = 0 ∧ rC 4 = 1) ∧
  probe115 = [0, 1, 1, 1, 0, 1, 3, 1, 7]

theorem Z436_holds : Z436_ClosingThreshold := by
  refine ⟨?_, ?_, probe115_value⟩
  · intro f err a b ha hl hu hs
    exact two_bound_squeeze_exc115 f err a b ha hl hu hs
  · exact ⟨head_certificate115.1, head_certificate115.2.2.2.1,
           head_certificate115.2.2.2.2.1⟩

def Z437_Frontier : Prop :=
  Frontier115 ∧
  (excCount115 2 = 1 ∧ excCount115 0 = 0 ∧ excBool115 2 = true ∧
   excBool115 4 = false) ∧
  closureNum115 status115 = 66

theorem Z437_holds : Z437_Frontier := by
  exact ⟨frontier115_compiles,
         ⟨head_certificate115.2.1, head_certificate115.2.2.1,
          head_certificate115.2.2.2.2.2.1,
          head_certificate115.2.2.2.2.2.2⟩,
         progress115_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round115_thm1 : Result2 ↔ StableExc115 := result2_iff_stable_exc115

theorem round115_thm2 : (∀ N, excCount115 N ≤ N + 1) ∧
    (∀ N k, excCount115 N ≤ excCount115 (N + k)) := by
  exact ⟨excCount115_le_succ115, by
    intro N k
    exact excCount115_mono115 N k⟩

theorem round115_thm3 : StableExc115 ↔ CoreAttack112.CoreOpen112 := stable_iff_core115

theorem round115_thm4 :
    (∀ (f : Nat -> Nat), ExcRate115 f → ∀ B, B ≤ f B + 1) := by
  intro f hr
  exact rate_lower_bound_on_position115 f hr

theorem round115_thm5 :
    (∀ (f : Nat -> Nat), ExcRate115 f → ExcUpper115 (fun N => N + 1) →
       (∀ B, (fun N => N + 1) (f B) < B) → False) := by
  intro f hr hu hk
  exact trivial_upper_cannot_kill_rate115 f hr hu hk

theorem round115_thm6 :
    (∀ (f : Nat -> Nat) (err : Nat -> Nat) (a b : Nat), 0 < a →
      (∀ B, a * B ≤ b * excCount115 (f B)) →
      (∀ N, b * excCount115 N ≤ err N) →
      (∀ B, err (f B) < a * B) → False) := by
  intro f err a b ha hl hu hs
  exact two_bound_squeeze_exc115 f err a b ha hl hu hs

theorem round115_thm7 :
    chain115_real.length = 115 /\ forward115.length = 19 /\
    claims115.length = 153 /\ provedCount115 status115 = 102 /\
    frontierSize115 status115 = 51 /\ closureNum115 status115 = 66 /\
    history115.length = 110 /\
    provedCount115 status115 + frontierSize115 status115 = claims115.length := by
  exact ⟨chain115_real_length, forward115_length, by decide,
         progress115_proved, progress115_frontier, progress115_closure,
         progress115_history, progress115_partition⟩

theorem round115_thm8 : Frontier115 ∧ Z434_Deformation ∧
    Z435_ArithmeticDirectionalGap ∧ Z436_ClosingThreshold ∧ Z437_Frontier := by
  exact ⟨frontier115_compiles, Z434_holds, Z435_holds, Z436_holds, Z437_holds⟩

/- ---------- Explicit mirrors ---------- -/
theorem round115_deformation : Z434_Deformation := Z434_holds
theorem round115_gap : Z435_ArithmeticDirectionalGap := Z435_holds
theorem round115_threshold : Z436_ClosingThreshold := Z436_holds
theorem round115_frontier_compiles : Frontier115 := frontier115_compiles
theorem round115_Z434 : Z434_Deformation := Z434_holds
theorem round115_Z435 : Z435_ArithmeticDirectionalGap := Z435_holds
theorem round115_Z436 : Z436_ClosingThreshold := Z436_holds
theorem round115_Z437 : Z437_Frontier := Z437_holds

end GoldbachATG.Rounds.Round115
