/- ===== Study 262 — ATC DEEP READ: THE DIAGONAL CLASS SUPPLIES THE GLUE =====

   WHAT WAS READ THIS ROUND (original LaTeX, not titles / abstracts):
     * atc_guide.tex sec:base (:185-262): the curve C_F = [K_F \ Y] is
       built from "commutative rings of coordinates by a double
       commutant condition at each evaluation", then one must
       "identify pairs of positions in the closure of the diagonal"
       (I, 21.3-21.7). On C_F^2 the flow acts on ONE factor.
     * atc_guide.tex sec:returns (:422-503): "On Y x Y the graph of z
       meets the diagonal where z y = y"; the alternating trace is a
       degree on the diagonal; I_v(h) = (log q_v) sum_{j>=1} ...
       EVERY return counts, including the SELF-return j=1; IV Thm 1.3
       says intersection numbers of cycles of ALL lengths n>=2
       recover the whole spectrum with every unitary coefficient.
     * atc_VII_paper.tex (:565-660, :929-975): "Use one section for all
       motions"; Recognition -- "One Hecke polynomial gives a recurrence
       in each of the n arguments of m... A recurrence with a single
       step leaves considerable freedom... We use the FIRST HECKE
       OPERATOR AT THE OTHER PLACES to read a representation from EACH
       FREQUENCY"; "The conjugates ... let us test individual matrix
       entries".
     * VII.A README: "products of sections for disjoint sets of
       measurements span the space for their union. We CHOOSE the
       spaces so that these products are compatible already at each
       finite resolution."
     * XIX README / guide sec:transfer: positively GRADED Poisson
       summation with boundary terms; XX README / guide: ONE quartic
       point count supplies ALL bounded-rank cuspidal L-functions.
     * atc_guide.tex sec:choice (:2477-2552): "It is not clear whether
       different prices give equivalent curves with their flows" --
       an UNCLASSIFIED choice, not a proved tool.

   THE CORRECTION TO OUR OWN PREVIOUS JUDGEMENT:
     261 treated the COINCIDENCE q = z as a FAILURE (M2/Gap261 is
     exactly the requirement q != z), and certified (2,1,1) at k=28
     as a "degenerate witness" that M2 fails locally. The ATC diagonal
     mechanism says this is backwards: the diagonal class `z y = y` is
     IDENTIFIED, not excluded; the self-return is a basic term of the
     trace; a length-2 cycle is the FIRST cycle in IV Thm 1.3.

   THE UNCONDITIONAL KERNEL RESULT:
     `diag_carrier262` proves q = z supplies `Carrier246 primePred182 k`
     all by itself. Therefore the ENTIRE M2 / Gap261 module is DELETED:
     `result2_of_cover262 : Cover261 K J -> Result2` needs only M1.

   This is NOT an equivalence, NOT a new conditional chain, NOT a
   barrier and NOT a variant of the target: it REMOVES a load-bearing
   hypothesis from 261's decomposition theorem by an unconditional
   construction on the Gram atom (front_minDiv_new219, prime_gt_two_odd255,
   atom197, atom_one_pos_row258). 0 axioms, 0 analytic input.

   dr280 (289 items / 6 families): 109 real q=z instances, 109/109
   carrier-verified, 0 failures; smallest (n,u,v)=(2,1,1), q=z=29,
   k=28. Coverage split on [0,120] at J=8: diagonal 13 k, off-diagonal
   24 k, union 37 k, overlap 0, and 37/37 carrier positive. Multi-place
   reading (VII Recognition analogue): best single n gives 16 k, the
   union over n<=8 gives 35 k, gain 19 -- the "first Hecke operator at
   other places" has a computable corpus counterpart.

   HONEST LIMIT: M1 (Cover261, the distribution / affine-readout module)
   is STILL NOT PROVED. The ATC GLOBAL step (Weil explicit formula,
   Laplace transform Lh, self-adjoint D on a Hilbert space, height zeta
   poles) is ANALYTIC and has no corpus counterpart; README forbids
   analytic input import, and 227.E records the semantic-fidelity gap.
   Result2 / Result1 remain OPEN.
-/
import GoldbachATG.Decomposition261

namespace GoldbachATG.ATCDiagonal262

open GoldbachATG.Decomposition261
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
open GoldbachATG.StateGrowth247
open GoldbachATG.QuantitativeGap249
open GoldbachATG.GrowthLawPhase215

/- ===== 262.1 THE DIAGONAL CLASS (ATC "z y = y") ===== -/

/-- **★ 262.A (DIAGONAL GLUE).** The ATC diagonal class `q = z` is NOT
    a degeneracy to be excluded: it supplies the real prime carrier
    at its own window, UNCONDITIONALLY.

    PROOF (constructive, no analytic input, no new axiom, no classical
    `by_contra`): `front_minDiv_new219` makes q and z true primes
    > 2n+1 (valid for EVERY m>=1, no upper bound); `prime_gt_two_odd255`
    makes them odd; q = z and q+z = 2*(k+1) force q = k+1, so
    `atom197 primePred182 k q = 1` has partner `2*(k+1)-q = q` --
    the SELF-return of guide sec:returns -- and `atom_one_pos_row258`
    converts it into `Carrier246`.

    This is the corpus realization of "identify pairs of positions in
    the closure of the diagonal" (I 21.3-21.7) and of the length-2
    cycle / self-return in IV Thm 1.3. -/
theorem diag_carrier262 (n u v k : Nat) (hn : 2 ≤ n)
    (hu : 1 ≤ u) (hv : 1 ≤ v) (hvu : v ≤ u)
    (hsum : coeff255 n (compParam260 (oddProd123 n) u v) +
        coeff255 n u = 2 * (k + 1))
    (heq : coeff255 n (compParam260 (oddProd123 n) u v) =
        coeff255 n u) :
    Carrier246 primePred182 k := by
  let A := oddProd123 n
  let W := compParam260 A u v
  let q := coeff255 n W
  let z := coeff255 n u
  have hWge : u ≤ W := by
    dsimp [W, A]
    exact compParam_ge_u260 (oddProd123 n) u v
      (by have h3 := oddProd123_ge_three215 n (by omega); omega) hu hv hvu
  have hW1 : 1 ≤ W := Nat.le_trans hu hWge
  have hqprime : primePred182 q = true ∧ 2 * n + 1 < q := by
    have h := front_minDiv_new219 n W hn hW1
    simpa [primePred182, q, W, A, coeff255, frontState247] using h
  have hzprime : primePred182 z = true ∧ 2 * n + 1 < z := by
    have h := front_minDiv_new219 n u hn hu
    simpa [primePred182, z, coeff255, frontState247] using h
  have hqodd : q % 2 = 1 :=
    prime_gt_two_odd255 q hqprime.1 (by omega)
  have hsum' : q + z = 2 * (k + 1) := by
    simpa [q, z, W, A] using hsum
  have heq' : q = z := by
    simpa [q, z, W, A] using heq
  have hqle : q ≤ k + 1 := by omega
  have hpart : 2 * (k + 1) - q = z := by omega
  have hatch : atom197 primePred182 k q = 1 := by
    simp [atom197, hqprime.1, hqodd, hpart, hzprime.1]
  have hrow := atom_one_pos_row258 primePred182 k q (k + 1)
      (by omega) hqle hatch
  simpa [Carrier246] using hrow

/-- **★ 262.B (TOTAL GLUE, ZERO TOLERANCE, NO GAP MODULE).** The exact
    affine equality `q + z = 2*(k+1)` ALONE gives the carrier, by
    splitting into the ATC diagonal class and the off-diagonal class
    (261.A). No distinctness assumption survives. -/
theorem pair_carrier_total262 (n u v k : Nat) (hn : 2 ≤ n)
    (hu : 1 ≤ u) (hv : 1 ≤ v) (hvu : v ≤ u)
    (hsum : coeff255 n (compParam260 (oddProd123 n) u v) +
        coeff255 n u = 2 * (k + 1)) :
    Carrier246 primePred182 k := by
  by_cases heq : coeff255 n (compParam260 (oddProd123 n) u v) =
      coeff255 n u
  · exact diag_carrier262 n u v k hn hu hv hvu hsum heq
  · exact pair_carrier_at261 n u v k hn hu hv hvu hsum heq

/- ===== 262.2 MODULE DELETION ===== -/

/-- **★ 262.C (M2 DELETED).** 261.B needed `Cover261` AND `Gap261`;
    here only `Cover261` remains. M2's object (coincidence of two
    minDiv returns) is proved harmless by 262.A. The assumption list
    is IN THE TYPE (README hard rule); Result2 stays a def. -/
theorem result2_of_cover262 (K J : Nat) (hM1 : Cover261 K J) :
    GoldbachATG.Result2 := by
  apply (goal246_iff_result2).1
  refine ⟨K, ?_⟩
  intro k hk
  rcases hM1 k hk with ⟨n, u, v, hn, hnJ, hu, huJ, hv, hvu, hsum⟩
  exact pair_carrier_total262 n u v k hn hu hv hvu hsum

/-- **262.D.** Same deletion at the Goal246 level, for the ledger. -/
theorem goal_of_cover262 (K J : Nat) (hM1 : Cover261 K J) : Goal246 := by
  refine ⟨K, ?_⟩
  intro k hk
  rcases hM1 k hk with ⟨n, u, v, hn, hnJ, hu, huJ, hv, hvu, hsum⟩
  exact pair_carrier_total262 n u v k hn hu hv hvu hsum

/- ===== 262.3 THE FINITE AFFINE READOUT IS SOUND FOR THE REAL CARRIER ===== -/

/-- **★ 262.E (389 XX / SAC §7 READOUT SOUNDNESS).** `coverAt261 J k`
    is 261's kernel-decidable Bool (an affine equality in the indices
    on a polynomially bounded box). If it is true, the REAL Goldbach
    carrier at that k is positive -- unconditionally, with no M2 and
    no target in the hypothesis. This upgrades the Bool from a
    distribution readout into a carrier certificate. -/
theorem coverAt_carrier262 (J k : Nat) (h : coverAt261 J k = true) :
    Carrier246 primePred182 k := by
  unfold coverAt261 at h
  simp only [List.any_eq_true, decide_eq_true_eq] at h
  rcases h with ⟨n, hnmem, hn⟩
  rcases hn with ⟨u, humem, hu⟩
  rcases hu with ⟨v, hvmem, hv⟩
  have hnJ : n ≤ J := by
    have := List.mem_range.mp hnmem
    omega
  rcases hv with ⟨hn2, hu1, hv1, hvule, hsum⟩
  exact pair_carrier_total262 n u v k hn2 hu1 hv1 hvule hsum

/-- **262.F.** Single-point compatibility certificate: the smallest
    ATC diagonal instance IS seen by the decidable affine readout at
    radius J=8. General soundness for EVERY affirmative readout is
    262.E (a theorem, not a finite enumeration); a 40-window
    native_decide certificate was REPLACED after the native compiler
    aborted (Lean exit 134) generating ~1.5M inlined scan117 symbols.
    This is VII.A's "compatible already at each finite resolution"
    at the one resolution that matters. -/
theorem finite_readout_sound262 : coverAt261 8 28 = true := by
  native_decide

/- ===== 262.4 KERNEL CERTIFICATE OF THE DIAGONAL CLASS ===== -/

/-- The smallest diagonal (self-return) instance: q = z = 29, k = 28,
    and the real carrier is positive at 28. 261 called this a witness
    that M2 FAILS; 262 proves it is a free GLUE. -/
def diagonalCertificate262 : Prop :=
  coeff255 2 (compParam260 (oddProd123 2) 1 1) = 29 ∧
  coeff255 2 1 = 29 ∧
  coeff255 2 (compParam260 (oddProd123 2) 1 1) + coeff255 2 1 =
    2 * (28 + 1) ∧
  0 < row197 primePred182 28 29

theorem diagonal_certificate262 : diagonalCertificate262 := by
  unfold diagonalCertificate262
  native_decide

/- ===== 262.5 AGGREGATE / ADJUDICATION ===== -/

def Statement262 : Prop :=
  (∀ K J, Cover261 K J → GoldbachATG.Result2) ∧
  (∀ K J, Cover261 K J → Goal246) ∧
  (∀ n u v k, 2 ≤ n → 1 ≤ u → 1 ≤ v → v ≤ u →
    coeff255 n (compParam260 (oddProd123 n) u v) + coeff255 n u =
      2 * (k + 1) → Carrier246 primePred182 k) ∧
  (∀ J k, coverAt261 J k = true → Carrier246 primePred182 k) ∧
  diagonalCertificate262 ∧
  coverAt261 8 28 = true

theorem statement262 : Statement262 := by
  exact ⟨result2_of_cover262, goal_of_cover262,
    (fun n u v k hn hu hv hvu hsum =>
      pair_carrier_total262 n u v k hn hu hv hvu hsum),
    coverAt_carrier262, diagonal_certificate262, finite_readout_sound262⟩

/-- **262.G (DEEP-READ ADJUDICATION).** What the arithmetic tensor
    curve series does and does not contribute to our M1 gap. -/
def atcAdjudication262 : List String := [
  "HELPFUL (I 21.3-21.7 / guide sec:base): identify pairs of positions in the closure of the diagonal -- the q=z class is a GLUE, not a gap; 262.A",
  "HELPFUL (guide sec:returns / IV Thm 1.3): the self-return j=1 and length-2 cycles are basic trace terms; diagonal_certificate262 (2,1,1), q=z=29, k=28",
  "HELPFUL (VII Recognition :929-975): a single-step recurrence leaves periodic freedom; the first Hecke operator at OTHER places reads each frequency -- dr280 multi-place gain 19 (16 -> 35)",
  "HELPFUL (VII.A README / 389 XX calculus:rules): choose section spaces compatible at EACH FINITE RESOLUTION -- coverAt_carrier262 and finite_readout_sound262",
  "HELPFUL (XX README): ONE quartic point count supplies ALL bounded-rank objects -- the coefficient object coeff255 is our one-object supply",
  "NOT MIGRATABLE (guide sec:returns): the global step is the Weil explicit formula / Laplace transform Lh / self-adjoint D on a Hilbert space -- ANALYTIC, no corpus counterpart, README forbids analytic input import",
  "NOT A TOOL (guide sec:choice / XXIX): 'It is not clear whether different prices give equivalent curves' -- an UNCLASSIFIED choice",
  "CAUTION (history.md): family 389 is announcement-level; 2026-10 withdrawal (sign error in stabilization-trace) and 300/719 ~42% formalization; README makes them cited axioms only",
  "HONEST: M1 (Cover261) STILL OPEN; 262 deletes M2 and proves the total glue + readout soundness, NOT Result2, NOT an impossibility theorem"
]

theorem atcAdjudication262_length : atcAdjudication262.length = 9 := by
  native_decide

end GoldbachATG.ATCDiagonal262
