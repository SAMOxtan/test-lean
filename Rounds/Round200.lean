/-
  Round200.lean — Deep Study 200 ledger. English derivation in the
  main document (section 200), Chinese verdict in the checklist.
  THIS ROUND CONSTRUCTS. blockMass200 is the corpus version of
  "insert C in every possible position among m-1 copies of U" with
  the choice recorded only at one fixed point (the coefficient q);
  200.A/B/C prove the shape identities (free for any predicate);
  200.D/E derive STRUCTURE FROM THE NEGATION of the target (ATG/abc's
  reductio shape); 200.F/G refute the fixed-point-M mechanism at the
  COLUMN level with an explicit CRT-tower witness. Consequence: the
  point M must move with the position, so the only surviving shape is
  UniformColumns198 = Result2 (199.C). This EXPLAINS from first
  principles why the prerequisite chain terminates at the target.
  Result2 / Result1 remain OPEN; NOT an impossibility theorem.
  P RISES to 187; chi FLAT at 78 (100*187/238 = 78), by decide.
-/
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.Progress
import Rounds.Round199

namespace GoldbachATG.Rounds.Round200

open GoldbachATG.Progress
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.IndependentScale182
open GoldbachATG.SACGramCertificate180
open GoldbachATG.Rounds.Round199
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain200_real : List Nat := chain199_real ++ [199]
def forward200 : List Nat := forward199

theorem chain200_real_length : chain200_real.length = 200 := by native_decide
theorem forward200_length : forward200.length = 19 := by native_decide

def Z200_SymmetricAssemblage : Prop :=
  Statement200 ∧
  (∀ k q, colAtom198 primePred182 q k = gramAtom180 k q) ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199

theorem Z200_holds : Z200_SymmetricAssemblage := by
  exact ⟨statement200, colAtom_primePred_eq_gramAtom200,
    uniformColumns_iff_result2_199, statement199⟩

theorem round200_thm1 : Statement200 := statement200

theorem round200_thm2 :
    chain200_real.length = 200 /\
    forward200.length = 19 /\
    claims200.length = 238 /\ provedCount200 status200 = 187 /\
    frontierSize200 status200 = 51 /\ closureNum200 status200 = 78 /\
    history200.length = 195 /\
    provedCount200 status200 + frontierSize200 status200 = claims200.length := by
  exact ⟨chain200_real_length, forward200_length, by decide,
    progress200_proved, progress200_frontier, progress200_closure,
    progress200_history, progress200_partition⟩

/- Closed finite certificates, computed BEFORE statement (dr204). -/
abbrev AssemblageCertificates200 : Prop :=
  holes200 primePred182 5 3 64 = 34 ∧
  blockMass200 primePred182 5 0 32 = 16

theorem assemblage_certificates200 : AssemblageCertificates200 := by
  native_decide

end GoldbachATG.Rounds.Round200
