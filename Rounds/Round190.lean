/-
  Round190.lean — Deep Study 190 ledger. JOIN THE TRACE TO THE
  CONSERVATION LAW, THEN MEASURE WHAT IS LEFT. 165 (rC + diag113 =
  2*orbitRep113) and 169 ((N+1)+rC = boxEnergy168 + neither169) are
  joined for the FIRST time as an exact ADDITION law 190.A; 190.B is
  a NEW parity law (neither169 N + diag113 N) % 2 = (N+1) % 2; 190.C
  gives the exact three-way expression for the paired witness on the
  complement branch; 190.D/D' issue a THEOREM-LEVEL DEATH CERTIFICATE
  for the trace+conservation combination as an information source
  (the mass inequality is exactly the conservation law restated, so
  ZERO prime information); 190.E locates 189.B's CRT tower ON the
  complement branch (diag113 = 0) by a constructive infinite theorem
  using the corpus's REAL divisor-scan specification primeB_spec;
  190.F gives rC = 2*orbitRep113 at those tower points. NOT a proof
  of Result2, NOT an impossibility theorem. P RISES to 177; chi FLAT
  at 77 (100*177/228 = 77), by decide.
-/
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
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.AdditiveBasis174
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress
import Rounds.Round189

namespace GoldbachATG.Rounds.Round190

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.PrimeDensity117
open GoldbachATG.Ledge113
open GoldbachATG.RankContraction131
open GoldbachATG.BonferroniCeiling123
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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round189

set_option maxRecDepth 100000

def chain190_real : List Nat := chain189_real ++ [189]
def forward190 : List Nat := forward189

theorem chain190_real_length : chain190_real.length = 190 := by native_decide
theorem forward190_length : forward190.length = 19 := by native_decide

def Z190_TraceConservation : Prop :=
  (∀ N, 2 * orbitRep113 N + (N + 1) =
    boxEnergy168 N + neither169 N + diag113 N) ∧
  (∀ N, (neither169 N + diag113 N) % 2 = (N + 1) % 2) ∧
  (∀ N, 2 * piCount117 (N + 1) + neither169 N =
    (N + 1) + CoreAttack112.rC N) ∧
  (∀ n k, 1 ≤ n → 1 ≤ k → diag113 (crtPoint123 n k) = 0) ∧
  (∀ n k, 1 ≤ n → 1 ≤ k →
    CoreAttack112.rC (crtPoint123 n k) =
      2 * orbitRep113 (crtPoint123 n k)) ∧
  TraceCertificates190 ∧
  Statement190 ∧ Statement189 ∧ Statement188 ∧ Statement187 ∧
  SACCertificates179 ∧ Frontier190

theorem Z190_holds : Z190_TraceConservation := by
  exact ⟨trace_conservation_joint190,
    neither_parity190,
    mass_is_conservation190,
    crt_tower_diag_zero190,
    crt_tower_needs_pair190,
    trace_certificates190,
    statement190, statement189, statement188, statement187,
    certificates179, frontier190⟩

theorem round190_thm1 : Frontier190 := frontier190

theorem round190_thm2 :
    chain190_real.length = 190 /\
    forward190.length = 19 /\
    claims190.length = 228 /\ provedCount190 status190 = 177 /\
    frontierSize190 status190 = 51 /\ closureNum190 status190 = 77 /\
    history190.length = 185 /\
    provedCount190 status190 + frontierSize190 status190 = claims190.length := by
  exact ⟨chain190_real_length, forward190_length, by decide,
    progress190_proved, progress190_frontier, progress190_closure,
    progress190_history, progress190_partition⟩

def probe190 : List Nat :=
  [2 * orbitRep113 98 + 99,
   2 * piCount117 99 + neither169 98 + diag113 98,
   (neither169 98 + diag113 98) % 2,
   diag113 (crtPoint123 2 1),
   halfCount131 0 48]

theorem probe190_value :
    probe190 = [105, 105, 1, 0, 3] := by
  native_decide

end GoldbachATG.Rounds.Round190
