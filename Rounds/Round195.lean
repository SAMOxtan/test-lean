/-
  Round195.lean — Deep Study 195 ledger. DISSOLVE THE IMPASSE LEFT
  BY 194. Reading 179.B / e148_ge_base179 from first principles
  shows the whole `forall A` PRECISION axis is decided by the single
  base layer; 180.E's `hs` and 194's `forall A, exists j` were a
  DETOUR. 195.A precision_axis_exact195: (forall A, 0<e148 0 k A)
  <-> 0<halfCount131 0 k. 195.B hs_redundant195: BaseHit179 ->
  E148Matrix178 with NO dyadic certificate, so the 180-194
  certificate machinery is PROVABLY UNNECESSARY as a sufficiency
  route. 195.C halfCount_iff_gramAtom195: exact single-layer
  translation; result2_iff_single_layer195 reduces the whole tower
  148-194 to ONE finite layer with no precision axis. 195.D
  halfCount_bounded_window195: a hit supplies an explicit prime p
  in k+1 <= p <= 2*(k+1)-3 with odd prime leg 3<=q<=k+1.
  195.E baseHit_implies_bertrand_window195: BaseHit179 implies a
  Bertrand-type prime in [X,2X-3] for all large X (ONE-DIRECTIONAL,
  no converse). 195.F euclid_lower_bound_supply195 +
  supply_mismatch195: 192.B/193.B supply primes beyond ANY bound
  with no upper control, while 195.E shows the target needs an
  UPPER bound of ratio 2 -- the exact reason the Euclid families
  of 188-194 could only ever give forall-exists families.
  NOT a proof of Result2, NOT an impossibility theorem. P RISES to
  182; chi FLAT at 78 (100*182/233 = 78), by decide.
-/
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.CoefficientProgression194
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
import GoldbachATG.DyadicUnfolding177
import GoldbachATG.ATGSqueezePropagation176
import GoldbachATG.ATGTwoErrorEngine175
import GoldbachATG.AdditiveBasis174
import GoldbachATG.DiagonalOrbit173
import GoldbachATG.CostConservation169
import GoldbachATG.UniformBox168
import GoldbachATG.WitnessOrbit166
import GoldbachATG.DiagonalEven165
import GoldbachATG.MajorantCeiling124
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.RankContraction131
import GoldbachATG.Ledge113
import GoldbachATG.PrimeDensity117
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress
import Rounds.Round194

namespace GoldbachATG.Rounds.Round195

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
open GoldbachATG.CoefficientProgression194
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.SharedLink
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round194

set_option maxRecDepth 100000

def chain195_real : List Nat := chain194_real ++ [194]
def forward195 : List Nat := forward194

theorem chain195_real_length : chain195_real.length = 195 := by native_decide
theorem forward195_length : forward195.length = 19 := by native_decide

def Z195_SingleLayerDissolution : Prop :=
  (∀ k, (∀ A, 0 < e148 0 k A) ↔ 0 < halfCount131 0 k) ∧
  (BaseHit179 → E148Matrix178) ∧
  (∀ k, 0 < halfCount131 0 k ↔
    ∃ q, q ≤ k + 1 ∧ 1 ≤ q ∧ gramAtom180 k q = 1) ∧
  Frontier195 ∧
  Pow3GapCertificates195 ∧
  Statement195 ∧ Statement194 ∧ Statement193 ∧
  (SingleLayerHit195 ↔ SingleLayerHit195)

theorem Z195_holds : Z195_SingleLayerDissolution := by
  exact ⟨precision_axis_exact195,
    hs_redundant195,
    halfCount_iff_gramAtom195,
    frontier195,
    pow3_gap_certificates195,
    statement195, statement194, statement193,
    Iff.rfl⟩

theorem round195_thm1 : Frontier195 := frontier195

theorem round195_thm2 :
    chain195_real.length = 195 /\
    forward195.length = 19 /\
    claims195.length = 233 /\ provedCount195 status195 = 182 /\
    frontierSize195 status195 = 51 /\ closureNum195 status195 = 78 /\
    history195.length = 190 /\
    provedCount195 status195 + frontierSize195 status195 = claims195.length := by
  exact ⟨chain195_real_length, forward195_length, by decide,
    progress195_proved, progress195_frontier, progress195_closure,
    progress195_history, progress195_partition⟩

def probe195 : List Bool :=
  [pow3_195 1, pow3_195 3, pow3_195 9, pow3_195 27, pow3_195 81,
   pow3_195 2, pow3_195 5, pow3_195 10, pow3_195 19, pow3_195 55]

theorem probe195_value :
    probe195 = [true, true, true, true, true,
      false, false, false, false, false] := by
  native_decide

def probe195b : List Nat :=
  [halfCount131 0 2, halfCount131 0 5, halfCount131 0 7]

theorem probe195b_value : probe195b = [1, 1, 2] := by
  native_decide

end GoldbachATG.Rounds.Round195
