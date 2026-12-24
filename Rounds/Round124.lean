/-
  Round124.lean — Deep Study 124 (Study #124, round file #112).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round attacks the object named
  by Study 123 (an effective upper bound / majorant on the least
  witness function) with core-Lean theorems on the TRUE counter:
  the general CRT uncovered class, unconditional divergence, and the
  unconditional lower bound on EVERY candidate majorant.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr124/fine_reading.md (6 web_search
  calls / 18 targeted queries; 9 full-text fetches, 8 BODY-level
  successes and 1 failure). All-English dr124/result.md; Chinese
  (1)-(7) summary; TWO output products. No new axioms, no
  Classical.choice, no sorry, no Mathlib.
-/
import GoldbachATG.Basic
import GoldbachATG.Progress
import GoldbachATG.CoreAttack112
import GoldbachATG.CrossDomain
import GoldbachATG.Ledge113
import GoldbachATG.Bridge113
import GoldbachATG.ReverseLedge114
import GoldbachATG.ExceptionBridge115
import GoldbachATG.ParitySplit116
import GoldbachATG.PrimeDensity117
import GoldbachATG.SievePlateau118
import GoldbachATG.ExactAccounting119
import GoldbachATG.ShiftCertificate120
import GoldbachATG.UnionCertificates121
import GoldbachATG.PrimeFamily122
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.MajorantCeiling124
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round124

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.CrossDomain
open GoldbachATG.Ledge113
open GoldbachATG.Bridge113
open GoldbachATG.ReverseLedge114
open GoldbachATG.ExceptionBridge115
open GoldbachATG.ParitySplit116
open GoldbachATG.PrimeDensity117
open GoldbachATG.SievePlateau118
open GoldbachATG.ExactAccounting119
open GoldbachATG.ShiftCertificate120
open GoldbachATG.UnionCertificates121
open GoldbachATG.PrimeFamily122
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.MajorantCeiling124
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain124_real : List Nat := List.range 124
theorem chain124_real_length : chain124_real.length = 124 := by decide
def forward124 : List Nat := List.range 19
theorem forward124_length : forward124.length = 19 := by decide

/- ---------- Z470-Z473 ---------- -/

def Z470_DiscreteGrowth : Prop :=
  (∀ z, 1 ≤ oddProd123 z) ∧
  (∀ z, z ≤ oddProd123 z) ∧
  (∀ z, 2 ≤ z → 2 * (2 * z + 1) ≤ oddProd123 z) ∧
  (∀ {a b}, a ≤ b → oddProd123 a ≤ oddProd123 b) ∧
  (∀ N0, N0 ≤ crtPoint123 N0 0) ∧
  (∀ z, crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) ∧
  (oddProd123 4 = 945 ∧ crtPoint123 4 0 = crtPoint123 3 0 * 9)

theorem Z470_holds : Z470_DiscreteGrowth := by
  refine ⟨oddProd_pos124, oddProd_ge_self124, oddProd_ge_twice124,
         @oddProd_mono124, crtPoint_covers124, crtPoint_ratio124, ?_⟩
  native_decide

def Z471_WitnessLemmas : Prop :=
  (∀ q, CoreAttack112.primeB q = true → q % 2 = 1 ∨ q = 2) ∧
  (∀ Z' N q, q ≤ Z' → q % 2 = 1 → CoreAttack112.primeB q = true →
      CoreAttack112.primeB (N - q) = true → 0 < m123 Z' N) ∧
  (∀ a b N, a ≤ b → m123 a N ≤ m123 b N) ∧
  (m123 7 (crtPoint123 3 0) = 0 ∧ m123 7 (crtPoint123 3 1) = 0)

theorem Z471_holds : Z471_WitnessLemmas := by
  refine ⟨primeB_odd_or_two124, m123_pos_of_witness124, m123_mono124, ?_⟩
  native_decide

def Z472_GeneralCrt : Prop :=
  (∀ z k, 2 ≤ z → m123 (2 * z + 1) (crtPoint123 z k) = 0) ∧
  (∀ z K, 2 ≤ z → K + 1 ≤ evenCount119 (crtPoint123 z K) -
      unionZCount123 z (crtPoint123 z K)) ∧
  (∀ z K, 2 ≤ z → 1 ≤ oddProd123 z →
      (∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0) →
      K + 1 ≤ coverCount123 z (crtPoint123 z K))

theorem Z472_holds : Z472_GeneralCrt := by
  exact ⟨crt_zero_all124, unconditional_divergence124,
         fun z K _ hz' h => crtCover_le_coverCount123 z K hz' h⟩

def Z473_MajorantCeiling : Prop :=
  (∀ (f : Nat -> Nat) N0 z, 2 ≤ z → N0 ≤ crtPoint123 z 0 →
      (∀ N, N0 ≤ N → N % 2 = 0 → ∃ q, q ≤ f N ∧
        CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true) →
      2 * z + 2 ≤ f (crtPoint123 z 0)) ∧
  (∀ N0 C,
      (∀ N, N0 ≤ N → N % 2 = 0 → ∃ q, q ≤ C ∧
        CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true)
      → False) ∧
  (∀ (f : Nat -> Nat) N0,
      (∀ N, N0 ≤ N → N % 2 = 0 → ∃ q, q ≤ f N ∧
        CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true) →
      ∀ C, ∃ X, C < f X) ∧
  Frontier124 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  claims124.length = 162 /\ provedCount124 status124 = 111 /\
  frontierSize124 status124 = 51 /\ closureNum124 status124 = 68 /\
  history124.length = 119

theorem Z473_holds : Z473_MajorantCeiling := by
  exact ⟨majorant_lower_bound124, no_constant_majorant124,
         majorant_unbounded124, frontier124_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         by decide, progress124_proved, progress124_frontier,
         progress124_closure, progress124_history⟩

/- ---------- Eight headline theorems ---------- -/

theorem round124_thm1 :
    (∀ z, z ≤ oddProd123 z) ∧
    (∀ z, 2 ≤ z → 2 * (2 * z + 1) ≤ oddProd123 z) ∧
    (∀ N0, N0 ≤ crtPoint123 N0 0) ∧
    (∀ z, crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) := by
  exact ⟨oddProd_ge_self124, oddProd_ge_twice124, crtPoint_covers124,
         crtPoint_ratio124⟩

theorem round124_thm2 :
    (∀ q, CoreAttack112.primeB q = true → q % 2 = 1 ∨ q = 2) ∧
    (∀ Z' N q, q ≤ Z' → q % 2 = 1 → CoreAttack112.primeB q = true →
        CoreAttack112.primeB (N - q) = true → 0 < m123 Z' N) ∧
    (∀ a b N, a ≤ b → m123 a N ≤ m123 b N) := by
  exact ⟨primeB_odd_or_two124, m123_pos_of_witness124, m123_mono124⟩

theorem round124_thm3 :
    (∀ z k, 2 ≤ z → m123 (2 * z + 1) (crtPoint123 z k) = 0) ∧
    (∀ z K, 2 ≤ z → K + 1 ≤ evenCount119 (crtPoint123 z K) -
        unionZCount123 z (crtPoint123 z K)) := by
  exact ⟨crt_zero_all124, unconditional_divergence124⟩

theorem round124_thm4 :
    (∀ (f : Nat -> Nat) N0 z, 2 ≤ z → N0 ≤ crtPoint123 z 0 →
        (∀ N, N0 ≤ N → N % 2 = 0 → ∃ q, q ≤ f N ∧
          CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true) →
        2 * z + 2 ≤ f (crtPoint123 z 0)) ∧
    (∀ (f : Nat -> Nat) N0 z, 2 ≤ z → N0 ≤ crtPoint123 z 0 →
        (∀ N, N0 ≤ N → N % 2 = 0 → ∃ q, q ≤ f N ∧
          CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true) →
        2 * z + 2 ≤ f (crtPoint123 z 0) ∧
          crtPoint123 (z + 1) 0 = crtPoint123 z 0 * (2 * (z + 1) + 1)) := by
  exact ⟨majorant_lower_bound124, majorant_discrete_rate124⟩

theorem round124_thm5 :
    (∀ N0 C,
        (∀ N, N0 ≤ N → N % 2 = 0 → ∃ q, q ≤ C ∧
          CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true)
        → False) ∧
    (∀ (f : Nat -> Nat) N0,
        (∀ N, N0 ≤ N → N % 2 = 0 → ∃ q, q ≤ f N ∧
          CoreAttack112.primeB q = true ∧ CoreAttack112.primeB (N - q) = true) →
        ∀ C, ∃ X, C < f X) := by
  exact ⟨no_constant_majorant124, majorant_unbounded124⟩

theorem round124_thm6 : Frontier124 := frontier124_compiles

theorem round124_thm7 : Z470_DiscreteGrowth ∧ Z471_WitnessLemmas ∧
    Z472_GeneralCrt ∧ Z473_MajorantCeiling := by
  exact ⟨Z470_holds, Z471_holds, Z472_holds, Z473_holds⟩

theorem round124_thm8 :
    chain124_real.length = 124 /\ forward124.length = 19 /\
    claims124.length = 162 /\ provedCount124 status124 = 111 /\
    frontierSize124 status124 = 51 /\ closureNum124 status124 = 68 /\
    history124.length = 119 /\
    provedCount124 status124 + frontierSize124 status124 = claims124.length := by
  exact ⟨chain124_real_length, forward124_length, by decide,
         progress124_proved, progress124_frontier, progress124_closure,
         progress124_history, progress124_partition⟩

/- ---------- Explicit mirrors ---------- -/
theorem round124_growth : Z470_DiscreteGrowth := Z470_holds
theorem round124_witness : Z471_WitnessLemmas := Z471_holds
theorem round124_crt : Z472_GeneralCrt := Z472_holds
theorem round124_majorant : Z473_MajorantCeiling := Z473_holds
theorem round124_frontier_compiles : Frontier124 := frontier124_compiles
theorem round124_Z470 : Z470_DiscreteGrowth := Z470_holds
theorem round124_Z471 : Z471_WitnessLemmas := Z471_holds
theorem round124_Z472 : Z472_GeneralCrt := Z472_holds
theorem round124_Z473 : Z473_MajorantCeiling := Z473_holds

end GoldbachATG.Rounds.Round124
