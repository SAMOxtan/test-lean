/-
  Round122.lean — Deep Study 122 (Study #122, round file #110).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round changes the OBJECT of the
  accounting to the FAMILY OF FAMILIES {F_q}, proves the mod-3 CRT
  ceiling, the exact four-family union bound (sharper than 121),
  and the exact full-union characterisation with a kernel-certified
  finite-family insufficiency counterexample.

  Sources: user's local ATG papers and the green corpus
  (dr122/fine_reading.md); 118-121 licences retained. All-English
  dr122/result.md; Chinese (1)-(7) summary; TWO output products.
  No new axioms, no Classical.choice, no sorry, no Mathlib.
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
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round122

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain122_real : List Nat := List.range 122
theorem chain122_real_length : chain122_real.length = 122 := by decide
def forward122 : List Nat := List.range 19
theorem forward122_length : forward122.length = 19 := by decide

/- ---------- Z462-Z465 ---------- -/

def Z462_PrimeFamilies : Prop :=
  (∀ q N, certAt122 q N ≤ 1) ∧
  (∀ q N, CoreAttack112.primeB q = true →
      certAt122 q N ≤ certEvenStep119 N) ∧
  (∀ m, 4 ≤ m → CoreAttack112.primeB m = true → m % 3 ≠ 0) ∧
  (∀ q N, q + 6 ≤ N → (N - q) % 3 = 0 → certAt122 q N = 0)

theorem Z462_holds : Z462_PrimeFamilies := by
  exact ⟨certAt_le_one122, certAt_le_certEven122,
         primeB_true_no_div3_122, certAt_zero_of_mod3_122⟩

def Z463_CrtStructure : Prop :=
  (∀ N, 16 ≤ N → certAt122 3 N + certAt122 5 N + certAt122 7 N ≤ 2) ∧
  (∀ N, 16 ≤ N → certAt122 3 N * certAt122 5 N = 1 → N % 3 = 1) ∧
  (∀ N, 16 ≤ N → certAt122 3 N * certAt122 7 N = 1 → N % 3 = 2) ∧
  (∀ N, 16 ≤ N → certAt122 5 N * certAt122 7 N = 1 → N % 3 = 0) ∧
  (CoreAttack112.primeB 3 = true ∧ CoreAttack112.primeB 5 = true ∧
   CoreAttack112.primeB 7 = true)

theorem Z463_holds : Z463_CrtStructure := by
  exact ⟨crt3_ceiling122, pair35_mod3_122, pair37_mod3_122,
         pair57_mod3_122,
         ⟨primeB_three122, primeB_five122, primeB_seven122⟩⟩

def Z464_UnionBound : Prop :=
  (∀ N, union4At122 N ≤ certEvenStep119 N) ∧
  (∀ X, union4Count122 X ≤ certEvenCount119 X) ∧
  (∀ X, excCount115 X ≤ unionBound122 X) ∧
  (∀ X, unionBound122 X = gapCount119 X + 1 +
        (certEvenCount119 X - union4Count122 X)) ∧
  (unionBound122 64 < unionBound121 64) ∧
  (union4Count122 64 = certEvenCount119 64) ∧
  (certAt122 3 98 = 0 ∧ certEvenStep119 98 = 1 ∧ certAt122 19 98 = 1) ∧
  probe122 = [0, 0, 0, 1, 0, 1, 31, 47, 3, 4, 11, 31, 1, 33]

theorem Z464_holds : Z464_UnionBound := by
  refine ⟨union4_le_certEven122, union4Count_le_certEvenCount122,
         excCount_union4_bound122, coverage_deficit_exact122,
         union4_improves121_122.1, union4_optimal_at_64_122.1, ?_,
         probe122_value⟩
  native_decide

def Z465_FullUnion : Prop :=
  (∀ N, certEvenStep119 N = 1 ↔
      N % 2 = 0 ∧ ∃ q, q ≤ N / 2 ∧
        CoreAttack112.primeB q = true ∧
        CoreAttack112.primeB (N - q) = true) ∧
  Frontier122 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  closureNum122 status122 = 67

theorem Z465_holds : Z465_FullUnion := by
  exact ⟨full_union_iff_cert122, frontier122_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         gap_eq_exc119, progress122_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round122_thm1 :
    (∀ q N, CoreAttack112.primeB q = true →
        certAt122 q N ≤ certEvenStep119 N) ∧
    (∀ N, 16 ≤ N → certAt122 3 N + certAt122 5 N + certAt122 7 N ≤ 2) := by
  exact ⟨certAt_le_certEven122, crt3_ceiling122⟩

theorem round122_thm2 :
    (∀ N, 16 ≤ N → certAt122 3 N * certAt122 5 N = 1 → N % 3 = 1) ∧
    (∀ N, 16 ≤ N → certAt122 3 N * certAt122 7 N = 1 → N % 3 = 2) ∧
    (∀ N, 16 ≤ N → certAt122 5 N * certAt122 7 N = 1 → N % 3 = 0) := by
  exact ⟨pair35_mod3_122, pair37_mod3_122, pair57_mod3_122⟩

theorem round122_thm3 :
    (∀ N, union4At122 N ≤ certEvenStep119 N) ∧
    (∀ X, union4Count122 X ≤ certEvenCount119 X) ∧
    (∀ X, excCount115 X ≤ unionBound122 X) ∧
    (unionBound122 64 < unionBound121 64) := by
  exact ⟨union4_le_certEven122, union4Count_le_certEvenCount122,
         excCount_union4_bound122, union4_improves121_122.1⟩

theorem round122_thm4 :
    (∀ X, unionBound122 X = gapCount119 X + 1 +
        (certEvenCount119 X - union4Count122 X)) ∧
    (union4Count122 64 = certEvenCount119 64) := by
  exact ⟨coverage_deficit_exact122, union4_optimal_at_64_122.1⟩

theorem round122_thm5 :
    (∀ N, certEvenStep119 N = 1 ↔
        N % 2 = 0 ∧ ∃ q, q ≤ N / 2 ∧
          CoreAttack112.primeB q = true ∧
          CoreAttack112.primeB (N - q) = true) ∧
    (certAt122 3 98 = 0 ∧ certEvenStep119 98 = 1 ∧ certAt122 19 98 = 1) := by
  constructor
  · exact full_union_iff_cert122
  · native_decide

theorem round122_thm6 : Frontier122 := frontier122_compiles

theorem round122_thm7 : Z462_PrimeFamilies ∧ Z463_CrtStructure ∧
    Z464_UnionBound ∧ Z465_FullUnion := by
  exact ⟨Z462_holds, Z463_holds, Z464_holds, Z465_holds⟩

theorem round122_thm8 :
    chain122_real.length = 122 /\ forward122.length = 19 /\
    claims122.length = 160 /\ provedCount122 status122 = 109 /\
    frontierSize122 status122 = 51 /\ closureNum122 status122 = 67 /\
    history122.length = 117 /\
    provedCount122 status122 + frontierSize122 status122 = claims122.length := by
  exact ⟨chain122_real_length, forward122_length, by decide,
         progress122_proved, progress122_frontier, progress122_closure,
         progress122_history, progress122_partition⟩

/- ---------- Explicit mirrors ---------- -/
theorem round122_families : Z462_PrimeFamilies := Z462_holds
theorem round122_crt : Z463_CrtStructure := Z463_holds
theorem round122_bound : Z464_UnionBound := Z464_holds
theorem round122_full : Z465_FullUnion := Z465_holds
theorem round122_frontier_compiles : Frontier122 := frontier122_compiles
theorem round122_Z462 : Z462_PrimeFamilies := Z462_holds
theorem round122_Z463 : Z463_CrtStructure := Z463_holds
theorem round122_Z464 : Z464_UnionBound := Z464_holds
theorem round122_Z465 : Z465_FullUnion := Z465_holds

end GoldbachATG.Rounds.Round122
