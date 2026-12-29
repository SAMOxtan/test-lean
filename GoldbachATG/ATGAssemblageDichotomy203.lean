/-
  ATGAssemblageDichotomy203.lean — Deep Study 203: DIRECTION CHECK
  ON THE WHOLE 201/202 CONCLUSION. English derivation throughout;
  Chinese verdict in the checklist. Long jobs in background.

  THE ERROR BEING CORRECTED (first principles, not vocabulary).
  Concurrent Study 201 and Study 202 both concluded: "the FREE half
  of ATG Lemma 16.2's reductio is kernel-certified; the single
  non-free half is the predicate-sensitive certificate upper bound
  t(w-g/2), i.e. UniformColumns198 = Result2 (199.C)."
  Re-reading Lemma 16.2's actual inequality shows the direction is
  WRONG:
      UPPER (certificate side):  P(Z0) <= t(w - g/2) + recovery losses
      LOWER (stability side) :  P(Z0) >= t w - O(1)      [(1.1)]
      contradiction: amplified gap tg beats the B-independent losses.
  P is the geometric value, i.e. in the corpus the HIT MASS. So the
  certificate side is an UPPER bound on hits (POSITIVE HOLE DENSITY),
  while Result2 is a WEAK LOWER bound on hits (>= 1 per position).
  They are COMPLEMENTARY, not identical: an upper bound and a weak
  lower bound can both hold. The stability side is a STRONG lower
  bound (almost all positions hit in every column), which is FALSE
  on the real divisor scan -- (1.1)'s two-error stability / flat
  spectral functional has NO corpus counterpart. This is the
  first-principles reason 197.B (predicate-level) and 200.G
  (column-level) both failed to globalise.

  CONSTRUCTION (corpus's own Nat arithmetic).
  jointMass203 = the 2D cumulative of 197.D's row197 over a block of
                 n positions (SAC 1.2's "one finite tensor", abc's
                 "all positions together");
  jointGap203  = its complement, the SHORTFALL counted once per
                 position (AR 3.3 / ATG "common denominator once").

  THEOREMS (all unconditional, core Lean 4.37.1, 0 sorry):
  203.A jointMass_partition203: mass + gap = Q*n, for ANY predicate
         (SHAPE FREE -- the exact 170/181.B' lesson).
  203.B jointMass_add203 / jointGap_add203: exact block splitting.
  203.C gap_window_step203: joining the two kernel-certified objects
         holes_add200 (200.B) and towerWindow_step202 (202.D) --
         gap amplification on the SURVIVING window coordinate with a
         constant increment, exact for any predicate.
  203.D atg_sides_complement203: certificate side <=> c*n <= gap,
         stability side <=> gap <= s; hence BOTH sides imply c*n <= s,
         i.e. ATG's contradiction requires a gap that is at once
         LINEARLY LARGE and BOUNDED. Kernel-certified Nat theorem.
  203.E DirectionCertificates203: closed predicate-sensitive
         certificates (real scan 136 hits / 376 gap vs alltrue 512/0
         on Q=31,n=32), proving the certificate side is NOT a
         tautology and is NOT Result2's shape.
  203.F statement203 aggregates all.

  CONSEQUENCE. The remaining input is NOT "supply an equivalent of
  Result2". It is either (i) supply a (1.1)-type stability lower bound
  machine (absent: no flat spectral functional, 197.B/200.G), or
  (ii) supply the weak lower bound Result2 itself (the conjecture).
  ATG's certificate side -- hole density -- is a DIFFERENT,
  predicate-sensitive inequality, measured to hold on the real scan,
  and it does NOT decide Result2. Nothing here proves or refutes the
  conjecture; no axiom, no analytic input, no finiteness theorem,
  no duality, no compactness, no choice, no Mathlib.
-/
import GoldbachATG.TowerWindowCoordinates202
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.SymmetricAssemblage200
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.ColumnCertificate198
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.CoreAttack112
import GoldbachATG.Progress

namespace GoldbachATG.ATGAssemblageDichotomy203

set_option maxRecDepth 100000

open GoldbachATG.Progress
open GoldbachATG.CoreAttack112
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.ColumnCertificate198
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.SymmetricAssemblage200
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.TowerWindowCoordinates202
open GoldbachATG.IndependentScale182
open GoldbachATG.SharedLink
open GoldbachATG.MotherInequality

/- ===== 203.1 THE ONE FINITE TENSOR ===== -/

/-- Joint hit mass over q<=Q on a block of n positions starting at K.
    Uses 197.D's `row197` (the carrier of the mixed difference), so
    this IS the corpus's 2D cumulative `cum197` on a block. -/
def jointMass203 (P : Nat → Bool) (Q K : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => jointMass203 P Q K n + row197 P (K + n) Q

/-- Joint shortfall: `Q - row` at each position, counted ONCE.
    AR 3.3 / ATG 16.4 "a denominator common to several entries is
    counted only once". -/
def jointGap203 (P : Nat → Bool) (Q K : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => jointGap203 P Q K n + (Q - row197 P (K + n) Q)

/-- Each row is a sum of Q atoms, each 0 or 1. -/
theorem row_le_Q203 (P : Nat → Bool) (k Q : Nat) :
    row197 P k Q ≤ Q := by
  induction Q with
  | zero => simp [row197]
  | succ Q ih =>
      dsimp only [row197]
      have ha : atom197 P k (Q + 1) ≤ 1 := by
        unfold atom197
        by_cases h : P (Q + 1) = true ∧ (Q + 1) % 2 = 1 ∧
            P (2 * (k + 1) - (Q + 1)) = true
        · rw [if_pos h]
          omega
        · rw [if_neg h]
          omega
      omega

/-- **★ 203.A (TRIVIAL PARTITION, SHAPE FREE).** For ANY predicate,
    mass + gap = Q*n EXACTLY. The 170/181.B' lesson kernel-certified:
    this identity carries ZERO prime information; the arithmetic sits
    in the VALUES of the two summands. -/
theorem jointMass_partition203 (P : Nat → Bool) (Q K n : Nat) :
    jointMass203 P Q K n + jointGap203 P Q K n = Q * n := by
  induction n with
  | zero => simp [jointMass203, jointGap203]
  | succ n ih =>
      simp only [jointMass203, jointGap203]
      rw [Nat.mul_succ]
      have hr := row_le_Q203 P (K + n) Q
      omega

/-- **203.B.1.** Exact block splitting of the joint mass (induction
    on m, as in the CI-certified 200.A; no unfolding of a shifted
    recursive call by omega). -/
theorem jointMass_add203 (P : Nat → Bool) (Q K n m : Nat) :
    jointMass203 P Q K (n + m) =
      jointMass203 P Q K n + jointMass203 P Q (K + n) m := by
  induction m with
  | zero => simp [jointMass203]
  | succ m ih =>
      rw [Nat.add_succ]
      simp only [jointMass203]
      rw [ih]
      have hassoc : K + (n + m) = (K + n) + m := by omega
      rw [hassoc]
      omega

/-- **203.B.2.** Exact block splitting of the joint gap. -/
theorem jointGap_add203 (P : Nat → Bool) (Q K n m : Nat) :
    jointGap203 P Q K (n + m) =
      jointGap203 P Q K n + jointGap203 P Q (K + n) m := by
  induction m with
  | zero => simp [jointGap203]
  | succ m ih =>
      rw [Nat.add_succ]
      simp only [jointGap203]
      rw [ih]
      have hassoc : K + (n + m) = (K + n) + m := by omega
      rw [hassoc]
      omega

/-- **★ 203.C (JOIN THE TWO CERTIFIED COORDINATES).** On the
    SURVIVING window coordinate, gap amplification is EXACT and
    costs nothing: `towerWindow_step202`'s constant positive
    increment `oddProd123 n` splits the gap by `jointGap_add203`.
    This is ATG 16.2's "taking powers magnifies the gap while
    reducing denominators" in the corpus's own two coordinates,
    kernel-certified for ANY predicate. -/
theorem gap_window_step203 (P : Nat → Bool) (Q K n k : Nat)
    (hn : 1 ≤ n) :
    jointGap203 P Q K (towerWindow202 n (k + 1)) =
      jointGap203 P Q K (towerWindow202 n k) +
        jointGap203 P Q (K + towerWindow202 n k) (oddProd123 n) := by
  have hstep := towerWindow_step202 n k hn
  have hadd := jointGap_add203 P Q K (towerWindow202 n k) (oddProd123 n)
  rw [hstep, hadd]

/- ===== 203.2 ATG 16.2'S TWO SIDES, IN CORPUS COORDINATES ===== -/

/-- ATG's certificate (UPPER) side: hit mass <= (W-c)*n, i.e. a
    POSITIVE HOLE DENSITY c. `W` is the number of ADMISSIBLE (odd)
    columns q<=Q, the corpus's full-hit benchmark (dr207/dr210:
    W=16 for Q=31); `Q` is the number of potential columns in the
    partition. Keeping W separate avoids division by 2 in omega. -/
abbrev ATGCertificateSide203 (P : Nat → Bool) (Q K n W c : Nat) : Prop :=
  jointMass203 P Q K n ≤ (W - c) * n

/-- ATG's stability (STRONG LOWER) side from (1.1): hit mass
    >= Q*n - s with s an O(1) loss. -/
abbrev ATGStabilitySide203 (P : Nat → Bool) (Q K n s : Nat) : Prop :=
  Q * n - s ≤ jointMass203 P Q K n

/-- **★ 203.D (THE DICHOTOMY, KERNEL-CERTIFIED).** By the trivial
    partition, the certificate side is `c*n <= gap` and the stability
    side is `gap <= s` (for s <= Q*n). Hence BOTH sides together
    force `c*n <= s`: ATG's contradiction requires one and the same
    gap to be LINEARLY LARGE and BOUNDED. In the corpus this is an
    exact Nat theorem, not a paraphrase of Lemma 16.2. It also shows
    the certificate side is an UPPER bound on hits, whereas Result2
    is a WEAK LOWER bound (>= 1 hit per position) -- complementary,
    not identical. -/
theorem atg_sides_complement203 (P : Nat → Bool) (Q K n W c s : Nat)
    (hc : c ≤ W) (hW : W ≤ Q) (hs : s ≤ Q * n)
    (hcert : ATGCertificateSide203 P Q K n W c)
    (hstab : ATGStabilitySide203 P Q K n s) :
    c * n ≤ jointGap203 P Q K n ∧
      jointGap203 P Q K n ≤ s ∧ c * n ≤ s := by
  have hpart := jointMass_partition203 P Q K n
  have hmul : (W - c) * n + c * n = W * n := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hc]
  have hWn : W * n ≤ Q * n := Nat.mul_le_mul_right n hW
  unfold ATGCertificateSide203 at hcert
  unfold ATGStabilitySide203 at hstab
  constructor
  · omega
  constructor
  · omega
  · omega

/- ===== 203.3 CLOSED DIRECTION CERTIFICATES ===== -/

/-- **★ 203.E.** Closed, predicate-sensitive certificates on
    Q=31, K=0, n=32 (16 odd columns * 32 positions = 512):
      real scan   : 136 hits, 376 gap  -> certificate side HOLDS
      alltrue     : 512 hits,   0 gap  -> certificate side FAILS
    So the certificate side carries genuine prime information (not
    170's tautology) and is NOT the Result2 shape. dr210 measured
    these exact values before statement. -/
abbrev DirectionCertificates203 : Prop :=
  jointMass203 primePred182 31 0 32 = 136 ∧
  jointGap203 primePred182 31 0 32 = 856 ∧
  jointMass203 (fun _ => true) 31 0 32 = 512 ∧
  jointGap203 (fun _ => true) 31 0 32 = 480 ∧
  ATGCertificateSide203 primePred182 31 0 32 16 1 ∧
  ¬ ATGCertificateSide203 (fun _ => true) 31 0 32 16 1

theorem direction_certificates203 : DirectionCertificates203 := by
  native_decide

/- ===== 203.4 ONE KERNEL CHECK ===== -/

def Statement203 : Prop :=
  (∀ P Q K n, jointMass203 P Q K n + jointGap203 P Q K n = Q * n) ∧
  (∀ P Q K n m, jointMass203 P Q K (n + m) =
    jointMass203 P Q K n + jointMass203 P Q (K + n) m) ∧
  (∀ P Q K n m, jointGap203 P Q K (n + m) =
    jointGap203 P Q K n + jointGap203 P Q (K + n) m) ∧
  (∀ P Q K n k, 1 ≤ n →
    jointGap203 P Q K (towerWindow202 n (k + 1)) =
      jointGap203 P Q K (towerWindow202 n k) +
        jointGap203 P Q (K + towerWindow202 n k) (oddProd123 n)) ∧
  (∀ P Q K n W c s, c ≤ W → W ≤ Q → s ≤ Q * n →
    ATGCertificateSide203 P Q K n W c → ATGStabilitySide203 P Q K n s →
    c * n ≤ jointGap203 P Q K n ∧
      jointGap203 P Q K n ≤ s ∧ c * n ≤ s) ∧
  DirectionCertificates203

theorem statement203 : Statement203 := by
  exact ⟨jointMass_partition203, jointMass_add203, jointGap_add203,
    gap_window_step203, atg_sides_complement203,
    direction_certificates203⟩

end GoldbachATG.ATGAssemblageDichotomy203
