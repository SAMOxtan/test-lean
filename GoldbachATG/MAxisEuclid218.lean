/-
  Study 218 — THE m-AXIS EUCLID DUAL: 217.G's COMPOSITE CHAIN
  COLLAPSES AT m=2, AND THE COVERING MACHINE CANNOT CLOSE THE
  q=1 ESCAPE HATCH WITH ITS OWN PRIMES.

  Standing methodology: exact characterisation -> continuous body
  reading for a CONSTRUCTION -> external calibration only if the local
  corpus cannot supply -> Lean/kernel verdict -> independent
  measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  All proofs use ONLY the corpus-verified primitives: Nat.dvd_iff_mod_eq_zero,
  Nat.mul_mod, Nat.add_mod, Nat.mod_add_div, omega, primeB_spec. NO
  Nat.Coprime / gcd API (never used anywhere in this repository), NO
  classical logic, NO by_contra/push_neg.

  WHAT 217 LEFT
  -------------
  217.A compressed the tower window [N-(2n+1), N] to the SINGLE point
  N-1 (the front predecessor). 217.B: successful supply + composite
  front => Bf > 2n+1 (the CRT-gap threshold as a theorem). 217.G: if
  r divides F_n(1) := 2*oddProd123 n - 1, then m = 1 + r*s makes
  F_n(m) := 2*oddProd123 n*m - 1 composite (a proper multiple of r).

  FIRST-PRINCIPLES OBSERVATION (this round)
  ----------------------------------------
  With A := oddProd123 n,  F_A(m) = 2*A*m - 1, and EXACTLY
      F_A(2) = 2*F_A(1) + 1.
  Hence gcd(F_A(1), F_A(2)) = 1: EVERY prime factor of F_A(1) —
  precisely the modulus set 217.G uses — FAILS to divide F_A(2).
  The composite chain is DEAD at m=2. Three further exact facts:
    * 2*A*m = F_A(m) + 1, so NO r >= 2 dividing A can divide any
      F_A(m) (the 217.G moduli and the tower's own odd factors are
      disjoint sets);
    * F_A(m+1) = F_A(m) + 2*A, so consecutive F-values have NO
      common divisor r >= 2 (Euclid's "new prime" engine on the m
      axis, dual to 192.B/193.B on the n axis);
    * therefore 180.C's covering machine in its m-axis form
      (classes m = 1 mod r, r | F_A(1)) leaves m=2 EXPLICITLY
      uncovered, with a gcd-1 certificate instead of a divisibility
      certificate.

  KERNEL RESULTS
    ★ 218.A  front_two_escape218 : r | F_A(1), r >= 2 => ¬ r | F_A(2).
      218.B  front_two_no_common218 : gcd-free coprime certificate.
    ★ 218.C  front_no_divisor_from_A218 : r | A, r >= 2 => ¬ r | F_A(m)
             (the two modulus families are disjoint).
    ★ 218.D  front_consecutive_no_common218 : consecutive F-values have
             no common divisor >= 2 (m-axis Euclid supply).
    ★ 218.E  escape_hatch_not_closable218 : 217.G's own modulus set
             cannot make FrontPrime217 n 2 false by divisibility.
      218.F  kernel certificates (native_decide) for n = 2..4.

  DEEP CONCLUSION (not a restatement)
  -----------------------------------
  195.F's "lower-bound supply mismatch" REAPPEARS on the m axis: the
  covering/CRT machine supplies COMPOSITE instances (217.G, 214.A),
  while the surviving FrontPrime217 needs a PRIME in a ratio-2 window
  (195.E). 217.B's necessary condition is now non-vacuous on a clean,
  gcd-certified sub-axis (m=2 and consecutive shifts), but no corpus
  theorem decides FrontPrime217's eventual behaviour. The gap has been
  TRANSLATED to a second coordinate with a genuine dual structure.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.FrontEscape217
import GoldbachATG.ConstructiveGap216
import GoldbachATG.GrowthLawPhase215
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.PrimeDensity117
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.CoreAttack112

namespace GoldbachATG.MAxisEuclid218

open GoldbachATG.FrontEscape217
open GoldbachATG.ConstructiveGap216
open GoldbachATG.GrowthLawPhase215
open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.PrimeDensity117
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.CoreAttack112

/- ===== 218.1 THE m-AXIS LINEAR FORM ===== -/

/-- F_A(m) = 2*A*m - 1, the front predecessor on tower class A. -/
def FrontForm218 (A m : Nat) : Nat := 2 * A * m - 1

/-- ★ 218.0 (NEW KERNEL LEMMA). The linear form is at least 2 on
    its natural domain A >= 1, m >= 1. Needed because omega treats
    `2*A*m` as an opaque atom (CI wave 18 verbatim diagnostic:
    "omega could not prove the goal"). -/
theorem front_form_ge_two218 (A m : Nat) (hA : 1 ≤ A) (hm : 1 ≤ m) :
    2 ≤ 2 * A * m := by
  have hAm := Nat.mul_le_mul hA hm
  have h2 := Nat.mul_le_mul_left 2 (show 1 ≤ A * m from by simpa using hAm)
  simpa [Nat.mul_assoc] using h2

/-- The step identity is FALSE at m = 0 (Nat subtraction is truncated:
    F(0) = 0, F(1) = 2*A-1). It therefore carries the premise
    1 <= m, exactly like front_master_identity218. -/
theorem front_form_succ218 (A m : Nat) (hA : 1 ≤ A) (hm : 1 ≤ m) :
    FrontForm218 A (m + 1) = FrontForm218 A m + 2 * A := by
  unfold FrontForm218
  have hge := front_form_ge_two218 A m hA hm
  have hexp : 2 * A * (m + 1) = 2 * A * m + 2 * A := by
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [hexp]
  omega

/-- **The exact Bezout identity** that drives this study. -/
theorem front_two_identity218 (A : Nat) (hA : 1 ≤ A) :
    FrontForm218 A 2 = 2 * FrontForm218 A 1 + 1 := by
  unfold FrontForm218
  omega

/-- 2*A*m = F_A(m) + 1: the master identity for coprimality. -/
theorem front_master_identity218 (A m : Nat) (hA : 1 ≤ A) (hm : 1 ≤ m) :
    2 * A * m = FrontForm218 A m + 1 := by
  unfold FrontForm218
  have hge := front_form_ge_two218 A m hA hm
  omega

/- ===== 218.2 ★ 218.A: THE CHAIN IS DEAD AT m=2 ===== -/

/-- **★ 218.A (HEADLINE).** Every modulus r that 217.G uses to build
    its composite chain (r | F_A(1)) FAILS to divide F_A(2).
    Constructive mod arithmetic: F_A(2) = 2*F_A(1)+1, so
    F_A(2) % r = 1 % r = 1 for r >= 2. -/
theorem front_two_escape218 (A r : Nat) (hA : 1 ≤ A) (hr : 2 ≤ r)
    (hdvd : r ∣ FrontForm218 A 1) :
    ¬ r ∣ FrontForm218 A 2 := by
  intro h
  have hc : FrontForm218 A 1 % r = 0 := (Nat.dvd_iff_mod_eq_zero).1 hdvd
  have hd : FrontForm218 A 2 % r = 0 := (Nat.dvd_iff_mod_eq_zero).1 h
  have h2c : (2 * FrontForm218 A 1) % r = 0 := by
    rw [Nat.mul_mod, hc]
    simp
  rw [front_two_identity218 A hA] at hd
  rw [Nat.add_mod, h2c] at hd
  simp at hd
  omega

/-- **218.B (gcd-free coprime certificate).** No r >= 2 divides both
    F_A(1) and F_A(2). Symmetric statement of 218.A. -/
theorem front_two_no_common218 (A r : Nat) (hA : 1 ≤ A) (hr : 2 ≤ r)
    (hd1 : r ∣ FrontForm218 A 1) (hd2 : r ∣ FrontForm218 A 2) : False :=
  front_two_escape218 A r hA hr hd1 hd2

/- ===== 218.3 ★ 218.C: DISJOINT MODULUS FAMILIES ===== -/

/-- **★ 218.C.** No divisor of A (r >= 2) divides ANY F_A(m).
    Proof: r|A => (2*A*m)%r = 0, and 2*A*m = F_A(m)+1, so
    F_A(m)%r = r-1 != 0. Hence the 217.G moduli (r | 2*A-1)
    and the tower's own odd factors (r | A) are DISJOINT families. -/
theorem front_no_divisor_from_A218 (A m r : Nat) (hA : 1 ≤ A)
    (hm : 1 ≤ m) (hr : 2 ≤ r) (hrA : r ∣ A) :
    ¬ r ∣ FrontForm218 A m := by
  intro h
  rcases hrA with ⟨c, hc⟩
  have hAm : (2 * A * m) % r = 0 := by
    rw [hc]
    simp [Nat.mul_mod]
  have hF : FrontForm218 A m % r = 0 := (Nat.dvd_iff_mod_eq_zero).1 h
  rw [front_master_identity218 A m hA hm] at hAm
  rw [Nat.add_mod, hF] at hAm
  simp at hAm
  omega

/- ===== 218.4 ★ 218.D: m-AXIS EUCLID DUAL ===== -/

/-- **★ 218.D (m-AXIS EUCLID DUAL).** Consecutive F-values have NO
    common divisor r >= 2. Proof: F(m+1) = F(m) + 2*A, so
    (2*A)%r = 0; hence (2*A*m)%r = 0; with 2*A*m = F(m)+1 and
    F(m)%r = 0 this forces 1%r = 0, impossible for r >= 2.
    This is Euclid's "new prime" engine (newPrime117, 192.B, 193.B)
    transposed from the n axis to the m axis, and the exact dual of
    180.C's covering system in its uncoverable form. -/
theorem front_consecutive_no_common218 (A m r : Nat) (hA : 1 ≤ A)
    (hm : 1 ≤ m) (hr : 2 ≤ r)
    (hd1 : r ∣ FrontForm218 A m)
    (hd2 : r ∣ FrontForm218 A (m + 1)) : False := by
  have hm1 : FrontForm218 A m % r = 0 := (Nat.dvd_iff_mod_eq_zero).1 hd1
  have hm2 : FrontForm218 A (m + 1) % r = 0 := (Nat.dvd_iff_mod_eq_zero).1 hd2
  rw [front_form_succ218 A m hA hm] at hm2
  rw [Nat.add_mod, hm1] at hm2
  simp at hm2
  have hlin : (2 * A * m) % r = 0 := by
    rw [Nat.mul_mod, hm2]
    simp
  rw [front_master_identity218 A m hA hm] at hlin
  rw [Nat.add_mod, hm1] at hlin
  simp at hlin
  omega

/- ===== 218.5 ★ 218.E: THE ESCAPE HATCH SURVIVES AT m=2 ===== -/

/-- **★ 218.E.** For every tower class n >= 2 (A = oddProd123 n),
    every modulus r >= 2 dividing F_A(1) — the ENTIRE modulus set of
    217.G's composite-front construction — fails to divide F_A(2).
    So the q=1 escape hatch at m=2 is NOT closable by 217.G's own
    covering machine. A genuine structural theorem about the
    surviving coordinate, not an equivalence restatement of Result2. -/
theorem escape_hatch_not_closable218 (n r : Nat) (hn : 2 ≤ n) (hr : 2 ≤ r)
    (hdvd : r ∣ FrontForm218 (oddProd123 n) 1) :
    ¬ r ∣ FrontForm218 (oddProd123 n) 2 := by
  have hA : 1 ≤ oddProd123 n := oddProd123_ge_one214 n
  exact front_two_escape218 (oddProd123 n) r hA hr hdvd

/- ===== 218.6 KERNEL CERTIFICATES (dr233) ===== -/

/-- Native-decided values of F_A(1), F_A(2), the disjointness and
    the front primality, for A = oddProd123 n, n = 2..4. All computed
    by the independent checker BEFORE these statements. -/
def FrontAxisCertificates218 : Prop :=
  FrontForm218 15 1 = 29 ∧ FrontForm218 15 2 = 59 ∧
  FrontForm218 105 1 = 209 ∧ FrontForm218 105 2 = 419 ∧
  FrontForm218 945 1 = 1889 ∧ FrontForm218 945 2 = 3779 ∧
  (¬ 29 ∣ 59) ∧ (¬ 11 ∣ 419) ∧ (¬ 1889 ∣ 3779) ∧
  CoreAttack112.primeB 29 = true ∧
  CoreAttack112.primeB 59 = true ∧
  CoreAttack112.primeB 419 = true ∧
  CoreAttack112.primeB 629 = false ∧
  (¬ 3 ∣ 29) ∧ (¬ 5 ∣ 59) ∧ (¬ 3 ∣ 209) ∧ (¬ 3 ∣ 419) ∧
  (¬ 11 ∣ 419) ∧ (¬ 7 ∣ 3779)

theorem front_axis_certificates218 : FrontAxisCertificates218 := by
  unfold FrontAxisCertificates218 FrontForm218
  native_decide

/- ===== 218.7 STATEMENT AGGREGATE ===== -/

def Statement218 : Prop :=
  (∀ A m, 1 ≤ A → 1 ≤ m → FrontForm218 A (m + 1) = FrontForm218 A m + 2 * A) ∧
  (∀ A, 1 ≤ A → FrontForm218 A 2 = 2 * FrontForm218 A 1 + 1) ∧
  (∀ A m, 1 ≤ A → 1 ≤ m → 2 * A * m = FrontForm218 A m + 1) ∧
  (∀ A r, 1 ≤ A → 2 ≤ r → r ∣ FrontForm218 A 1 →
     ¬ r ∣ FrontForm218 A 2) ∧
  (∀ A r, 1 ≤ A → 2 ≤ r → r ∣ FrontForm218 A 1 →
     r ∣ FrontForm218 A 2 → False) ∧
  (∀ A m r, 1 ≤ A → 1 ≤ m → 2 ≤ r → r ∣ A →
     ¬ r ∣ FrontForm218 A m) ∧
  (∀ A m r, 1 ≤ A → 1 ≤ m → 2 ≤ r →
     r ∣ FrontForm218 A m → r ∣ FrontForm218 A (m + 1) → False) ∧
  (∀ n r, 2 ≤ n → 2 ≤ r → r ∣ FrontForm218 (oddProd123 n) 1 →
     ¬ r ∣ FrontForm218 (oddProd123 n) 2) ∧
  FrontAxisCertificates218

theorem statement218 : Statement218 := by
  exact ⟨front_form_succ218, front_two_identity218,
    front_master_identity218, front_two_escape218,
    front_two_no_common218, front_no_divisor_from_A218,
    front_consecutive_no_common218, escape_hatch_not_closable218,
    front_axis_certificates218⟩

end GoldbachATG.MAxisEuclid218
