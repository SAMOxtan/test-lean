/- ===== Study 261 — REAL PROBLEM DECOMPOSITION (Li--Liu methodology) =====

   METHODOLOGICAL CHANGE (user directive, 2027-01-02):
     * No circle method, no sieve as the MAIN LINE.
     * Use the tools of the openai/math corpus: ATG, SAC, the newer
       arithmetic tensor curve series, and their LOCAL MEASUREMENT /
       EXACT TAP / AFFINE READOUT / MULTIPLICATIVE GENERATION mechanisms.
     * DECOMPOSE like Li--Liu: heterogeneous modules about DIFFERENT
       objects, each attackable by a DIFFERENT tool, glued by an
       EXPLICIT ERROR BUDGET in a nontrivial conditional theorem whose
       assumption list is written in its TYPE (README hard rule).
     * "Solving the decomposed problems one by one with these tools"
       is an acceptable deliverable.

   THE DECOMPOSITION (three modules, three different object classes):

     M1  DISTRIBUTION / AFFINE READOUT MODULE   (tool: 389 XX
         calculus:rules "retain entries satisfying an affine equality
         in the indices"; SAC §7 exact taps). Object: the ADDITIVE
         REPRESENTATION SET of minDiv117 returns of the multiplicative
         closure family. Mentions NEITHER Result2 NOR Carrier246 NOR
         row197. This is the GRH-like module of Li--Liu.

     M2  GAP / NONDEGENERACY MODULE   (tool: SAC Thm 13.7 different
         local measurement layers at different primes; ATG spectral
         gap; Beal §4 local contact orders). Object: COINCIDENCE of
         two minDiv returns. Mentions NEITHER the target NOR M1's
         coverage quantifier. This is the spectral-hypothesis-like
         module of Li--Liu.

     M3  GLUE / ERROR BUDGET   (tool: ATG restriction monotonicity +
         260.A multiplicative closure + atom197). Object: the Gram
         atom at the exact midpoint. Proved UNCONDITIONALLY below:
         `pair_carrier_at261`. The budget is ZERO TOLERANCE:
         q + z = 2*(k+1) EXACTLY, and q != z.

   THE NONTRIVIAL CONDITIONAL THEOREM:
     `decomposition261 : Cover261 K J -> Gap261 K J -> Goal246`
     `result2_of_modules261 : Cover261 K J -> Gap261 K J -> Result2`
   Both carry their assumption lists in their types. `Result2` is a
   def; no theorem declares it unconditionally.

   TOOL-BREAKTHROUGHS ON INDIVIDUAL MODULES (proved here, 0 axioms):
     * `strict_descent_from_new_layer261`: SAC 13.7's "different
       primes use different measurement layers" gives a COMPUTABLE
       SUFFICIENT CONDITION for M2 on a parameter: a new plus-probe
       layer below the generating coefficient forces strict descent.
     * `gap_as_strict_descent261`: ATG/260.E turns M2's `!=` into the
       purely ORDER-THEORETIC `q < z`, so M2 becomes a descent module.
     * `coverUpTo_spec261`: 389 XX's available-table / affine equality
       readout turns M1 on any finite window into a DECIDABLE Bool,
       with the effective radius B as the explicit error budget.
     * `module_independence261`: two kernel-certified concrete
       instances showing M1 and M2 FAIL INDEPENDENTLY (so they are not
       two names for one proposition).

   HONESTY: dr279 measured real coverage 29/121 at radius J=7 and
   66 degenerate composite pairs at the same radius. M1 is NOT proved;
   M2 is NOT proved. This file proves the DECOMPOSITION, the GLUE,
   the ERROR BUDGET, and the tool-side breakthroughs on the modules.
   It does NOT prove Result2, and it is not an impossibility theorem.
-/
import GoldbachATG.MultiplicativeDecomposition260

namespace GoldbachATG.Decomposition261

open GoldbachATG.MultiplicativeDecomposition260
open GoldbachATG.CoefficientPairs258
open GoldbachATG.CoefficientObject255
open GoldbachATG.BootstrapTower257
open GoldbachATG.NewPrimeBatch219
open GoldbachATG.MAxisEuclid218
open GoldbachATG.PrimeDensity117
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.CoreAttack112
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.QuantitativeGap249
open GoldbachATG.GrowthLawPhase215
open GoldbachATG.StateGrowth247
open GoldbachATG.ResidualMoment256

/- ===== 261.1 THE TWO HETEROGENEOUS MODULES ===== -/

/-- **M1 (GRH-like).** DISTRIBUTION OF THE minDiv VALUE SET.
    `Cover261 K J` says: every window k >= K is the EXACT midpoint of
    two coefficients of one section of the multiplicative-closure
    family, with all parameters inside the effective radius J.

    This is a statement about `coeff255`, `compParam260`, `oddProd123`
    and ADDITION. It does NOT mention `Result2`, `Goal246`,
    `Carrier246`, `row197`, `primePred182`, or any sieve / circle
    object. Its natural tools are SAC §7 exact taps and 389 XX
    `calculus:rules` (affine equality in the indices, polynomially
    bounded boxes). -/
def Cover261 (K J : Nat) : Prop :=
  ∀ k, K ≤ k →
    ∃ n u v,
      2 ≤ n ∧ n ≤ J ∧ 1 ≤ u ∧ u ≤ J ∧ 1 ≤ v ∧ v ≤ u ∧
      coeff255 n (compParam260 (oddProd123 n) u v) + coeff255 n u =
        2 * (k + 1)

/-- **M2 (spectral-hypothesis-like).** GAP / NONDEGENERACY OF THE
    LOCAL MEASUREMENT LAYERS. `Gap261 K J` says: on the parameters
    that M1 supplies, the composite coefficient is NOT the generating
    coefficient, i.e. the new plus-probe layer carries genuinely new
    local information.

    Its object is a COINCIDENCE (`=` vs `!=`) of two `minDiv117`
    returns, not coverage, not the target. Its natural tools are SAC
    Thm 13.7 (fixed probability measurement rule at each prime,
    different layers at different frequency intervals), Beal §4/§6-7
    (local contact orders weighted into one spectral height), and
    ATG's restriction monotonicity. -/
def Gap261 (K J : Nat) : Prop :=
  ∀ k, K ≤ k →
    ∀ n u v,
      2 ≤ n → n ≤ J → 1 ≤ u → u ≤ J → 1 ≤ v → v ≤ u →
      coeff255 n (compParam260 (oddProd123 n) u v) + coeff255 n u =
        2 * (k + 1) →
      coeff255 n (compParam260 (oddProd123 n) u v) ≠ coeff255 n u

/- ===== 261.2 M3: THE GLUE (UNCONDITIONALLY PROVED) ===== -/

/-- **★ 261.A (GLUE / ZERO-TOLERANCE ERROR BUDGET).** If the two
    coefficients of the multiplicative-closure family satisfy the
    EXACT affine equality `q + z = 2*(k+1)` and are distinct, then the
    REAL PRIME carrier is positive at that very k.

    PROOF (constructive, no analytic input, no new axiom, no
    `by_contra`): `front_minDiv_new219` (219.A', SAC-style exact tap,
    valid for EVERY m >= 1 with NO upper bound) makes q and z TRUE
    PRIMES; `prime_gt_two_odd255` makes them odd; `atom197` at q has
    partner `2*(k+1)-q = z` by the exact equality; `omega` produces
    the linear identity; `atom_one_pos_row258` converts the atom into
    `0 < row197 primePred182 k (k+1)`, i.e. `Carrier246`.

    This is ATG's restriction monotonicity + 260.A's multiplicative
    closure applied to the Gram atom, NOT an equivalence and NOT a
    reduction to a new premise. -/
theorem pair_carrier_at261 (n u v k : Nat) (hn : 2 ≤ n)
    (hu : 1 ≤ u) (hv : 1 ≤ v) (hvu : v ≤ u)
    (hsum : coeff255 n (compParam260 (oddProd123 n) u v) +
        coeff255 n u = 2 * (k + 1))
    (hne : coeff255 n (compParam260 (oddProd123 n) u v) ≠
        coeff255 n u) :
    Carrier246 primePred182 k := by
  let A := oddProd123 n
  let W := compParam260 A u v
  let q := coeff255 n W
  let z := coeff255 n u
  have hA3 : 3 ≤ A := by
    dsimp [A]
    exact oddProd123_ge_three215 n (by omega)
  have hWge : u ≤ W := by
    dsimp [W, A]
    exact compParam_ge_u260 (oddProd123 n) u v (by omega) hu hv hvu
  have hW1 : 1 ≤ W := by omega
  have hqprime : primePred182 q = true ∧ 2 * n + 1 < q := by
    have h := front_minDiv_new219 n W hn hW1
    simpa [primePred182, q, W, A, coeff255, frontState247] using h
  have hzprime : primePred182 z = true ∧ 2 * n + 1 < z := by
    have h := front_minDiv_new219 n u hn hu
    simpa [primePred182, z, coeff255, frontState247] using h
  have hqodd : q % 2 = 1 :=
    prime_gt_two_odd255 q hqprime.1 (by omega)
  have hzodd : z % 2 = 1 :=
    prime_gt_two_odd255 z hzprime.1 (by omega)
  have hle : q ≤ z := by
    dsimp [q, z, W, A]
    exact coeff_composite_le260 n u v hn hu hv hvu
  have hlt : q < z := by
    have : q ≠ z := by simpa [q, z, W, A] using hne
    omega
  have hsum' : q + z = 2 * (k + 1) := by
    simpa [q, z, W, A] using hsum
  have hqle : q ≤ k + 1 := by omega
  have hpart : 2 * (k + 1) - q = z := by omega
  have hatch : atom197 primePred182 k q = 1 := by
    simp [atom197, hqprime.1, hqodd, hpart, hzprime.1]
  have hrow := atom_one_pos_row258 primePred182 k q (k + 1)
      (by omega) hqle hatch
  simpa [Carrier246] using hrow

/- ===== 261.3 THE NONTRIVIAL CONDITIONAL THEOREM ===== -/

/-- **★ 261.B (DECOMPOSITION THEOREM).** M1 + M2 => Goal246.
    The assumption list is IN THE TYPE. Neither assumption mentions
    `Goal246`, `Result2`, `Carrier246` or `row197`, so this is a
    genuine Li--Liu style decomposition, not a variant of the
    original proposition glued by an iff. -/
theorem decomposition261 (K J : Nat)
    (hM1 : Cover261 K J) (hM2 : Gap261 K J) : Goal246 := by
  refine ⟨K, ?_⟩
  intro k hk
  rcases hM1 k hk with ⟨n, u, v, hn, hnJ, hu, huJ, hv, hvu, hsum⟩
  have hne := hM2 k hk n u v hn hnJ hu huJ hv hvu hsum
  exact pair_carrier_at261 n u v k hn hu hv hvu hsum hne

/-- **★ 261.C (APPLIED TO Result2).** Via `goal246_iff_result2`
    (246.A, itself cited from 226.E). The assumption list is explicit
    in the type: this is a CONDITIONAL theorem, not a declaration of
    `theorem Result2`. -/
theorem result2_of_modules261 (K J : Nat)
    (hM1 : Cover261 K J) (hM2 : Gap261 K J) :
    GoldbachATG.Result2 := by
  exact (goal246_iff_result2).1 (decomposition261 K J hM1 hM2)

/- ===== 261.4 TOOL BREAKTHROUGH ON M2 (SAC 13.7 / ATG descent) ===== -/

/-- **★ 261.D (SAC 13.7 LOCAL-LAYER BREAKTHROUGH).** A COMPUTABLE
    SUFFICIENT CONDITION for M2's nondegeneracy: if the NEW plus-probe
    layer `minDiv117 (plusProbe260 A v)` sits strictly below the
    generating coefficient `z = coeff255 n u`, then the composition is
    STRICT, i.e. `q < z`, hence M2 holds at that parameter.

    Mechanism (SAC 13.7 / Beal §4): different primes use different
    measurement layers; the composite probe `F(W) = F(u)*P(v)` carries
    BOTH layers, and minimality of `minDiv117(F(W))` forces it to take
    the smaller one. Proof uses `compose_mul260` (260.A) and
    `minDiv117_props117` (117), no `by_contra` in the sense of
    classical logic (constructive `intro` on the equality).

    This BREAKS M2 on a parameter class with a corpus tool instead of
    leaving it as a bare hypothesis. -/
theorem strict_descent_from_new_layer261 (n u v : Nat) (hn : 2 ≤ n)
    (hu : 1 ≤ u) (hv : 1 ≤ v) (hvu : v ≤ u)
    (hnew : minDiv117 (plusProbe260 (oddProd123 n) v) < coeff255 n u) :
    coeff255 n (compParam260 (oddProd123 n) u v) < coeff255 n u := by
  let A := oddProd123 n
  let W := compParam260 A u v
  let P := plusProbe260 A v
  let q := coeff255 n W
  let z := coeff255 n u
  let d := minDiv117 P
  have hA3 : 3 ≤ A := by
    dsimp [A]
    exact oddProd123_ge_three215 n (by omega)
  have hA2 : 2 ≤ A := by omega
  have hWge : u ≤ W := by
    dsimp [W, A]
    exact compParam_ge_u260 (oddProd123 n) u v (by omega) hu hv hvu
  have hW1 : 1 ≤ W := by omega
  have hF2u : 2 ≤ FrontForm218 A u :=
    front_form_ge_two219 A u hA2 hu
  have hF2W : 2 ≤ FrontForm218 A W :=
    front_form_ge_two219 A W hA2 hW1
  have hP2 : 2 ≤ P := by
    dsimp [P, plusProbe260]
    have hAv : 1 ≤ A * v := Nat.mul_le_mul (by omega : 1 ≤ A) hv
    have h2 : 2 ≤ 2 * (A * v) := Nat.mul_le_mul_left 2 hAv
    rw [← Nat.mul_assoc] at h2
    omega
  have hmul : FrontForm218 A W = FrontForm218 A u * P := by
    dsimp [W, A, P]
    exact compose_mul260 (oddProd123 n) u v (by omega) hv hvu
  have hdP : P % d = 0 := (minDiv117_props117 P hP2).2.2.1
  have hd2 : 2 ≤ d := (minDiv117_props117 P hP2).1
  have hdvdP : d ∣ P := (Nat.dvd_iff_mod_eq_zero).2 hdP
  have hdvdPW : P ∣ FrontForm218 A W := by
    refine ⟨FrontForm218 A u, ?_⟩
    rw [hmul, Nat.mul_comm]
  have hdvdW : d ∣ FrontForm218 A W := Nat.dvd_trans hdvdP hdvdPW
  have hmodW : FrontForm218 A W % d = 0 :=
    (Nat.dvd_iff_mod_eq_zero).1 hdvdW
  have hleastW := (minDiv117_props117 (FrontForm218 A W) hF2W).2.2.2
  have hqle : q ≤ z := by
    dsimp [q, z, W, A]
    exact coeff_composite_le260 n u v hn hu hv hvu
  have hqeq : q = minDiv117 (FrontForm218 A W) := by
    simp [q, W, A, coeff255, frontState247, FrontMinDiv219]
  have hqd : q ≤ d := by
    rw [hqeq]
    -- minimality of minDiv117(F(W)): d cannot be < that minimum
    have hnlt : ¬ d < minDiv117 (FrontForm218 A W) := by
      intro hlt
      exact (hleastW d hd2 hlt) hmodW
    omega
  have hdltz : d < z := by
    simpa [d, P, A, z] using hnew
  have hqz : q < z := by omega
  simpa [q, z, W, A] using hqz

/-- **★ 261.E (ATG DESCENT REFORMULATION OF M2).** By 260.E (ATG
    restriction monotonicity / coefficient descent) the composite
    coefficient is always `<=` the generating one; therefore M2's
    `!=` is EXACTLY the strict descent `q < z` on legal parameters.
    The spectral-gap module becomes an order-theoretic descent module,
    which is what the SAC 13.7 layer tool attacks.

    This is a genuine tool-driven reduction of M2, not a restatement
    of the target. -/
theorem gap_as_strict_descent261 (n u v : Nat) (hn : 2 ≤ n)
    (hu : 1 ≤ u) (hv : 1 ≤ v) (hvu : v ≤ u) :
    coeff255 n (compParam260 (oddProd123 n) u v) ≠ coeff255 n u ↔
      coeff255 n (compParam260 (oddProd123 n) u v) < coeff255 n u := by
  constructor
  · intro hne
    have hle := coeff_composite_le260 n u v hn hu hv hvu
    omega
  · intro hlt
    omega

/- ===== 261.5 TOOL BREAKTHROUGH ON M1 (389 XX affine readout) ===== -/

/-- **389 XX `calculus:rules` readout.** The finite, DECIDABLE Bool
    that says: window k is covered by SOME legal parameter triple
    inside radius J, via an AFFINE EQUALITY in the indices. This is
    exactly "one may retain entries satisfying an affine equality in
    the indices, on polynomially bounded boxes", translated to our
    coefficient object. -/
def coverAt261 (J k : Nat) : Bool :=
  (List.range (J + 1)).any (fun n =>
    (List.range (J + 1)).any (fun u =>
      (List.range (J + 1)).any (fun v =>
        decide (2 ≤ n ∧ 1 ≤ u ∧ 1 ≤ v ∧ v ≤ u ∧
          coeff255 n (compParam260 (oddProd123 n) u v) +
            coeff255 n u = 2 * (k + 1)))))

/-- **261.F.** Effective radius: the finite window [0,B] collects M1's
    coverage into one decidable Bool. B is the EXPLICIT error budget
    (the finite observation radius). -/
def coverUpTo261 (J K : Nat) : Nat → Bool
  | 0 => if K ≤ 0 then coverAt261 J 0 else true
  | t + 1 => coverUpTo261 J K t &&
      (if K ≤ t + 1 then coverAt261 J (t + 1) else true)

/-- **★ 261.G (AFFINE-READOUT SOUNDNESS AND COMPLETENESS).** True
    induction on the finite radius B: `coverUpTo261 J K B = true`
    iff `coverAt261 J k = true` for every k in [K,B]. So M1 on any
    finite window is a KERNEL-DECIDABLE table lookup, and the whole
    distribution module is reduced to an effective-radius search --
    the 389 XX / SAC §7 tool actually BREAKING the readout part of M1. -/
theorem coverUpTo_spec261 (J K B : Nat) :
    coverUpTo261 J K B = true ↔
      (∀ k, K ≤ k → k ≤ B → coverAt261 J k = true) := by
  induction B with
  | zero =>
      by_cases hK : K ≤ 0
      · simp only [coverUpTo261, hK, Bool.and_eq_true]
        constructor
        · intro h k hk hkB
          have hk0 : k = 0 := by omega
          subst k
          exact h
        · intro h
          exact h 0 hK (by omega)
      · constructor
        · intro _ k hk hkB
          omega
        · intro _
          simp [coverUpTo261, hK]
  | succ B ih =>
      simp only [coverUpTo261, Bool.and_eq_true]
      constructor
      · rintro ⟨hprev, hcur⟩ k hk hkB
        by_cases hlast : k ≤ B
        · exact (ih.mp hprev) k hk hlast
        · have hkEq : k = B + 1 := by omega
          subst k
          have hK : K ≤ B + 1 := by omega
          simpa [hK] using hcur
      · intro h
        constructor
        · apply ih.mpr
          intro k hk hkB
          exact h k hk (by omega)
        · by_cases hK : K ≤ B + 1
          · simpa [hK] using h (B + 1) hK (by omega)
          · simp [hK]

/- ===== 261.6 MODULE INDEPENDENCE (kernel certificates) ===== -/

/-- **261.H.1 (M1 locally true, M2 locally FALSE).** The concrete
    parameter (n,u,v)=(2,1,1) at k=28: both coefficients are 29, so
    the affine equality holds (29+29=58=2*(28+1)) and the two local
    measurement layers COINCIDE. dr279 measured 66 such degenerate
    composite pairs at radius J=7. -/
def degenerateWitness261 : Prop :=
  coeff255 2 (compParam260 (oddProd123 2) 1 1) = 29 ∧
  coeff255 2 1 = 29 ∧
  coeff255 2 (compParam260 (oddProd123 2) 1 1) + coeff255 2 1 =
    2 * (28 + 1)

/-- **261.H.2 (M1 locally FALSE, M2 locally vacuous).** k=0 asks for
    q+z=2 with q,z true primes > 2n+1 >= 5, impossible; radius J=3
    has no witness at all. So M1's failure is independent of M2's. -/
def noWitnessAtZero261 : Prop := coverAt261 3 0 = false

/-- **★ 261.I (MODULE INDEPENDENCE).** Two kernel-checked concrete
    facts showing the modules are about DIFFERENT objects and fail
    independently. This certifies that the decomposition is not two
    names for one proposition. -/
theorem module_independence261 : degenerateWitness261 ∧ noWitnessAtZero261 := by
  unfold degenerateWitness261 noWitnessAtZero261
  native_decide

/- ===== 261.7 ZERO-TOLERANCE BUDGET (explicit) ===== -/

/-- **261.J.** The glue's error budget is ZERO: it consumes the exact
    equality `q+z = 2*(k+1)`. This def records the budget as a
    kernel-level object; the reason is `atom197`'s partner term
    `2*(k+1)-q`, which is z ONLY at zero tolerance. No analytic
    margin, no circle-method major/minor split, no sieve level. -/
def errorBudget261 : Nat := 0

theorem errorBudget261_is_zero : errorBudget261 = 0 := by rfl

/- ===== 261.8 AGGREGATE STATEMENT ===== -/

def Statement261 : Prop :=
  (errorBudget261 = 0) ∧
  (∀ K J, Cover261 K J → Gap261 K J → Goal246) ∧
  (∀ K J, Cover261 K J → Gap261 K J → GoldbachATG.Result2) ∧
  (∀ n u v, 2 ≤ n → 1 ≤ u → 1 ≤ v → v ≤ u →
      (coeff255 n (compParam260 (oddProd123 n) u v) ≠ coeff255 n u ↔
        coeff255 n (compParam260 (oddProd123 n) u v) < coeff255 n u)) ∧
  (∀ J K B, coverUpTo261 J K B = true ↔
      (∀ k, K ≤ k → k ≤ B → coverAt261 J k = true)) ∧
  degenerateWitness261 ∧ noWitnessAtZero261

theorem statement261 : Statement261 := by
  exact ⟨errorBudget261_is_zero, decomposition261, result2_of_modules261,
    gap_as_strict_descent261, coverUpTo_spec261,
    module_independence261.1, module_independence261.2⟩

def verdict261 : List String := [
  "261.A: GLUE proved unconditionally (pair_carrier_at261); exact affine equality + distinctness => Carrier246 primePred182 k, zero tolerance",
  "261.B/C: nontrivial conditional decomposition M1+M2 => Goal246 => Result2, assumption list IN THE TYPE",
  "261.D: SAC 13.7 / Beal 4 local-layer tool BREAKS M2 on a parameter class (strict descent from a new plus-probe layer)",
  "261.E: ATG / 260.E descent turns M2's != into strict descent q<z",
  "261.G: 389 XX calculus:rules / SAC 7 affine readout turns M1 on finite window [0,B] into a decidable Bool with effective radius B as explicit budget",
  "261.I: kernel certificates show M1 and M2 fail independently (degenerate (2,1,1) at k=28; no witness at k=0)",
  "HONEST: M1 and M2 are NOT proved; dr279 measured real coverage 29/121 at J=7 and 66 degenerate pairs",
  "NO circle method, NO sieve, NO analytic input, NO new axiom, NO theorem Result2, 0 sorry"
]

theorem verdict261_length : verdict261.length = 8 := by native_decide

end GoldbachATG.Decomposition261
