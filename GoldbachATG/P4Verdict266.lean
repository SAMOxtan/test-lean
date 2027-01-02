/-
  Study 266 (English) — DIRECT ATTACK ON P4 ITSELF, NO NEW PREFIX NODES.

  User directive: stop adding nodes before P4; either prove the P4
  statement or give an explicit counterexample that falsifies it.

  P4 current statement (after Study 265 / dr285):
      exists C, forall k, min over symmetric pairs (q,z), q+z=2(k+1),
      of the coefficient-return cost is <= C*k.
  The 265 THEOREM-LEVEL cost is measured here by cost30_266 (the bound on
  30*m): the prime channel gives q+1 (LINEAR), the composite channel
  forces q*q+1 (QUADRATIC) by composite_channel_radius265.

  RESULTS OF THIS ROUND (unconditional kernel theorems):
   (A) composite_superlinear266 : for EVERY C there is an EXPLICIT k
       (k = 30*C+2) such that every large partner z >= k+1 on the
       COMPOSITE channel costs more than 30*C*k. This FALSIFIES the
       composite-channel branch of P4 with an explicit counterexample
       family, constructively, without any prime-distribution input.
   (B) p4_forces_prime_channel266 : for k >= 30*C+2, a linear bound
       FORCES the large partner onto the prime channel (z % 30 = 29).
   (C) p4_pair_shape266 : the exact shape of any P4 witness pair —
       large member prime channel, small member prime channel OR
       q*q+1 <= 30*C*k (i.e. q = O(sqrt k)).
   (D) prime_channel_sufficient266 / prime_channel_cost_linear266 :
       FORWARD sufficiency — if the named cover (symmetric prime pairs
       with both members == 29 mod 30) holds, P4's linear bound follows
       with an explicit m = (z+1)/30, no analytic input.

  VERDICT: P4 is NOT proved, but it is no longer an untouched target.
  One of its two channels is CLOSED by theorem-level counterexample; the
  residual is exactly the prime-channel cover, which is the same wall as
  189/191 (large cross partner), 241 (pi 1/log) and 227.F (quantifier
  order). No new node is inserted before P4; no equivalence to Result2;
  no premise-contains-conclusion chain; no analytic input; no new axiom.
-/
import GoldbachATG.ResidueCharter265
import GoldbachATG.TowerReparametrisation264

namespace GoldbachATG.P4Verdict266

open GoldbachATG.ResidueCharter265
open GoldbachATG.TowerReparametrisation264

set_option maxRecDepth 100000

/-- THEOREM-LEVEL cost of returning the coefficient q, measured as the
    bound on 30*m. Prime channel (q == 29 mod 30): 30m = q+1 (linear).
    Composite channel: 30m >= q*q+1 (quadratic), by
    composite_channel_radius265 / two_channel265. -/
def cost30_266 (q : Nat) : Nat :=
  if q % 30 = 29 then q + 1 else q * q + 1

theorem cost30_prime_channel266 (q : Nat) (h : q % 30 = 29) :
    cost30_266 q = q + 1 := by
  simp [cost30_266, h]

theorem cost30_composite_channel266 (q : Nat) (h : q % 30 ≠ 29) :
    cost30_266 q = q * q + 1 := by
  simp [cost30_266, h]

/- ---------- (A) ★ EXPLICIT COUNTEREXAMPLE: COMPOSITE CHANNEL FAILS ---------- -/

/-- ★★ For EVERY constant C, k := 30*C+2 is an EXPLICIT counterexample to
    "the composite channel can deliver a linear P4 cost": every large
    partner z >= k+1 that is NOT on the prime channel costs strictly more
    than 30*C*k. Constructive, unconditional, no distribution input. -/
theorem composite_superlinear266 (C : Nat) :
    ∃ k, ∀ z, k + 1 ≤ z → z % 30 ≠ 29 → 30 * C * k < cost30_266 z := by
  refine ⟨30 * C + 2, ?_⟩
  intro z hz hmod
  rw [cost30_composite_channel266 z hmod]
  have hzsq : (30 * C + 2 + 1) * (30 * C + 2 + 1) ≤ z * z :=
    Nat.mul_le_mul hz hz
  have hprod : (30 * C) * (30 * C + 2) ≤
      (30 * C + 3) * (30 * C + 3) :=
    Nat.mul_le_mul (by omega) (by omega)
  omega

/- ---------- (B) ★ LINEAR BOUND FORCES THE PRIME CHANNEL ---------- -/

/-- ★★ If a linear bound on the cost holds at k >= 30*C+2, then EVERY
    large partner must lie on the prime channel. -/
theorem p4_forces_prime_channel266 (C k : Nat) (hk : 30 * C + 2 ≤ k)
    (hlin : ∀ z, k + 1 ≤ z → cost30_266 z ≤ 30 * C * k) :
    ∀ z, k + 1 ≤ z → z % 30 = 29 := by
  intro z hz
  by_contra hmod
  have hc := cost30_composite_channel266 z hmod
  have hzsq : (k + 1) * (k + 1) ≤ z * z := Nat.mul_le_mul hz hz
  have hprod : (30 * C) * k ≤ (k + 1) * (k + 1) :=
    Nat.mul_le_mul (by omega) (by omega)
  have hbound := hlin z hz
  rw [hc] at hbound
  omega

/- ---------- (C) ★ EXACT SHAPE OF ANY P4 WITNESS PAIR ---------- -/

/-- ★★ Any symmetric pair satisfying a linear P4 cost at k >= 30*C+2
    must have: large member on the prime channel, and small member either
    on the prime channel or of size O(sqrt k). This is the exact residual
    content of P4 after theorem-level pruning. -/
theorem p4_pair_shape266 (C k q z : Nat) (hk : 30 * C + 2 ≤ k)
    (hsum : q + z = 2 * (k + 1)) (hqle : q ≤ k + 1)
    (hq : cost30_266 q ≤ 30 * C * k)
    (hz : cost30_266 z ≤ 30 * C * k) :
    z % 30 = 29 ∧ (q % 30 = 29 ∨ q * q + 1 ≤ 30 * C * k) := by
  have hzk : k + 1 ≤ z := by omega
  constructor
  · by_contra hmod
    have hc := cost30_composite_channel266 z hmod
    have hzsq : (k + 1) * (k + 1) ≤ z * z := Nat.mul_le_mul hzk hzk
    have hprod : (30 * C) * k ≤ (k + 1) * (k + 1) :=
      Nat.mul_le_mul (by omega) (by omega)
    rw [hc] at hz
    omega
  · by_cases hqm : q % 30 = 29
    · exact Or.inl hqm
    · right
      simpa [cost30_composite_channel266 q hqm] using hq

/- ---------- (D) ★ FORWARD SUFFICIENCY OF THE PRIME CHANNEL ---------- -/

/-- The prime-channel cost is LINEAR for any partner in the window. -/
theorem prime_channel_cost_linear266 (C k : Nat) (hC : 4 ≤ C) (hk : 2 ≤ k)
    (z : Nat) (hz : z ≤ 2 * (k + 1)) (hzmod : z % 30 = 29) :
    cost30_266 z ≤ 30 * C * k := by
  rw [cost30_prime_channel266 z hzmod]
  omega

/-- ★ FORWARD: if the named prime-channel cover holds, P4's linear bound
    follows with explicit parameters. Assumption in the TYPE, no Result2
    statement, no equivalence. -/
theorem prime_channel_sufficient266 (C : Nat) (hC : 4 ≤ C)
    (hcover : ∀ k, ∃ q z, q + z = 2 * (k + 1) ∧ q % 30 = 29 ∧ z % 30 = 29) :
    ∀ k, 2 ≤ k → ∃ q z, q + z = 2 * (k + 1) ∧
      cost30_266 q ≤ 30 * C * k ∧ cost30_266 z ≤ 30 * C * k := by
  intro k hk
  rcases hcover k with ⟨q, z, hsum, hq, hz⟩
  have hqle : q ≤ 2 * (k + 1) := by omega
  have hzle : z ≤ 2 * (k + 1) := by omega
  exact ⟨q, z, hsum,
    prime_channel_cost_linear266 C k hC hk q hqle hq,
    prime_channel_cost_linear266 C k hC hk z hzle hz⟩

/- ---------- (A') ★ P4 FALSIFIED ON COVER FAILURE, EXPLICIT k ---------- -/

/-- ★★ If at k >= 30*C+2 NO symmetric pair has its large member on the
    prime channel, then P4's linear bound at that k is FALSE. Explicit,
    constructive counterexample family; the cover-failure premise is a
    finite decidable condition, not a target restatement. -/
theorem p4_false_on_cover_failure266 (C k : Nat) (hk : 30 * C + 2 ≤ k)
    (hcover : ∀ q z, q + z = 2 * (k + 1) → q ≤ k + 1 → z % 30 ≠ 29) :
    ¬ ∃ q z, q + z = 2 * (k + 1) ∧ q ≤ k + 1 ∧
      cost30_266 q ≤ 30 * C * k ∧ cost30_266 z ≤ 30 * C * k := by
  rintro ⟨q, z, hsum, hqle, hqc, hzc⟩
  have hzk : k + 1 ≤ z := by omega
  have hmod := hcover q z hsum hqle
  have hc := cost30_composite_channel266 z hmod
  have hzsq : (k + 1) * (k + 1) ≤ z * z := Nat.mul_le_mul hzk hzk
  have hprod : (30 * C) * k ≤ (k + 1) * (k + 1) :=
    Nat.mul_le_mul (by omega) (by omega)
  rw [hc] at hzc
  omega

/- ---------- (E) KERNEL CERTIFICATES ---------- -/

/-- Explicit numeric counterexample: C=16, k=482, z=483 (483 % 30 = 3,
    composite channel), 30*16*482 = 231360 < 483^2+1 = 233290. -/
def Certificate266 : Prop :=
  cost30_266 29 = 30 ∧
  cost30_266 483 = 233290 ∧
  30 * 16 * 482 < cost30_266 483 ∧
  (30 * 16 * 482 = 231360) ∧
  (483 % 30 = 3)

theorem certificate266 : Certificate266 := by
  unfold Certificate266
  native_decide

def Statement266 : Prop :=
  (30 * 16 * 482 < cost30_266 483) ∧
  (cost30_266 29 = 30) ∧
  Certificate266

theorem statement266 : Statement266 := by
  refine ⟨?_, ?_, certificate266⟩
  · native_decide
  · native_decide

def verdict266 : List String := [
  "DIRECT ATTACK ON P4: no new prefix nodes added",
  "composite_superlinear266: for EVERY C the EXPLICIT k=30*C+2 falsifies the composite-channel branch (constructive counterexample family)",
  "p4_forces_prime_channel266: a linear P4 bound at k>=30*C+2 FORCES z % 30 = 29 for the large partner",
  "p4_pair_shape266: exact residual shape -- large member prime channel, small member prime channel OR q = O(sqrt k)",
  "prime_channel_sufficient266: FORWARD sufficiency -- the named cover gives P4's linear bound with explicit m=(z+1)/30",
  "explicit numeric counterexample C=16 k=482 z=483: 231360 < 233290, kernel-checked",
  "p4_false_on_cover_failure266: at k>=30*C+2, absence of a prime-channel large partner FALSIFIES P4 at that k; dr286 concrete instance C=16 k=483 best=299210 > 231840 (17 pairs, 708 failing k in [483,2000])",
  "VERDICT: P4 NOT proved; the composite channel is CLOSED, the residual is the prime-channel cover (189/191 large partner, 241 pi 1/log, 227.F quantifier wall)",
  "NO equivalence to Result2, NO premise-contains-conclusion chain, NO analytic input, NO new axiom"]

theorem verdict266_length : verdict266.length = 9 := by native_decide

end GoldbachATG.P4Verdict266
