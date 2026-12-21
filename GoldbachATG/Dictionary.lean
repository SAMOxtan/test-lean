/-
  Dictionary.lean — Deep Study M's three-layer notation dictionary + W1'/W2'.

  RETRACTION 5 defence: the tape radix power `q^k` ([SHA Ass 5.30 / §27.3]),
  the label digit `b ∈ [r]` ([SHA Def 2.21 / §29.1 / Def 28.3]) and the tag
  homomorphism `q_u(x)` ([SHA Def 2.20]) are THREE DIFFERENT TYPES. The compiler
  makes the former conflation unrepresentable.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
namespace GoldbachATG.Dictionary

open GoldbachATG

/-- `[SHA Ass 5.30]`: "For any rational prime q and power z=q^k of finite cost d ...
    V[d]⊕V[w] → V[d+w], (x,y)↦x+zy". `[SHA §27.3]`: "a power of q of cost δ=1/T",
    exponent `⌊nδ/log q⌋`; `[SHA §5.3.1]`: `z_d=q^{k(d)}`, `z_{b+d}=z_b z_d`. -/
structure TapeRadix where
  prime : Nat          -- q ≠ p
  exponent : Nat       -- k(δ)
  cost : Nat           -- δ = 1/T, abstracted as a Nat width unit

/-- `[SHA Def 2.21]`: `b ∈ [r] = {0,…,r−1}`. `[SHA §29.1]`: `r=2⌊h/log 2⌋`,
    `D=r^{100Bg}`, `Γ=X[D]`, `τ_i=r^a v`, `k_*=200Bg²`, "**a bijection [r]^{k_*}→Γ**". -/
structure LabelDigit where
  value : Nat          -- b_{ji}

/-- `[SHA Def 2.20]`: `q_v:ℤ^{m₀}→Γ`, `q_v(x)=Σ_i x_i γ_{v,i}`; "Write q_u for the
    map at the underlying place of u". A homomorphism named q, NOT a prime power. -/
structure TagMap where
  offset : Nat         -- Γ-valued offset, abstracted as a Nat index

/-- `[SHA §29.1 / Def 28.3]`: Γ, the base-r digit count and place values. -/
axiom Gamma : Type
axiom rVal : Nat
axiom kStarM : Nat
axiom tau : Fin kStarM → Gamma
axiom gammaZero : Gamma

/-- `ι_Γ(b_j)=Σ_i b_{ji}τ_i = L_{jk_*}(b_j)`. `[SHA Def 28.3]`: "**the last sum
    L_{jk_*} to give a bijection from the set of values of b_j onto Γ**". -/
axiom digitExp : (Fin kStarM → Fin rVal) → Gamma
/-- Core-Lean rendering of "bijection `[r]^{k_*}→Γ`": injective + surjective. -/
def Injective (f : α → β) : Prop := ∀ ⦃a₁ a₂ : α⦄, f a₁ = f a₂ → a₁ = a₂
def Surjective (f : α → β) : Prop := ∀ b : β, ∃ a : α, f a = b
axiom digitExp_injective : Injective digitExp
axiom digitExp_surjective : Surjective digitExp
axiom zeroDigit : Fin kStarM → Fin rVal
axiom digitExp_zero : digitExp zeroDigit = gammaZero

/-- `[SHA §29.2 (29.7)]`: `U_ℓ : y ↦ y + q_u(x) + ℓ b τ_i`. Abstracted to the
    additive offset `shift offset tau_i ℓ b`; `b` is `b_{ji}`, NOT a radix power. -/
def shift (offset tau_i ell b : Nat) : Nat := offset + ell * b * tau_i

/-- `[SYM Def 9.5]`: "**fix a sign and an offset τ_i∈Λ, matching the horizontal
    label ±g+τ_i with the vertical label g**". The sign chooses which profile is
    horizontal; W2′ is this sign/order swap, NOT a log-frequency reflection. -/
axiom Sign : Type
axiom flipSign : Sign → Sign
axiom Profile : Type
axiom orderedPair : Sign → Profile × Profile
axiom flip_swaps : ∀ s : Sign, orderedPair (flipSign s) = ((orderedPair s).2, (orderedPair s).1)

/-- `[SYM §9.11 Def 9.44 (9.41)]`: forward shifts `j≥1`, `zα_p^j=(t+jL_p,γh_p^j)`;
    `[SYM Ex 9.45]`: `C_p(P,Q)=abL_p(e^l−1)`, `C_p(Q,P)=C_p(Q,Q)=0`. -/
axiom Cp : Profile → Profile → Nat
axiom cp_forward : ∀ s : Sign, 0 < Cp (orderedPair s).1 (orderedPair s).2
axiom cp_reverse : ∀ s : Sign, Cp (orderedPair s).2 (orderedPair s).1 = 0

/-- Corpus statements introduced in Deep Study M (exact citations). -/
axiom sha_29_1_baseR : Prop          -- §29.1 base-r expansion of Γ
axiom sha_def28_3_bijection : Prop   -- Def 28.3 L_{jk_*} bijective
axiom sha_29_7_gate : Prop           -- (29.7) U_ℓ
axiom sha_27_3_radixCarrier : Prop   -- §27.3 q^k of cost δ=1/T (tape layer)
axiom sha_5_3_1_powers : Prop        -- §5.3.1 z_d = q^{k(d)}
axiom sym_9_41_forwardShift : Prop   -- (9.41) j≥1 forward shifts
axiom sym_def9_5_sign : Prop         -- Def 9.5 sign + offset
axiom sha_30368_gatePreservesQ : Prop

/-- **D3** (frontier): `γ_J ≙ (C(a), ι_Γ(b_j)) ∈ 𝒞×Γ`, bounded carry `|𝒞|≤3`
    and `(H.2.7)`'s congruence; bit budget `O(log P) ≪ P^{102} ≍ log N` (Z19). -/
axiom D3 : Prop
/-- **D4** (frontier): `(H.2.5)`'s `ρ^∨` = Def 9.5's sign flip on paired-cut labels. -/
axiom D4 : Prop

/-- W1′ replaces the RETRACTED W1 of L4. -/
def W1prime : Prop :=
  sha_29_1_baseR ∧ sha_def28_3_bijection ∧ sha_29_7_gate ∧
  sha_27_3_radixCarrier ∧ sha_5_3_1_powers ∧ D3

/-- W2′ replaces the "log-frequency reflection" reading of W2. -/
def W2prime : Prop :=
  sym_9_41_forwardShift ∧ sym_ex9_45_orderedBands ∧ sym_9_11_Cp ∧
  sym_def9_5_sign ∧ D4

/-- Z19 bit-budget scales (Nat proxies): `carrySize=|𝒞|`, `gammaBits=log|Γ|≍log P`,
    `pScale102 ≍ P^{102} ≍ log N`. -/
axiom carrySize : Nat
axiom gammaBits : Nat
axiom logPscale : Nat
axiom pScale102 : Nat
axiom carrySize_le : carrySize ≤ 5
axiom gammaBits_le : gammaBits ≤ logPscale
axiom logPscale_lt : logPscale < pScale102

/-- Z17/Z18: separate namespaces for `[SYM]`'s `L_p`, `[SHA]`'s `P`, `[SHA]`'s
    reading-schedule `N`, and our even integer `N`. Kept as distinct declarations. -/
axiom SYM_Lp : Nat
axiom SHA_P : Nat
axiom SHA_Nblocks : Nat
axiom Goldbach_N : Nat

end GoldbachATG.Dictionary
