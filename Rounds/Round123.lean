/-
  Round123.lean — Deep Study 123 (Study #123, round file #111).

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation OF THE TARGET. The round attacks Study 122's (7)
  bottleneck with core-Lean theorems on the TRUE counter: Bonferroni
  truncation, family conservation, CRT primorial construction, and a
  PROVED quantitative method ceiling.

  Sources: user's local ATG papers, the green corpus, and the
  methodology-only full texts of dr123/fine_reading.md (6 web_search
  calls / 18 targeted queries; 8 full-text fetches, 6 successes and
  2 failures, all BODY-level). All-English dr123/result.md; Chinese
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
import GoldbachATG.SharedLink
import GoldbachATG.MotherInequality

namespace GoldbachATG.Rounds.Round123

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
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

set_option maxRecDepth 100000

def chain123_real : List Nat := List.range 123
theorem chain123_real_length : chain123_real.length = 123 := by decide
def forward123 : List Nat := List.range 19
theorem forward123_length : forward123.length = 19 := by decide

/- ---------- Z466-Z469 ---------- -/

def Z466_Truncation : Prop :=
  (∀ n r, n < r → choose123 n r = 0) ∧
  (∀ k t, 1 ≤ k → k ≤ 2 * t → bonf123 k t = 0) ∧
  (∀ t, bonf123 0 t = 1) ∧
  (∀ z N t, coverZ123 z N ≤ bonf123 (m123 z N) t) ∧
  (bonf123 5 1 = 6 ∧ bonf123 5 3 = 0)

theorem Z466_holds : Z466_Truncation := by
  refine ⟨choose_eq_zero_of_lt123, bonf_eventual_zero123,
         bonf_zero123, bonf_point123, ?_⟩
  native_decide

def Z467_Conservation : Prop :=
  (∀ z X, unionZCount123 z X + coverCount123 z X = evenCount119 X) ∧
  (∀ z t X, coverCount123 z X ≤ bonfCount123 z t X) ∧
  (∀ z X, excCount115 X ≤ evenCount119 X - unionZCount123 z X + 1) ∧
  (∀ z t X, (∀ N, N ≤ X → m123 z N ≤ 2 * t) →
      bonfCount123 z t X = coverCount123 z X) ∧
  (∀ z N, N % 2 = 0 → unionZ123 z N ≤ certEvenStep119 N)

theorem Z467_holds : Z467_Conservation := by
  exact ⟨cover_exact123, cover_le_bonf123, excCount_family_bound123,
         full_level_exact123, unionZ_le_cert123⟩

def Z468_CrtConstruction : Prop :=
  (∀ n q, q ≤ 2 * n + 1 → q % 2 = 1 → ∃ c, oddProd123 n = q * c) ∧
  (∀ q c k, 3 ≤ q → 1 ≤ k → 2 ≤ c * k →
      CoreAttack112.primeB (q * (2 * c * k) - q) = false) ∧
  (∀ z k, crtPoint123 z (k + 1) = crtPoint123 z k + 2 * oddProd123 z) ∧
  (∀ z k, evenStep119 (crtPoint123 z k) = 1) ∧
  (∀ z K, (∀ k, k < K → m123 z (crtPoint123 z k) = 0) →
      zeroHits123 z K = K) ∧
  (oddProd123 2 = 15 ∧ oddProd123 3 = 105 ∧ crtPoint123 3 0 = 210)

theorem Z468_holds : Z468_CrtConstruction := by
  refine ⟨oddProd_factor123, crt_composite123, crtPoint_step123,
         crtPoint_even123, zeroHits_exact123, ?_⟩
  native_decide

def Z469_MethodCeiling : Prop :=
  (∀ z K, 1 ≤ oddProd123 z →
      (∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0) →
      K + 1 ≤ coverCount123 z (crtPoint123 z K)) ∧
  (∀ z K, 1 ≤ oddProd123 z →
      (∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0) →
      K + 1 ≤ evenCount119 (crtPoint123 z K) -
        unionZCount123 z (crtPoint123 z K)) ∧
  (∀ z C, 1 ≤ oddProd123 z →
      (∀ K, ∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0) →
      (∀ X, evenCount119 X - unionZCount123 z X ≤ C) → False) ∧
  Frontier123 ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0) ∧
  closureNum123 status123 = 68

theorem Z469_holds : Z469_MethodCeiling := by
  exact ⟨crtCover_le_coverCount123, family_bound_diverges123,
         finite_family_necessity123, frontier123_compiles,
         result2_iff_certFull119, result2_iff_gap_plateau119,
         progress123_closure⟩

/- ---------- Eight headline theorems ---------- -/

theorem round123_thm1 :
    (∀ n r, n < r → choose123 n r = 0) ∧
    (∀ k t, 1 ≤ k → k ≤ 2 * t → bonf123 k t = 0) ∧
    (bonf123 5 1 = 6 ∧ bonf123 5 3 = 0) := by
  exact ⟨choose_eq_zero_of_lt123, bonf_eventual_zero123,
         by native_decide⟩

theorem round123_thm2 :
    (∀ z N t, coverZ123 z N ≤ bonf123 (m123 z N) t) ∧
    (∀ z X, unionZCount123 z X + coverCount123 z X = evenCount119 X) ∧
    (∀ z t X, coverCount123 z X ≤ bonfCount123 z t X) ∧
    (∀ z X, excCount115 X ≤ evenCount119 X - unionZCount123 z X + 1) := by
  exact ⟨bonf_point123, cover_exact123, cover_le_bonf123,
         excCount_family_bound123⟩

theorem round123_thm3 :
    (∀ z t X, (∀ N, N ≤ X → m123 z N ≤ 2 * t) →
        bonfCount123 z t X = coverCount123 z X) ∧
    (∀ z N, N % 2 = 0 → unionZ123 z N ≤ certEvenStep119 N) := by
  exact ⟨full_level_exact123, unionZ_le_cert123⟩

theorem round123_thm4 :
    (∀ n q, q ≤ 2 * n + 1 → q % 2 = 1 → ∃ c, oddProd123 n = q * c) ∧
    (∀ q c k, 3 ≤ q → 1 ≤ k → 2 ≤ c * k →
        CoreAttack112.primeB (q * (2 * c * k) - q) = false) := by
  exact ⟨oddProd_factor123, crt_composite123⟩

theorem round123_thm5 :
    (∀ z K, 1 ≤ oddProd123 z →
        (∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0) →
        K + 1 ≤ coverCount123 z (crtPoint123 z K)) ∧
    (∀ z K, 1 ≤ oddProd123 z →
        (∀ k, k ≤ K → m123 z (crtPoint123 z k) = 0) →
        K + 1 ≤ evenCount119 (crtPoint123 z K) -
          unionZCount123 z (crtPoint123 z K)) := by
  exact ⟨crtCover_le_coverCount123, family_bound_diverges123⟩

theorem round123_thm6 : Frontier123 := frontier123_compiles

theorem round123_thm7 : Z466_Truncation ∧ Z467_Conservation ∧
    Z468_CrtConstruction ∧ Z469_MethodCeiling := by
  exact ⟨Z466_holds, Z467_holds, Z468_holds, Z469_holds⟩

theorem round123_thm8 :
    chain123_real.length = 123 /\ forward123.length = 19 /\
    claims123.length = 161 /\ provedCount123 status123 = 110 /\
    frontierSize123 status123 = 51 /\ closureNum123 status123 = 68 /\
    history123.length = 118 /\
    provedCount123 status123 + frontierSize123 status123 = claims123.length := by
  exact ⟨chain123_real_length, forward123_length, by decide,
         progress123_proved, progress123_frontier, progress123_closure,
         progress123_history, progress123_partition⟩

/- ---------- Explicit mirrors ---------- -/
theorem round123_truncation : Z466_Truncation := Z466_holds
theorem round123_conservation : Z467_Conservation := Z467_holds
theorem round123_crt : Z468_CrtConstruction := Z468_holds
theorem round123_ceiling : Z469_MethodCeiling := Z469_holds
theorem round123_frontier_compiles : Frontier123 := frontier123_compiles
theorem round123_Z466 : Z466_Truncation := Z466_holds
theorem round123_Z467 : Z467_Conservation := Z467_holds
theorem round123_Z468 : Z468_CrtConstruction := Z468_holds
theorem round123_Z469 : Z469_MethodCeiling := Z469_holds

end GoldbachATG.Rounds.Round123
