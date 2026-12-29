/-
  Round198.lean — Deep Study 198 ledger. CONSTRUCT THE STRUCTURE
  INSTEAD OF DESCRIBING THE GAP. 197.B proved `primeB` is not
  eventually periodic and concluded ATG 16.4 / SAC 52.21 / SBSD
  discreteness "all fail at the same point"; but ATG's size premise
  bounds the CERTIFICATE TENSOR A, not the predicate, and SAC 52.10
  prescribes ONE finite layer per coefficient prime. So the right
  corpus object is ONE COLUMN per q.
  colDepth198 q k = 2*(k+1)-(q+2) is the corpus's own divisor-scan
  depth at fixed q; 198.A proves its increment is EXACTLY 2 (SAC
  52.7's m*rho with rho=2, ATG's tH), 198.B/198.C prove 197.A's
  Step197 and FiniteBlock197 premises hold UNCONDITIONALLY on the
  column, and 198.D layer_certificate_fires198 makes 197.A FIRE on
  EVERY layer with explicit rate K=q+2. 198.E realises SAC 52.10
  constructively. 198.F/198.G: 197.D's mixed difference is the exact
  inter-layer carrier, and a UNIFORM inter-layer column-value
  certificate gives BaseHit179 (hence Result2 by 195/178) via
  residualAt_pos_of_atom198 + 183.A. dr202 measured: column VALUE
  is predicate-sensitive (131 divergences on false universes), the
  summed length's second difference changes sign (-1,0,1) while each
  column's is zero, and sup_q K_q is NOT bounded on the measured
  horizon (all K_q ~ 399-400) => the missing input is the UNIFORM
  INTER-LAYER DENOMINATOR, in the exact constructed shape of 198.G.
  NOT a proof of Result2, NOT an impossibility theorem. P RISES to
  185; chi FLAT at 78 (100*185/236 = 78), by decide.
-/
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.RouteADissection196
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress
import Rounds.Round197

namespace GoldbachATG.Rounds.Round198

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.RankContraction131
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.RouteADissection196
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ColumnCertificate198
open GoldbachATG.Rounds.Round197
open GoldbachATG.SharedLink
open GoldbachATG.IndependentScale182
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain198_real : List Nat := chain197_real ++ [197]
def forward198 : List Nat := forward197

theorem chain198_real_length : chain198_real.length = 198 := by native_decide
theorem forward198_length : forward198.length = 19 := by native_decide

def Z198_ColumnCertificate : Prop :=
  Statement198 ∧
  (∀ q, BHit197 (colDepth198 q)) ∧
  (∀ q k, q + 2 ≤ 2 * (k + 1) →
    colDepth198 q (k + 1) = colDepth198 q k + 2) ∧
  (∀ P k Q, row197 P k (Q + 1) = row197 P k Q + atom197 P k (Q + 1)) ∧
  (UniformColumns198 → BaseHit179) ∧
  Statement197 ∧ Statement196

theorem Z198_holds : Z198_ColumnCertificate := by
  exact ⟨statement198,
    layer_certificate_fires198,
    colDepth_step198,
    column_superposition198,
    uniform_columns_gives_residual198,
    statement197, statement196⟩

theorem round198_thm1 : Statement198 := statement198

theorem round198_thm2 :
    chain198_real.length = 198 /\
    forward198.length = 19 /\
    claims198.length = 236 /\ provedCount198 status198 = 185 /\
    frontierSize198 status198 = 51 /\ closureNum198 status198 = 78 /\
    history198.length = 193 /\
    provedCount198 status198 + frontierSize198 status198 = claims198.length := by
  exact ⟨chain198_real_length, forward198_length, by decide,
    progress198_proved, progress198_frontier, progress198_closure,
    progress198_history, progress198_partition⟩

def probe198 : List Nat :=
  [colDepth198 3 3, colDepth198 3 4, colDepth198 3 5,
   colDepth198 5 4, colDepth198 5 5,
   atom197 primePred182 2 3, row197 primePred182 2 3]

/-- Values computed by independent replication of the 198 definitions
    BEFORE writing (static pre-review, no kernel-rejected guess). -/
theorem probe198_value : probe198 = [3, 5, 7, 3, 5, 1, 1] := by
  native_decide

end GoldbachATG.Rounds.Round198
