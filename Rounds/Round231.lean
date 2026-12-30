/-
  Round 231 (English). THE GOLDBACH COMMON TENSOR — ATG spectral pricing
  coupled with arithmetic cross-domain transfer: audit, construct, falsify.

  Study 230 was already the final-chain audit (green 52779205011), so the
  user's proposed "Study 230" programme is numbered 231 here; 230.A-230.F
  map to 231.A-231.F. Order of work: derive + independent computation
  (dr246, 1969 items / 0 failures) BEFORE Lean; then formalise.

  231.A: 229.D's hgap premise is EXACTLY new-column atom positivity; its
    ROW conclusion is strictly weaker, with explicit counterexample
    (Q,K,n)=(3,0,3). 229.C stands as a genuine exact structure theorem.
  231.B: the LCM common scalar really achieves O(n) global cost and
    logarithmic local valuations, BUT any scalar with 229's uniform
    linear step is forced to equal oddProd123 (231.B.2), so uniform local
    cost and the loaded carrier are incompatible (231.B.3); smallest
    counterexample n=3 (9 -> 3). CRT coverage survives (free side).
  231.C/D: any direct-sum-additive Phi on the 0/1 lattice is a jump sum,
    which ATG Section 2 says is insufficient; sum and max sides do not
    dominate each other.
  231.E: P211 relative model (227.E/227.F) blocks an independent
    geometric lower bound from forcing pointwise positivity. Route
    verdict: the missing condition is semantic fidelity of the
    arithmetic-to-spectral representation, located at the target itself.

  README hard rules: no unconditional Result2 declaration; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.CommonTensor231
import GoldbachATG.SiteTransfer229
import GoldbachATG.LoadedCarrier228
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SpectralFidelity227
import GoldbachATG.RelativeModel211
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.IndependentScale182
import Rounds.Round230

namespace GoldbachATG.Rounds.Round231

open GoldbachATG.CommonTensor231
open GoldbachATG.SiteTransfer229
open GoldbachATG.LoadedCarrier228
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182

def chain231 : List String :=
  ["derive objects + independent computation before Lean",
   "audit 229.D: hgap is atom positivity, row strictly weaker",
   "LCM scalar: O(n) global cost, logarithmic local valuations",
   "first failing lemma: uniform step forces oddProd123",
   "CRT coverage survives on the free side",
   "additive Phi is a jump sum; ATG Section 2 says insufficient",
   "P211 barrier: independent lower bound cannot force positivity",
   "route verdict: semantic fidelity is the target",
   "Result2"]

theorem chain231_length : chain231.length = 9 := by native_decide

def Z231_CommonTensor : Prop :=
  Statement231 ∧
  (∀ Q K n : Nat, (Q + 1) % 2 ≠ 1 → primeIndicator229 (Q + 2) = 1 →
    ((loadSum228 (Q + 2) K n < loadSum228 Q K n + n) ↔
      (∃ j, j < n ∧ 0 < atom197 primePred182 (K + j) (Q + 2)))) ∧
  (∀ M : Nat → Nat, M 0 = 1 → UniformStep231 M →
    ¬ (∀ n : Nat, ¬ (3 ^ 5 ∣ M n))) ∧
  columnHits229 primePred182 0 5 3 = 0 ∧
  chain231.length = 9

theorem Z231_holds : Z231_CommonTensor := by
  exact ⟨statement231,
    fun Q K n he hp => audit_229D_circular231 Q K n he hp,
    fun M h0 hs hv => lcm_incompatible231 M h0 hs hv,
    audit_229D_no_converse231.2.1,
    chain231_length⟩

theorem round231_thm1 : Statement231 := statement231

end GoldbachATG.Rounds.Round231
