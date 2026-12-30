/-
  Round 233 (English). ATG/SAC-driven reconstruction of the Goldbach
  arithmetic structure: the dissected Beal/SAC/ATG mechanisms, kernel
  certified.

  The user's proposed "Study 232" was already committed as the
  pointwise-correlation round, so this is Study 233; 232-A..232-D map to
  233.A..233.D. Order: continuous close reading of local paper full texts,
  then dr249 (111 items / 0 failures / 20 families, THREE verifier
  expectations corrected by the data), then Lean.

  233.A Beal Section 4: frequency-parametrized local readings, shared column
    at z and pz, kernel restriction raising the pivot min{zw/2,c-zw/2},
    order profiles a_D, a_X giving R = 13/10 and 3/2, one flag charge,
    product formula turning per-prime-order rates into height coefficients,
    bounded losses at 2 and 3 => H = O(1+log P(BC)) => M < 2^57 => finite
    enumeration. Information source: HIGH PRIME-ORDER MULTIPLICITY.
  233.B Rebuild from additive convolution, local valuation, prime-factor
    structure and frequency windows.
  233.C Migration theorem: SAC Thm 13.7 applied to the Goldbach indicator
    polynomial gives beta=0 and FULL CAPACITY on every window; the relative
    model has the same capacity but r_2(400)=0 while r_G(400)=28. The
    measurement DOES couple to the additive convolution; it couples to the
    0/1 coefficient, not to primality. Load-bearing: beta > 0.
  233.D Parity barrier: 5171 fingerprint collisions (Omega=1 vs Omega>=2),
    e.g. (2,106). Additive valuation anticorrelation = exhausted CRT cover.

  NO theorem whose conclusion is Result2, NO equivalence X <-> Result2,
  NO conditional typed-hypothesis theorem, NO new axiom, NO analytic input,
  NO Mathlib, 0 sorry. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.BealMechanism233
import Rounds.Round232

namespace GoldbachATG.Rounds.Round233

open GoldbachATG.BealMechanism233

def chain233 : List String :=
  ["dissect Beal Section 4 local-test mechanism",
   "pivot max c/2, order profiles R=13/10 and 3/2",
   "product formula: local rates become height coefficients",
   "SAC Thm 13.7 on the indicator polynomial gives beta=0",
   "full capacity is FREE: relative model kills it",
   "Omega=1 is not locally detectable (parity barrier)",
   "additive anticorrelation is the exhausted CRT cover",
   "missing mechanism: beta>0 from prime orders",
   "Result2 / Result1 remain OPEN"]

theorem chain233_length : chain233.length = 9 := by native_decide

def Z233_Mechanism : Prop :=
  (∀ z c, pivot233 z c ≤ c) ∧
  (∀ c, pivot233 c c = c) ∧
  (∀ F r, softCap233 F 0 r = F) ∧
  ratEq233 (profileR233 [(1, 2, 2), (2, 5, 1)]) (13, 10) = true ∧
  ratEq233 (profileR233 [(1, 4, 2)]) (3, 2) = true ∧
  mech_certificate233 ∧
  agenda233.length = 10 ∧
  chain233.length = 9

theorem Z233_holds : Z233_Mechanism := by
  exact ⟨pivot_max233, pivot_at_freq_eq_contact233, softCap_beta_zero233,
    profileR_D233, profileR_X233, mech_certificate233,
    agenda233_length, chain233_length⟩

theorem round233_thm1 : ∀ z c, pivot233 z c ≤ c := pivot_max233

end GoldbachATG.Rounds.Round233
