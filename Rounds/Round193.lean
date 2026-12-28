/-
  Round193.lean — Deep Study 193 ledger. THE EXACT REACH OF THE
  INTERNAL EUCLID CONSTRUCTION, AND THE FIRST SUPPLY/EXCLUSION WIRING
  TO THE COEFFICIENT LAYER. dr195 showed 192.C's points cover all
  residue classes mod 7 and mod 11 while 180.8 proved the CRT tower
  blind to odd coefficient primes. This round CONSTRUCTS a SECOND
  independent unbounded class (2 mod 3) by the same factor-stripping
  strong induction on M=3*fac117(n+1)-1 (193.A/193.B), determines the
  EXACT mod-12 reach of the two Euclid classes: {7,11} and {5,11},
  union {5,7,11}, with 1 mod 12 the ONLY unreachable odd prime class
  (193.C/193.D, the a^2=1 mod m Euclid limit proved by pure Nat
  arithmetic, not quoted from Dirichlet). 193.E
  coefficient_layer_supply_exclusion193 is the FIRST theorem joining
  constructive SUPPLY (192/193) to 180.C's coefficient EXCLUSION
  class on one object: a supplied 2 mod 3 prime at the complement
  2*(K+1+j)-5 is NOT covered180 3 K 5 j. 193.F gives a FOURTH
  constructive family; 193.H proves the exact k-axis parity
  dichotomy (188.B even k, 192.C odd k, hence k-disjoint). NOT a
  proof of Result2 (all families forall-exists; 188.F remains),
  NOT an impossibility theorem about the conjecture. P RISES to 180;
  chi FLAT at 77 (100*180/231 = 77), by decide.
-/
import GoldbachATG.EuclidResidueLimit193
import GoldbachATG.CrossClassEuclid192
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
import Rounds.Round192

namespace GoldbachATG.Rounds.Round193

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
open GoldbachATG.CrossClassEuclid192
open GoldbachATG.EuclidResidueLimit193
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round192

set_option maxRecDepth 100000

def chain193_real : List Nat := chain192_real ++ [192]
def forward193 : List Nat := forward192

theorem chain193_real_length : chain193_real.length = 193 := by native_decide
theorem forward193_length : forward193.length = 19 := by native_decide

def Z193_EuclidResidueLimit : Prop :=
  (∀ m, 2 ≤ m → m % 3 = 2 →
    ∃ p, CoreAttack112.primeB p = true ∧ p % 3 = 2 ∧ p ∣ m) ∧
  (∀ n, ∃ p, n < p ∧ CoreAttack112.primeB p = true ∧ p % 3 = 2) ∧
  (∀ p, CoreAttack112.primeB p = true → 5 ≤ p → p % 12 = 1 →
    p % 4 ≠ 3 ∧ p % 3 ≠ 2) ∧
  (∀ K j p, K + 1 ≥ 5 → CoreAttack112.primeB p = true →
    p % 3 = 2 → 2 * (K + 1 + j) - 5 = p → ¬ covered180 3 K 5 j) ∧
  (∀ B, ∃ N p, B ≤ N ∧ N = 5 + p ∧
    CoreAttack112.primeB p = true ∧ p % 3 = 2 ∧ classWitness191 N 1) ∧
  EuclidClassCertificates193 ∧ ReachCertificates193 ∧
  Statement193 ∧ Statement192 ∧ Statement191 ∧ Frontier193

theorem Z193_holds : Z193_EuclidResidueLimit := by
  exact ⟨twoModThree_prime_factor193,
    twoModThree_prime_above193,
    oneModTwelve_unreachable193,
    coefficient_layer_supply_exclusion193,
    crossClass_second_family193,
    euclid_class_certificates193,
    reach_certificates193,
    statement193, statement192, statement191,
    frontier193⟩

theorem round193_thm1 : Frontier193 := frontier193

theorem round193_thm2 :
    chain193_real.length = 193 /\
    forward193.length = 19 /\
    claims193.length = 231 /\ provedCount193 status193 = 180 /\
    frontierSize193 status193 = 51 /\ closureNum193 status193 = 77 /\
    history193.length = 188 /\
    provedCount193 status193 + frontierSize193 status193 = claims193.length := by
  exact ⟨chain193_real_length, forward193_length, by decide,
    progress193_proved, progress193_frontier, progress193_closure,
    progress193_history, progress193_partition⟩

def probe193 : List Nat :=
  [7 % 12, 5 % 12, 11 % 12, 13 % 12,
   13 % 4, 13 % 3, 7 % 3, 5 % 4,
   (3 * fac117 3 - 1) % 3, (3 * fac117 4 - 1) % 3]

theorem probe193_value :
    probe193 = [7, 5, 11, 1, 1, 1, 1, 1, 2, 2] := by
  native_decide

end GoldbachATG.Rounds.Round193
