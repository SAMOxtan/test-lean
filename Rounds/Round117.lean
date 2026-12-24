/-
  Round117.lean — Deep Study 117 (Study #117, round file #105).

  NOT a new method name and NOT an execution of Study 116 section 7.
  The round builds REAL prime-number theory in core Lean (classical
  prime-counting function, index-doubling identity, parity density
  bound, Euclid's new-prime theorem and effective Euclid rate) and
  proves the DEFINITIVE quantitative theorem that the Euclid chain
  cannot inhabit the ERH incompatibility condition.

  Sources: user's local papers only (dr117/fine_reading.md), no web
  search, no news, no direct-conjecture keyword. All-English
  dr117/result.md; Chinese (1)-(7) summary; TWO output products.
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
import GoldbachATG.PrimeDensity117
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round117

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain117_real : List Nat := List.range 117
theorem chain117_real_length : chain117_real.length = 117 := by decide
def forward117 : List Nat := List.range 19
theorem forward117_length : forward117.length = 19 := by decide

/- ---------- Z442-Z445 ---------- -/

def Z442_IndexDoubling : Prop :=
  (∀ N, diagSum116 N = piCount117 (N / 2 + 1)) ∧
  (∀ k, 2 * piCount117 k ≤ k + 3) ∧
  (∀ N, 4 * diagSum116 N ≤ N + 8) ∧
  (∀ N, 3 * N ≤ 4 * (N + 1 - diagSum116 N) + 12)

theorem Z442_holds : Z442_IndexDoubling := by
  exact ⟨diagSum_eq_pi117, piCount117_le_half117,
         diagSum_quarter117, sharpening_ceiling117⟩

def Z443_Euclid : Prop :=
  (∀ k, 2 ≤ k → CoreAttack112.primeB (2 * k) = false) ∧
  (∀ k, k + 2 ≤ euclidBound117 k) ∧
  (∀ k, 2 ^ k ≤ euclidBound117 k) ∧
  (∀ n, 1 ≤ n → ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧
     p ≤ fac117 n + 1) ∧
  (∀ k, k + 1 ≤ piCount117 (euclidBound117 k + 1)) ∧
  probe117 = [0, 1, 2, 4, 2, 6, 2, 3, 7, 6, 1]

theorem Z443_holds : Z443_Euclid := by
  exact ⟨primeB_even_false117, euclidBound117_ge_add117,
         euclidBound117_ge_pow117, newPrime117, euclidRate117,
         probe117_value⟩

def Z444_QuantitativeGap : Prop :=
  (∀ (f : Nat -> Nat) (a : Nat), DensityReq117 f a →
     ∀ B, 3 * f B ≤ 4 * (a * B)) ∧
  (∀ (f : Nat -> Nat) (a : Nat), DensityReq117 f a →
     ∀ B, f B + 2 - a * B ≤ diagSum116 (f B)) ∧
  (∀ a, ¬ DensityReq117 euclidBound117 a)

theorem Z444_holds : Z444_QuantitativeGap := by
  exact ⟨density_req_linear117, density_req_needs_density117,
         euclid_rate_cannot_certify117⟩

def Z445_Frontier : Prop :=
  Frontier117 ∧
  (∀ j, (4 + j) * (4 + j) ≤ 2 ^ (4 + j)) ∧
  (Result2 ↔ StableExc115) ∧
  closureNum117 status117 = 66

theorem Z445_holds : Z445_Frontier := by
  exact ⟨frontier117_compiles, pow_ge_sq_shift117,
         result2_iff_stable_exc115, progress117_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round117_thm1 :
    (∀ N, diagSum116 N = piCount117 (N / 2 + 1)) ∧
    (∀ N, 4 * diagSum116 N ≤ N + 8) := by
  exact ⟨diagSum_eq_pi117, diagSum_quarter117⟩

theorem round117_thm2 :
    (∀ k, 2 ≤ k → CoreAttack112.primeB (2 * k) = false) ∧
    (∀ k, 2 * piCount117 k ≤ k + 3) ∧
    (∀ N, 3 * N ≤ 4 * (N + 1 - diagSum116 N) + 12) := by
  exact ⟨primeB_even_false117, piCount117_le_half117, sharpening_ceiling117⟩

theorem round117_thm3 :
    (∀ n, 1 ≤ n → ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧
       p ≤ fac117 n + 1) := newPrime117

theorem round117_thm4 :
    (∀ k, k + 1 ≤ piCount117 (euclidBound117 k + 1)) ∧
    (∀ k, 2 ^ k ≤ euclidBound117 k) ∧
    (∀ k, k + 2 ≤ euclidBound117 k) := by
  exact ⟨euclidRate117, euclidBound117_ge_pow117, euclidBound117_ge_add117⟩

theorem round117_thm5 :
    (∀ (f : Nat -> Nat) (a : Nat), DensityReq117 f a →
       ∀ B, 3 * f B ≤ 4 * (a * B)) ∧
    (∀ (f : Nat -> Nat) (a : Nat), DensityReq117 f a →
       ∀ B, f B + 2 - a * B ≤ diagSum116 (f B)) := by
  exact ⟨density_req_linear117, density_req_needs_density117⟩

theorem round117_thm6 :
    (∀ j, (4 + j) * (4 + j) ≤ 2 ^ (4 + j)) ∧
    (∀ a, ¬ DensityReq117 euclidBound117 a) := by
  exact ⟨pow_ge_sq_shift117, euclid_rate_cannot_certify117⟩

theorem round117_thm7 :
    chain117_real.length = 117 /\ forward117.length = 19 /\
    claims117.length = 155 /\ provedCount117 status117 = 104 /\
    frontierSize117 status117 = 51 /\ closureNum117 status117 = 67 /\
    history117.length = 112 /\
    provedCount117 status117 + frontierSize117 status117 = claims117.length := by
  exact ⟨chain117_real_length, forward117_length, by decide,
         progress117_proved, progress117_frontier, progress117_closure,
         progress117_history, progress117_partition⟩

theorem round117_thm8 : Frontier117 ∧ Z442_IndexDoubling ∧
    Z443_Euclid ∧ Z444_QuantitativeGap ∧ Z445_Frontier := by
  exact ⟨frontier117_compiles, Z442_holds, Z443_holds, Z444_holds, Z445_holds⟩

/- ---------- Explicit mirrors ---------- -/
theorem round117_index_doubling : Z442_IndexDoubling := Z442_holds
theorem round117_euclid : Z443_Euclid := Z443_holds
theorem round117_gap : Z444_QuantitativeGap := Z444_holds
theorem round117_frontier_compiles : Frontier117 := frontier117_compiles
theorem round117_Z442 : Z442_IndexDoubling := Z442_holds
theorem round117_Z443 : Z443_Euclid := Z443_holds
theorem round117_Z444 : Z444_QuantitativeGap := Z444_holds
theorem round117_Z445 : Z445_Frontier := Z445_holds

end GoldbachATG.Rounds.Round117
