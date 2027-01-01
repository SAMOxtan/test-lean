/-
  Round 256 (English). RESIDUAL SECOND MOMENT, INTEGRALITY, AND
  SEPARATION AT POSITIVE TIME: A MECHANISM MIGRATED FROM THE ORIGINAL
  Paper VII TeX.

  The user asked to DOWNLOAD THE ORIGINAL PAPERS, READ THEM CAREFULLY
  AND REFERENCE THEM. We downloaded (GitHub contents API) the LaTeX
  source of Paper VII "The grand Riemann hypothesis and the generalized
  Ramanujan conjecture" (871308 bytes, 20154 lines), guide.tex and the
  series READMEs of family 389 (The arithmetic tensor curve,
  December 30, 2026), and read sec:first, thm:first,
  first:orthogonal, first:remainder, divisor:moment, divisor:few,
  divisor:time, thm:grouped, thm:pairs, operations:injective,
  joint:primes.

  Mechanism migrated (245.F kills every f(W(P)); Paper VII NEVER reads
  f(W)): a residual SECOND MOMENT of the difference quotient ->
  INTEGRALITY gives FINITELY MANY discrepancies -> SEPARATION AT
  POSITIVE TIME forces the discrepancy set empty -> an UNBOUNDED
  conclusion. Corpus dictionary: trace255 (first trace),
  suppCount251 primePred182 (true support), disc256 (residual
  discrepancy), row197 (predInj249 n) k (k+1) (V tensor V^dual
  self-pair moment).

  256.B finite_discrepancy256 (integrality), 256.C
  positive_time_separation256, 256.D eventual_trace_match256 (POSITIVE
  forall k>=K), 256.E second_moment_le_first_trace256 (e-squeeze lower
  side), 256.F self_pair_sufficiency256.

  dr273 (184727 items / 0 intended refutations / 6 families) computed
  first: residual moment UNBOUNDED (n=2: 9962 -> 384587 -> 32357698),
  so 256.D's premise is a genuine MISSING independent input (the
  corpus analogue of first:remainder's "multiply by P_d to restore
  positivity"), NOT smuggled in as proved. P1 (self-pair always <= 1,
  the paper's e=1 irreducibility) REFUTED: max 2 at (n=2,k=58), 13th
  self-refutation; no irreducibility theorem claimed.

  NOT a proof of Result2, NOT an equivalence, NOT a necessary
  condition, NOT a barrier, NOT a conditional chain. NO new axiom,
  NO analytic input, NO Mathlib, NO by_contra/push_neg, 0 sorry.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.ResidualMoment256
import Rounds.Round255

namespace GoldbachATG.Rounds.Round256

open GoldbachATG.ResidualMoment256
open GoldbachATG.CoefficientObject255
open GoldbachATG.MultiplicativeGap251
open GoldbachATG.QuantitativeGap249
open GoldbachATG.Result2Frontier246
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182

def chain256 : List String :=
  ["download ORIGINAL LaTeX: VII/paper.tex, guide.tex, READMEs of family 389",
   "read sec:first / thm:first / first:orthogonal / first:remainder / divisor:moment / divisor:few / divisor:time verbatim",
   "extract the upgrade mechanism: residual second moment -> integrality -> positive-time separation -> unbounded conclusion",
   "dr273 compute first: 184727 items, 6 families, 0 intended refutations",
   "define sqSum256, nonzeroCount256, disc256; prove sqSum_succ256",
   "prove finite_discrepancy256 (256.B, integrality / divisor:few)",
   "prove positive_time_separation256 (256.C, divisor:time) and eventual_trace_match256 (256.D, POSITIVE forall k>=K)",
   "prove second_moment_le_first_trace256 (256.E, e-squeeze lower side) and self_pair_sufficiency256 (256.F)",
   "native-decide Certificate256; record P1 refuted and the UNBOUNDED residual moment honestly",
   "Result2 / Result1 remain OPEN"]

theorem chain256_length : chain256.length = 10 := by native_decide

def Z256_ResidualMoment : Prop :=
  (∀ (d : Nat → Nat) (C : Nat), (∀ K, sqSum256 d K ≤ C) →
     ∀ L, nonzeroCount256 d L ≤ C) ∧
  (∀ (d : Nat → Nat) (K : Nat),
     (∀ k, K ≤ k → sqSum256 d (k + 1) = sqSum256 d k) →
       ∀ k, K ≤ k → d k = 0) ∧
  (∀ (n K : Nat), 2 ≤ n →
     (∀ k, K ≤ k → sqSum256 (disc256 n) (k + 1) =
       sqSum256 (disc256 n) k) →
       ∀ k, K ≤ k →
         trace255 n k = suppCount251 primePred182 (2 * (k + 1))) ∧
  (∀ (P : Nat → Bool) (k : Nat),
     row197 P k (k + 1) ≤ suppCount251 P (2 * (k + 1))) ∧
  (∀ (n k : Nat), 2 ≤ n → 0 < row197 (predInj249 n) k (k + 1) →
     Carrier246 primePred182 k) ∧
  Certificate256 ∧ verdict256.length = 15 ∧ chain256.length = 10

theorem Z256_holds : Z256_ResidualMoment := by
  exact ⟨finite_discrepancy256, positive_time_separation256,
    eventual_trace_match256, second_moment_le_first_trace256,
    self_pair_sufficiency256, certificate256,
    verdict256_length, chain256_length⟩

end GoldbachATG.Rounds.Round256
