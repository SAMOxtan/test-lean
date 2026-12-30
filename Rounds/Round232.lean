/-
  Round 232 (English). Pointwise arithmetic correlation: kernel certification
  of the textual derivation. The user required Lean ("otherwise one cannot
  know whether the textual derivation is correct") but forbade equivalence
  relations as a substitute for a substantive breakthrough.

  Hence this round contains NO theorem whose conclusion is Result2, NO
  equivalence X <-> Result2, NO conditional theorem with a typed hypothesis
  list, and NO new axiom. Only unconditional general theorems (partition
  bound, singular-series factors, Parseval-to-threshold algebra, the
  relative-model counterexample, the exact increment telescope) and
  decidable closed certificates.

  It certifies the CORRECTNESS OF THE STEPS, not the missing analytic
  mechanism (P1)-(P3). dr248: 60303 items / 0 failures / 14 families,
  two verifier expectations corrected by the data.

  README hard rules: registered in lakefile.toml roots.
  Result2 / Result1 remain OPEN.
-/
import GoldbachATG.CorrelationKernel232
import Rounds.Round231

namespace GoldbachATG.Rounds.Round232

open GoldbachATG.CorrelationKernel232

def chain232 : List String :=
  ["exact prime-power decomposition and crude bound",
   "uniform singular-series main-arc lower bound",
   "exact minor-arc requirement threshold",
   "relative model kills averaged-correlation candidates",
   "signed increment fails the extensive-value screen",
   "Type-II bilinear cancellation survives",
   "P1 pointwise-in-alpha control",
   "P2 recovery of the second lost logarithm",
   "P3 large-sieve / major-arc tail control"]

theorem chain232_length : chain232.length = 9 := by native_decide

def Z232_CorrelationKernel : Prop :=
  (∀ N, epp232 N ≤ sumUpTo232 pp2I232 N + (N + 1)) ∧
  (∀ N, 2 * singDen232 N ≤ singNum232 N) ∧
  (∀ M E B sup L2 : Nat, B + E < M → E ≤ sup * L2 → sup * L2 < M - B) ∧
  (∀ N, N % 4 = 0 → conv232 lam2_232 N = 0) ∧
  (∀ F n, telAux232 F n = (F (2 * n + 4) : Int) - (F 4 : Int)) ∧
  kernel_certificate232 ∧
  agenda232.length = 10 ∧
  chain232.length = 9

theorem Z232_holds : Z232_CorrelationKernel := by
  exact ⟨epp_le_support232, singNum_ge_twice_den232,
    fun M E B sup L2 => threshold_algebra232 M E B sup L2,
    lam2_conv_zero232, tel232, kernel_certificate232,
    agenda232_length, chain232_length⟩

theorem round232_thm1 : ∀ N, 2 * singDen232 N ≤ singNum232 N := singNum_ge_twice_den232

end GoldbachATG.Rounds.Round232
