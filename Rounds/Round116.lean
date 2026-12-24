/-
  Round116.lean — Deep Study 116 (Study #116, round file #104).

  NOT a new method name, NOT an execution of Study 115 section 7's
  suggestion. The round changes the KIND of proof object: a real
  ARITHMETIC DECOMPOSITION of the corpus's own counter `rC`, yielding a
  strictly stronger unconditional upper bound and locating the missing
  analytic input as a pi-type lower bound.

  Sources: user's local papers only (dr116/fine_reading.md), no web
  search, no news, no direct-conjecture keyword. All-English
  dr116/result.md; Chinese (1)-(7) summary; TWO output products.
  No new axioms, no Classical.choice, no sorry, no Mathlib.
-/
import GoldbachATG.Basic
import GoldbachATG.Progress
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round116

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain116_real : List Nat := List.range 116
theorem chain116_real_length : chain116_real.length = 116 := by decide
def forward116 : List Nat := List.range 19
theorem forward116_length : forward116.length = 19 := by decide

/- ---------- Z438-Z441 ---------- -/

def Z438_ArithmeticDecomposition : Prop :=
  (∀ N, diag113 N = 1 → 1 ≤ rC N) ∧
  (∀ N, excStep115 N + diag113 N ≤ 1) ∧
  (∀ N, excCount115 N + diagSum116 N ≤ N + 1) ∧
  (∀ N, excCount115 N ≤ N + 1 - diagSum116 N)

theorem Z438_holds : Z438_ArithmeticDecomposition := by
  exact ⟨diag_one_implies_rep116, excStep_diag_le_one116,
         excCount_add_diag_le116, sharp_upper116⟩

def Z439_StrictSharpening : Prop :=
  (excCount115 32 = 1 ∧ diagSum116 32 = 6 ∧
   excCount115 32 ≤ 33 - diagSum116 32 ∧ 33 - diagSum116 32 < 33) ∧
  (∀ N, 4 ≤ N → 1 ≤ diagSum116 N) ∧
  (∀ N k, diagSum116 N ≤ diagSum116 (N + k)) ∧
  probe116 = [0, 1, 1, 0, 0, 1, 2, 6, 1, 7]

theorem Z439_holds : Z439_StrictSharpening := by
  exact ⟨strictly_stronger116, diagSum116_ge_one116,
         diagSum116_mono116, probe116_value⟩

def Z440_LocatedAnalyticGap : Prop :=
  (∀ (f : Nat -> Nat), ExcRate115 f →
     ∀ B, diagSum116 (f B) ≤ f B + 1 - B) ∧
  (∀ (f : Nat -> Nat), ExcRate115 f →
     (∀ B, f B + 1 - diagSum116 (f B) < B) → False) ∧
  (∀ (f : Nat -> Nat) (a : Nat), 0 < a →
     (∀ B, a * B ≤ excCount115 (f B)) →
     (∀ B, f B + 1 - diagSum116 (f B) < a * B) → False)

theorem Z440_holds : Z440_LocatedAnalyticGap := by
  refine ⟨?_, ?_, ?_⟩
  · intro f hr
    exact rate_bounds_diagsum116 f hr
  · intro f hr hk
    exact sharpened_upper_cannot_kill_rate116 f hr hk
  · intro f a ha hl hs
    exact closing_threshold116 f a ha hl hs

def Z441_Frontier : Prop :=
  Frontier116 ∧
  (∀ (f : Nat -> Nat) (err : Nat -> Nat) (a b : Nat), 0 < a →
     (∀ B, a * B ≤ b * excCount115 (f B)) →
     (∀ N, b * (excCount115 N + diagSum116 N) ≤ err N) →
     (∀ B, err (f B) < a * B) → False) ∧
  (Result2 ↔ StableExc115) ∧
  closureNum116 status116 = 66

theorem Z441_holds : Z441_Frontier := by
  refine ⟨frontier116_compiles, ?_, result2_iff_stable_exc115,
          progress116_closure⟩
  intro f err a b ha hl hu hs
  exact two_bound_squeeze_diagsum116 f err a b ha hl hu hs

/- ---------- Eight headline theorems ---------- -/

theorem round116_thm1 :
    (∀ N, diag113 N = 1 → 1 ≤ rC N) ∧
    (∀ N, excStep115 N + diag113 N ≤ 1) := by
  exact ⟨diag_one_implies_rep116, excStep_diag_le_one116⟩

theorem round116_thm2 :
    (∀ N, excCount115 N + diagSum116 N ≤ N + 1) ∧
    (∀ N, excCount115 N ≤ N + 1 - diagSum116 N) := by
  exact ⟨excCount_add_diag_le116, sharp_upper116⟩

theorem round116_thm3 : Z439_StrictSharpening := Z439_holds

theorem round116_thm4 :
    (∀ (f : Nat -> Nat), ExcRate115 f →
      ∀ B, diagSum116 (f B) ≤ f B + 1 - B) := by
  intro f hr
  exact rate_bounds_diagsum116 f hr

theorem round116_thm5 :
    (∀ (f : Nat -> Nat), ExcRate115 f →
      (∀ B, f B + 1 - diagSum116 (f B) < B) → False) := by
  intro f hr hk
  exact sharpened_upper_cannot_kill_rate116 f hr hk

theorem round116_thm6 :
    (∀ (f : Nat -> Nat) (a : Nat), 0 < a →
      (∀ B, a * B ≤ excCount115 (f B)) →
      (∀ B, f B + 1 - diagSum116 (f B) < a * B) → False) := by
  intro f a ha hl hs
  exact closing_threshold116 f a ha hl hs

theorem round116_thm7 :
    chain116_real.length = 116 /\ forward116.length = 19 /\
    claims116.length = 154 /\ provedCount116 status116 = 103 /\
    frontierSize116 status116 = 51 /\ closureNum116 status116 = 66 /\
    history116.length = 111 /\
    provedCount116 status116 + frontierSize116 status116 = claims116.length := by
  exact ⟨chain116_real_length, forward116_length, by decide,
         progress116_proved, progress116_frontier, progress116_closure,
         progress116_history, progress116_partition⟩

theorem round116_thm8 : Frontier116 ∧ Z438_ArithmeticDecomposition ∧
    Z439_StrictSharpening ∧ Z440_LocatedAnalyticGap ∧ Z441_Frontier := by
  exact ⟨frontier116_compiles, Z438_holds, Z439_holds, Z440_holds, Z441_holds⟩

/- ---------- Explicit mirrors ---------- -/
theorem round116_decomposition : Z438_ArithmeticDecomposition := Z438_holds
theorem round116_sharpening : Z439_StrictSharpening := Z439_holds
theorem round116_gap : Z440_LocatedAnalyticGap := Z440_holds
theorem round116_frontier_compiles : Frontier116 := frontier116_compiles
theorem round116_Z438 : Z438_ArithmeticDecomposition := Z438_holds
theorem round116_Z439 : Z439_StrictSharpening := Z439_holds
theorem round116_Z440 : Z440_LocatedAnalyticGap := Z440_holds
theorem round116_Z441 : Z441_Frontier := Z441_holds
theorem round116_self_pairing : (∀ N, N % 2 = 0 → N - N / 2 = N / 2) := by
  intro N h
  exact half_self_sub116 N h

end GoldbachATG.Rounds.Round116
