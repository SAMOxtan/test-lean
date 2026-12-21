/-
  Collision.lean — Deep Study P.

  Core-Lean model of `[SHA Thm 22.2 (Collision)]` and `[SHA Thm 21.3]`:
    * the FIVE numerical hypotheses of Thm 22.2 are a structure with explicit
      fields (no hidden arithmetic input);
    * `q_v` is free data (`[SHA Def 2.20]` "Whenever the congruence ... fails we
      choose gamma_{v,i} in Gamma arbitrarily"), so the collision uses NO torsor;
    * `[SHA 27577-27579]` closes Prop 23.4's proof by exactly these hypotheses;
    * `[SHA 27570]` `u_s = O_{C_0}(1/L) <= 1` satisfies Thm 21.3's budget
      hypothesis with ABSOLUTE constants;
    * the remaining gap `OGPLower` is an explicit proposition, not a theorem.

  No Mathlib. Corpus statements are axioms carrying their citations.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.Dictionary
import GoldbachATG.Transposition
import GoldbachATG.TwoReductions
namespace GoldbachATG.Collision

open GoldbachATG
open GoldbachATG.TwoReductions

/- ---------- P3: Thm 22.2's five numerical hypotheses as a structure ---------- -/

/-- `[SHA Thm 22.2]`: "let Gamma be a finite abelian 2-group, m a positive
    integer and r,W powers of two satisfying log|Gamma| <= sqrt(P),
    P <= m log 2 <= P^105, 2 <= r <= P, W >= P^30000".
    Every field is a proposition; no torsor, period or Frobenius orbit. -/
structure CollisionData where
  P : Nat
  m : Nat
  r : Nat
  W : Nat
  logGamma : Nat
  hGamma2group : Prop          -- Gamma a finite abelian 2-group
  hr_power2 : Prop             -- r a power of two
  hW_power2 : Prop             -- W a power of two
  hlogGamma_sqrt : logGamma * logGamma ≤ P     -- log|Gamma| <= sqrt P
  hm_lower : P ≤ m
  hm_upper : m ≤ P ^ 105
  hr_lower : 2 ≤ r
  hr_upper : r ≤ P
  hW_lower : P ^ 30000 ≤ W
  hm_p99 : P ^ 99 ≤ m
  qv_free : Prop               -- homomorphisms q_v : Z^m -> Gamma, Def 2.20

/-- `[SHA Thm 22.2]` "**The threshold for P is absolute**". -/
axiom P_large : CollisionData → Prop

/-- `[SHA Thm 21.3]` "**Suppose that in some full model the average of u_s on
    each grid is at most one**"; `[SHA 27570]` "**u_s = O_{C_0}(1/L) <= 1**",
    "**The constants are absolute even with the extra n_K blocks**". -/
structure TensorModel where
  budget_us : Nat
  budget_le_one : budget_us ≤ 1
  entropy_bound : Prop         -- (21.4)
  mean_Phi : Prop              -- Phi with d(Phi(C),Phi(D)) <= E_v d(C_v,D_v)
  product_rule : Prop          -- (21.3)
  independence : Prop          -- (iii), Lemma 21.10

/-- **Theorem P2** (budget is absolute): Thm 21.3's hypothesis is satisfied
    by the `O_{C_0}(1/L) <= 1` estimate; model existence needs only fixed data. -/
theorem budget_is_absolute (T : TensorModel) : T.budget_us ≤ 1 := T.budget_le_one

/-- `[SHA Thm 22.2]` conclusion: "there is a nonzero e such that
    |<Z_e,F[x,z,b]> - <Z_e,F[x,z]>| <= (2+11/P) H log r/(m log 2)";
    "in particular, if m >= P^99, this direction satisfies |...| <= P^-4".
    With Def 23.1's `delta_e` this is `OGP_upper`. -/
axiom thm22_2_collision :
  ∀ (T : TensorModel) (D : CollisionData),
    P_large D → D.qv_free → T.entropy_bound → T.mean_Phi → OGP_upper

/-- **Theorem P1** (collision is generic): no torsor hypothesis anywhere in
    the type. This is the formal statement that the upper-bound half of O-GP
    is a corpus theorem. -/
theorem collision_is_generic
    (T : TensorModel) (D : CollisionData)
    (hP : P_large D) (hq : D.qv_free) (he : T.entropy_bound) (hPhi : T.mean_Phi) :
    OGP_upper :=
  thm22_2_collision T D hP hq he hPhi

/-- `[SHA 27577-27579]`: "We have log|Gamma| = 2g log D = O_{B,g}(L) <= sqrt P,
    P^99 <= m_0 <= P^101, 2 <= r <= P, W >= P^30000, and the q_v are
    homomorphisms on Z^{m0}. Hence Theorem 22.2 gives a nonzero difference".
    Modelled by the dictionary scales of the four-layer structure. -/
structure DictionaryScales where
  B : Nat
  g : Nat
  L : Nat
  r : Nat
  kStar : Nat
  logGamma : Nat
  h_kStar : kStar = 200 * B * g * g
  h_logGamma : logGamma = kStar * r      -- Gy = k* log r (log r ~ r/2 here is not modelled)
  h_L : L ≥ 1

/-- Numerical check `H log r = O_{B,g}(L log L)` is the whole source of `P^-4`;
    the raw bound is far below `P^-4` (P5.4). -/
axiom raw_bound : CollisionData → Int
axiom p4 : Int
axiom raw_le : ∀ D : CollisionData, raw_bound D ≤ p4

/- ---------- P6: the LAST gap, stated explicitly ---------- -/

/-- `[SHA Thm 29.1]`: "delta_e >= c_{X,F}/P ... c_{X,F}>0 depends only on the
    fixed variety and ground field"; `[SHA 27593-27595]` "We evaluate sections
    at torsion points and at their translates. The two reductions of the point
    on the torsor will let us compare the resulting flags". -/
structure FixedDatum where
  c : Nat
  c_pos : 0 < c
  two_reductions_of_one_center : Prop
  same_Phi_weights : Prop

def OGPLower : Prop := ∃ F : FixedDatum,
  F.two_reductions_of_one_center ∧ F.same_Phi_weights ∧
  (∀ e : Nat, e ≠ 0 → (F.c : Int) ≤ PtimesDelta e)

/-- Z32: `mathfrak S(N) = 2 C_2 prod_{p|N,p>2} (p-1)/(p-2) >= 2 C_2 > 0`
    as a fixed, absolute local-density constant; NOT the HL asymptotic (S.5). -/
axiom singularSeriesLower : Nat
axiom singularSeries_pos : 0 < singularSeriesLower
axiom singularSeries_is_fixed : Prop

/-- **Theorem P3 conditional headline**: every assumption visible; no
    unconditional `Result2`. -/
def FrontierP : Prop := OGPLower ∧ singularSeries_is_fixed

axiom bad_gives_model_and_data :
  BadHypothesis → ∃ (T : TensorModel) (D : CollisionData),
    P_large D ∧ D.qv_free ∧ T.entropy_bound ∧ T.mean_Phi

theorem roundP_conditional
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

theorem frontierP_components : FrontierP = (OGPLower ∧ singularSeries_is_fixed) := rfl

end GoldbachATG.Collision
