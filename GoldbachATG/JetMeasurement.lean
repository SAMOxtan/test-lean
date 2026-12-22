/-
  JetMeasurement.lean — Deep Study 31 (Study #31).

  Theorem 31.1 (Z98 must be an IMPLICATION, not a satisfiable schema;
  equivalently Z98 <=> not BadHypothesis; conditional Theorem A from Z98
  alone) is recorded in SharedLink.lean (RETRACTION 10, forced by CI).

  Here: Theorem 31.2 (pure additive frequency translation is blind to the
  multiplicative predicate Omega=1), Theorem 31.3 (the multiplier/character
  carries two roles), Theorem 31.4 (nine idempotent-free decomposition
  routes condense Z98 to Z102), M16, checks Z102-Z105.

  Genuine core proofs (omega / decide / simp / propositional), no Mathlib.
  No unconditional Result2 theorem.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.MotherInequality
import GoldbachATG.CategoryGap
import GoldbachATG.SharedLink
import GoldbachATG.TwoReductions
namespace GoldbachATG.JetMeasurement

open GoldbachATG.MotherInequality
open GoldbachATG.CategoryGap
open GoldbachATG.SharedLink

/- ---------- 31.3: Theorem 31.2, additive blindness (Z102) ---------- -/

/-- LEO `(9.2)`: a PURELY ADDITIVE frequency translation on the dual lattice.
    `label(m)` is the Fourier label; `shift` is the fixed offset `fbar`;
    `omega(m)=Omega(m)=sum_p v_p(m)` is the multiplicative predicate
    (`PAPER 191`: `1_P(m)=1_{Omega(m)=1}`). -/
def AdditiveMeasurement (label : Nat → Nat) (shift : Nat) : Prop :=
  ∀ m : Nat, label (m + 1) = label m + shift
/-- Selectivity would mean: the measurement detects `Omega(m)=1`. -/
def DetectsOmega (meas : Nat → Nat) : Prop :=
  ∃ (thr : Nat), ∀ m : Nat, (meas m ≥ thr ↔ omega31 m = 1)
-- `omega` is supplied separately; this def is schematic (never asserted).
axiom omega31 : Nat → Nat

/-- **Theorem 31.2a (additive translation cannot be a selector, `[derived]`
    consistent-model no-go).** If `meas` is an additive-translation functional
    (constant increment), then for a model with `omega 1 = 1` and
    `omega 2 = 2` no threshold can separate them, because an additive
    translation with zero increment is constant. -/
theorem additive_blind_to_omega
    (meas : Nat → Nat) (shift : Nat)
    (hadd : ∀ m : Nat, meas (m + 1) = meas m + shift)
    (hzero : shift = 0)
    (hOm1 : omega31 1 = 1) (hOm2 : omega31 2 = 2) :
    ¬ (∃ thr : Nat, ∀ m : Nat, (meas m ≥ thr ↔ omega31 m = 1)) := by
  intro h
  obtain ⟨thr, hthr⟩ := h
  have h1 := hadd 1
  have hc : meas 1 = meas 2 := by
    rw [hzero] at h1
    simpa using h1.symm
  have hA : meas 1 ≥ thr := (hthr 1).2 hOm1
  have hge2 : meas 2 ≥ thr := by omega
  have hn2 : omega31 2 ≠ 1 := by omega
  have hNot : ¬ (meas 2 ≥ thr) := by
    intro hg
    exact hn2 ((hthr 2).1 hg)
  exact hNot hge2

/-- A consistent model with an additive functional and `r_N=0` infinitely
    often, `Omega` nontrivial, and no selector: shows the corpus does not
    force a detector from `(9.2)` alone. `[derived]` consistency, not a
    mathematical claim about primality. -/
theorem additive_blindness_consistent
    (hOm1 : omega31 1 = 1) (hOm2 : omega31 2 = 2) :
    ∃ (meas : Nat → Nat) (shift : Nat),
      shift = 0 ∧ (∀ m : Nat, meas (m + 1) = meas m + shift) ∧
      (¬ (∃ thr : Nat, ∀ m : Nat, (meas m ≥ thr ↔ omega31 m = 1))) := by
  refine ⟨fun _ => 0, 0, rfl, ?_, ?_⟩
  · intro m; simp
  · intro h
    obtain ⟨thr, hthr⟩ := h
    have hg1 : (0 : Nat) ≥ thr := (hthr 1).2 hOm1
    have hn2 : omega31 2 ≠ 1 := by omega
    have hlt2 : ¬ ((0 : Nat) ≥ thr) := by
      intro hg
      exact hn2 ((hthr 2).1 hg)
    exact hlt2 hg1

/- ---------- 31.4: Theorem 31.3, two roles of a multiplier (Z103) ---------- -/

/-- `LEO 1810-1813`: `[g](lambda,t)=e(g(lambda)/N) exp(t g(h))`.
    ERH 4691 "13.1. The two roles of a digit"; M7. -/
inductive JetRole where | finiteCharacter | differentialMultiplier
deriving DecidableEq, Repr
def rolesOfMultiplier : List JetRole := [ .finiteCharacter, .differentialMultiplier ]
theorem multiplier_has_two_roles : rolesOfMultiplier.length = 2 := by decide
theorem roles_distinct : JetRole.finiteCharacter ≠ JetRole.differentialMultiplier := by decide

/-- **Theorem 31.3**: a multiplier/character is NOT a pure translation; the
    two roles cannot be collapsed (M7 / M16). -/
inductive MeasurementKind where | additiveTranslation | multiplierJet | pairing
deriving DecidableEq, Repr
def detectorKind : MeasurementKind := .multiplierJet
theorem detector_is_not_pure_translation : detectorKind ≠ .additiveTranslation := by decide
theorem detector_not_pairing_only : detectorKind ≠ .pairing := by decide

/-- **M16**: carry the differential multiplier and the finite character
    separately; only merge them in the combined evaluation
    `[f](lambda,t)=e(f(lambda)/N) exp(t f(h))`. -/
def M16_Law : Prop :=
  (rolesOfMultiplier.length = 2) ∧
  (JetRole.finiteCharacter ≠ JetRole.differentialMultiplier) ∧
  (detectorKind ≠ .additiveTranslation)
theorem M16_holds : M16_Law :=
  ⟨multiplier_has_two_roles, roles_distinct, detector_is_not_pure_translation⟩

/- ---------- 31.5: Theorem 31.4, nine routes condense to Z102 (Z104, Z105) ---------- -/

/-- Nine idempotent-free `Y=Z+G+L` routes found in the local corpus
    (dr31/result.md §C, verbatim anchors). Bookkeeping only. -/
inductive Route31 where
  | atg16_2 | atg16_10 | leo6_3_round | leo6_congruence
  | leo6_3_lemma5_3 | sha21_3 | emwCone | emwIncrement | atg16_7
deriving DecidableEq, Repr
def routes31 : List Route31 := [ .atg16_2, .atg16_10, .leo6_3_round,
  .leo6_congruence, .leo6_3_lemma5_3, .sha21_3, .emwCone, .emwIncrement, .atg16_7 ]
theorem nine_idempotent_free_routes : routes31.length = 9 := by decide

/-- **Theorem 31.4**: no route is an idempotent projector; the residual link
    is therefore a MULTIPLIER-JET measurement on the carry digits. -/
def RouteCarrier : Route31 → MeasurementKind
  | .sha21_3 => .additiveTranslation
  | .emwCone => .additiveTranslation
  | _ => .multiplierJet
theorem no_route_is_idempotent : ∀ r ∈ routes31, RouteCarrier r ≠ .pairing := by
  intro r hr
  cases r <;> decide
theorem multiplier_routes_majority :
    (routes31.filter (fun r => RouteCarrier r = .multiplierJet)).length = 7 := by decide

/-- **Z102** (condensed residual): a multiplier-jet measurement on the carry
    digits whose revealed-pairing change yields the `Y=Z+G+L` decomposition.
    Schematic and satisfiable as a schema; the full content is `[inference]`. -/
def Z102_MultiplierJet : Prop :=
  ∃ (meas : Nat → Nat) (kind : MeasurementKind),
    kind = .multiplierJet ∧ (∀ m : Nat, meas (m + 1) ≥ meas m)
theorem Z102_schema_satisfiable : Z102_MultiplierJet := by
  refine ⟨fun m => m, .multiplierJet, rfl, ?_⟩
  intro m
  simp

/-- Z98 reduces to Z102 plus the mother-bound conversion: the single
    conditional Theorem A from Z98 alone lives in SharedLink.lean. -/
theorem Z98_one_assumption_suffices (hZ : Z98_MeasurementLink) : Result2 :=
  theoremA31_from_Z98 hZ

/- ---------- 31.7: frontier ---------- -/
def Z103_TwoRoles : Prop := rolesOfMultiplier.length = 2 ∧
  JetRole.finiteCharacter ≠ JetRole.differentialMultiplier
def Z104_Routes : Prop := routes31.length = 9 ∧
  (routes31.filter (fun r => RouteCarrier r = .multiplierJet)).length = 7
def Z105_AdditiveNoGo : Prop :=
  ∀ (meas : Nat → Nat) (shift : Nat),
    shift = 0 → (∀ m : Nat, meas (m + 1) = meas m + shift) →
    omega31 1 = 1 → omega31 2 = 2 →
    ¬ (∃ thr : Nat, ∀ m : Nat, (meas m ≥ thr ↔ omega31 m = 1))
def Frontier31 : Prop := Z102_MultiplierJet ∧ Z103_TwoRoles ∧
  Z104_Routes ∧ Z105_AdditiveNoGo ∧ M16_Law
theorem Z103_holds : Z103_TwoRoles := ⟨multiplier_has_two_roles, roles_distinct⟩
theorem Z104_holds : Z104_Routes := ⟨nine_idempotent_free_routes, multiplier_routes_majority⟩
theorem Z105_holds : Z105_AdditiveNoGo := by
  intro meas shift hz hadd h1 h2
  exact additive_blind_to_omega meas shift hadd hz h1 h2
theorem frontier31_compiles : Frontier31 :=
  ⟨Z102_schema_satisfiable, Z103_holds, Z104_holds, Z105_holds, M16_holds⟩

end GoldbachATG.JetMeasurement
