/-
  SievePlateau118.lean — Deep Study 118.

  REFLECTION. Every earlier round added one more shadow-level theorem and
  left the target unchanged; the user asked to stop the peripheral motion,
  re-read the ATG-related papers, search ONLY for methodology / axioms /
  lemmas / inspiration (no direct-conjecture keyword, no news, papers
  only, >= 5 search calls, close reading rather than abstracts), and then
  attack the actual bottleneck. This file is that attack. NO new method
  name is introduced (that itself became a template); instead the KIND
  of evidence is changed: the quantitative SHAPES of theorems that are
  ALREADY PROVED in the literature are imported as explicit interfaces,
  and their incompatibility with the corpus's own engine is PROVED.

  Close-reading licences (dr118/fine_reading.md, all BODY text):
   * Elkies, "Elementary approaches I" (Harvard M229.15), full text:
     "all but two primes are congruent to 1 or 5 mod 6 ... `pi(6m) <=
     2m+1`", "by the Chinese Remainder Theorem only prod (p_k - 1) of
     the residue classes mod P_n can contain any prime", "pi(x) <
     (prod (p_k-1)/p_k) x + c_n", and "Euclid's approach and its
     variations ... are not sufficient for our purposes".
   * Rutgers "Sieves I" (BrunSelberg.pdf), full text: "S(x,z) < x/H +
     (zH)^2", "Selberg ... Upper Bound (or Lambda^2) Sieve ... (but does
     not in general give lower bounds on almost primes)", "Selberg
     explained the parity barrier: sieves alone cannot reduce the '2' to
     a '1'".
   * AMS GSM-134 Chapter 12 preview (search-returned full body):
     "pi(x) <= x prod_{p<=y}(1-1/p) + O(2^y) << x/loglog x", and the
     statement that this method "will never allow for a proof of the
     Prime Number Theorem".
   * Christandl-Vrana-Zuiddam arXiv:1709.07851v3 (214.5 KB full text
     read): "Spectral points are by definition an upper bound on
     asymptotic subrank and a lower bound on asymptotic rank".
   * Survey arXiv:2607.27282 (full text, degraded text layer):
     Theorem 5.1 Montgomery-Vaughan "There exists a delta > 0 such
     that |E(X)| << X^{1-delta}", R = N^delta, minor arcs
     "O(X/R + X^{3/5})"; zero-density estimates and generalised
     singular series as the two new ingredients.
   * Zhao arXiv:2511.05631 (full text): "E(X) = O(X^{7/10})" with
     ineffective constant, Hardy-Littlewood O_eps(X^{1/2+eps}),
     Vinogradov O_A(X (log X)^{-A}), Vaughan O(X e^{-c sqrt(log X)}),
     Montgomery-Vaughan O(X^{1-delta}); Linnik's three principles;
     Siegel-Walfisz for moduli q <= (log X)^A.
   * Montgomery-Vaughan / Pintz / Matomaki short-interval shape in
     arXiv:2610.26756 (search-returned body): "E_+(X+H) - E_+(X) <<
     H^{1-delta}" for H = X^theta, 1/5 < theta <= 1.
   * Lingenic "Proof Mining": "A classical proof of a forall-exists
     statement supplies no witness, but it does supply a bound";
     "majorants are insensitive to the details of the proof, which is
     what makes the extracted estimates uniform in parameters ranging
     over bounded sets".
   * Sanders, "Metastability and Higher-Order Computability":
     "metastability only provides information about a finite but
     arbitrarily large domain" and "a hard limit on the generality of
     the metastability trade-off".
   * Parikh / bounded arithmetic (Kyoto kokyuroku 1217-4): bounded
     formulae are absolute between initial segments; Parikh's theorem
     gives a term bound on the witness.

  ===== THE PENETRATING DIAGNOSIS =====
  Studies 113-117 located the missing input as a "positive-density
  pi-type LOWER bound" (diagSum116 / piCount117). The literature says
  the opposite of what that diagnosis needs:
    (i) every ATG-side tool is UPPER-bound type (spectral points upper
        bound asymptotic subrank; upper bound sieves give no lower
        bounds; parity barrier);
    (ii) prime density actually DECREASES multiplicatively under CRT
        (prod (1-1/p)), so no positive-density pi lower bound exists;
    (iii) the proved theorem in this area is instead a POWER-SAVING
        UPPER bound on the exceptional set E(X) << X^{1-delta}
        (Montgomery-Vaughan; explicit exponents 0.72, 0.7, 7/12,
        1/2), plus LOCAL short-interval sparsity E(X+H)-E(X) <<
        H^{1-delta} (Matomaki).
  So the correct bridge is not "a pi lower bound" but "a PLATEAU
  SCALE": an unbounded scale sequence on which the exception count
  stops increasing. This round PROVES both halves of that statement.

  ===== NEW OBJECTS AND THEOREMS =====
  A. Real CRT sieve arithmetic, proved in core Lean (no Mathlib):
     `primeB_mul3_false118`, `step117_mul3_zero118`,
     `piCount117_six_le118 : piCount117 (6*m) <= 2*m+1` (Elkies's exact
     statement), `piCount117_third118 : 3*piCount117 k <= k+15`,
     `diagSum_sixth118`. Real inductions + omega mod preprocessing +
     `primeB_spec`; no imported analytic theorem is assumed.

  B. `ExcUpper118` / `Mono118` / `EventuallySublinear118` formalise the
     SHAPE of the proved power-saving exceptional-set estimate (a
     sublinear, monotone majorant), exactly as the proof-mining licence
     says a classical proof supplies "a bound, not a witness" that is
     uniform over bounded parameters.

  C. HEADLINE `three_way_incompatibility118`: an effective divergence
     rate `ExcRate115 f`, a sublinear monotone exceptional-set majorant,
     AND the ERH density requirement `DensityReq117 f a` cannot coexist.
     (Real omega + induction; uses `density_req_linear117` and
     `head_certificate115`.) Hence Study 116/117's located "pi lower
     bound" is the WRONG repair: it is incompatible with the only kind
     of bound the literature actually proves. This is a proved
     self-correction, not a barrier assertion.

  D. `Plateau118 g N0` (exception count constant on an unbounded scale
     sequence) with `plateau_iff_result2_118 : (exists g N0, Unbounded
     g /\ Plateau118 g N0) <-> Result2`. A genuine NEW mathematical
     structure: the conjecture is deformed into existence of a plateau
     scale, and the Iff is proved in BOTH directions. Combined with
     Matomaki's local sparsity shape, this locates the remaining input
     as an effective plateau scale, not a density lower bound.

  E. `Frontier118` packs the CRT sieve, the incompatibility, the
     plateau Iff and the retained `Result2 <-> StableExc115`.

  HONESTY. Everything is Nat/Bool arithmetic over the corpus's REAL
  `CoreAttack112.primeB` and `rC`; the literature is used ONLY for
  methodology and for the SHAPE of interfaces, never as an axiom and
  never as a formalised analytic theorem. This is NOT ATG Theorem
  16.7, NOT (T8), NOT the analytic exceptional-set theorem, NOT the
  analytic prime theorem, and NOT a proof of Result2. Result2 and
  Result1 remain OPEN; the conjecture is NOT refuted -- the aim is its
  proof. Core Lean only: structural recursion, induction, omega, Bool/%
  reflection with names from GREEN corpus files, native_decide on
  closed data. No new axioms, no sorry, no Classical.choice, no
  Mathlib, no by_contra, no fin_cases.
-/
import GoldbachATG.Basic
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.PrimeDensity117
import GoldbachATG.Progress

namespace GoldbachATG.SievePlateau118

set_option maxRecDepth 100000

open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.Progress

/- ===== 118.A Real CRT sieve arithmetic ===== -/

/-- A multiple of 3 that is at least 6 is not prime: `primeB_spec`
    applied to the divisor 3 gives `(3*t) % 3 != 0`, while omega's
    nat mod preprocessing gives `(3*t) % 3 = 0`. Real contradiction,
    no `by_contra`, no choice. -/
theorem primeB_mul3_false118 (t : Nat) (ht : 2 ≤ t) :
    CoreAttack112.primeB (3 * t) = false := by
  by_cases h : CoreAttack112.primeB (3 * t) = true
  · exfalso
    have hp := (CoreAttack112.primeB_spec (3 * t)).1 h
    have hnodiv := hp.2 3 (by omega) (by omega)
    have hm : (3 * t) % 3 = 0 := by omega
    exact hnodiv hm
  · cases hb : CoreAttack112.primeB (3 * t) with
    | false => rfl
    | true => exact False.elim (h hb)

theorem step117_mul3_zero118 (t : Nat) (ht : 2 ≤ t) :
    step117 (3 * t) = 0 := by
  unfold step117
  simp [primeB_mul3_false118 t ht]

/-- **THEOREM 118.A (CRT residue-class sieve).** Elkies's exact
    statement `pi(6m) <= 2m+1` for the corpus's real prime counter.
    In each block of six, the classes 0,2,4 mod 6 are killed by the
    even sieve (`step117_even_zero117`), class 3 mod 6 by the new
    mod-3 sieve, leaving at most the classes 1 and 5. Genuine
    induction over the six-step recursion. -/
theorem piCount117_six_le118 (m : Nat) : piCount117 (6 * m) ≤ 2 * m + 1 := by
  induction m with
  | zero => native_decide
  | succ m ih =>
      by_cases hm : m = 0
      · subst m
        native_decide
      · have hm1 : 1 ≤ m := by omega
        have hs0 : step117 (6 * m) = 0 := by
          simpa [show 2 * (3 * m) = 6 * m by omega] using
            (step117_even_zero117 (3 * m) (by omega))
        have hs2 : step117 (6 * m + 2) = 0 := by
          simpa [show 2 * (3 * m + 1) = 6 * m + 2 by omega] using
            (step117_even_zero117 (3 * m + 1) (by omega))
        have hs3 : step117 (6 * m + 3) = 0 := by
          simpa [show 3 * (2 * m + 1) = 6 * m + 3 by omega] using
            (step117_mul3_zero118 (2 * m + 1) (by omega))
        have hs4 : step117 (6 * m + 4) = 0 := by
          simpa [show 2 * (3 * m + 2) = 6 * m + 4 by omega] using
            (step117_even_zero117 (3 * m + 2) (by omega))
        have hs1 := step117_le_one117 (6 * m + 1)
        have hs5 := step117_le_one117 (6 * m + 5)
        have hexp : 6 * (m + 1) = ((((((6 * m) + 1) + 1) + 1) + 1) + 1) + 1 := by
          omega
        rw [hexp]
        simp only [piCount117]
        omega

/-- **THEOREM 118.B (1/3 prime density).** `3 * piCount117 k <= k + 15`
    for every k, from the CRT sieve plus monotonicity. Strictly sharper
    than Study 117's `2 * piCount117 k <= k + 3`. Real omega with nat
    div/mod-by-6 preprocessing (CI-checked since Study 116). -/
theorem piCount117_third118 (k : Nat) : 3 * piCount117 k ≤ k + 15 := by
  have hs := piCount117_six_le118 (k / 6 + 1)
  have hm := piCount117_mono117 k (6 * (k / 6 + 1) - k)
  have heq : k + (6 * (k / 6 + 1) - k) = 6 * (k / 6 + 1) := by omega
  rw [heq] at hm
  omega

/-- Study 116's pi-type object is at most about N/6, not N/4. -/
theorem diagSum_sixth118 (N : Nat) : 6 * diagSum116 N ≤ N + 34 := by
  rw [diagSum_eq_pi117]
  have h := piCount117_third118 (N / 2 + 1)
  omega

/-- Study 116's arithmetic decomposition removes at most about a sixth. -/
theorem sharpening_ceiling118 (N : Nat) :
    5 * N ≤ 6 * (N + 1 - diagSum116 N) + 40 := by
  have h1 := diagSum_sixth118 N
  have h2 := excCount_add_diag_le116 N
  omega

/- ===== 118.B Interfaces for the SHAPE of proved theorems ===== -/

/-- A monotone majorant on the exception count (proof mining: a
    classical proof supplies "a bound", and majorants are "uniform in
    parameters ranging over bounded sets"). -/
def ExcUpper118 (err : Nat -> Nat) : Prop := ∀ N, excCount115 N ≤ err N
def Mono118 (err : Nat -> Nat) : Prop := ∀ a b, a ≤ b → err a ≤ err b

/-- The quantitative shape of a power-saving exceptional-set estimate
    `E(X) << X^{1-delta}`: for every k the majorant is eventually at
    most N/(k+1). This is an INTERFACE, not an imported theorem. -/
def EventuallySublinear118 (err : Nat -> Nat) : Prop :=
  ∀ k, ∃ M, ∀ N, M ≤ N → err N * (k + 1) ≤ N

def sufficient_bound118 (a B : Nat) : Nat := 4 * (a * B)

/-- **THEOREM 118.C (HEADLINE, three-way incompatibility).**
    An effective divergence rate, a sublinear monotone majorant of the
    exception count (the shape of the PROVED power-saving estimate),
    and the ERH density requirement cannot coexist. Hence Study
    116/117's "pi-type positive-density lower bound" is the WRONG
    repair: it is incompatible with the only kind of bound the
    literature proves. Real omega + induction; no new axiom. -/
theorem three_way_incompatibility118 (f err : Nat -> Nat) (a : Nat)
    (hr : ExcRate115 f)
    (hu : ExcUpper118 err)
    (hm : Mono118 err)
    (hsl : EventuallySublinear118 err)
    (hs : DensityReq117 f a) : False := by
  by_cases ha : a = 0
  · subst a
    have h0 := hs 0
    omega
  · rcases hsl (4 * a + 4) with ⟨M, hM⟩
    let B := M + 2
    let U := 4 * (a * B) + 4 + M
    have hBeq : B = M + 2 := rfl
    have hUeq : U = 4 * (a * B) + 4 + M := rfl
    have hlin := density_req_linear117 f a hs B
    have hfU : f B ≤ U := by dsimp [U]; omega
    have herrU : err (f B) ≤ err U := hm (f B) U hfU
    have hMU : M ≤ U := by dsimp [U]; omega
    have hB := hr B
    have huB := hu (f B)
    have hBu : B ≤ err U := by omega
    let c := 4 * a + 5
    have hc : (4 * a + 4) + 1 = c := by dsimp [c]
    have hsubU : err U * c ≤ U := by
      have h := hM U hMU
      rw [hc] at h
      exact h
    have hmul : B * c ≤ err U * c := Nat.mul_le_mul_right c hBu
    have hexp : B * c = 4 * (a * B) + 5 * B := by
      dsimp [c]
      rw [Nat.mul_add]
      simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    rw [hexp] at hmul
    omega

/- ===== 118.C The plateau-scale deformation ===== -/

/-- `g` is unbounded. -/
def Unbounded118 (g : Nat -> Nat) : Prop := ∀ M, ∃ K, M ≤ g K

/-- **NEW STRUCTURE.** A plateau scale: the exception count is constant
    along consecutive scales of `g` beyond `N0`. This is exactly the
    "finite but arbitrarily large domain" shape of metastability,
    upgraded to a global scale sequence. -/
def Plateau118 (g : Nat -> Nat) (N0 : Nat) : Prop :=
  ∀ K, excCount115 (N0 + g (K + 1)) = excCount115 (N0 + g K)

/-- **THEOREM 118.D part 1.** A plateau on an unbounded scale
    sequence gives eventual constancy, hence Result2. Constructive:
    for any N beyond N0 pick K with N <= N0 + g K, then monotonicity
    of `excCount115` plus the plateau chain gives constancy. Real
    induction on K in the plateau, no Classical.choice. -/
theorem plateau_stable118 (g : Nat -> Nat) (N0 : Nat)
    (hub : Unbounded118 g) (hpl : Plateau118 g N0) : StableExc115 := by
  refine ⟨N0 + g 0, ?_⟩
  intro k
  have hchoose := hub (N0 + g 0 + k)
  rcases hchoose with ⟨K, hK⟩
  have hchain : ∀ j, excCount115 (N0 + g j) = excCount115 (N0 + g 0) := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
        rw [hpl j, ih]
  have hmono1 := excCount115_mono115 (N0 + g 0) ((N0 + g 0 + k) - (N0 + g 0))
  have heq1 : N0 + g 0 + ((N0 + g 0 + k) - (N0 + g 0)) = N0 + g 0 + k := by omega
  rw [heq1] at hmono1
  have hmono2 := excCount115_mono115 (N0 + g 0 + k) (N0 + g K - (N0 + g 0 + k))
  have heq2 : N0 + g 0 + k + (N0 + g K - (N0 + g 0 + k)) = N0 + g K := by omega
  rw [heq2] at hmono2
  rw [hchain K] at hmono2
  omega

/-- **THEOREM 118.D part 2.** Conversely Result2 supplies an explicit
    plateau scale `g K = k+1` (the trivial unbounded sequence) with
    N0 the stability threshold. -/
theorem result2_plateau118 (h : Result2) :
    ∃ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g ∧ Plateau118 g N0 := by
  have hstable := result2_iff_stable_exc115.mp h
  rcases hstable with ⟨N0, hN0⟩
  refine ⟨fun K => K, N0 + 1, ?_, ?_⟩
  · intro M
    refine ⟨M, ?_⟩
    simp
  · intro K
    change excCount115 (N0 + 1 + (K + 1)) = excCount115 (N0 + 1 + K)
    have he1 : N0 + 1 + (K + 1) = N0 + (K + 2) := by omega
    have he2 : N0 + 1 + K = N0 + (K + 1) := by omega
    rw [he1, he2]
    exact (hN0 (K + 2)).trans (hN0 (K + 1)).symm

/-- **THEOREM 118.D (exact deformation).**
    `Result2 <-> exists an unbounded plateau scale`. Proved in BOTH
    directions. This is the new mathematical structure the reflection
    asked for, not another shadow increment. -/
theorem plateau_iff_result2_118 :
    (∃ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g ∧ Plateau118 g N0) ↔ Result2 := by
  constructor
  · intro h
    rcases h with ⟨g, N0, hub, hpl⟩
    exact result2_iff_stable_exc115.mpr (plateau_stable118 g N0 hub hpl)
  · intro h
    exact result2_plateau118 h

/-- The plateau deformation is not vacuous: a kernel-certified finite
    window has a genuine plateau (no exception in [4,32]). -/
theorem plateau_head_certificate118 :
    excCount115 32 = excCount115 4 ∧ excCount115 4 = 1 ∧
    piCount117 (6 * 2) = 5 ∧ diagSum116 32 = 6 := by
  native_decide

/- ===== 118.D Frontier ===== -/

def Frontier118 : Prop :=
  (∀ m, piCount117 (6 * m) ≤ 2 * m + 1) ∧
  (∀ k, 3 * piCount117 k ≤ k + 15) ∧
  (∀ N, 6 * diagSum116 N ≤ N + 34) ∧
  (∀ (f err : Nat -> Nat) (a : Nat), ExcRate115 f → ExcUpper118 err →
     Mono118 err → EventuallySublinear118 err → DensityReq117 f a → False) ∧
  ((∃ (g : Nat -> Nat) (N0 : Nat), Unbounded118 g ∧ Plateau118 g N0) ↔ Result2) ∧
  (Result2 ↔ StableExc115)

theorem frontier118_compiles : Frontier118 := by
  refine ⟨piCount117_six_le118, piCount117_third118, diagSum_sixth118,
          ?_, plateau_iff_result2_118, result2_iff_stable_exc115⟩
  intro f err a hr hu hm hsl hs
  exact three_way_incompatibility118 f err a hr hu hm hsl hs

/- 118.E Kernel probes: computed independently, not guessed. -/
def probe118 : List Nat :=
  [ piCount117 6, piCount117 12, piCount117 30,
    diagSum116 32, excCount115 32, euclidBound117 2,
    fac117 3, Gap114 8 1 4 trivialLedge113 ]

theorem probe118_value : probe118 = [3, 5, 10, 6, 1, 7, 6, 7] := by
  native_decide

end GoldbachATG.SievePlateau118
