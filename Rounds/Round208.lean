/-
  Round208.lean — Deep Study 208 ledger. English derivation in the
  main document (section 208), Chinese verdict in the checklist.
  THREE-STEP ORDER EXECUTED: (1) the CHARACTERISTIC LEDGER of F
  (F1-F12) read out of Tate-divisors Def 2.18/2.19/Thm 2.20,
  Leopoldt 5.1/(5.1), RH-elliptic Sec 3/Thm 3.5, Nov24 Thm 1.1/5.3,
  simultaneous Def 1.2/Thm 1.3; (2) those characteristics taken back
  to the papers for INSPIRATION (F8 two-point F = matrix rank plus
  F11 log-sum-exp => H = Delta log2 F satisfies axiom (iii) exactly;
  F12 existence = finite supremum); (3) F CONSTRUCTED in the corpus:
  F208, Delta208, log2Floor208, LogLike208, H208, SupF208, with
  208.A direct-sum additivity = Def 1.2(iii) at the F layer, 208.B
  soft sandwich, 208.C restriction monotonicity, 208.D dilation with
  the 0/1 carry, 208.E diagonal, 208.F finite supremum, 208.G
  FCharacteristic208. This repairs 206.D's verdict (it held for the
  linear count AS A VALUE, not for the corpus's objects AS F) and
  204.G/dr212's dimension mismatch. It does NOT prove Result2:
  199.C's UniformColumns198 <-> Result2 is untouched and abs
  Lemma 9.9's L-function zero spectrum remains forbidden analytic
  input. Result2/Result1 remain OPEN. P RISES to 195; chi FLAT at
  79 (100*195/246 = 79), by decide.
-/
import GoldbachATG.SpectralPointConstruction208
import GoldbachATG.DistinguishedPositionStructure207
import GoldbachATG.SpectralPointAxioms206
import GoldbachATG.Progress
import Rounds.Round207

namespace GoldbachATG.Rounds.Round208

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.SpectralPointConstruction208
open GoldbachATG.DistinguishedPositionStructure207
open GoldbachATG.SpectralPointAxioms206
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.ColumnCertificate198
open GoldbachATG.Rounds.Round207
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

def chain208_real : List Nat := chain207_real ++ [207]
def forward208 : List Nat := forward207

theorem chain208_real_length : chain208_real.length = 208 := by native_decide
theorem forward208_length : forward208.length = 19 := by native_decide

def Z208_SpectralPointConstruction : Prop :=
  FCharacteristic208 ∧
  Statement207 ∧
  (UniformColumns198 ↔ GoldbachATG.Result2) ∧
  AllPrerequisites199 ∧
  FPCertificates208

theorem Z208_holds : Z208_SpectralPointConstruction := by
  exact ⟨statement208, statement207,
    uniformColumns_iff_result2_199, statement199,
    fp_certificates208⟩

theorem round208_thm1 : FCharacteristic208 := statement208

theorem round208_thm2 :
    chain208_real.length = 208 /\
    forward208.length = 19 /\
    claims208.length = 246 /\ provedCount208 status208 = 195 /\
    frontierSize208 status208 = 51 /\ closureNum208 status208 = 79 /\
    history208.length = 203 /\
    provedCount208 status208 + frontierSize208 status208 = claims208.length := by
  exact ⟨chain208_real_length, forward208_length, by decide,
    progress208_proved, progress208_frontier, progress208_closure,
    progress208_history, progress208_partition⟩

end GoldbachATG.Rounds.Round208
