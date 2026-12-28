/-
  Round191.lean — Deep Study 191 ledger. RESIDUE-CLASS RIGIDITY AND
  THE MOD-4 SPLIT OF THE FRONTIER. dr192's external-predicate witness
  (mod4_1: 203 residual zeros while satisfying ALL algebraic laws and
  both constructive number-theoretic facts) is UPGRADED to a theorem:
  191.A rigidGo_single_class191 proves ANY single-odd-class predicate
  has residual IDENTICALLY ZERO on the complementary mod-4 half-axis.
  191.B: real primeB has no such rigidity (q=2 or 1 or 3 mod 4).
  191.E: EVERY representation splits exactly: N%4=0 => CROSS-CLASS
  (1+3), N%4=2 => SAME-CLASS. 191.C: 188.B's ENTIRE Euclid family
  N=2p (p>=3) lies on N%4=2, the SAME-CLASS half. 191.D: 189.B's CRT
  tower on odd k lies on N%4=0, the CROSS-CLASS half, and any
  representation there needs a LARGE cross-class partner. 191.F is a
  POSITIVE constructive reduction: explicit class witnesses on both
  halves for all large k give Result2 via 178.D, by INJECTING the
  witness into m123 / halfCount131. NOT a proof of Result2, NOT an
  impossibility theorem. P RISES to 178; chi FLAT at 77
  (100*178/229 = 77), by decide.
-/
import GoldbachATG.ResidueClassRigidity191
import GoldbachATG.TraceConservation190
import GoldbachATG.MinPartnerFrontier189
import GoldbachATG.InvolutionReassessment188
import GoldbachATG.SandwichFrontier187
import GoldbachATG.DiagonalReduction186
import GoldbachATG.ArithmeticInequality185
import GoldbachATG.CrossFibreCoupling183
import GoldbachATG.IndependentScale182
import GoldbachATG.SACProductFormula181
import GoldbachATG.SACGramCertificate180
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.Result2BaseClosure178
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.MajorantCeiling124
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.AdditiveBasis174
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress
import Rounds.Round190

namespace GoldbachATG.Rounds.Round191

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.AdditiveBasis174
open GoldbachATG.DiagonalEven165
open GoldbachATG.WitnessOrbit166
open GoldbachATG.UniformBox168
open GoldbachATG.CostConservation169
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.Result2BaseClosure178
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.SACGramCertificate180
open GoldbachATG.SACProductFormula181
open GoldbachATG.IndependentScale182
open GoldbachATG.CrossFibreCoupling183
open GoldbachATG.ArithmeticInequality185
open GoldbachATG.DiagonalReduction186
open GoldbachATG.SandwichFrontier187
open GoldbachATG.InvolutionReassessment188
open GoldbachATG.MinPartnerFrontier189
open GoldbachATG.TraceConservation190
open GoldbachATG.ResidueClassRigidity191
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round190

set_option maxRecDepth 100000

def chain191_real : List Nat := chain190_real ++ [190]
def forward191 : List Nat := forward190

theorem chain191_real_length : chain191_real.length = 191 := by native_decide
theorem forward191_length : forward191.length = 19 := by native_decide

def Z191_ResidueClassRigidity : Prop :=
  (∀ P r N z, singleClass191 P r → r % 2 = 1 →
    N % 4 ≠ (2 * r) % 4 → residualAt183 P N z = 0) ∧
  (∀ q, CoreAttack112.primeB q = true →
    q = 2 ∨ q % 4 = 1 ∨ q % 4 = 3) ∧
  (∀ p, CoreAttack112.primeB p = true → 3 ≤ p → (2 * p) % 4 = 2) ∧
  (∀ n k, k % 2 = 1 → crtPoint123 n k % 4 = 0) ∧
  (∀ N q, N % 4 = 0 → 4 < N → q ≤ N →
    CoreAttack112.primeB q = true →
    CoreAttack112.primeB (N - q) = true →
    (q % 4 = 1 ∧ (N - q) % 4 = 3) ∨
    (q % 4 = 3 ∧ (N - q) % 4 = 1)) ∧
  (∀ N q, N % 4 = 2 → q ≤ N →
    CoreAttack112.primeB q = true →
    CoreAttack112.primeB (N - q) = true →
    (q % 4 = 1 ∧ (N - q) % 4 = 1) ∨
    (q % 4 = 3 ∧ (N - q) % 4 = 3)) ∧
  RigidityCertificates191 ∧
  Statement191 ∧ Statement190 ∧ Statement189 ∧ Statement188 ∧
  Frontier191

theorem Z191_holds : Z191_ResidueClassRigidity := by
  exact ⟨rigidGo_single_class191,
    primeB_mod4_191,
    euclid_points_mod4_191,
    crt_tower_odd_k_mod4_191,
    cross_class_needed_on_0mod4_191,
    same_class_needed_on_2mod4_191,
    rigidity_certificates191,
    statement191, statement190, statement189, statement188,
    frontier191⟩

theorem round191_thm1 : Frontier191 := frontier191

theorem round191_thm2 :
    chain191_real.length = 191 /\
    forward191.length = 19 /\
    claims191.length = 229 /\ provedCount191 status191 = 178 /\
    frontierSize191 status191 = 51 /\ closureNum191 status191 = 77 /\
    history191.length = 186 /\
    provedCount191 status191 + frontierSize191 status191 = claims191.length := by
  exact ⟨chain191_real_length, forward191_length, by decide,
    progress191_proved, progress191_frontier, progress191_closure,
    progress191_history, progress191_partition⟩

def probe191 : List Nat :=
  [(2 * 3) % 4, (2 * 5) % 4, (2 * 7) % 4,
   crtPoint123 1 1 % 4, crtPoint123 1 2 % 4,
   (2 * (48 + 1)) % 4, (2 * (49 + 1)) % 4,
   halfCount131 0 48, halfCount131 0 49]

theorem probe191_value :
    probe191 = [2, 2, 2, 0, 2, 2, 0, 3, 6] := by
  native_decide

end GoldbachATG.Rounds.Round191
