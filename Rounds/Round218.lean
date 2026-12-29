/-
  Round 218 (English). THE m-AXIS EUCLID DUAL AND THE UNCLOSABLE
  q=1 ESCAPE HATCH.

  Continuous body reading this round: FrontEscape217.lean (217.A/B/
  F/G), ConstructiveGap216.lean (216.B tower_gap216, 216.E
  window_necessary_condition216, oddProd123_ge_pow3_216),
  PrimeDensity117.lean 435-469 (minDiv117_props117, newPrime117 --
  the n-axis Euclid engine), SACGramCertificate180.lean (covered180 /
  cover_class_exact180, the 180.C covering machine),
  BonferroniCeiling123.lean 402-465 (oddProd123, oddProd_factor123,
  crt_composite123), and DistinguishedPositionStructure207.lean
  (abc's distinguished position M, EMW's first-order lift).

  The exact identity F_A(2) = 2*F_A(1) + 1 for F_A(m) = 2*A*m - 1
  kills 217.G's composite chain at m=2: every modulus r | F_A(1)
  fails to divide F_A(2). 218.C proves the 217.G moduli and the
  tower's own factors (r | A) are disjoint families; 218.D proves
  consecutive F-values have no common divisor >= 2 (m-axis Euclid
  dual of 192.B/193.B); 218.E aggregates this into a structural
  theorem about the surviving coordinate.

  External calibration (local corpus cannot supply the analytic side):
  Sierpinski/Riesel covering sets, Dirichlet's theorem for am-1,
  Erdos-Romanoff covering systems, and the prime divisors of linear
  forms. All recorded as calibration, NOT imported -- the corpus hard
  rules forbid analytic input.

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.MAxisEuclid218
import GoldbachATG.FrontEscape217
import GoldbachATG.ConstructiveGap216
import GoldbachATG.SACGramCertificate180
import GoldbachATG.PrimeDensity117
import Rounds.Round217

namespace GoldbachATG.Rounds.Round218

open GoldbachATG.MAxisEuclid218
open GoldbachATG.FrontEscape217
open GoldbachATG.ConstructiveGap216
open GoldbachATG.SACGramCertificate180
open GoldbachATG.PrimeDensity117

def chain218 : List String :=
  ["crt_composite123", "window_necessary_condition216",
   "unique_escape_front217", "FrontPrime217", "FrontForm218",
   "front_two_escape218", "front_consecutive_no_common218",
   "Result2"]

theorem chain218_length : chain218.length = 8 := by native_decide

def Z218_MAxisEuclid : Prop :=
  Statement218 ∧
  (∀ A r, 1 ≤ A → 2 ≤ r → r ∣ FrontForm218 A 1 →
     ¬ r ∣ FrontForm218 A 2) ∧
  (∀ A m r, 1 ≤ A → 1 ≤ m → 2 ≤ r → r ∣ A →
     ¬ r ∣ FrontForm218 A m) ∧
  (∀ A m r, 1 ≤ A → 1 ≤ m → 2 ≤ r →
     r ∣ FrontForm218 A m → r ∣ FrontForm218 A (m + 1) → False) ∧
  FrontAxisCertificates218 ∧
  chain218.length = 8

theorem Z218_holds : Z218_MAxisEuclid := by
  exact ⟨statement218, front_two_escape218,
    front_no_divisor_from_A218, front_consecutive_no_common218,
    front_axis_certificates218, chain218_length⟩

theorem round218_thm1 : Statement218 := statement218

/-- The three m-axis faces, with the assumption list in the type
    (README hard rule). -/
theorem round218_thm2 (A : Nat) (hA : 1 ≤ A) :
    (FrontForm218 A 2 = 2 * FrontForm218 A 1 + 1) ∧
    (∀ r, 2 ≤ r → r ∣ FrontForm218 A 1 → ¬ r ∣ FrontForm218 A 2) ∧
    (∀ m, 1 ≤ m → 2 * A * m = FrontForm218 A m + 1) := by
  exact ⟨front_two_identity218 A hA,
    fun r hr hd => front_two_escape218 A r hA hr hd,
    fun m hm => front_master_identity218 A m hA hm⟩

end GoldbachATG.Rounds.Round218
