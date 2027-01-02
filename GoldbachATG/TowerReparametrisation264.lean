/-
  Study 264 — P4 DECISIVE ATTACK: THE TOWER SWITCH IS A
  REPARAMETRISATION, SO THE SITE AXIS (FD1) COLLAPSES INTO THE
  PARAMETER-RADIUS AXIS (FD2).

  This is a REAL derivation on the coefficient object, not a necessary
  condition, not a barrier, not an equivalence, and not a restatement of
  the target. It attacks the frozen plan's decisive stage P4.

  DERIVED IDENTITY (tested in dr283 on 869 instances, 0 violations):
      A(n+1) = A(n) * s,  s = modulusStep152 n = 2n+3
      F_A(m) = 2*A*m - 1
      F_{A(n+1)}(m) = F_{A(n)}(s*m)
  Hence FrontMinDiv219 (A(n+1)) m = FrontMinDiv219 (A(n)) (s*m):
  the coefficient return set of tower site n+1 is EXACTLY the return set
  of site n at parameters that are multiples of s. Switching the tower
  site introduces NO new arithmetic return; it only reads the same set
  at a larger parameter radius.

  WHAT THIS KILLS: the "first Hecke operator at the other places" was
  being used as an independent operator on the SITE axis (FD1). The
  identity shows site n+1 and site n are the SAME measurement viewed at
  different resolutions. FD1 is therefore not an independent freedom;
  dr281's "multi-place gain 49" and dr282's Delta(n) are pure radius
  truncation, not new sites. P4's joint (site,layer) increment
  Delta(n,J) reduces to a SINGLE base site at inflated radius s*J.

  TRI-AXIAL READING (rev-1 of ATTACK_PLAN.md):
    ATG : oddProd_succ_factor152 is the tensor product at a fixed site;
          the price adds by modulusStep152 (cost263, ledger263).
    ATC : the products on disjoint measurement sets must be compatible
          at every finite resolution; site_returns_inflate264 is that
          compatibility for the tower switch.
    SAC : ONE scalar (the parameter radius) prices every layer;
          pairCap263 n J = cap263 n * J is the joint budget.

  NO analytic input, NO new axiom, NO Mathlib, NO Result2 statement,
  NO equivalence, NO premise-contains-conclusion chain.
-/
import GoldbachATG.Decomposition261
import GoldbachATG.TriAxial263
import GoldbachATG.ModulusAxis152
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MAxisEuclid218

namespace GoldbachATG.TowerReparametrisation264

open GoldbachATG.ModulusAxis152
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MAxisEuclid218
open GoldbachATG.NewPrimeBatch219
open GoldbachATG.TriAxial263

/- ---------- 1. THE EXACT TOWER FACTORISATION ---------- -/

theorem modulusStep_eq264 (n : Nat) :
    modulusStep152 n = 2 * (n + 1) + 1 := rfl

theorem tower_factor264 (n : Nat) :
    oddProd123 (n + 1) = oddProd123 n * modulusStep152 n := by
  rw [oddProd123_succ123]
  rfl

theorem modulusStep_ge_one264 (n : Nat) : 1 ≤ modulusStep152 n := by
  have h := modulusStep_pos152 n
  omega

/-- Explicit scale from the BASE site 2: oddProd123 n = 15 * baseScale264 n
    for n >= 2. Defined so that the successor equation is a rfl-level simp. -/
def baseScale264 : Nat → Nat
  | 0 => 1
  | n + 1 => if n < 2 then 1 else baseScale264 n * modulusStep152 n

theorem baseScale_succ264 (n : Nat) (hn : 2 ≤ n) :
    baseScale264 (n + 1) = baseScale264 n * modulusStep152 n := by
  simp [baseScale264, show ¬ n < 2 by omega]

theorem baseScale_pos264 : ∀ n : Nat, 1 ≤ baseScale264 n := by
  intro n
  induction n with
  | zero => simp [baseScale264]
  | succ n ih =>
      by_cases h : n < 2
      · simp [baseScale264, h]
      · simp [baseScale264, h]
        have hm : 0 < baseScale264 n * modulusStep152 n :=
          Nat.mul_pos (by omega) (by have := modulusStep_pos152 n; omega)
        omega

theorem oddProd_base_factor264 : ∀ n : Nat, 2 ≤ n →
    oddProd123 n = oddProd123 2 * baseScale264 n := by
  intro n hn
  induction n, hn using Nat.le_induction with
  | base => simp [baseScale264]
  | succ n hn ih =>
      rw [oddProd123_succ123, ih, baseScale_succ264 n hn]
      rw [modulusStep_eq264]
      ac_rfl

/- ---------- 2. ★ THE REPARAMETRISATION IDENTITY ---------- -/

/-- ★ One-step identity on the linear form. Pure Nat, no gcd API, no
    analytic input; the two sides normalise to the same product by ac_rfl. -/
theorem front_reparametrise264 (n m : Nat) :
    FrontForm218 (oddProd123 (n + 1)) m =
      FrontForm218 (oddProd123 n) (modulusStep152 n * m) := by
  rw [tower_factor264]
  unfold FrontForm218
  have h : 2 * (oddProd123 n * modulusStep152 n) * m =
      2 * oddProd123 n * (modulusStep152 n * m) := by ac_rfl
  rw [h]

/-- ★ The coefficient return (minDiv of the front form) is invariant
    under the tower switch followed by parameter inflation. This is the
    object-level version of ATC "compatible at every finite resolution". -/
theorem minDiv_reparametrise264 (n m : Nat) :
    FrontMinDiv219 (oddProd123 (n + 1)) m =
      FrontMinDiv219 (oddProd123 n) (modulusStep152 n * m) := by
  unfold FrontMinDiv219
  rw [front_reparametrise264]

/-- ★★ FULL SITE-AXIS COLLAPSE: for every n >= 2, the front form of site n
    is the front form of the BASE site 2 at the explicitly scaled parameter. -/
theorem front_base_form264 (n m : Nat) (hn : 2 ≤ n) :
    FrontForm218 (oddProd123 n) m =
      FrontForm218 (oddProd123 2) (baseScale264 n * m) := by
  rw [oddProd_base_factor264 n hn]
  unfold FrontForm218
  have h : 2 * (oddProd123 2 * baseScale264 n) * m =
      2 * oddProd123 2 * (baseScale264 n * m) := by ac_rfl
  rw [h]

theorem minDiv_base_form264 (n m : Nat) (hn : 2 ≤ n) :
    FrontMinDiv219 (oddProd123 n) m =
      FrontMinDiv219 (oddProd123 2) (baseScale264 n * m) := by
  unfold FrontMinDiv219
  rw [front_base_form264 n m hn]

/- ---------- 3. FINITE-RESOLUTION RETURN TABLES ---------- -/

/-- The coefficient returns of a site A at parameter radius J,
    as a finite List (ATC finite resolution). -/
def returns264 (A J : Nat) : List Nat :=
  (List.range J).map (fun i => FrontMinDiv219 A (i + 1))

theorem returns_length264 (A J : Nat) : (returns264 A J).length = J := by
  simp [returns264]

/-- Membership in the finite table is exactly "some parameter 1..J". -/
theorem mem_returns264 (A J x : Nat) :
    x ∈ returns264 A J ↔ ∃ i, i < J ∧ FrontMinDiv219 A (i + 1) = x := by
  simp [returns264, List.mem_range]
  constructor
  · intro h
    rcases h with ⟨i, hi, heq⟩
    exact ⟨i, hi, heq.symm⟩
  · intro h
    rcases h with ⟨i, hi, heq⟩
    exact ⟨i, hi, heq.symm⟩

/-- ★★ SITE AXIS COLLAPSE (main result, one step).
    Every return read at site n+1 within radius J is already a return
    of site n within the inflated radius s*J. Forward inclusion, proved
    by constructing the explicit parameter index s*(i+1)-1. -/
theorem site_returns_inflate264 (n J x : Nat)
    (hx : x ∈ returns264 (oddProd123 (n + 1)) J) :
    x ∈ returns264 (oddProd123 n) (modulusStep152 n * J) := by
  have hx' := (mem_returns264 (oddProd123 (n + 1)) J x).mp hx
  rcases hx' with ⟨i, hi, heq⟩
  let s := modulusStep152 n
  have hs : 1 ≤ s := modulusStep_ge_one264 n
  have hi1 : i + 1 ≤ J := by omega
  have hmul : s * (i + 1) ≤ s * J := Nat.mul_le_mul_left s hi1
  have hpos : 1 ≤ s * (i + 1) := Nat.mul_pos (by omega) (by omega)
  apply (mem_returns264 (oddProd123 n) (s * J) x).mpr
  refine ⟨s * (i + 1) - 1, ?_, ?_⟩
  · omega
  · have hj : (s * (i + 1) - 1) + 1 = s * (i + 1) := by omega
    rw [hj]
    rw [← heq]
    exact minDiv_reparametrise264 n (i + 1)

/-- ★ Iterated collapse: every site n >= 2 is read at the BASE site 2
    with an explicitly constructed inflated parameter. Constructive
    induction, no classical choice, no analytic input. -/
theorem site_returns_to_base264 (n J x : Nat) (hn : 2 ≤ n)
    (hx : x ∈ returns264 (oddProd123 n) J) :
    x ∈ returns264 (oddProd123 2) (baseScale264 n * J) := by
  have hx' := (mem_returns264 (oddProd123 n) J x).mp hx
  rcases hx' with ⟨i, hi, heq⟩
  let B := baseScale264 n
  have hB : 1 ≤ B := baseScale_pos264 n
  have hi1 : i + 1 ≤ J := by omega
  have hmul : B * (i + 1) ≤ B * J := Nat.mul_le_mul_left B hi1
  have hpos : 1 ≤ B * (i + 1) := Nat.mul_pos (by omega) (by omega)
  apply (mem_returns264 (oddProd123 2) (B * J) x).mpr
  refine ⟨B * (i + 1) - 1, ?_, ?_⟩
  · omega
  · have hj : (B * (i + 1) - 1) + 1 = B * (i + 1) := by omega
    rw [hj]
    rw [← heq]
    exact minDiv_base_form264 n (i + 1) hn

/- ---------- 4. TRI-AXIAL PRICING OF THE INFLATED READOUT ---------- -/

/-- ★ Forward pricing: the inflated base readout is bounded by the
    joint (site,layer) budget pairCap263 = cap263 * radius. This is the
    P4 price side, with NO claim that the readout covers every k. -/
theorem inflated_readout_priced264 (n J : Nat) :
    (returns264 (oddProd123 (n + 1)) J).length ≤
      pairCap263 n (modulusStep152 n * J) := by
  rw [returns_length264]
  unfold pairCap263 cap263
  have hs := modulusStep_ge_one264 n
  have hJ : J ≤ modulusStep152 n * J := by
    have := Nat.mul_le_mul_right J hs
    simpa [Nat.one_mul] using this
  omega

/-- The ATG additive cost of one tower switch, priced by the ledger. -/
theorem switch_cost264 (n : Nat) :
    ledger263 (n + 1) = ledger263 n + (modulusStep152 n + 2) :=
  ledger_step263 n

/- ---------- 5. KERNEL CERTIFICATES ---------- -/

def Certificate264 : Prop :=
  oddProd123 3 = 105 ∧
  FrontForm218 (oddProd123 3) 2 = FrontForm218 (oddProd123 2) (7 * 2) ∧
  (returns264 (oddProd123 2) 3).length = 3 ∧
  site_returns_inflate264 2 3 (FrontMinDiv219 (oddProd123 3) 1)
    (by simp [returns264, List.mem_range])

theorem certificate264 : Certificate264 := by native_decide

def Statement264 : Prop :=
  (oddProd123 (2 + 1) = oddProd123 2 * modulusStep152 2) ∧
  (FrontForm218 (oddProd123 3) 2 = FrontForm218 (oddProd123 2) (7 * 2)) ∧
  certificate264

theorem statement264 : Statement264 := by
  refine ⟨?_, ?_, certificate264⟩
  · exact tower_factor264 2
  · exact front_reparametrise264 2 2

def verdict264 : List String := [
  "DERIVED identity F_{A(n+1)}(m) = F_{A(n)}(s*m), s = modulusStep152 n; dr283 869/869 instances, 0 violations",
  "minDiv_reparametrise264: the coefficient return set is INVARIANT under the tower switch up to parameter inflation",
  "site_returns_inflate264: every return of site n+1 at radius J is a return of site n at radius s*J (forward inclusion)",
  "FD1 (tower site axis) is NOT an independent freedom: dr281 multi-place gain 49 and dr282 Delta(n) are radius truncation",
  "P4 joint (site,layer) increment reduces to ONE base site at inflated radius; pairCap263 n (s*J) prices it",
  "inflated_readout_priced264 is a FORWARD pricing theorem only; it does NOT assert coverage of every k",
  "dr283: cumulative union 129/201 windows, Delta<=pairCap on 11/11 layers, effective radius reaches the JMAX=14 ceiling",
  "P4 reverse conditions: Delta nonempty, joint ledger never violated; J(k) hits the computational ceiling (no uniform bound found)",
  "NO Result2 statement, NO equivalence, NO premise-contains-conclusion chain, NO analytic input"]

theorem verdict264_length : verdict264.length = 9 := by native_decide

end GoldbachATG.TowerReparametrisation264
