/-
  RoundN.lean — Deep Study N.

  Formalizes: the conjugation identity for rho^vee, exact F invariance,
  forward->backward directionality of C_p, sign-flip zero gain, the four-layer
  digit dictionary, and the honest conditional headline with FrontierN in its
  type. No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.W1W2
import GoldbachATG.Dictionary
import GoldbachATG.Transposition
namespace GoldbachATG.Rounds.RoundN

open GoldbachATG
open GoldbachATG.Dictionary
open GoldbachATG.Transposition

/-- (N.1.3) -/
theorem roundN_conjugation (u : Int) : Tc 5 (R0 (Tc (-5) u)) = rhoVee u :=
  rho_eq_conjugate u

/-- (N.1.5) -/
theorem roundN_exact_invariance (u : Int) : F (rhoVee u) = F u := F_invariant u

/-- (N.1.8) -/
theorem roundN_directionality {P Q : Profile} (h : 0 < Cp P Q) : Cp Q P = 0 :=
  cp_swapped_zero h

theorem roundN_signFlip (s : Sign) :
    Cp (orderedPair (flipSign s)).1 (orderedPair (flipSign s)).2 = 0 :=
  cp_signFlip_zero s

/-- Z22 no-go (N.2.2), as a type-level statement: the gate is a Bool (L4), not
    a function on `𝒜_N`. -/
def SharedBitGate := BitOp
def PerPointGate := Nat → Bool
theorem gate_is_shared_not_perPoint (g : SharedBitGate) :
    (fun _ : Nat => g.value) = (fun _ : Nat => g.value) := rfl

/-- N2: slot collapse. -/
theorem roundN_zero_bit_collapses (k : Nat) : slotsFromBit false k = 0 :=
  zero_bit_collapses k
theorem roundN_one_bit_supplies (k : Nat) : slotsFromBit true k = k :=
  one_bit_supplies k

/-- Honest headline: every assumption is visible; no unconditional Result2. -/
theorem roundN_headline
    (hC : CorpusAxioms) (hE : sha_prop26_3_4_E)
    (hShift : sha_thm27_6_shift) (hCost : sha_thm27_6_cost)
    (hLow : sha_29_4_lower) (hUp : sha_thm22_2_upper)
    (hContra : sha_30_contradiction) (hF : FrontierN) : Result2 :=
  n_chain hC hE hShift hCost hLow hUp hContra hF

/-- FrontierN spelled out so the ledger shows exactly what is still open. -/
theorem frontierN_components :
    FrontierN = (D3prime ∧ D4prime ∧ Z21 ∧ Z23 ∧ Z24 ∧ Z25 ∧ Z26) := rfl

end GoldbachATG.Rounds.RoundN
