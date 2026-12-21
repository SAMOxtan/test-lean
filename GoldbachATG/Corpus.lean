/-
  Corpus.lean — the citation-to-assertion table.

  Each `axiom` records ONE load-bearing statement with its exact source. These are
  assumptions about the preprints, not theorems of this repository. A misquote is
  caught here by audit, locally, instead of collapsing the whole chain later.
-/
import GoldbachATG.Basic
namespace GoldbachATG

/-- `[ATG §16.4]` "geometrically integral affine variety over K₀" ⇒ the
    coordinate ring is a domain ⇒ only trivial idempotents. C1/C2. -/
axiom atg_16_4_geometricallyIntegral : Prop

/-- `[ATG Thm 16.7 (iii)]`: explicit quantifier order. `J` depends on `C`, while
    `F_v`, `g` and all certificate bounds must be independent of `C`. -/
axiom CertIndependentOf : Nat → Nat → Prop
def Thm16_7_iii : Prop :=
  ∀ C : Nat, ∃ J₀ : Nat, ∀ J : Nat, J ≥ J₀ → CertIndependentOf C J

/-- `[ATG Lemma 16.2]`: geometric lower bound `P(Z₀) ≥ t w − O(1)`. The bad
    hypothesis supplies the UPPER bound (e.g. `[ERH Lemma 3.3]` prime excess). -/
axiom atg_lemma16_2_lower : Prop

/-- `[SHA Thm 22.2]` / Prop 23.4(3): for some nonzero `e`,
    `|δ_e| ≤ (2 + 11/P) H log r / (m log 2)`, with `m ≥ P^99`. -/
axiom sha_thm22_2_upper : Prop

/-- `[SHA §29.4]`: `P δ_e ≥ η √{h G_y} / (2 k_* L)` with `L = log P`;
    gives `δ_e ≥ c_{X,F} / P` with `c_{X,F} ≍ .01 k_*/g ≍ 2Bg` absolute. -/
axiom sha_29_4_lower : Prop

/-- `[SHA §30]`: combining the two estimates yields `c_{A,k} ≤ P^{-3}`,
    contradiction for `P → ∞` along unbounded `S₀`. -/
axiom sha_30_contradiction : Prop

/-- `[SHA §1.4]`: gluing exact sequence `0→R/(IJ)→R/I⊕R/J→R/(I+J)→0`;
    "We count the common restriction only once." K2's trinity, first form. -/
axiom sha_1_4_gluing : Prop

/-- `[SHA Def 26.2]`: a switch is a list of signed differences of torsor points;
    `H_{e,τ}` giving the two prescribed reductions enters the **coarse term**. -/
axiom sha_def26_2_coarse : Prop

/-- `[SHA Prop 26.3 (4)]`: the abstract interface `E` — "any event of probability
    at least a fixed positive multiple of f consisting of active outcomes for which
    each z_{σ,ℓ} has the same reduction as some t_ℓ ∈ Γ at the vertical place v of uσ".
    No torsor, no period, no Frobenius orbit is required in the statement. -/
axiom sha_prop26_3_4_E : Prop

/-- `[SHA Ass 5.30]`: radix isomorphism `V[d] ⊕ V[w] → V[d+w]`, `(x,y) ↦ x + q^k y`. -/
axiom sha_ass5_30_radix : Prop

/-- `[SHA §27.3]`: "To translate a block by one digit we use a prime q ≠ p and a
    power of q of cost δ = 1/T"; `V[jδ]` decomposes into `j` consecutive digits. -/
axiom sha_27_3_digit : Prop

/-- `[SHA Thm 27.6 (27.3)]`: `liminf ⟨F_M,A⟩ ≥ E_v⟨Q_v,A⟩ + µ⟨1_M,A⟩_S`. -/
axiom sha_thm27_6_signal : Prop

/-- `[SHA Thm 27.6 (27.5)]`: `D d₁(F_M, U F_{M'}) ≤ Δ(M, U M') + p_M(u) + p_{M'}(u)`
    for any gate `U` preserving `Q`; `U` may be chosen separately at each `u`. -/
axiom sha_thm27_6_shift : Prop

/-- `[SHA Thm 27.6 (27.4)]` + `(27.10)`: `h_T(F_M) + ½ E_u p_M(u) ≤ C(M) + o_T(1)`,
    bounding height and both reduction losses jointly. -/
axiom sha_thm27_6_cost : Prop

/-- `[SYM §9.11 (9.41)]`: `C_p(P,Q) = L_p Σ_{j≥1} ∫ R(z) E[P(z) Q(z α_p^j)] dκ(z)`. -/
axiom sym_9_11_Cp : Prop

/-- `[SYM §9.11 Ex 9.45]`: with `P = a 1_{I×G}`, `Q = b 1_{J×G}`, `J = I + L_p`,
    `C_p(P,Q) = a b L_p (e^l − 1) > 0` and `C_p(Q,P) = C_p(Q,Q) = 0`;
    "the order of the bands determines which of the two mixed terms occurs". -/
axiom sym_ex9_45_orderedBands : Prop

/-- `[SYM §9.11 (9.42)]`: `h_w(P+Q) ≤ h_w(P) + wM(Q) + Σ ξ(Q_i)
    − Σ_{p: L_p > d_P}[C_p(Q,Q) − (C_p(P,Q) + C_p(Q,P))]`. -/
axiom sym_9_42_crossingGain : Prop

/-- `[SYM §10.4 (10.21)]`: `d(Y+S)+d(Y∩S)−d(Y)−d(S) ≥ Σ_p ∫ e_t^p(Y,S) dP_p`,
    `e_t(Y,S) = |Y∩S| − |Y∩S| ≥ 0`. -/
axiom sym_10_4_excess : Prop

/-- `[ERH §13]` "From now on we assume only regularity with sufficiently large
    fixed q. **No excess of primes is required**", and `[ERH Cor 1.2]` GRH ⇒
    `[ERH Lemma 3.3]`'s Frobenius-class prime excess is unavailable. -/
axiom erh_13_noExcess : Prop

/-- `[ERH §20.5.2]`: `Σ_C D_C = 1`, `T_u T_v = T_{uv}`, `T_b² = T_b`;
    "The construction requires neither idempotence nor commutativity of the cuts";
    "the unit ... need not coincide with `T_1`". -/
axiom erh_20_5_2_cutAlgebra : Prop

/-- `[TATE §1.3]`: sections on `D = H₁ ∪ H₂`'s thickening are sections on the two
    thickened curves that agree on their intersection; gives the rank-drop `d₁`. -/
axiom tate_1_3_twoCurves : Prop

end GoldbachATG
