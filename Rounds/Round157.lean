/-
  Round157.lean — Deep Study 157 ledger and kernel certificates.

  NO new method name, NO new interface theorem about the conjecture,
  NO new shadow model, NO new target Iff about Result2, NO new
  certificate family, NO new bound ON THE TARGET. Records the
  UNIVERSAL GAUGE ALGEBRA over arbitrary decidable atom functions,
  the representation theorem (the corpus is one instance), the exact
  identification of the frontier with boundedness of the failure
  set, and the conservativity / separation theorem (finite demands
  do not close the system). chi FLAT at 73
  (100*144/195 = 73 Nat division); reported FLAT.
-/
import GoldbachATG.UniversalGauge157
import GoldbachATG.GaugeConservation156
import GoldbachATG.ResidueDecomposition155
import GoldbachATG.TwoAxisExchange154
import GoldbachATG.Renormalization153
import GoldbachATG.ModulusAxis152
import GoldbachATG.NoCounterexample151
import GoldbachATG.LossExcessDichotomy150
import GoldbachATG.Result2Unwinding149
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.RankContraction131
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality
import Rounds.Round156

namespace GoldbachATG.Rounds.Round157

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ExactAccounting119
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.ReflectionDuality130
open GoldbachATG.RankContraction131
open GoldbachATG.ExcursionInjection144
open GoldbachATG.APFibre136
open GoldbachATG.CorrelationHierarchy137
open GoldbachATG.ChainLengthRenewal147
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.Result2Unwinding149
open GoldbachATG.LossExcessDichotomy150
open GoldbachATG.NoCounterexample151
open GoldbachATG.ModulusAxis152
open GoldbachATG.Renormalization153
open GoldbachATG.TwoAxisExchange154
open GoldbachATG.ResidueDecomposition155
open GoldbachATG.GaugeConservation156
open GoldbachATG.UniversalGauge157
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality
open GoldbachATG.Rounds.Round156

set_option maxRecDepth 100000

def chain157_real : List Nat := List.range 157
theorem chain157_real_length : chain157_real.length = 157 := by decide
def forward157 : List Nat := List.range 19
theorem forward157_length : forward157.length = 19 := by decide

/- ---------- Z606-Z609 ---------- -/

def Z606_UniversalGaugeAlgebra : Prop :=
  (∀ P k d, genHit157 P k d + genMiss157 P k d = d) ∧
  (∀ P k d, genMiss157 P k d = 0 ↔
    ∀ j, j < d → P (k + j) = true) ∧
  (∀ P k d e, genMiss157 P k (d + e) =
    genMiss157 P k d + genMiss157 P (k + d) e) ∧
  (∀ P k R d, genSparse157 P k R d + genMissSparse157 P k R d = d) ∧
  (∀ P k R d i, genBlock157 P k R d i = genHit157 P (k + R * d) i) ∧
  (∀ P k R d i, genMissBlock157 P k R d i = genMiss157 P (k + R * d) i) ∧
  (∀ P k R d i, genFibre157 P k R d i + genMissFibre157 P k R d i = i * d) ∧
  (∀ P k R d, genFibre157 P k R d R = genHit157 P k (R * d)) ∧
  (∀ P k R d, genMissFibre157 P k R d R = genMiss157 P k (R * d)) ∧
  (∀ P R K d s, 1 ≤ R → genMiss157 P K (R * d + s) =
    genMissSparse157 P K R d + genMissFibre157 P (K + 1) R d (R - 1) +
    genMiss157 P (K + R * d) s) ∧
  (∀ P K R d s, genMiss157 P K (R * d) ≤ genMiss157 P K (R * d + s))

theorem Z606_holds : Z606_UniversalGaugeAlgebra := by
  exact ⟨gen_hit_miss157, gen_miss_zero_iff157, gen_miss_add157,
         gen_sparse_miss157, gen_block_eq_window157,
         gen_missBlock_eq_window157, gen_fibre_duality157,
         gen_fibre_decomp157, gen_miss_fibre_decomp157,
         gen_gauge_deficit157, gen_miss_mono157⟩

def Z607_RepresentationAndFrontierGauge : Prop :=
  (∀ z K k d, genHit157 (corpusAtom157 z K) k d =
    hitWindow150 z (K + k) d) ∧
  (∀ z K k d, genMiss157 (corpusAtom157 z K) k d =
    missWindow156 z (K + k) d) ∧
  (∀ z K k R d, genSparse157 (corpusAtom157 z K) k R d =
    sparseHitWindow154 z (K + k) R d) ∧
  (∀ z K k R d, genMissSparse157 (corpusAtom157 z K) k R d =
    missSparse156 z (K + k) R d) ∧
  (∀ z K k R d i, genFibre157 (corpusAtom157 z K) k R d i =
    fibreSum155 z (K + k) R d i) ∧
  (∀ z K k R d i, genMissFibre157 (corpusAtom157 z K) k R d i =
    missFibreSum156 z (K + k) R d i) ∧
  (∀ z k d, genMiss157 (corpusAtom157 z k) 0 d = missWindow156 z k d) ∧
  (∀ P, genFrontier157 P ↔ ∃ B, ∀ j, B ≤ j → P j = true) ∧
  (∀ z, eventualHalfCount150 z ↔
    ∃ B, ∀ j, B ≤ j → corpusAtom157 z 0 j = true) ∧
  (∀ z, genFrontier157 (corpusAtom157 z 0) ↔ eventualHalfCount150 z) ∧
  Frontier157 ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem Z607_holds : Z607_RepresentationAndFrontierGauge := by
  exact ⟨genHit_corpus157, genMiss_corpus157, genSparse_corpus157,
         genMissSparse_corpus157, genFibre_corpus157,
         genMissFibre_corpus157, corpus_gauge_is_universal157,
         gen_frontier_iff_bounded157, corpus_frontier_bounded157,
         corpus_gauge_frontier157, frontier157_compiles,
         gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

def Z608_ConservativityAndDegeneracy : Prop :=
  (∀ P B k d, allTrueUntil157 P B → k + d ≤ B → genMiss157 P k d = 0) ∧
  (∀ B, ∃ P : Nat → Bool, allTrueUntil157 P B ∧
    ¬ genFrontier157 P ∧
    (∀ k d, k + d ≤ B → genMiss157 P k d = 0)) ∧
  (∃ P : Nat → Bool, allTrueUntil157 P 100 ∧ genFrontier157 P) ∧
  (∃ P : Nat → Bool, allTrueUntil157 P 100 ∧ ¬ genFrontier157 P) ∧
  (∃ P : Nat → Bool, genFrontier157 P) ∧
  (∃ P : Nat → Bool, ¬ genFrontier157 P) ∧
  (∀ P k W R d s, 1 ≤ R → W = R * d + s →
    (∀ j, j < W → P (k + j) = true) →
    genMiss157 P k W = 0 ∧
    genHit157 P k W = W ∧
    genHit157 P k (R * d) = R * d ∧
    genSparse157 P k R d = d ∧
    genFibre157 P (k + 1) R d (R - 1) = (R - 1) * d ∧
    W = d + (R - 1) * d + s) ∧
  ((∃ P : Nat → Bool, allTrueUntil157 P 100 ∧ genFrontier157 P) ∧
   (∃ P : Nat → Bool, allTrueUntil157 P 100 ∧ ¬ genFrontier157 P) ∧
   (∀ B, ∃ P : Nat → Bool, allTrueUntil157 P B ∧
     ¬ genFrontier157 P ∧
     (∀ k d, k + d ≤ B → genMiss157 P k d = 0)) ∧
   (∃ P : Nat → Bool, genFrontier157 P) ∧
   (∃ P : Nat → Bool, ¬ genFrontier157 P)) ∧
  (∀ z m, 3 ^ m ≤ scaleProd153 z m ∧
    scaleProd153 z m < scaleProd153 z (m + 1)) ∧
  (∀ z m, eventualHalfCount150 z → eventualHalfCount150 (z + m))

theorem Z608_holds : Z608_ConservativityAndDegeneracy := by
  exact ⟨gen_finite_vanishing157, finite_demands_insufficient157,
         (gen_conservativity157).1, (gen_conservativity157).2.1,
         (gen_conservativity157).2.2.2.1,
         (gen_conservativity157).2.2.2.2,
         gen_dense_degeneracy157, gen_conservativity157,
         (fun z m => ⟨scaleProd_ge_pow153 z m, scaleProd_strict153 z m⟩),
         eventual_upward153⟩

def Z609_NewWitnessCertificates : Prop :=
  (genHit157 P5_157 0 3 = 3) ∧
  (genHit157 P5_157 0 7 = 5) ∧
  (genMiss157 P5_157 0 7 = 2) ∧
  (genMiss157 P5_157 5 1 = 1) ∧
  (genMiss157 P5_157 0 0 = 0) ∧
  (genSparse157 P5_157 0 3 2 = 2) ∧
  (genMissSparse157 P5_157 0 3 2 = 0) ∧
  (genBlock157 P5_157 0 3 1 3 = 2) ∧
  (genFibre157 P5_157 0 3 2 3 = 5) ∧
  (genMissFibre157 P5_157 0 3 2 3 = 1) ∧
  (genFibre157 P5_157 0 7 1 7 = 5) ∧
  (genMissFibre157 P5_157 1 7 1 6 = 2) ∧
  (genMiss157 P5_157 0 25 = 20) ∧
  (genHit157 (corpusAtom157 2 6) 0 7 = hitWindow150 2 6 7) ∧
  (genMiss157 (corpusAtom157 2 6) 0 7 = missWindow156 2 6 7) ∧
  (genSparse157 (corpusAtom157 2 6) 0 7 1 =
    sparseHitWindow154 2 6 7 1) ∧
  (genFibre157 (corpusAtom157 2 6) 0 7 1 7 =
    fibreSum155 2 6 7 1 7) ∧
  (hitWindow150 2 6 7 = 7) ∧
  (missWindow156 2 6 7 = 0) ∧
  (certWin149 2 0 1 = 2) ∧
  (halfCount131 2 6 = 19) ∧ (halfCount131 3 0 = 19) ∧
  (scaleProd153 2 1 = 7) ∧ (scaleProd153 2 2 = 63) ∧
  (twoPow148 7 = 128) ∧
  (genHit157 P5_157 0 7 + genMiss157 P5_157 0 7 = 7) ∧
  (genFibre157 P5_157 0 3 2 3 + genMissFibre157 P5_157 0 3 2 3 = 6) ∧
  (probe157 = [5, 2, 1, 2, 2, 5, 1, 20, 7, 2, 63, 128])

theorem Z609_holds : Z609_NewWitnessCertificates := by
  unfold Z609_NewWitnessCertificates
  native_decide

/- ---------- Named round theorems ---------- -/

theorem round157_thm1 : Frontier157 := frontier157_compiles

theorem round157_thm2 : Z606_UniversalGaugeAlgebra := Z606_holds

theorem round157_thm3 : Z607_RepresentationAndFrontierGauge := Z607_holds

theorem round157_thm4 : Z608_ConservativityAndDegeneracy := Z608_holds

theorem round157_thm5 : Z609_NewWitnessCertificates := Z609_holds

theorem round157_thm6 :
    chain156_real.length = 156 /\ forward156.length = 19 /\
    chain157_real.length = 157 /\ forward157.length = 19 /\
    claims157.length = 195 /\ provedCount157 status157 = 144 /\
    frontierSize157 status157 = 51 /\ closureNum157 status157 = 73 /\
    history157.length = 152 /\
    provedCount157 status157 + frontierSize157 status157 = claims157.length := by
  exact ⟨chain156_real_length, forward156_length,
         chain157_real_length, forward157_length, by decide,
         progress157_proved, progress157_frontier, progress157_closure,
         progress157_history, progress157_partition⟩

theorem round157_thm7 :
    (∀ N, gapCount119 N = excCount115 N + 1) ∧
    (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
    (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) := by
  exact ⟨gap_eq_exc119, result2_iff_certFull119,
         result2_iff_gap_plateau119⟩

theorem round157_thm8 :
    closureNum156 status156 = closureNum157 status157 ∧
    frontierSize156 status156 = frontierSize157 status157 := by
  exact ⟨progress157_chi_flat, progress157_flat_frontier⟩

theorem round157_universal : Z606_UniversalGaugeAlgebra := Z606_holds
theorem round157_representation : Z607_RepresentationAndFrontierGauge := Z607_holds
theorem round157_conservativity : Z608_ConservativityAndDegeneracy := Z608_holds
theorem round157_certificates : Z609_NewWitnessCertificates := Z609_holds

end GoldbachATG.Rounds.Round157
