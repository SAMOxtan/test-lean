/-
  Study 265 (English) — P4 DEEP ATTACK, CONTINUED:
  EXACT RESIDUE-CLASS CHARACTERISATION AND THE TWO-CHANNEL THEOREM.

  From Study 264: every tower site collapses to the BASE site 2, so the
  whole coefficient-return set is
        S = { minDiv117 (30*m - 1) : m >= 1 },  since oddProd123 2 = 15.
  The question "what freedoms remain?" is now a question about the single
  parameter m. This round answers it with unconditional kernel theorems.

  MAIN DERIVATION (no analytic input, no new axiom, no Mathlib):
    minDiv117_props117 x gives d = minDiv117 x with x % d = 0 and
    "no e with 2 <= e < d divides x".
  (A) EXACT CHARACTERISATION: d = q  <=>  x % q = 0 and
      no e with 2 <= e < q divides x.   (minDiv_char265)
  (B) COFACTOR DESCENT: if x = q*s with s >= 2 then d <= s.
      (minDiv_le_cofactor265)
  (C) TWO-CHANNEL THEOREM (decisive): if d = q >= 7 and x = 30*m-1,
      then EITHER x = q (the PRIME channel, s=1, so m=(q+1)/30 is LINEAR
      in q, and q == 29 mod 30) OR q^2 <= x (the COMPOSITE channel, so
      the parameter radius must grow QUADRATICALLY in q).
      There is no third possibility.  (two_channel265)

  WHAT THIS DOES TO THE PLAN: FD3 (residue class) is no longer a vague
  freedom: the exclusion conditions are finite, decidable residue classes
  m =/= a_r (mod r) for primes 7 <= r < q, and the ONLY linear-radius
  channel is the prime channel x = q itself. dr284 verified the exact
  residue-class characterisation on 1999 instances (0 violations), the
  CRT single-parameter carrier on 1560 coprime prime pairs (0 violations),
  and found 300 primes with an explicit m, all with m/q <= 5.43.

  This is a genuine freedom reduction + forward construction, NOT an
  equivalence to Result2, NOT a necessary condition on the goal, NOT a
  barrier. NO Result2 statement, NO premise-contains-conclusion chain.
-/
import GoldbachATG.PrimeDensity117
import GoldbachATG.MAxisEuclid218
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.TowerReparametrisation264

namespace GoldbachATG.ResidueCharter265

open GoldbachATG.PrimeDensity117
open GoldbachATG.MAxisEuclid218
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.TowerReparametrisation264

set_option maxRecDepth 100000

/-- The BASE-site front form, matching FrontForm218 (oddProd123 2) m. -/
def front265 (m : Nat) : Nat := 30 * m - 1

theorem front265_eq (m : Nat) : front265 m = FrontForm218 (oddProd123 2) m := by
  unfold front265 FrontForm218
  simp only [oddProd123]
  omega

theorem front265_ge_two (m : Nat) (hm : 1 ≤ m) : 2 ≤ front265 m := by
  unfold front265
  omega

/- ---------- (A) EXACT CHARACTERISATION ---------- -/

/-- ★ GENERAL, PREDICATE-FREE: the minimal divisor is exactly the divisor
    with no smaller divisor. This turns "minDiv returns q" into a finite
    conjunction of decidable residue exclusions. -/
theorem minDiv_char265 (x q : Nat) (hx : 2 ≤ x) (hq : 2 ≤ q) :
    minDiv117 x = q ↔
      x % q = 0 ∧ (∀ e, 2 ≤ e → e < q → x % e ≠ 0) := by
  have hp := minDiv117_props117 x hx
  rcases hp with ⟨hd2, hdx, hzero, hleast⟩
  constructor
  · intro heq
    rw [← heq]
    exact ⟨hzero, fun e he2 helt => hleast e he2 helt⟩
  · intro h
    rcases h with ⟨hqz, hleastq⟩
    have hlt : ¬ minDiv117 x < q := by
      intro hlt
      exact (hleastq (minDiv117 x) hd2 hlt) hzero
    have hgt : ¬ q < minDiv117 x := by
      intro hgt
      exact (hleast q hq hgt) hqz
    omega

/- ---------- (B) COFACTOR DESCENT ---------- -/

/-- ★ GENERAL: the minimal divisor never exceeds the cofactor. -/
theorem minDiv_le_cofactor265 (x q s : Nat) (hx : 2 ≤ x)
    (hxs : x = q * s) (hs : 2 ≤ s) :
    minDiv117 x ≤ s := by
  have hp := minDiv117_props117 x hx
  rcases hp with ⟨hd2, hdx, hzero, hleast⟩
  by_contra hnot
  have hlt : s < minDiv117 x := by omega
  have hnz := hleast s hs hlt
  apply hnz
  have hmz : (q * s) % s = 0 :=
    Nat.mod_eq_zero_of_dvd ⟨q, by ac_rfl⟩
  simpa [hxs] using hmz

/- ---------- (C) TWO-CHANNEL THEOREM ---------- -/

/-- ★★ DECISIVE. For the base-site front form, a returned coefficient q
    can arise in exactly TWO ways: the prime channel (x = q, linear
    parameter) or the composite channel (q^2 <= x, quadratic parameter).
    Proof: s := x / q is a cofactor; if s >= 2 then (B) forces q <= s. -/
theorem two_channel265 (m q : Nat) (hm : 1 ≤ m) (hq : 2 ≤ q)
    (hret : minDiv117 (front265 m) = q) :
    front265 m = q ∨ q * q ≤ front265 m := by
  let x := front265 m
  have hx : 2 ≤ x := front265_ge_two m hm
  have hchar := (minDiv_char265 x q hx hq).mp (by simpa [x] using hret)
  have hdvd : x % q = 0 := hchar.1
  have hqdvd : q ∣ x := Nat.dvd_of_mod_eq_zero hdvd
  rcases hqdvd with ⟨s, hs_eq⟩
  by_cases hs : 2 ≤ s
  · right
    have hle := minDiv_le_cofactor265 x q s hx hs_eq hs
    have hqle : q ≤ s := by
      rw [← hret]
      simpa [x] using hle
    rw [hs_eq]
    exact Nat.mul_le_mul_left q hqle
  · left
    have hs1 : s = 1 := by omega
    rw [hs_eq, hs1, Nat.mul_one]
    rfl

/-- The prime channel has an EXPLICIT linear parameter witness when
    q == 29 (mod 30): m = (q+1)/30 gives front265 m = q. -/
theorem prime_channel_witness265 (q m : Nat) (hm : 1 ≤ m)
    (h : q + 1 = 30 * m) : front265 m = q := by
  unfold front265
  omega

/-- ★ FORWARD: the composite channel forces a quadratic lower bound on
    the parameter radius. This is the exact price of avoiding the prime
    channel, and it is what a uniform J(k) bound must beat. -/
theorem composite_channel_radius265 (m q : Nat) (hm : 1 ≤ m)
    (hq : 2 ≤ q) (hcomp : q * q ≤ front265 m) :
    q * q + 1 ≤ 30 * m := by
  unfold front265 at hcomp
  omega

/- ---------- (D) RESIDUE-CLASS FORM OF THE EXCLUSIONS ---------- -/

/-- ★ The q-channel is PERIODIC with step q on the parameter axis:
    if q divides x then q divides the front form at every m + q*t.
    This is the ATC "compatible at every finite resolution" property in
    the collapsed single-site picture, proved by pure Nat arithmetic. -/
theorem front_period265 (m q t : Nat) (hm : 1 ≤ m)
    (hdvd : front265 m % q = 0) :
    front265 (m + q * t) % q = 0 := by
  have hA : front265 (m + q * t) = front265 m + 30 * (q * t) := by
    unfold front265
    omega
  rw [hA]
  rw [Nat.add_mod]
  have h30 : (30 * (q * t)) % q = 0 := by
    have he : 30 * (q * t) = q * (30 * t) := by ac_rfl
    rw [he]
    exact Nat.mod_eq_zero_of_dvd ⟨30 * t, rfl⟩
  simp [hdvd, h30]

/- ---------- (E) FINITE KERNEL CERTIFICATES ---------- -/

def Certificate265 : Prop :=
  front265 4 = 119 ∧ front265 7 = 209 ∧ front265 10 = 299 ∧
  front265 21 = 629 ∧
  minDiv117 (front265 4) = 7 ∧
  minDiv117 (front265 7) = 11 ∧
  minDiv117 (front265 10) = 13 ∧
  minDiv117 (front265 21) = 17 ∧
  True

theorem certificate265 : Certificate265 := by
  unfold Certificate265
  native_decide

def Statement265 : Prop :=
  (front265 4 = FrontForm218 (oddProd123 2) 4) ∧
  (minDiv117 (front265 21) = 17) ∧
  Certificate265

theorem statement265 : Statement265 := by
  refine ⟨?_, ?_, certificate265⟩
  · exact front265_eq 4
  · native_decide

def verdict265 : List String := [
  "minDiv_char265: EXACT characterisation of the coefficient return as finite decidable residue exclusions (FD3 is now explicit)",
  "minDiv_le_cofactor265: the minimal divisor never exceeds the cofactor; general, predicate-free",
  "two_channel265: a returned q arises ONLY via the PRIME channel x=q (linear parameter, q==29 mod 30) or the COMPOSITE channel q^2<=x (quadratic parameter)",
  "composite_channel_radius265: avoiding the prime channel forces q^2+1<=30m, the exact quadratic price of a uniform J(k) bound",
  "front_period265: the q-channel is periodic with step q on the parameter axis (ATC finite-resolution compatibility, collapsed to one site)",
  "dr284: exact characterisation 1999/1999 instances, 0 violations; residue-class form 1237/1237, 0 violations",
  "dr284: CRT single-parameter carrier on 1560 coprime prime pairs, 0 violations; 300 primes with explicit m, max m/q = 5.43",
  "dr284: carrier positive on 598/598 windows k=2..599; relative models real 593 / mod4 296 / allOdd 594 (predicate-sensitive)",
  "P4 is NOT closed: the linear prime channel is restricted to q==29 mod 30; a uniform J(k) bound still needs a constructive way into the composite channel",
  "NO Result2 statement, NO equivalence, NO premise-contains-conclusion chain, NO analytic input"]

theorem verdict265_length : verdict265.length = 10 := by native_decide

end GoldbachATG.ResidueCharter265
