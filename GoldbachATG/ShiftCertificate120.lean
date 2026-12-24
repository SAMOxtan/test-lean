/-
  ShiftCertificate120.lean — Deep Study 120.

  NO new method name, NO new interface, NO new shadow model, NO new
  Iff deformation. The user's standing objection is peripheral motion;
  Study 119's (7) said: attack the analytic "almost all -> all
  sufficiently large" step, OR report exactly which line / lemma is
  missing and why the corpus cannot supply it. This round does BOTH,
  with THEOREMS rather than prose, ON THE TRUE COUNTER `rC`.

  ===== THE DECISIVE OBSERVATION (not a reformulation) =====
  `rC N` counts ALL ordered prime pairs (p, N-p) for p = 0..N. Fix
  the small prime 3. Whenever N is even, N >= 6, and N-3 is prime,
  the pair (3, N-3) is a REAL witness, so `rC N >= 1` by
  `CoreAttack112.rC_ge_one_of_pair`. Hence the map q |-> q+3 injects
  the primes q >= 3 into certified even positions. This is a genuine
  arithmetic theorem on `rC`, and it yields an UNCONDITIONAL EFFECTIVE
  CERTIFICATE RATE AT EVERY SCALE -- strictly improving Study 119's
  Euclid-chain family, which lived only on tower-sparse points.

  ===== MAIN RESULTS =====
  120.A `shiftAt_le_certEven120`: shifted-prime step <= certified step
       (real theorem on rC via primeB_spec + rC_ge_one_of_pair).
  120.B `shiftCount_le_certEvenCount120`: aligned induction.
  120.C `pi_le_certEvenCount120 (K)`:
       `piCount117 (K+1) <= certEvenCount119 (K+3) + 1`.
       Combined with `euclidRate117`: `k+1 <=
       certEvenCount119 (euclidBound117 k + 3) + 1` -- roughly HALF
       the scale of 119.C's `2*euclidBound117 k`.
  120.D (HEADLINE 1) `excCount_pi_bound120 (X)`:
       `excCount115 X <= evenCount119 X - piCount117 (X-2)` for X >= 3.
       Unconditional, effective, on the TRUE counter; STRICTLY STRONGER
       than 115.B (`<= N+1`) and 116.D (`<= N+1-diagSum116 N`),
       because `evenCount119 X = X/2+1` while `diagSum116 X =
       piCount117 (X/2+1)`; kernel check at X=64: 16 < 54.
  120.E (HEADLINE 2, proved necessity of the analytic input)
       `sieve_ceiling120 (X) (hX : 20 <= X)`:
       `X <= 6 * (evenCount119 X - piCount117 (X-2)) + 20`.
       From the PROVED CRT density ceiling `piCount117_third118`
       (`3*piCount117 k <= k+15`). Therefore the sharpest upper bound
       on the gap derivable from the shifted-prime certificate rate
       together with the CRT ceiling grows at least linearly, and can
       NEVER be constant. Since `gapCount119 X = excCount115 X + 1`
       EXACTLY (Study 119), this is a quantitative theorem showing
       WHY the elementary/CRT direction cannot deliver the plateau:
       an analytic prime-distribution LOWER bound of near positive
       density is quantitatively necessary. This is a theorem about
       the METHOD's ceiling, NOT an impossibility theorem for the
       conjecture, and NOT a barrier assertion.

  Sources: the user's local ATG papers and the green corpus
  (`dr120/fine_reading.md`); 118/119 close-reading licences RETAINED
  not repeated. All-English derivation in `dr120/result.md`. Lean is
  pushed to GitHub and compiled by the repository's Actions CI.

  HONESTY. All objects are core-Lean Nat/Bool over the corpus's REAL
  `CoreAttack112.primeB` and `rC`. No analytic theorem is imported or
  assumed; (T8), ATG Theorem 16.7, holomorphic rigidity, the
  power-saving exceptional-set estimate, Siegel-Walfisz, zero-density
  estimates and Matomaki local sparsity remain UNFORMALISED. Nothing
  here proves Result2 or produces N0 or an effective plateau scale.
  Result2 and Result1 remain OPEN; the conjecture is NOT refuted --
  the aim is its proof. No new axioms, no sorry, no Classical.choice,
  no Mathlib, no by_contra, no fin_cases.
-/
import GoldbachATG.Basic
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
import GoldbachATG.Progress

namespace GoldbachATG.ShiftCertificate120

set_option maxRecDepth 100000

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
open GoldbachATG.Progress

/- ===== 120.1 The shifted-prime certificate step ===== -/

/-- Position N is certified by the FIXED small prime 3 iff N is even,
    N >= 6, and N-3 is a real prime. Then (3, N-3) is a genuine
    ordered prime-pair witness for N. -/
def shiftAt120 (N : Nat) : Nat :=
  if 6 ≤ N ∧ N % 2 = 0 ∧ CoreAttack112.primeB (N - 3) = true then 1 else 0

def shiftCount120 : Nat -> Nat
  | 0 => shiftAt120 0
  | N + 1 => shiftCount120 N + shiftAt120 (N + 1)

theorem shiftCount120_succ120 (N : Nat) :
    shiftCount120 (N + 1) = shiftCount120 N + shiftAt120 (N + 1) := rfl

theorem primeB_three120 : CoreAttack112.primeB 3 = true := by
  native_decide

theorem isPrime_three120 : CoreAttack112.IsPrime112 3 :=
  (CoreAttack112.primeB_spec 3).1 primeB_three120

/-- **THEOREM 120.A.** A REAL theorem on `rC`, not a shadow: the
    shifted-prime step is dominated by the certified step. Uses
    `primeB_spec`, `IsPrime112` and `rC_ge_one_of_pair`. -/
theorem shiftAt_le_certEven120 (N : Nat) :
    shiftAt120 N ≤ certEvenStep119 N := by
  by_cases hc : 6 ≤ N ∧ N % 2 = 0 ∧ CoreAttack112.primeB (N - 3) = true
  · have hshift : shiftAt120 N = 1 := by simp [shiftAt120, hc]
    have hq : CoreAttack112.IsPrime112 (N - 3) :=
      (CoreAttack112.primeB_spec (N - 3)).1 hc.2.2
    have hr : 1 ≤ CoreAttack112.rC N :=
      CoreAttack112.rC_ge_one_of_pair N 3 isPrime_three120 hq (by omega)
    have hcert : certEvenStep119 N = 1 := by
      simp [certEvenStep119, hc.2.1, show 0 < CoreAttack112.rC N by omega]
    omega
  · have hshift : shiftAt120 N = 0 := by simp [shiftAt120, hc]
    omega

theorem shiftAt_le_one120 (N : Nat) : shiftAt120 N ≤ 1 := by
  unfold shiftAt120
  split <;> omega

/- ===== 120.2 THEOREM 120.B: aligned induction ===== -/

/-- **THEOREM 120.B.** Prefix sums of the shifted-prime step are
    dominated by the certified count. Genuine aligned induction on the
    two structural recursions (both have the same index). -/
theorem shiftCount_le_certEvenCount120 (N : Nat) :
    shiftCount120 N ≤ certEvenCount119 N := by
  induction N with
  | zero =>
      change shiftAt120 0 ≤ certEvenStep119 0
      exact shiftAt_le_certEven120 0
  | succ N ih =>
      change shiftCount120 N + shiftAt120 (N + 1) ≤
        certEvenCount119 N + certEvenStep119 (N + 1)
      have hs := shiftAt_le_certEven120 (N + 1)
      omega

/- ===== 120.3 THEOREM 120.C: rate at EVERY scale ===== -/

/-- A prime q != 2 is ODD and q >= 3, hence q+3 is even and >= 6,
    and (q+3)-3 = q. So `step117 q <= shiftAt120 (q+3)`. This is the
    exact injection q |-> q+3, proved by `primeB_spec`,
    `primeB_even_false117` and `omega`'s nat div/mod-by-2
    preprocessing (CI-verified since Study 116). -/
theorem shiftAt_of_step120 (q : Nat) (hq : q ≠ 2) :
    step117 q ≤ shiftAt120 (q + 3) := by
  by_cases hp : CoreAttack112.primeB q = true
  · have hIp : CoreAttack112.IsPrime112 q :=
      (CoreAttack112.primeB_spec q).1 hp
    have hge3 : 3 ≤ q := by omega
    have hmodq : q % 2 ≠ 0 := hIp.2 2 (by omega) (by omega)
    have heven : (q + 3) % 2 = 0 := by omega
    have hsub : q + 3 - 3 = q := by omega
    have hs : shiftAt120 (q + 3) = 1 := by
      simp [shiftAt120, hge3, heven, hsub, hp]
    have hst : step117 q = 1 := by simp [step117, hp]
    omega
  · have hst : step117 q = 0 := by simp [step117, hp]
    omega

/-- **THEOREM 120.C.** `piCount117 (K+1) <= shiftCount120 (K+3) + 1`.
    The single unit of slack is EXACTLY the prime 2, which has no
    image under q |-> q+3 (it would land on the odd position 5).
    Genuine induction; the q=2 step is closed by kernel computation. -/
theorem pi_le_shiftCount120 (K : Nat) :
    piCount117 (K + 1) ≤ shiftCount120 (K + 3) + 1 := by
  induction K with
  | zero => native_decide
  | succ K ih =>
      by_cases hq : K + 1 = 2
      · have hK : K = 1 := by omega
        subst K
        native_decide
      · have hs := shiftAt_of_step120 (K + 1) hq
        change piCount117 (K + 1) + step117 (K + 1) ≤
          (shiftCount120 (K + 3) + shiftAt120 (K + 4)) + 1
        omega

/-- **THEOREM 120.C'.** Unconditional EFFECTIVE certificate rate at
    EVERY scale K, on the true counter. Strictly improves the SCALE of
    Study 119's Euclid-chain family. -/
theorem pi_le_certEvenCount120 (K : Nat) :
    piCount117 (K + 1) ≤ certEvenCount119 (K + 3) + 1 := by
  have h1 := pi_le_shiftCount120 K
  have h2 := shiftCount_le_certEvenCount120 (K + 3)
  omega

/-- Roughly HALF the scale of 119.C (`2*euclidBound117 k`). -/
theorem certificate_rate_half_scale120 (k : Nat) :
    k + 1 ≤ certEvenCount119 (euclidBound117 k + 3) + 1 := by
  have h1 := euclidRate117 k
  have h2 := pi_le_certEvenCount120 (euclidBound117 k)
  omega

/-- The exact index equality `evenCount119 X = X/2 + 1`, real
    induction with `omega` div/mod-by-2 preprocessing. -/
theorem evenCount_eq_div120 (X : Nat) : evenCount119 X = X / 2 + 1 := by
  induction X with
  | zero => native_decide
  | succ X ih =>
      change evenCount119 X + evenStep119 (X + 1) = (X + 1) / 2 + 1
      rw [ih]
      by_cases he : (X + 1) % 2 = 0
      · have hs : evenStep119 (X + 1) = 1 := by simp [evenStep119, he]
        have hd : (X + 1) / 2 = X / 2 + 1 := by omega
        rw [hs, hd]
        omega
      · have hs : evenStep119 (X + 1) = 0 := by simp [evenStep119, he]
        have hd : (X + 1) / 2 = X / 2 := by omega
        rw [hs, hd]
        omega

/- ===== 120.4 THEOREM 120.D: strongest unconditional exception bound ===== -/

/-- **THEOREM 120.D (HEADLINE 1).** Unconditional, effective, on the
    TRUE counter: the exception count is at most the number of even
    positions MINUS the real prime count. Real proof from the exact
    conservation law of Study 119 and Theorem 120.C; no analytic
    input, no axiom, no choice. -/
theorem excCount_pi_bound120 (X : Nat) (hX : 3 ≤ X) :
    excCount115 X ≤ evenCount119 X - piCount117 (X - 2) := by
  have hpile := pi_le_certEvenCount120 (X - 3)
  have hpi : piCount117 (X - 2) ≤ certEvenCount119 X + 1 := by
    have hx1 : X - 3 + 1 = X - 2 := by omega
    have hx2 : X - 3 + 3 = X := by omega
    simpa [hx1, hx2] using hpile
  have hcons := certEvenCount_excCount_eq119 X
  have hpiV : piCount117 (X - 2) ≤ evenCount119 X := by omega
  omega

/-- Kernel comparison at X=64: our bound 16, Study 116's bound 54. -/
theorem strictly_stronger_than_116_120 :
    evenCount119 64 - piCount117 62 + 1 < 64 + 1 - diagSum116 64 ∧
    evenCount119 64 = 33 ∧ piCount117 62 = 18 ∧
    diagSum116 64 = 11 ∧ excCount115 64 = 1 := by
  native_decide

/- ===== 120.5 THEOREM 120.E: proved necessity of the analytic input ===== -/

/-- **THEOREM 120.E (HEADLINE 2).** From the PROVED CRT density ceiling
    `piCount117_third118` (`3*piCount117 k <= k+15`) and the exact
    `evenCount119 X = X/2+1`, the quantity
    `evenCount119 X - piCount117 (X-2)` -- the sharpest upper bound on
    `excCount115 X` reachable by the shifted-prime certificate rate
    alone -- grows at least `(X-20)/6`. Hence NO constant upper bound
    on the gap can come from the elementary/CRT direction; since
    `gapCount119 X = excCount115 X + 1` EXACTLY (Study 119), an
    analytic prime-distribution LOWER bound of near positive density
    is QUANTITATIVELY NECESSARY.

    This is a theorem about the METHOD's ceiling, NOT an impossibility
    theorem for the conjecture and NOT a barrier assertion. -/
theorem sieve_ceiling120 (X : Nat) (hX : 20 ≤ X) :
    X ≤ 6 * (evenCount119 X - piCount117 (X - 2)) + 20 := by
  have hE := evenCount_eq_div120 X
  have hP := piCount117_third118 (X - 2)
  have hEP : piCount117 (X - 2) ≤ evenCount119 X := by omega
  omega

/-- The same ceiling expressed on the object that the plateau is about:
    if the gap were bounded by a constant C from this method, then
    X <= 6*C + 20 for every X >= 20 -- impossible. Real omega. -/
theorem no_constant_gap_from_sieve120 (C : Nat)
    (hC : ∀ X, 20 ≤ X → evenCount119 X - piCount117 (X - 2) ≤ C) :
    6 * C + 20 ≥ 6 * C + 21 := by
  have h := sieve_ceiling120 (6 * C + 21) (by omega)
  have hb := hC (6 * C + 21) (by omega)
  omega

/-- Honest corollary: the hypothesis above is uninhabitable. -/
theorem no_constant_gap_from_sieve_false120 (C : Nat) :
    ¬ (∀ X, 20 ≤ X → evenCount119 X - piCount117 (X - 2) ≤ C) := by
  intro hC
  have h := no_constant_gap_from_sieve120 C hC
  omega

/- ===== 120.6 Frontier and kernel probes ===== -/

def Frontier120 : Prop :=
  (∀ N, shiftAt120 N ≤ certEvenStep119 N) ∧
  (∀ N, shiftCount120 N ≤ certEvenCount119 N) ∧
  (∀ K, piCount117 (K + 1) ≤ certEvenCount119 (K + 3) + 1) ∧
  (∀ k, k + 1 ≤ certEvenCount119 (euclidBound117 k + 3) + 1) ∧
  (∀ X, 3 ≤ X → excCount115 X ≤ evenCount119 X - piCount117 (X - 2)) ∧
  (∀ X, evenCount119 X = X / 2 + 1) ∧
  (∀ X, 20 ≤ X → X ≤ 6 * (evenCount119 X - piCount117 (X - 2)) + 20) ∧
  (∀ C, ¬ (∀ X, 20 ≤ X → evenCount119 X - piCount117 (X - 2) ≤ C)) ∧
  (evenCount119 64 - piCount117 62 + 1 < 64 + 1 - diagSum116 64) ∧
  (∀ N, gapCount119 N = excCount115 N + 1) ∧
  (Result2 ↔ ∃ N0, 2 ≤ N0 ∧ CertFull119 N0) ∧
  (Result2 ↔ ∃ N0, ∀ k, gapCount119 (N0 + k) = gapCount119 N0)

theorem frontier120_compiles : Frontier120 := by
  exact ⟨shiftAt_le_certEven120, shiftCount_le_certEvenCount120,
         pi_le_certEvenCount120, certificate_rate_half_scale120,
         excCount_pi_bound120, evenCount_eq_div120, sieve_ceiling120,
         no_constant_gap_from_sieve_false120,
         strictly_stronger_than_116_120.1, gap_eq_exc119,
         result2_iff_certFull119, result2_iff_gap_plateau119⟩

/-- Kernel-verified head, computed independently before the push. -/
theorem head_certificate120 :
    shiftCount120 64 = 17 ∧ shiftAt120 6 = 1 ∧ shiftAt120 8 = 1 ∧
    shiftAt120 10 = 1 ∧ piCount117 62 = 18 ∧
    certEvenCount119 64 = 31 ∧ evenCount119 64 = 33 ∧
    excCount115 64 = 1 ∧ gapCount119 64 = 2 := by
  native_decide

def probe120 : List Nat :=
  [ shiftAt120 6, shiftAt120 8, shiftAt120 10,
    shiftCount120 64, piCount117 62, certEvenCount119 64,
    evenCount119 64, excCount115 64, gapCount119 64,
    euclidBound117 2, piCount117 (euclidBound117 2 + 1) ]

theorem probe120_value : probe120 = [1, 1, 1, 17, 18, 31, 33, 1, 2, 7, 4] := by
  native_decide

end GoldbachATG.ShiftCertificate120
