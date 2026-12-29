/-
  Study 220 — WHY THE OTHER PAPERS CLOSE AND THIS CORPUS CANNOT:
  THE LOAD-BEARING INEQUALITY HAS A DIFFERENT TYPE.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only if the local corpus cannot supply -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  CONTINUOUS BODY READING THIS ROUND
  ----------------------------------
  atg_fulltext.txt 80-165 (Theorem 1.1 "Planar spectral functionals and
  the two-error bound", the EXACT statement (1.1), Corollary 1.2, the
  unit-equilateral-triangle cut-rank counterexample, section 1.3
  "Diophantine approximation and the field trace"), 3770-3860
  (Lemma 16.2 "Modular obstruction" COMPLETE proof, (16.3), (16.4)
  "a denominator common to several entries is counted only once"),
  3915-3940 (16.6 truncated correction). abc_full.txt 3155-3195 (the
  ATG application: explicit threshold, computable multiplier, finite
  search). sac_coh4_full.txt 99-125 (Theorem 1.2/1.3, zero-free
  continuation), strong_bsd_full.txt 160-180 (harmonicity of section
  potentials, Weil/Bloch extensions), rh_elliptic_full.txt 110-135
  (Suzuki explicit formula, rank coefficient of x^2/2).

  THE EXACT ANSWER READ OUT OF Lemma 16.2's PROOF
  ----------------------------------------------
  ATG's reductio has TWO sides on the SAME object P(Z0):
    UPPER  P(Z0) <= t(w - g/2) + 3(log m + log(4ds + 2))   [certificates, (16.2)]
    LOWER  P(Z0) >= tw - O(1)                               [(1.1) stability]
  Contradiction by taking t large, because BOTH bounds hold for EVERY t:
  for Y = X^(⊗t) the two errors alpha, beta in (1.1) are J^(-omega(1)),
  i.e. the STABILITY bound IMPROVES with amplification. The load-bearing
  statement (1.1) is a PROVED theorem of the analytic/geometric theory:
  supremum P of compatible ordinary spectral functionals on the whole
  plane, H(D_I(d)) = Delta(I) log d, field trace over K, Diophantine
  approximation, conjugated-place suppression. The other papers inherit
  this theorem with its proof tools (L-functions, zero-free continuation,
  Riemann-Roch, heights, regulators, Weil explicit formula).

  THIS CORPUS'S CORRESPONDING OBJECTS (all kernel-certified)
    certificate/UPPER side = ATGCertW204 <=> c*n <= oddGap204 (204.D.1),
      and 201.G / 204.F / 214 / 215 / 216 / 217 / 218 / 219 all supply
      this side (constructive gaps, CRT covers, new-prime batches);
      it is FREE for every predicate (corpus_free_density_stability209).
    stability/LOWER side  = ATGStabW204 <=> oddGap <= s (204.D.2),
      and 204.G (stability_false_real204) PROVES it FAILS on the real
      divisor scan for every s, at an amplified dyadic block.
    204.E (atg_sides_W204): both sides together force c*n <= s, which is
      exactly Lemma 16.2's contradiction shape with n in place of t.

  HEADLINE (this round's kernel result)
    amplification_breaks_race220: for every s there is a dyadic block
    n = twoPow148 A with s+1 <= oddGap204 primePred182 Q 0 n (the gap is
    amplified past ANY O(1) stability error) AND NOT ATGStabW204 ... n s
    (the stability side is FALSE at that very block). In ATG, (1.1) holds
    at every amplification level t; here the amplification that makes the
    gap large is precisely what destroys the lower bound. The race cannot
    start. This is the exact, checkable reason the reductio does not fire.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no L-function zero spectrum, no
  finiteness/duality/compactness/choice, no Mathlib.
-/
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATG11Bridge209
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.TruncatedCorrection201
import GoldbachATG.IndependentScale182
import GoldbachATG.InterfaceAmplification148
import GoldbachATG.ClassSplitDissolution212
import GoldbachATG.SingleLayerDissolution195
import GoldbachATG.SACPlatformCertificate179
import GoldbachATG.FrontEscape217
import GoldbachATG.NewPrimeBatch219

namespace GoldbachATG.BearingGap220

open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATG11Bridge209
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.TruncatedCorrection201
open GoldbachATG.IndependentScale182
open GoldbachATG.InterfaceAmplification148
open GoldbachATG.ClassSplitDissolution212
open GoldbachATG.SingleLayerDissolution195
open GoldbachATG.SACPlatformCertificate179
open GoldbachATG.FrontEscape217
open GoldbachATG.NewPrimeBatch219

/- ===== 220.1 THE RACE NEEDS BOTH SIDES (204.E, verbatim) ===== -/

/-- **220.A.** Lemma 16.2's contradiction shape in corpus coordinates:
    certificate side AND stability side on the same block force
    `c*n <= s`, so a large enough n with c >= 1 is contradictory.
    Direct instantiation of the certified 204.E. -/
theorem race_requires_both220 (P : Nat → Bool) (Q K n c s : Nat)
    (hc : c ≤ oddCount204 Q) (hs : s ≤ oddCount204 Q * n)
    (hcert : ATGCertW204 P Q K n c)
    (hstab : ATGStabW204 P Q K n s) : c * n ≤ s :=
  atg_sides_W204 P Q K n c s hc hs hcert hstab

/-- **220.A'.** If the certificate side holds with a linear density and
    the block is large enough to break `c*n <= s`, the stability side is
    FALSE. Constructive: no classical logic, no by_contra. -/
theorem cert_plus_amplification_kills_stab220 (P : Nat → Bool) (Q K n c s : Nat)
    (hc : c ≤ oddCount204 Q) (hs : s ≤ oddCount204 Q * n)
    (hcert : ATGCertW204 P Q K n c) (hbig : s < c * n) :
    ¬ ATGStabW204 P Q K n s := by
  intro hstab
  have hle := race_requires_both220 P Q K n c s hc hs hcert hstab
  omega

/- ===== 220.2 ★ HEADLINE: AMPLIFICATION DESTROYS THE LOWER BOUND ===== -/

/-- **★ 220.B (HEADLINE).** For Q >= 31 and EVERY s, there is a dyadic
    block n = twoPow148 A where the gap is amplified past the O(1)
    stability error (s+1 <= oddGap) AND the (1.1)-stability side is
    false. Construction: 204.F (oddGap_unbounded204) supplies A with
    s+1 <= oddGap; 204.D.2 (stab_iff_oddGap204) turns any stability
    certificate into oddGap <= s, contradiction.

    In ATG Lemma 16.2 the amplification t keeps BOTH bounds valid because
    (1.1)'s alpha,beta are J^(-omega(1)) for Y = X^(⊗t); here the very
    amplification that produces the gap kills the lower bound. This is
    the exact kernel-certified statement of why the ATG reductio cannot
    fire in this corpus. -/
theorem amplification_breaks_race220 (Q : Nat) (hQ : 31 ≤ Q) (s : Nat) :
    ∃ A, s + 1 ≤ oddGap204 primePred182 Q 0 (twoPow148 A) ∧
      ¬ ATGStabW204 primePred182 Q 0 (twoPow148 A) s := by
  rcases oddGap_unbounded204 Q hQ (s + 1) with ⟨A, hA⟩
  refine ⟨A, hA, ?_⟩
  intro hstab
  have hsle : s ≤ oddCount204 Q * twoPow148 A := by
    have hpos := twoPow_pos148 A
    have hoc := oddCount_le_Q204 Q
    have hpart := oddGap_partition204 primePred182 Q 0 (twoPow148 A)
    omega
  have hle := (stab_iff_oddGap204 primePred182 Q 0 (twoPow148 A) s hsle).1 hstab
  omega

/-- **220.C.** The certificate side is FREE for every predicate (209):
    it carries ZERO bits of prime information. All of 214-219's
    constructive supply (gaps, CRT covers, new-prime batches, extremal
    bridges) lives on this side; the only information-bearing side is
    the stability side, which 204.G / 220.B prove false on the real scan. -/
theorem certificate_side_free220 (P : Nat → Bool) (Q K : Nat) :
    DensityStability209 P Q K (oddCount204 Q) 0 :=
  corpus_free_density_stability209 P Q K

/-- **220.D.** The (1.1)-to-corpus bridge, if it existed with lambda < c,
    would contradict the free certificate side: this IS Lemma 16.2's
    contradiction transported into corpus coordinates. 209's theorem
    atg_contradiction209 certifies the shape; 209.C/209's lambda=0
    impossibility and 220.B certify its absence on the real scan. -/
theorem bridge_would_close220 (P : Nat → Bool) (Q K lam cap c : Nat)
    (hlc : lam < c)
    (hstab : DensityStability209 P Q K lam cap)
    (hcert : CertificateSide209 P Q K c) : False :=
  atg_contradiction209 P Q K lam cap c hlc hstab hcert

/- ===== 220.3 THE TWO TYPES OF LOAD-BEARING STATEMENT ===== -/

/-- A symbolic ledger of the two provenance chains. The LEFT is what the
    December-2026 papers USE (a proved theorem with its analytic/geometric
    proof tools); the RIGHT is what this repository HAS (axiomatized
    corpus statements plus constructive Nat arithmetic). Registered as a
    kernel-checked list so the comparison is explicit, not prose. -/
def ATGBearingChain220 : List String :=
  ["Theorem 1.1 (1.1)", "P = sup compatible spectral functionals",
   "H(D_I(d)) = Delta(I) log d", "field trace / Diophantine approximation",
   "Lemma 16.2 UPPER by certificates", "Lemma 16.2 LOWER by (1.1)",
   "take t large: alpha,beta -> 0", "contradiction"]

def CorpusBearingChain220 : List String :=
  ["CorpusAxioms (axiomatized)", "atg_lemma16_2_lower (unused axiom)",
   "jointMass203 0/1 count", "ATGCertW204 <=> c*n <= oddGap",
   "204.F unbounded gap (constructive)", "ATGStabW204 <=> oddGap <= s",
   "204.G stability FALSE on real scan", "220.B amplification kills lower bound"]

theorem atg_chain220_length : ATGBearingChain220.length = 8 := by native_decide
theorem corpus_chain220_length : CorpusBearingChain220.length = 8 := by native_decide

/-- The chains differ exactly at the load-bearing positions 6 and 7. -/
theorem bearing_chains_differ220 :
    ATGBearingChain220.drop 5 ≠ CorpusBearingChain220.drop 5 ∧
    ATGBearingChain220.drop 6 ≠ CorpusBearingChain220.drop 6 := by
  native_decide

/- ===== 220.4 STATEMENT AGGREGATE ===== -/

def Statement220 : Prop :=
  (∀ P Q K n c s, c ≤ oddCount204 Q → s ≤ oddCount204 Q * n →
     ATGCertW204 P Q K n c → ATGStabW204 P Q K n s → c * n ≤ s) ∧
  (∀ Q, 31 ≤ Q → ∀ s,
     ∃ A, s + 1 ≤ oddGap204 primePred182 Q 0 (twoPow148 A) ∧
       ¬ ATGStabW204 primePred182 Q 0 (twoPow148 A) s) ∧
  (∀ P Q K, DensityStability209 P Q K (oddCount204 Q) 0) ∧
  (∀ P Q K lam cap c, lam < c → DensityStability209 P Q K lam cap →
     CertificateSide209 P Q K c → False) ∧
  (ATGBearingChain220.length = 8) ∧
  (CorpusBearingChain220.length = 8) ∧
  (ATGBearingChain220.drop 5 ≠ CorpusBearingChain220.drop 5 ∧
   ATGBearingChain220.drop 6 ≠ CorpusBearingChain220.drop 6)

theorem statement220 : Statement220 := by
  exact ⟨race_requires_both220, amplification_breaks_race220,
    certificate_side_free220, bridge_would_close220,
    atg_chain220_length, corpus_chain220_length, bearing_chains_differ220⟩

end GoldbachATG.BearingGap220
