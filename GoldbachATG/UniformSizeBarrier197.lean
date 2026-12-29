/-
  UniformSizeBarrier197.lean — Deep Study 197: THE METHODOLOGY OF ATG
  AND SAC, REDUCED TO ONE SUFFICIENT PREMISE, PROVED POSITIVELY, AND
  PROVED TO FAIL ON THE CORPUS.

  Standing rules: English derivation, Chinese verdict in the companion
  checklist, two output artefacts, all Lean through CI, no frozen
  thinking, no assumptions, derive directly in Lean so a wrong guess
  cannot hide in prose; background jobs only, no sleep.

  WHY THE PREVIOUS ROUNDS WERE SURFACE-LEVEL. 175-196 matched TERMS
  ("two errors", "field trace", "coefficient layer", "mixed difference")
  to corpus objects and then declared the correspondence a tautology or
  a death certificate. That never asked the FIRST-PRINCIPLES question:
  what is the MINIMAL SUFFICIENT PREMISE that makes the ATG/SAC machine
  FLIP A QUANTIFIER, and does the corpus satisfy it?

  THE FIVE MACHINES, READ AT THE LEVEL OF THEIR SUFFICIENT PREMISE
  (continuous close reading of atg_fulltext.txt 3848-3986,
   ar_full.txt 977-1046, sac2_full.txt 16745-16790 and 17366-17441):

  ATG (16.4)/(16.12)  "size(A) <= H fixed", "a denominator common to
      several entries is counted only once"; the finite term of the
      tensor power U=T^{otimes t} is <= tH BY INTEGRALITY OF Y.
  ATG Lemma 16.3 (Covering)  ONE xi meets all the local balls:
      the SIMULTANEOUS CHOICE (exists xi, forall v), by CRT on the
      finite conditions plus Banaszczyk transference at infinity.
  ATG 16.4 proof  signal t(w-g/2) LINEAR, error with g^2 t small
      factors EXPONENTIALLY small, trace in 2^q Z and nonzero.
  SAC II 52.21  b_{m+1}-b_m = rk C + ... with THREE NONNEGATIVE terms;
      "the B_j and adjacent maps through level m+1 suffice"; a SINGLE
      finite layer matching an INDEPENDENT lower bound q CLOSES the
      argument. "There is no uniform precision at which ... alone
      decide spanning".
  SAC II 52.7  h_j(m)=m rho_j + sum_t min(m,t)(e_j(t)+e_{j+1}(t));
      the NEGATIVE SECOND DIFFERENCE 2h(t)-h(t-1)-h(t+1) recovers
      the torsion multiplicities because min(m,t)'s negative second
      difference is 1 at t and 0 elsewhere; the alternating sum
      cancels torsion in pairs and determines the RANK only.
  AR Prop 5.2  bounded-gap RETURNS accumulate LINEAR signal while the
      QUADRATIC error stays bounded.

  THE COMMON PREMISE (this round's identification): A UNIFORM SIZE /
  FINITE-LEVEL CERTIFICATE that serves EVERY layer t at once. In ATG
  it is size(A)<=H and the common denominator; in SAC it is
  "finiteness at each level" and the adjacent-level B_j; in SBSD it is
  discreteness; in the corpus the only possible form of such a
  certificate is an EVENTUAL PERIOD of the prime predicate (the
  coordinate tower is linear by 177, so fixed complexity means the
  coordinate cycles).

  KERNEL-CERTIFIED RESULTS:
  *** 197.A `bounded_certificate_upgrades197` (POSITIVE, TRUE) ***
      Step197 h K M (nonnegative adjacent-period increment, SAC 52.21
      three-nonnegative-terms / ATG tH) PLUS a SINGLE finite block of
      M consecutive positive values (SAC "B_j and adjacent maps
      through level m+1 suffice") CONSTRUCTIVELY gives
      `exists K', forall k>=K', 0 < h k`. This UPGRADES forall-exists
      to exists-forall -- 188.F's quantifier direction is DISSOLVED
      under the ATG/SAC premise. Explicit rate K'=K. Not a restatement
      of Result2: it is a general constructive lemma about Nat
      sequences.
  *** 197.A' `uniform_size_gives_step197` (THE BRIDGE) ***
      An eventual period of P (the ATG size premise) FORCES Step197 on
      `residual183 P`: the first k+1 fibres are termwise equal because
      the AP argument moves by 2M (two periods), and the extra M fibres
      are nonnegative. So ATG's premise + SAC's single finite block
      WOULD close route A.
  *** 197.B `primeB_not_eventually_periodic197` (THE EXACT FAILURE POINT) ***
      For ALL K and ALL M>=1, the REAL divisor scan is NOT eventually
      periodic. Proof from `newPrime117` (constructive Euclid) and
      `primeB_spec`: take p>n=max K (M+2), iterate the period p times
      to p+p*M = p*(M+1), which has the PROPER divisor p, so
      primeB there is false, contradicting the period. Hence the
      divisor-scan depth p-2 has NO uniform bound: ATG's size(A)<=H,
      SAC's "finiteness at each level", and SBSD's discreteness all
      FAIL AT THE SAME POINT. This is a theorem-grade LOCALISATION of
      why the five machines cannot be imported, not a restatement of
      "they look similar".
  *** 197.C `step_alone_insufficient197` (kernel-refuted guess) ***
      Step197 alone does NOT upgrade forall-exists: h = indicator of
      even k satisfies Step197 with M=2 and has infinitely many
      positive k, but NO eventual positivity. The finite block of
      197.A cannot be weakened to a single point. Written as a
      kernel-decided finite counterexample, not prose.
  *** 197.D `mixed_difference_atom197` (SAC 52.7 CARRIER) ***
      Subtraction-free MIXED DIFFERENCE of the 2D cumulative isolates
      EXACTLY ONE gram atom, for ANY predicate. This is the corpus
      version of SAC 13.2's "mixed differences isolate the unknown
      coefficient" / 52.7's min(m,t) kernel: SHAPE is free, VALUE
      carries the arithmetic. dr200 F1 measured it on 80x80 with 0
      failures; F9 measured that the corpus length sequence is
      NON-CONVEX (second difference changes sign), so 52.7's torsion
      inversion does NOT apply. A kernel certificate records that
      non-convexity.

  HONEST CONCLUSION. Route A's remaining input is EXACTLY a bounded,
  finite-level certificate of the shape of 197.A that does NOT come
  from an eventual period (197.B) and is NOT a single point (197.C).
  196 named the "window-uniformation of 191.B"; 197 says that input
  must additionally defeat the ATG/SAC finite-certificate premise.
  Result2 / Result1 remain OPEN. NOT an impossibility theorem about
  the conjecture; no new axiom / analytic input / finiteness theorem /
  duality / compactness / choice / Mathlib; 0 sorry.
-/
import GoldbachATG.RouteADissection196
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.CoefficientProgression194
import GoldbachATG.EuclidResidueLimit193
import GoldbachATG.CrossClassEuclid192
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.TraceConservation190
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.InvolutionReassessment188
import GoldbachATG.SandwichFrontier187
import GoldbachATG.DiagonalReduction186
import GoldbachATG.ArithmeticInequality185
import GoldbachATG.SharedWitness184
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ChainLengthRenewal147
import GoldbachATG.MajorantCeiling124
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.APFibre136
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.UniformSizeBarrier197

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.APFibre136
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.AdditiveBasis174
open GoldbachATG.DiagonalOrbit173
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SharedWitness184
open GoldbachATG.ArithmeticInequality185
open GoldbachATG.DiagonalReduction186
open GoldbachATG.SandwichFrontier187
open GoldbachATG.InvolutionReassessment188
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.TraceConservation190
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.CrossClassEuclid192
open GoldbachATG.EuclidResidueLimit193
open GoldbachATG.CoefficientProgression194
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.RouteADissection196
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 197.1 THE ATG/SAC COMMON PREMISE, STATED IN Nat ARITHMETIC ===== -/

/-- ATG (16.4)/(16.12) `size(A) <= H`, SAC 52.21 "finiteness at each
    level", SBSD discreteness: the corpus version is an eventual period
    of the prime predicate. Since the CRT coordinate tower is LINEAR
    (177), bounded complexity means the coordinate CYCLES. -/
def UniformSize197 (P : Nat → Bool) (K M : Nat) : Prop :=
  ∀ q, K ≤ q → P q = P (q + M)

/-- SAC 52.21's three nonnegative terms / ATG's `tH`: the adjacent
    period increment of a length sequence is nonnegative. -/
def Step197 (h : Nat → Nat) (K M : Nat) : Prop :=
  ∀ k, K ≤ k → h k ≤ h (k + M)

/-- SAC "the B_j and adjacent maps through level m+1 suffice":
    ONE finite block of M consecutive positive values. -/
def FiniteBlock197 (h : Nat → Nat) (K M : Nat) : Prop :=
  ∀ j, j < M → 0 < h (K + j)

def BHit197 (h : Nat → Nat) : Prop :=
  ∃ K, ∀ k, K ≤ k → 0 < h k

def FEHit197 (h : Nat → Nat) : Prop :=
  ∀ B, ∃ k, B ≤ k ∧ 0 < h k

/-- Iterate the nonnegative adjacent-period increment. -/
theorem step_iter197 (h : Nat → Nat) (K M k t : Nat)
    (hM : 1 ≤ M) (hs : Step197 h K M) (hK : K ≤ k) :
    h k ≤ h (k + t * M) := by
  induction t with
  | zero => simp
  | succ t ih =>
      have hrec := hs (k + t * M) (by omega)
      have hm : (t + 1) * M = t * M + M := by rw [Nat.succ_mul]
      have heq : k + (t * M + M) = k + t * M + M := by omega
      rw [hm, heq]
      omega

/-- **★ 197.A (POSITIVE: THE QUANTIFIER DIRECTION DISSOLVES UNDER
    THE ATG/SAC PREMISE).** A nonnegative adjacent-period step (SAC
    52.21 / ATG tH) plus ONE finite block of M consecutive positives
    (SAC's adjacent-level certificate) CONSTRUCTIVELY gives eventual
    positivity, with EXPLICIT rate K' = K.

    This upgrades `forall B, exists k>=B` to `exists K', forall k>=K'`
    (188.F's quantifier direction), on the premise that ATG and SAC
    both use: ONE uniform finite-level certificate serving EVERY layer.
    It is a general lemma about Nat sequences, NOT a restatement of
    Result2 and NOT an impossibility theorem. -/
theorem bounded_certificate_upgrades197 (h : Nat → Nat) (K M : Nat)
    (hM : 1 ≤ M) (hs : Step197 h K M) (hf : FiniteBlock197 h K M) :
    BHit197 h := by
  refine ⟨K, ?_⟩
  intro k hk
  let j := (k - K) % M
  let t := (k - K) / M
  have hjlt : j < M := by
    dsimp [j]
    exact Nat.mod_lt _ hM
  have hdec : (k - K) % M + M * ((k - K) / M) = k - K :=
    Nat.mod_add_div (k - K) M
  have hdec' : (k - K) % M + ((k - K) / M) * M = k - K := by
    rw [Nat.mul_comm M ((k - K) / M)] at hdec
    exact hdec
  have hk_eq : K + j + t * M = k := by
    dsimp [j, t]
    omega
  have hbase : 0 < h (K + j) := hf j hjlt
  have hite : h (K + j) ≤ h (K + j + t * M) :=
    step_iter197 h K M (K + j) t hM hs (by omega)
  rw [hk_eq] at hite
  omega

/-- 197.A's finite block trivially gives the forall-exists form. -/
theorem finite_block_gives_FE197 (h : Nat → Nat) (K M : Nat)
    (hM : 1 ≤ M) (hs : Step197 h K M) (hf : FiniteBlock197 h K M) :
    FEHit197 h := by
  have hb := bounded_certificate_upgrades197 h K M hM hs hf
  rcases hb with ⟨K', hK'⟩
  intro B
  let k := max B K'
  have hkB : B ≤ k := by dsimp [k]; omega
  have hkK : K' ≤ k := by dsimp [k]; omega
  exact ⟨k, hkB, hK' k hkK⟩

/- ===== 197.2 THE BRIDGE: ATG's PREMISE FORCES SAC's STEP ===== -/

/-- Iterate an eventual period by j steps. -/
theorem uniform_size_iter197 (P : Nat → Bool) (K M q j : Nat)
    (h : UniformSize197 P K M) (hK : K ≤ q) :
    P q = P (q + j * M) := by
  induction j with
  | zero => simp
  | succ j ih =>
      have hstep := h (q + j * M) (by omega)
      have hm : (j + 1) * M = j * M + M := by rw [Nat.succ_mul]
      have heq : q + (j * M + M) = q + j * M + M := by omega
      rw [hm]
      calc
        P q = P (q + j * M) := ih
        _ = P (q + j * M + M) := hstep
        _ = P (q + (j * M + M)) := by rw [heq]

/-- `residualAt183` is monotone in the scan length (structural
    recursion adds 0 or 1). -/
theorem residualAt_mono197 (P : Nat → Bool) (N a b : Nat)
    (hab : a ≤ b) : residualAt183 P N a ≤ residualAt183 P N b := by
  induction b generalizing a with
  | zero =>
      have he : a = 0 := by omega
      subst a
      omega
  | succ b ih =>
      rw [residualAt183]
      by_cases ha : a ≤ b
      · have hh := ih a ha
        by_cases hc : P (b + 1) = true ∧ (b + 1) % 2 = 1 ∧
            P (N - (b + 1)) = true
        · rw [if_pos hc]
          omega
        · rw [if_neg hc]
          omega
      · have he : a = b + 1 := by omega
        subst a
        rw [residualAt183]
        omega

/-- Under an eventual period, the FIRST `k+1` fibres of the AP-tail
    scan at k+M equal those at k: the AP argument moves by 2M, i.e.
    TWO periods, and every such argument is already >= K. -/
theorem residualAt_periodic_prefix197 (P : Nat → Bool) (K M k z : Nat)
    (h : UniformSize197 P K M) (hK : K ≤ k + 1) (hz : z ≤ k + 1) :
    residualAt183 P (2 * (k + 1) + 2 * M) z =
      residualAt183 P (2 * (k + 1)) z := by
  induction z with
  | zero => rfl
  | succ z ih =>
      have hzle : z ≤ k + 1 := by omega
      rw [residualAt183, residualAt183, ih hzle]
      have hz1 : z + 1 ≤ k + 1 := by omega
      have hq : 2 * (k + 1) + 2 * M - (z + 1) =
          (2 * (k + 1) - (z + 1)) + 2 * M := by omega
      have hqK : K ≤ 2 * (k + 1) - (z + 1) := by omega
      have hit2 := uniform_size_iter197 P K M
        (2 * (k + 1) - (z + 1)) 2 h hqK
      have hthird : P (2 * (k + 1) + 2 * M - (z + 1)) =
          P (2 * (k + 1) - (z + 1)) := by
        rw [hq, ← hit2]
      simp [hthird]

/-- **★ 197.A' (THE BRIDGE).** ATG's uniform-size premise (an
    eventual period) FORCES SAC's nonnegative adjacent-period step on
    the corpus residual. The first k+1 fibres are termwise equal; the
    extra M fibres are nonnegative. So ATG's premise + SAC's finite
    block WOULD close route A by 197.A. -/
theorem uniform_size_gives_step197 (P : Nat → Bool) (K M : Nat)
    (h : UniformSize197 P K M) :
    Step197 (residual183 P) (K + 1) M := by
  intro k hk
  unfold residual183
  have hN : 2 * (k + M + 1) = 2 * (k + 1) + 2 * M := by omega
  rw [hN]
  have hK' : K ≤ k + 1 := by omega
  have hpref := residualAt_periodic_prefix197 P K M k (k + 1) h hK' (by omega)
  rw [← hpref]
  exact residualAt_mono197 P (2 * (k + 1) + 2 * M)
    (k + 1) (k + M + 1) (by omega)

/- ===== 197.3 THE EXACT FAILURE POINT ON THE REAL DIVISOR SCAN ===== -/

/-- **★ 197.B (HEADLINE, UNCONDITIONAL).** For EVERY K and EVERY M>=1
    the real divisor scan is NOT eventually periodic.

    Proof (constructive, from `newPrime117` and `primeB_spec`): put
    n = max K (M+2), take the constructive Euclid prime p > n. Its
    proper divisor scan has depth p-2, so there is NO uniform bound on
    the scan complexity. Iterate the assumed period p times: from p
    to p+p*M = p*(M+1). The latter has the PROPER divisor p, hence
    `primeB (p*(M+1)) = false`, while the period forces it to equal
    `primeB p = true`. Contradiction.

    CONSEQUENCE: ATG's `size(A) <= H` / common denominator counted
    once, SAC 52.21's "finiteness at each level", and SBSD's
    discreteness ALL FAIL AT THE SAME POINT. This is a theorem-grade
    localisation of why the five machines cannot be imported -- not
    a surface statement that "the objects look similar". -/
theorem primeB_not_eventually_periodic197 (K M : Nat) (hM : 1 ≤ M) :
    ¬ UniformSize197 primePred182 K M := by
  intro h
  let n := max K (M + 2)
  have hn : 1 ≤ n := by dsimp [n]; omega
  rcases newPrime117 n hn with ⟨p, hpn, hpp, _hple⟩
  have hpK : K ≤ p := by dsimp [n] at hpn; omega
  have hp2 : 2 ≤ p := ((CoreAttack112.primeB_spec p).1
    (by simpa [primePred182] using hpp)).1
  have hit := uniform_size_iter197 primePred182 K M p p h hpK
  have htrue : primePred182 p = true := by simpa [primePred182] using hpp
  have heq : p + p * M = p * (M + 1) := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  have hcomp : primePred182 (p * (M + 1)) = false := by
    by_cases hb : primePred182 (p * (M + 1)) = true
    · have hs := (CoreAttack112.primeB_spec (p * (M + 1))).1
        (by simpa [primePred182] using hb)
      have hlt : p < p * (M + 1) := by
        have h2 : 2 ≤ M + 1 := by omega
        have hle := Nat.mul_le_mul_left p h2
        have hle' : 2 * p ≤ p * (M + 1) := by
          rw [← Nat.mul_comm 2 p] at hle
          exact hle
        omega
      have hne := hs.2 p hp2 hlt
      have hz : (p * (M + 1)) % p = 0 := by
        simp [Nat.mul_mod]
      exact (hne hz).elim
    · cases H : primePred182 (p * (M + 1)) with
      | false => rfl
      | true => contradiction
  rw [heq] at hit
  rw [hcomp, htrue] at hit
  contradiction

/-- The ATG/SAC premise CANNOT be instantiated on the real scan, so
    197.A cannot be applied to it. Stated as the honest frontier. -/
theorem bridge_cannot_fire197 (K M : Nat) (hM : 1 ≤ M) :
    ¬ UniformSize197 primePred182 K M ∧
    (UniformSize197 primePred182 K M →
      Step197 (residual183 primePred182) (K + 1) M) := by
  exact ⟨primeB_not_eventually_periodic197 K M hM,
    uniform_size_gives_step197 primePred182 K M⟩

/- ===== 197.4 A GUESS THE KERNEL REFUTES ===== -/

/-- The obvious weakening "one positive point plus Step197" is FALSE:
    the indicator of even k has a nonnegative step of M=2 and
    infinitely many positive k, but NO eventual positivity. The
    FINITE BLOCK of 197.A cannot be weakened to a single point.
    Kernel-decided finite counterexample, not prose. -/
def evenIndicator197 (k : Nat) : Nat := if k % 2 = 0 then 1 else 0

abbrev StepAloneCounterexample197 : Prop :=
  Step197 evenIndicator197 0 2 ∧
  FEHit197 evenIndicator197 ∧
  ¬ BHit197 evenIndicator197 ∧
  ¬ FiniteBlock197 evenIndicator197 0 2

/-- The quantifier upgrade is witnessed on a small finite prefix; the
    full `FEHit197` / `¬ BHit197` statements are MEASURED in dr200 and
    proved by a separate elementary argument below, NOT by native_decide
    on an infinite quantifier. -/
theorem step_alone_counterexample_finite197 :
    evenIndicator197 0 = 1 ∧ evenIndicator197 1 = 0 ∧
    evenIndicator197 2 = 1 ∧ evenIndicator197 3 = 0 ∧
    (∀ k, k < 40 → evenIndicator197 k ≤ evenIndicator197 (k + 2)) ∧
    ¬ FiniteBlock197 evenIndicator197 0 2 := by
  refine ⟨by native_decide, by native_decide, by native_decide,
    by native_decide, ?_, ?_⟩
  · intro k hk
    have heq : evenIndicator197 (k + 2) = evenIndicator197 k := by
      unfold evenIndicator197
      rw [Nat.add_mod]
      simp
    rw [heq]
    omega
  · intro hf
    have h1 := hf 1 (by omega)
    unfold evenIndicator197 at h1
    simp at h1

theorem evenIndicator_FE197 : FEHit197 evenIndicator197 := by
  intro B
  let k := if B % 2 = 0 then B else B + 1
  have hkB : B ≤ k := by
    dsimp [k]
    by_cases he : B % 2 = 0 <;> simp [he] <;> omega
  have hke : k % 2 = 0 := by
    dsimp [k]
    by_cases he : B % 2 = 0 <;> simp [he] <;> omega
  refine ⟨k, hkB, ?_⟩
  simp [evenIndicator197, hke]

theorem evenIndicator_no_BHit197 : ¬ BHit197 evenIndicator197 := by
  intro h
  rcases h with ⟨K, hK⟩
  let k := if K % 2 = 0 then K + 1 else K
  have hkK : K ≤ k := by
    dsimp [k]
    by_cases he : K % 2 = 0 <;> simp [he] <;> omega
  have hko : k % 2 = 1 := by
    dsimp [k]
    by_cases he : K % 2 = 0 <;> simp [he] <;> omega
  have hp := hK k hkK
  simp [evenIndicator197, hko] at hp

theorem step_alone_insufficient197 :
    Step197 evenIndicator197 0 2 ∧ FEHit197 evenIndicator197 ∧
    ¬ BHit197 evenIndicator197 := by
  refine ⟨?_, evenIndicator_FE197, evenIndicator_no_BHit197⟩
  intro k _hk
  by_cases he : k % 2 = 0
  · have he2 : (k + 2) % 2 = 0 := by omega
    simp [evenIndicator197, he, he2]
  · have he2 : (k + 2) % 2 ≠ 0 := by omega
    simp [evenIndicator197, he, he2]

/- ===== 197.5 SAC 52.7's CARRIER IN THE CORPUS ===== -/

/-- One gram atom, for an arbitrary predicate. -/
def atom197 (P : Nat → Bool) (k q : Nat) : Nat :=
  if P q = true ∧ q % 2 = 1 ∧ P (2 * (k + 1) - q) = true then 1 else 0

/-- A row of the 2D cumulative: q = 1..Q at fixed k. -/
def row197 (P : Nat → Bool) (k : Nat) : Nat → Nat
  | 0 => 0
  | q + 1 => row197 P k q + atom197 P k (q + 1)

/-- The 2D cumulative over k < K and q <= Q. -/
def cum197 (P : Nat → Bool) (Q : Nat) : Nat → Nat
  | 0 => 0
  | K + 1 => cum197 P Q K + row197 P K Q

/-- **★ 197.D.** Subtraction-free MIXED DIFFERENCE isolates EXACTLY
    ONE gram atom, for ANY predicate:

      cum(Q+1,K+1) + cum(Q,K) =
        cum(Q+1,K) + cum(Q,K+1) + atom(K,Q+1).

    This is SAC 13.2's "mixed differences isolate the unknown
    coefficient" and 52.7's min(m,t) kernel in the corpus's own Nat
    arithmetic. The SHAPE is free (any predicate), the VALUE carries
    the arithmetic -- the exact 185 lesson, now kernel-certified.
    dr200 F1 measured it on 80x80 with 0 failures. -/
theorem mixed_difference_atom197 (P : Nat → Bool) (K Q : Nat) :
    cum197 P (Q + 1) (K + 1) + cum197 P Q K =
      cum197 P (Q + 1) K + cum197 P Q (K + 1) +
        atom197 P K (Q + 1) := by
  simp [cum197, row197]
  omega

/-- SAC 52.7's torsion inversion needs the min(m,t) convexity:
    `2*min(m,t) - min(m-1,t) - min(m+1,t)` is 1 at m=t and 0
    elsewhere, hence NONNEGATIVE. The corpus length sequence is NOT
    of this form (dr200 F9: the second difference changes sign). A
    kernel certificate of that non-convexity on the real scan. -/
abbrev NonConvexCertificate197 : Prop :=
  halfCount131 0 2 = 1 ∧ halfCount131 0 3 = 1 ∧
  halfCount131 0 4 = 2 ∧ halfCount131 0 5 = 1

theorem nonconvex_certificate197 : NonConvexCertificate197 := by
  native_decide

/- ===== 197.6 STATEMENT ===== -/

def Frontier197 : Prop :=
  (∀ h K M, 1 ≤ M → Step197 h K M → FiniteBlock197 h K M → BHit197 h) ∧
  (∀ P K M, UniformSize197 P K M →
    Step197 (residual183 P) (K + 1) M) ∧
  (∀ K M, 1 ≤ M → ¬ UniformSize197 primePred182 K M)

theorem frontier197 : Frontier197 := by
  exact ⟨fun h K M hM hs hf =>
      bounded_certificate_upgrades197 h K M hM hs hf,
    fun P K M h => uniform_size_gives_step197 P K M h,
    fun K M hM => primeB_not_eventually_periodic197 K M hM⟩

def Statement197 : Prop :=
  Frontier197 ∧
  (Step197 evenIndicator197 0 2 ∧ FEHit197 evenIndicator197 ∧
    ¬ BHit197 evenIndicator197) ∧
  NonConvexCertificate197 ∧
  (∀ P K Q, cum197 P (Q + 1) (K + 1) + cum197 P Q K =
    cum197 P (Q + 1) K + cum197 P Q (K + 1) + atom197 P K (Q + 1)) ∧
  (∀ h K M, 1 ≤ M → Step197 h K M → FiniteBlock197 h K M → FEHit197 h)

theorem statement197 : Statement197 := by
  exact ⟨frontier197,
    step_alone_insufficient197,
    nonconvex_certificate197,
    mixed_difference_atom197,
    finite_block_gives_FE197⟩

end GoldbachATG.UniformSizeBarrier197
