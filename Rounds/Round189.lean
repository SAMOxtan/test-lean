/-
  Round189.lean — Deep Study 189 ledger. THE SMALLEST PARTNER, THE CRT
  TOWER, AND THE QUANTIFIER DIRECTION. 188.B unwired Euclid +
  involution parity to get constructively infinitely many positive
  target points; 188.F showed the remaining gap is a QUANTIFIER
  DIRECTION. dr189 measured the minPartner records
  [(2,3),(5,5),(14,7),(48,19),(109,23),(153,31),(277,47),(495,73)].
  189.A: eventual boundedness of minPartner gives eventualHalfCount150 0
  (hence Result2) by injecting the partner into residualAt183 + 183.A.
  189.B (HEADLINE, CONSTRUCTIVE INFINITE): on the corpus's OWN CRT tower
  crtPoint123 n k, primeB (crtPoint123 n k - q) = false for EVERY odd
  q with 3<=q<=2n+1, by oddProd_factor123 + crt_composite123 (123.E).
  This is 180.C's covering-system certificate realised on the CRT tower
  and the FIRST wiring of 123.E to 188's Euclid--involution route; it
  REFUTES 189.A's premise. 189.C gives an explicit unbounded family;
  189.D locates 188.F's gap on the density-one complement branch where
  165's parity law demands a PAIRED witness; 189.E kernel-decides
  independence at N=98 (all q<=13 fail, halfCount131 0 48 = 3,
  minPartner189 98 = 19). NOT a proof of Result2, NOT an impossibility
  theorem. P RISES to 176; chi FLAT at 77 (100*176/227 = 77), by decide.
-/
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
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.DiagonalEven165
import GoldbachATG.PrimeDensity117
import GoldbachATG.AdditiveBasis174
import GoldbachATG.RankContraction131
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress
import Rounds.Round188

namespace GoldbachATG.Rounds.Round189

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.RankContraction131
open GoldbachATG.AdditiveBasis174
open GoldbachATG.PrimeDensity117
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.DiagonalEven165
open GoldbachATG.Ledge113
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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round188

set_option maxRecDepth 100000

def chain189_real : List Nat := chain188_real ++ [188]
def forward189 : List Nat := forward188

theorem chain189_real_length : chain189_real.length = 189 := by native_decide
theorem forward189_length : forward189.length = 19 := by native_decide

def Z189_MinPartnerFrontier : Prop :=
  (∀ N r, partnerGo189 N r ≤ r) ∧
  (∀ n q k, 1 ≤ n → 3 ≤ q → q ≤ 2 * n + 1 → q % 2 = 1 → 1 ≤ k →
    CoreAttack112.primeB (crtPoint123 n k - q) = false) ∧
  (∀ Q, ∃ N, Q ≤ N ∧ N % 2 = 0 ∧
    (∀ q, 3 ≤ q → q ≤ Q → q % 2 = 1 →
      CoreAttack112.primeB (N - q) = false)) ∧
  (∀ N, diag113 N = 0 → CoreAttack112.rC N = 2 * orbitRep113 N) ∧
  WitnessIndependenceCertificates189 ∧
  Statement189 ∧ Statement188 ∧ Statement187 ∧ Statement186 ∧
  SACCertificates179 ∧ Frontier189

theorem Z189_holds : Z189_MinPartnerFrontier := by
  exact ⟨partnerGo_le189,
    crt_tower_small_partners_fail189,
    crt_tower_partner_unbounded189,
    fun N hd => (diag_complement_needs_pair189 N hd).1,
    witness_independence189,
    statement189, statement188, statement187, statement186,
    certificates179, frontier189⟩

theorem round189_thm1 : Frontier189 := frontier189

theorem round189_thm2 :
    chain189_real.length = 189 /\
    forward189.length = 19 /\
    claims189.length = 227 /\ provedCount189 status189 = 176 /\
    frontierSize189 status189 = 51 /\ closureNum189 status189 = 77 /\
    history189.length = 184 /\
    provedCount189 status189 + frontierSize189 status189 = claims189.length := by
  exact ⟨chain189_real_length, forward189_length, by decide,
    progress189_proved, progress189_frontier, progress189_closure,
    progress189_history, progress189_partition⟩

def probe189 : List Nat :=
  [halfCount131 0 48, residual183 primePred182 48,
   minPartner189 98, partnerGo189 98 49,
   diag113 98, CoreAttack112.rC 98, orbitRep113 98]

theorem probe189_value :
    probe189 = [3, 3, 19, 19, 0, 6, 3] := by
  native_decide

end GoldbachATG.Rounds.Round189
