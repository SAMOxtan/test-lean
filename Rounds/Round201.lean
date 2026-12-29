/-
  Round201.lean — Deep Study 201 ledger. English derivation in the
  main document (section 201), Chinese verdict in the checklist.
  THIS ROUND BUILDS THE NEXT ATG MECHANISM: (16.6)'s truncated
  correction U = sum_{j<=k} [z^j](T + z(Y-T))^{tensor t} and the
  binomial entropy bound are replaced by EXACT Nat identities
  (201.A-D); 201.E joins them to 200.B/C; 201.F/G prove
  CONSTRUCTIVE UNBOUNDED GAP GROWTH on the real divisor scan by
  iterating the CRT-tower witness 200.F. So the FREE half of ATG
  Lemma 16.2's reductio is now kernel-certified in the corpus; the
  non-free half is exactly UniformColumns198 = Result2 (199.C).
  Result2 / Result1 remain OPEN; NOT an impossibility theorem.
  P RISES to 188; chi FLAT at 78 (100*188/239 = 78), by decide.
-/
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.Progress
import Rounds.Round200

namespace GoldbachATG.Rounds.Round201

open GoldbachATG.Progress
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.Rounds.Round200
open GoldbachATG.IndependentScale182
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain201_real : List Nat := chain200_real ++ [200]
def forward201 : List Nat := forward200

theorem chain201_real_length : chain201_real.length = 201 := by native_decide
theorem forward201_length : forward201.length = 19 := by native_decide

def Z201_TruncatedCorrection : Prop :=
  Statement201 ∧
  Statement200 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199

theorem Z201_holds : Z201_TruncatedCorrection := by
  exact ⟨statement201, statement200,
    uniformColumns_iff_result2_199, statement199⟩

theorem round201_thm1 : Statement201 := statement201

theorem round201_thm2 :
    chain201_real.length = 201 /\
    forward201.length = 19 /\
    claims201.length = 239 /\ provedCount201 status201 = 188 /\
    frontierSize201 status201 = 51 /\ closureNum201 status201 = 78 /\
    history201.length = 196 /\
    provedCount201 status201 + frontierSize201 status201 = claims201.length := by
  exact ⟨chain201_real_length, forward201_length, by decide,
    progress201_proved, progress201_frontier, progress201_closure,
    progress201_history, progress201_partition⟩

/- Closed finite certificates (dr206), decided BEFORE statement. -/
abbrev TruncationCertificates201 : Prop :=
  binom201 8 3 = 56 ∧
  truncCount201 8 3 = 93 ∧
  truncCount201 9 3 + binom201 8 3 = 2 * truncCount201 8 3 ∧
  truncCount201 8 3 ≤ truncCount201 9 3 ∧
  twoPow148 8 = 256

theorem truncation_certificates201 : TruncationCertificates201 := by
  native_decide

end GoldbachATG.Rounds.Round201
