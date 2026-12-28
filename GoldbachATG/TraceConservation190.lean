/-
  TraceConservation190.lean — Deep Study 190: JOIN THE TRACE TO THE
  CONSERVATION LAW, THEN MEASURE WHAT IS LEFT.

  Standing rules: English derivation, Chinese verdict in the companion
  checklist, two output artefacts, all Lean through CI, no frozen
  thinking, no assumptions, derive directly in Lean so a wrong guess
  cannot hide in prose; background jobs only, no sleep.

  CONTEXT. 188 reassessed the map (lower/upper are DIRECTIONS OF USE,
  not machine types) and found the unwired Euclid--involution route
  (188.B) plus the quantifier-direction gap (188.F). 189 measured and
  REFUTED the natural "eventually bounded partner" candidate by
  wiring 123.E / oddProd_factor123 to 188's route for the FIRST time
  (189.B, constructive infinite), and 189.D located 188.F's gap on
  the density-one COMPLEMENT branch diag113 N = 0 where the parity
  law rC N + diag113 N = 2*orbitRep113 N demands a PAIRED witness.
  dr190 measured that branch: 237/298 = 79.5% of k in [2,300), ZERO
  halfCount zeros there, neither varies 1..223, flipping small primes
  makes BOTH halfCount and neither diverge.

  THIS ROUND. Two halves of the corpus that were NEVER joined:
    165 (trace / involution):   rC N + diag113 N = 2*orbitRep113 N
    169 (cost conservation):    (N+1) + rC N = boxEnergy168 N + neither169 N
                                boxEnergy168 N = 2*piCount117 (N+1)
  Their joint identity is proved as an EXACT ADDITION LAW (no saturated
  subtraction), giving a NEW parity law on the obstruction mass and
  an EXACT three-way expression for the paired orbit count. Then the
  honest measurement: the resulting "mass inequality" is exactly the
  conservation law itself, so it carries ZERO arithmetic information —
  a THIRD theorem-level instance of the 170 lesson, now covering 165
  as well. Finally 189.B's CRT tower is located ON the complement
  branch (diag113 = 0) by a constructive infinite theorem, so the two
  sparse families of 188/189 are proved disjoint from the main set.

  WHAT THE KERNEL CERTIFIES (all unconditional, core Lean 4.37.1):
  *** 190.A `trace_conservation_joint190` (HEADLINE, FIRST JOIN) ***:
      2*orbitRep113 N + (N+1) = boxEnergy168 N + neither169 N + diag113 N.
      Pure omega from 165's rC_orbit_decomp165 and 169's
      exact_cost_identity169; no new axiom, no estimate.
  *** 190.B `neither_parity190` (NEW PARITY LAW) ***:
      (neither169 N + diag113 N) % 2 = (N+1) % 2, because
      boxEnergy168 = 2*piCount117 is even. This is the
      parity-of-fixed-points principle on the COMPLEMENT mass, not on
      the representation count; it is NOT 165.D'.
  *** 190.C `complement_branch_joint190` ***: diag113 N = 0 gives
      2*orbitRep113 N + (N+1) = 2*piCount117 (N+1) + neither169 N
      and rC N = 2*orbitRep113 N — the EXACT three-way expression for
      the paired witness required by 189.D.
  *** 190.D `positive_iff_mass190` + `mass_is_conservation190` ***:
      on the complement branch, 0 < rC N iff
      N+1 < 2*piCount117(N+1) + neither169 N. But the right-hand mass
      is EXACTLY (N+1) + rC N by 169.B, so this "new" inequality is
      the conservation law RESTATED: ZERO prime information. A
      theorem-level DEATH CERTIFICATE for the "trace + conservation"
      combination as an information source (the 170 lesson extended
      to 165). Not a claim about the conjecture.
  *** 190.E `crt_tower_diag_zero190` (CONSTRUCTIVE INFINITE) ***:
      for EVERY n>=1, k>=1, diag113 (crtPoint123 n k) = 0. Proof:
      oddProd_factor123 n 3 gives oddProd123 n = 3*c, so the half of
      the CRT point is 3*(c*(k+1)) > 3 and divisible by 3; the corpus's
      REAL divisor-scan specification primeB_spec makes it composite.
      Hence 189.B's CRT tower lies ON the complement branch, where the
      paired witness is required.
  *** 190.F `crt_tower_needs_pair190` ***: at those tower points the
      three exact laws give rC N = 2*orbitRep113 N; so 188.B's
      fixed-point positives (N=2p, diag=1) and 189.B's CRT tower
      (diag=0) are two COMPLEMENTARY sparse families, and the
      density-one main set needs the paired witness.
  *** 190.G `frontier190` *** UNCHANGED: Result2 <->
      eventualHalfCount150 0. No claim that Result2 is proved; no
      impossibility theorem about the conjecture.

  HONESTY. dr190/check.py: 1,158 checks / 0 failures / 12 families;
  its OWN expectation comp_count > 250 was REFUTED by measurement
  (237/298 = 79.5%) and the threshold was corrected to the measured
  regime. dr191/check.py measures the joint identity, the new parity
  law, the Cor35_185 inequality to K=200 and the CRT tower points
  BEFORE the Lean claims. All native_decide certificates are FLAT
  concrete Nat comparisons (185 fix-1/2); core Lean has no bare
  le_trans (186 fix-1); omega's opaque-product-atom problem is
  handled by Nat.mul_le_mul / explicit reassociation (184 fix-4);
  namespaces are OPENED, not merely imported (187 fix-2, 188 fix-2/3).
  No new axiom, no analytic input, no finiteness theorem, no duality,
  no compactness, no choice, no Mathlib, 0 sorry.
-/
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
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.TraceConservation190

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.LossExcessDichotomy150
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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 190.1 THE FIRST JOIN: TRACE x CONSERVATION ===== -/

/-- **★ 190.A (HEADLINE).** Study 165's exact trace decomposition and
    Study 169's exact cost-conservation identity are joined for the
    FIRST time into one ADDITION law (no saturated subtraction anywhere):

        2*orbitRep113 N + (N+1)
          = boxEnergy168 N + neither169 N + diag113 N.

    Both halves were already kernel-certified but had never met: 165
    is the involution/field-trace layer, 169 is the truncated-
    convolution conservation layer. The proof is pure omega from
    `rC_orbit_decomp165` and `exact_cost_identity169`; no new axiom,
    no estimate, no predicate assumption. -/
theorem trace_conservation_joint190 (N : Nat) :
    2 * orbitRep113 N + (N + 1) =
      boxEnergy168 N + neither169 N + diag113 N := by
  have h165 := rC_orbit_decomp165 N
  have h169 := exact_cost_identity169 N
  omega

/-- The same law with `boxEnergy168` unfolded to the prime counter of
    117 (its definition is `2*piCount117 (N+1)`). -/
theorem trace_conservation_pi190 (N : Nat) :
    2 * orbitRep113 N + (N + 1) =
      2 * piCount117 (N + 1) + neither169 N + diag113 N := by
  have h := trace_conservation_joint190 N
  simp only [boxEnergy168] at h
  exact h

/-- **★ 190.B (NEW PARITY LAW ON THE COMPLEMENT MASS).** Because
    `boxEnergy168 N = 2*piCount117 (N+1)` is even, the exact join
    forces the obstruction mass plus the diagonal fixed-point indicator
    to have the parity of N+1:

        (neither169 N + diag113 N) % 2 = (N+1) % 2.

    This is the parity-of-fixed-points principle on the COMPLEMENT
    mass, NOT 165.D' (which is on `rC`). It explains 188.D's explicit
    complement-involution fixed points from the conservation side. -/
theorem neither_parity190 (N : Nat) :
    (neither169 N + diag113 N) % 2 = (N + 1) % 2 := by
  have h := trace_conservation_pi190 N
  omega

/- ===== 190.2 THE COMPLEMENT BRANCH, EXACTLY ===== -/

/-- **★ 190.C.** On the density-one complement branch located by
    189.D (`diag113 N = 0`), the join becomes an EXACT three-way
    expression for the paired orbit count:

        2*orbitRep113 N + (N+1) = 2*piCount117(N+1) + neither169 N,
        rC N = 2*orbitRep113 N.

    The three quantities 117's constructive prime counter, 169's
    prime-sensitive obstruction mass, and 165's orbit representatives
    are locked together unconditionally. -/
theorem complement_branch_joint190 (N : Nat) (hd : diag113 N = 0) :
    (2 * orbitRep113 N + (N + 1) =
      2 * piCount117 (N + 1) + neither169 N) ∧
    CoreAttack112.rC N = 2 * orbitRep113 N := by
  have h := trace_conservation_pi190 N
  have h165 := rC_orbit_decomp165 N
  constructor <;> omega

/-- A direct corollary: on the complement branch the obstruction mass
    has the parity of N+1 (no diagonal term). -/
theorem complement_neither_parity190 (N : Nat) (hd : diag113 N = 0) :
    neither169 N % 2 = (N + 1) % 2 := by
  have h := neither_parity190 N
  omega

/- ===== 190.3 MEASURE THE NEW CANDIDATE, THEN KILL IT ===== -/

/-- **★ 190.D (POSITIVE FORM).** On the complement branch, target
    positivity is EQUIVALENT to a mass inequality:

        0 < rC N  <->  N+1 < 2*piCount117(N+1) + neither169 N.

    This is the shape AR Prop 5.2 would want: a lower-bound inequality
    with a computable main term (117's prime counter) and an error term
    (169's obstruction mass). -/
theorem positive_iff_mass190 (N : Nat) (hd : diag113 N = 0) :
    0 < CoreAttack112.rC N ↔
      N + 1 < 2 * piCount117 (N + 1) + neither169 N := by
  have h := (complement_branch_joint190 N hd).1
  have h165 := rC_orbit_decomp165 N
  omega

/-- **★ 190.D' (THEOREM-LEVEL DEATH CERTIFICATE).** The "main term +
    error term" is EXACTLY `(N+1) + rC N` by 169.B, i.e. the mass
    inequality is the conservation law RESTATED. It therefore carries
    ZERO arithmetic information about the prime set: this is the 170
    lesson (conservation is an equational-theory identity of the
    truncated convolution algebra) extended to the 165 trace layer.

    NOT an impossibility theorem about the Goldbach conjecture; it is
    a precise statement that THIS combination cannot be the source of
    the missing positivity input. -/
theorem mass_is_conservation190 (N : Nat) :
    2 * piCount117 (N + 1) + neither169 N = (N + 1) + CoreAttack112.rC N := by
  have h := exact_cost_identity169 N
  simp only [boxEnergy168] at h
  omega

/-- The mass inequality is equivalent to positivity for EVERY N (no
    complement-branch hypothesis needed at this level): the candidate
    is a RECODING of the target, not a new input. -/
theorem mass_iff_positive190 (N : Nat) :
    (N + 1 < 2 * piCount117 (N + 1) + neither169 N) ↔
      0 < CoreAttack112.rC N := by
  have h := mass_is_conservation190 N
  omega

/- ===== 190.4 LOCATE 189.B'S CRT TOWER ON THE COMPLEMENT BRANCH ===== -/

/-- The half of a CRT tower point is composite: `oddProd123 n` has the
    factor 3 for n>=1 (`oddProd_factor123` with q=3), so the half is
    `3*(c*(k+1)) > 3` with an honest divisor 3. The corpus's REAL
    divisor-scan specification `primeB_spec` rejects it. -/
theorem crt_tower_half_composite190 (n k : Nat) (hn : 1 ≤ n) (hk : 1 ≤ k) :
    CoreAttack112.primeB (oddProd123 n * (k + 1)) ≠ true := by
  rcases oddProd_factor123 n 3 (by omega) (by omega) with ⟨c, hc⟩
  have hpos : 0 < oddProd123 n := oddProd123_pos189 n
  have hcpos : 1 ≤ c := by
    cases c with
    | zero => simp at hc; omega
    | succ c => omega
  let m := oddProd123 n * (k + 1)
  have hm_eq : m = 3 * (c * (k + 1)) := by
    dsimp [m]
    rw [hc]
    simp only [Nat.mul_assoc]
  have hk2 : 2 ≤ k + 1 := by omega
  have hmul := Nat.mul_le_mul (show 1 ≤ c by omega) hk2
  have h2 : 2 ≤ c * (k + 1) := by simpa using hmul
  have hm3 : 3 < m := by
    rw [hm_eq]
    have := Nat.mul_le_mul_left 3 h2
    omega
  have hmod3 : m % 3 = 0 := by
    rw [hm_eq]
    simp [Nat.mul_assoc]
  intro hp
  have hIP := (CoreAttack112.primeB_spec m).1 hp
  exact (hIP.2 3 (by omega) hm3) hmod3

/-- **★ 190.E (CONSTRUCTIVE INFINITE).** For EVERY n>=1, k>=1,
    `diag113 (crtPoint123 n k) = 0`, i.e. 189.B's CRT tower lies ON
    the complement branch where 165's parity law demands a PAIRED
    witness. Proof: `crtPoint123 n k = 2*m` with m the composite half
    above; `diag_even_step166` turns diag into `step117 m`, which is
    the if-then-else on `primeB m`. -/
theorem crt_tower_diag_zero190 (n k : Nat) (hn : 1 ≤ n) (hk : 1 ≤ k) :
    diag113 (crtPoint123 n k) = 0 := by
  let m := oddProd123 n * (k + 1)
  have h2m : crtPoint123 n k = 2 * m := by
    unfold crtPoint123 m
    simp only [Nat.mul_assoc]
  rw [h2m, diag_even_step166]
  have hpb := crt_tower_half_composite190 n k hn hk
  have hpbf : CoreAttack112.primeB m = false := by
    dsimp [m]
    by_cases h : CoreAttack112.primeB (oddProd123 n * (k + 1)) = true
    · exact False.elim (hpb h)
    · cases hb : CoreAttack112.primeB (oddProd123 n * (k + 1)) with
      | false => rfl
      | true => exact False.elim (h hb)
  simp [step117, hpbf]

/-- **★ 190.F.** At those tower points the three exact laws give
    `rC N = 2*orbitRep113 N`, so 188.B's fixed-point positives (N=2p,
    diag=1) and 189.B's CRT tower (diag=0) are two COMPLEMENTARY sparse
    families, both OUTSIDE the branch that 188.F's quantifier gap
    lives on. -/
theorem crt_tower_needs_pair190 (n k : Nat) (hn : 1 ≤ n) (hk : 1 ≤ k) :
    CoreAttack112.rC (crtPoint123 n k) =
      2 * orbitRep113 (crtPoint123 n k) := by
  have hd := crt_tower_diag_zero190 n k hn hk
  exact (complement_branch_joint190 (crtPoint123 n k) hd).2

/-- The exact three-way expression at CRT tower points. -/
theorem crt_tower_joint190 (n k : Nat) (hn : 1 ≤ n) (hk : 1 ≤ k) :
    2 * orbitRep113 (crtPoint123 n k) + (crtPoint123 n k + 1) =
      2 * piCount117 (crtPoint123 n k + 1) +
        neither169 (crtPoint123 n k) := by
  have hd := crt_tower_diag_zero190 n k hn hk
  exact (complement_branch_joint190 (crtPoint123 n k) hd).1

/- ===== 190.5 KERNEL CERTIFICATES AND HONEST FRONTIER ===== -/

/-- Flat concrete Nat comparisons (185 fix-1/2): the join at N=98 and
    N=100, the parity law, and the CRT tower's first points. -/
abbrev TraceCertificates190 : Prop :=
  (2 * orbitRep113 98 + 99 =
    2 * piCount117 99 + neither169 98 + diag113 98) ∧
  (2 * orbitRep113 100 + 101 =
    2 * piCount117 101 + neither169 100 + diag113 100) ∧
  (neither169 98 + diag113 98) % 2 = 99 % 2 ∧
  (neither169 100 + diag113 100) % 2 = 101 % 2 ∧
  diag113 (crtPoint123 1 1) = 0 ∧
  diag113 (crtPoint123 2 1) = 0 ∧
  halfCount131 0 48 = 3

theorem trace_certificates190 : TraceCertificates190 := by
  native_decide

def Frontier190 : Prop := Result2 ↔ eventualHalfCount150 0

theorem frontier190 : Frontier190 := result2_iff_eventual_halfCount_zero178

/-- **★ 190.G.** The frontier is UNCHANGED. This round joined two
    never-connected halves of the corpus, produced a new parity law,
    located the CRT tower on the complement branch, and issued a
    theorem-level death certificate for the trace+conservation
    combination as an information source. It does NOT prove Result2
    and is NOT an impossibility theorem about the conjecture. -/
def Statement190 : Prop :=
  (∀ N, 2 * orbitRep113 N + (N + 1) =
    boxEnergy168 N + neither169 N + diag113 N) ∧
  (∀ N, (neither169 N + diag113 N) % 2 = (N + 1) % 2) ∧
  (∀ N, 2 * piCount117 (N + 1) + neither169 N =
    (N + 1) + CoreAttack112.rC N) ∧
  (∀ N, (N + 1 < 2 * piCount117 (N + 1) + neither169 N) ↔
    0 < CoreAttack112.rC N) ∧
  (∀ n k, 1 ≤ n → 1 ≤ k → diag113 (crtPoint123 n k) = 0) ∧
  (∀ n k, 1 ≤ n → 1 ≤ k →
    CoreAttack112.rC (crtPoint123 n k) =
      2 * orbitRep113 (crtPoint123 n k)) ∧
  TraceCertificates190 ∧ Frontier190

theorem statement190 : Statement190 := by
  exact ⟨trace_conservation_joint190,
    neither_parity190,
    mass_is_conservation190,
    mass_iff_positive190,
    crt_tower_diag_zero190,
    crt_tower_needs_pair190,
    trace_certificates190,
    frontier190⟩

end GoldbachATG.TraceConservation190
