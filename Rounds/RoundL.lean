/-
  RoundL.lean — first formalization round.

  Content: L2/L3 of Deep Study L, i.e. E2–E5 of the `E`-interface are DISCHARGED
  to existing corpus statements rather than invented:
    E2/E3 ← `[SYM §9.11]`'s `C_p` ordered-band pair + `[SYM §10.4]` excess;
    E4/E5 ← `[SHA Thm 27.6 (27.5)(27.4)]` + `[SHA §27.3]` radix digit.
  The frontier is W1 ∧ W2 (two identities). No Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.W1W2
namespace GoldbachATG.Rounds.RoundL

open GoldbachATG

/-- E2: two events of probability ≥ f/2 from the ordered profile pair `(P,Q)`,
    `(Q,P)`. The sign reversal is `[SYM §1.2]` "vary the orders of vanishing". -/
def E2 : Prop := sym_ex9_45_orderedBands ∧ sym_9_11_Cp

/-- E3: reduction matching `z_{σ,ℓ} ≡ t_ℓ ∈ Γ`, supplied by
    `[SHA Prop 26.3 (4)]`'s abstract interface and `[SYM §10.4 (10.21)]`'s
    excess intersection `e_t ≥ 0`, with `(H.2.7)` as the concrete instance. -/
def E3 : Prop := sha_prop26_3_4_E ∧ sym_10_4_excess

/-- E4: `(27.5)` shift identity, with `U = U_ℓ` the `[SHA §27.3]` digit gate. -/
def E4 : Prop := sha_thm27_6_shift ∧ sha_27_3_digit

/-- E5: `(27.4)` / `(27.10)` joint height + reduction-loss bound. -/
def E5 : Prop := sha_thm27_6_cost

/-- The interface conditions of K1 (E1 is discharged by `[SHA Def 2.19]`'s
    active-branch proportion and is recorded in `Checks.lean`'s ledger). -/
def EInterface : Prop := E2 ∧ E3 ∧ E4 ∧ E5

/-- **Theorem (statement-level, genuinely proved).** Once the corpus statements
    are granted, the interface is discharged: no additional structural layer is
    needed. Only W1 ∧ W2 remain open. -/
theorem interface_discharged
    (h945 : sym_ex9_45_orderedBands)
    (hCp : sym_9_11_Cp)
    (hE : sha_prop26_3_4_E)
    (h104 : sym_10_4_excess)
    (hShift : sha_thm27_6_shift)
    (hDigit : sha_27_3_digit)
    (hCost : sha_thm27_6_cost) : EInterface := by
  exact ⟨⟨h945, hCp⟩, ⟨hE, h104⟩, ⟨hShift, hDigit⟩, hCost⟩

/-- The gluing trinity of K2 as one Prop: SHA §1.4 = SYM §10.4 = TATE §1.3. -/
def GluingTrinity : Prop := sha_1_4_gluing ∧ sym_10_4_excess ∧ tate_1_3_twoCurves

/-- Frontier: two identities, no new structural layer. -/
def Frontier : Prop := W1 ∧ W2

/-- The corrected notation dictionary is *checked* by the type system:
    `SHA.L` is a Nat scale, `ERH.L` is a `Band`, `SYM.L` is a function
    `LocalObj → Nat` (it cannot even be compared to a Nat), `Λ` and `q` have
    different types. `ℓ` is our own digit count. -/
theorem notation_dictionary_consistent :
    SHA.L = Nat.log 2 SHA.P ∧ ERH.L.logLength = Nat.log 2 ERH.q ∧ ERH.q ≠ 2 := by
  exact ⟨rfl, ERH.L_logLength, ERH.q_ne_two⟩

/-- Honest conditional headline of this round: the whole chain needs the two
    frontier identities, and the type says so. -/
theorem roundL_headline
    (hC : CorpusAxioms) (h945 : sym_ex9_45_orderedBands) (hCp : sym_9_11_Cp)
    (hE : sha_prop26_3_4_E) (h104 : sym_10_4_excess)
    (hShift : sha_thm27_6_shift) (hDigit : sha_27_3_digit)
    (hCost : sha_thm27_6_cost) (hLow : sha_29_4_lower)
    (hUp : sha_thm22_2_upper) (hContra : sha_30_contradiction)
    (hW1 : W1) (hW2 : W2) : Result2 :=
  result2_of_corpus_W1_W2 hC hE hShift hCost hLow hUp hContra hW1 hW2

end GoldbachATG.Rounds.RoundL
