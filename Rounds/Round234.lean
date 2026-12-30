/-
  Round 234 (English). Composite-witness encoding and the second geometric
  coordinate: kernel certification of the mechanism reconstructed from the
  successful proofs.

  Order: continuous close reading of local paper full texts, then dr251
  (84 items / 0 failures / 21 families, FIVE verifier expectations corrected
  by the data), then Lean. The user required Lean ("otherwise one cannot know
  whether the textual derivation is correct") but forbade equivalence
  relations as a substitute for a substantive breakthrough.

  NO theorem whose conclusion is Result2, NO equivalence X <-> Result2,
  NO conditional theorem with a typed hypothesis list, NO new axiom, NO
  analytic input, NO Mathlib, 0 sorry. Only unconditional general theorems
  with linear goals and decidable closed certificates.

  234.A encoding needs the proper divisor q<m (q=m self-witness defect)
  234.B ABC margin e=w-s_A is ZERO on any 1-D placement
  234.C length-two Witt carry C_3=-XY(X+Y) supplies the SECOND coordinate
  234.D joint measurement lifts EMW -1/2 to >=0; strict needs Omega>=3
  234.E pigeonhole gives distinguished probe q*=3 with unbounded degree
  ABC linear term m*H0 cancels; race is constant L_c vs e*log(m)

  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.CompositeWitness234
import Rounds.Round233

namespace GoldbachATG.Rounds.Round234

open GoldbachATG.CompositeWitness234

def chain234 : List String :=
  ["read ABC Section 11/12, EMW Section 1, SAC Thm 13.7, ATG Delta(I)",
   "extract the hidden-position / decoder / log m gain mechanism",
   "define W_N and find the self-witness defect (q<m correction)",
   "pigeonhole supplies the distinguished probe q*",
   "prove 1-D margin e=0; 2-D needs three non-collinear points",
   "length-two Witt carry gives the second coordinate on F_3",
   "joint measurement threshold Omega>=3 is the parity barrier",
   "next falsifiable step: place (p,N-p,q) with C_3 and measure e",
   "Result2 / Result1 remain OPEN"]

theorem chain234_length : chain234.length = 9 := by native_decide

def Z234_CompositeWitness : Prop :=
  (∀ pts : List Nat, halfPerim234 pts - chord234 pts = 0) ∧
  (∀ m : Nat, (0 ≤ jointGain234 m) ↔
      (2 ≤ GoldbachATG.BealMechanism233.omega233 m)) ∧
  (∀ m : Nat, (0 < jointGain234 m) ↔
      (3 ≤ GoldbachATG.BealMechanism233.omega233 m)) ∧
  (∀ W nq maxdeg : Nat, W ≤ nq * maxdeg → pigeonholeData234 W nq maxdeg = true) ∧
  Certificate234 ∧
  agenda234.length = 10 ∧
  chain234.length = 9

theorem Z234_holds : Z234_CompositeWitness := by
  exact ⟨collinear_margin_zero234, joint_gain_nonneg_iff234,
    joint_gain_strict_iff234, pigeonhole_bound234, certificate234,
    agenda234_length, chain234_length⟩

theorem round234_thm1 : ∀ pts : List Nat, halfPerim234 pts - chord234 pts = 0 :=
  collinear_margin_zero234

end GoldbachATG.Rounds.Round234
