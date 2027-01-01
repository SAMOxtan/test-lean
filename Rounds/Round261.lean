/-
  Round 261 (English). REAL PROBLEM DECOMPOSITION (Li--Liu methodology)
  WITH ATG / SAC / ARITHMETIC-TENSOR-CURVE TOOLS, NOT circle method
  AND NOT sieve.

  User directive: stop producing variants of the original proposition.
  Learn WHY Li--Liu know how to DECOMPOSE a problem: GRH (a statement
  about L-function zero distribution) plus a spectral hypothesis (a
  statement about a spectral object) imply Goldbach. Two heterogeneous
  modules about DIFFERENT objects, each attackable by a DIFFERENT tool,
  glued by an explicit error budget in a nontrivial conditional theorem.

  Our decomposition, on our OWN objects:

    M1 Cover261    DISTRIBUTION / AFFINE READOUT (GRH-like). About the
                   ADDITIVE REPRESENTATION SET of minDiv117 returns of
                   the multiplicative-closure family. Tool: 389 XX
                   calculus:rules "retain entries satisfying an affine
                   equality in the indices" + SAC sec.7 exact taps.
                   Mentions NO Result2 / Goal246 / Carrier246 / row197.

    M2 Gap261      GAP / NONDEGENERACY (spectral-hypothesis-like).
                   About COINCIDENCE of two minDiv117 returns. Tool:
                   SAC Thm 13.7 different local measurement layers at
                   different primes, Beal sec.4/6-7 local contact orders,
                   ATG restriction monotonicity.

    M3 GLUE        ZERO-TOLERANCE ERROR BUDGET, proved UNCONDITIONALLY:
                   pair_carrier_at261 consumes the EXACT affine equality
                   q+z = 2*(k+1) and q != z, and constructs
                   atom197 primePred182 k q = 1 via front_minDiv_new219
                   (unbounded m), oddness, and atom_one_pos_row258.

  261.B/C: nontrivial conditional theorem M1 + M2 => Goal246 =>
  Result2, assumption list IN THE TYPE (README hard rule).

  TOOL BREAKTHROUGHS ON THE DECOMPOSED PROBLEMS (0 axioms):
    261.D SAC 13.7 / Beal sec.4: a NEW plus-probe layer below the
          generating coefficient FORCES strict descent (computable
          sufficient condition for M2).
    261.E ATG / 260.E: M2's != becomes the order-theoretic q < z.
    261.G 389 XX / SAC sec.7: M1 on any finite window [0,B] becomes a
          KERNEL-DECIDABLE Bool with effective radius B as explicit
          budget (true induction on B).
    261.I two kernel certificates showing M1 and M2 fail independently.

  dr279: 383 items / 5 families; real coverage 29/121 at J=7;
  66 degenerate composite pairs at J=7; explicit degenerate witness
  (2,1,1) at k=28 with q=z=29; no witness at k=0.

  HONEST LIMIT: M1 and M2 are NOT proved. This round proves the
  DECOMPOSITION, the GLUE, the ERROR BUDGET, and the tool-side
  breakthroughs on individual modules. NOT Result2, NOT an
  impossibility theorem, NOT equivalence-as-progress, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.Decomposition261
import Rounds.Round260

namespace GoldbachATG.Rounds.Round261

open GoldbachATG.Decomposition261
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MultiplicativeDecomposition260
open GoldbachATG.CoefficientObject255

def chain261 : List String :=
  ["identify the methodological defect: all previous rounds produced homogeneous variants of ONE proposition; Li--Liu instead split into heterogeneous modules about different objects",
   "define M1 (distribution of the minDiv value set, 389 XX affine equality readout / SAC exact taps) and M2 (gap of local measurement layers, SAC 13.7 / Beal 4 / ATG), neither mentioning the target",
   "prove M3 glue unconditionally with zero tolerance: exact q+z=2(k+1) and q!=z construct atom197 at q via front_minDiv_new219's unbounded m",
   "prove the nontrivial conditional theorem with the assumption list in its type: M1+M2 => Goal246 => Result2",
   "break M2 on a parameter class with the SAC 13.7 new-layer tool (strict descent), and reduce M2's != to strict descent by ATG/260.E",
   "break the READOUT part of M1 with 389 XX calculus:rules: coverUpTo_spec261 makes finite-window coverage a decidable Bool with effective radius B as budget",
   "certify module independence with two kernel-checked concrete instances, and state honestly that M1, M2, Result2, Result1 remain OPEN"]

theorem chain261_length : chain261.length = 7 := by native_decide

def Z261_Decomposition : Prop :=
  errorBudget261 = 0 ∧
  (∀ K J, Cover261 K J → Gap261 K J → GoldbachATG.Result2) ∧
  (∀ n u v, 2 ≤ n → 1 ≤ u → 1 ≤ v → v ≤ u →
      (coeff255 n (compParam260 (oddProd123 n) u v) ≠ coeff255 n u ↔
        coeff255 n (compParam260 (oddProd123 n) u v) < coeff255 n u)) ∧
  (∀ J K B, coverUpTo261 J K B = true ↔
      (∀ k, K ≤ k → k ≤ B → coverAt261 J k = true)) ∧
  degenerateWitness261 ∧ noWitnessAtZero261 ∧
  verdict261.length = 8 ∧
  chain261.length = 7

theorem Z261_holds : Z261_Decomposition := by
  exact ⟨errorBudget261_is_zero, result2_of_modules261,
    gap_as_strict_descent261, coverUpTo_spec261,
    module_independence261.1, module_independence261.2,
    verdict261_length, chain261_length⟩

end GoldbachATG.Rounds.Round261
