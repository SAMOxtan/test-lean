/-
  Round 220 (English). THE LOAD-BEARING INEQUALITY HAS A DIFFERENT TYPE:
  EXACT DIAGNOSIS OF WHY THE ATG/SAC REDUCTIO CANNOT FIRE HERE.

  Continuous body reading this round: atg_fulltext.txt 80-165
  (Theorem 1.1, (1.1), Corollary 1.2, cut-rank counterexample,
  section 1.3 field trace), 3770-3860 (Lemma 16.2 COMPLETE proof,
  (16.3), (16.4)), 3915-3940 (16.6); abc_full.txt 3155-3195;
  sac_coh4_full.txt 99-125; strong_bsd_full.txt 160-180;
  rh_elliptic_full.txt 110-135.

  ATG Lemma 16.2's reductio has TWO bounds on ONE object P(Z0):
    UPPER by certificates (16.2):  P(Z0) <= t(w-g/2) + 3(log m + ...)
    LOWER by (1.1) stability:      P(Z0) >= tw - O(1)
  Both hold for EVERY t because alpha, beta -> 0 for Y = X^(⊗t);
  (1.1) is a PROVED theorem of the analytic/geometric theory
  (supremum of compatible spectral functionals, H(D_I(d)) = Delta(I) log d,
  field trace, Diophantine approximation). Corpus counterparts:
  ATGCertW204 (<= c*n <= oddGap, FREE for every predicate),
  ATGStabW204 (oddGap <= s, FALSE on the real scan by 204.G).
  220.B amplification_breaks_race220: the amplification that makes the
  gap exceed s is exactly what destroys the stability side. In ATG the
  amplification IMPROVES the lower bound; here it KILLS it.

  dr235: 80 items / 0 failures / 68 families; one checker-expectation
  defect fixed and recorded (the stability side dies EARLIER than the
  certificate-side contradiction scale, a stronger fact than expected).

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.BearingGap220
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.ATG11Bridge209
import Rounds.Round219

namespace GoldbachATG.Rounds.Round220

open GoldbachATG.BearingGap220
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.ATG11Bridge209
open GoldbachATG.IndependentScale182
open GoldbachATG.InterfaceAmplification148

def chain220 : List String :=
  ["atg_fulltext.txt Lemma 16.2", "Theorem 1.1 (1.1)",
   "ATGStabW204", "ATGCertW204", "atg_sides_W204",
   "stability_false_real204", "amplification_breaks_race220",
   "Result2"]

theorem chain220_length : chain220.length = 8 := by native_decide

def Z220_BearingGap : Prop :=
  Statement220 ∧
  (∀ Q, 31 ≤ Q → ∀ s,
     ∃ A, s + 1 ≤ oddGap204 primePred182 Q 0 (twoPow148 A) ∧
       ¬ ATGStabW204 primePred182 Q 0 (twoPow148 A) s) ∧
  (∀ P Q K, DensityStability209 P Q K (oddCount204 Q) 0) ∧
  (ATGBearingChain220.length = 8) ∧
  (CorpusBearingChain220.length = 8) ∧
  (ATGBearingChain220.drop 5 ≠ CorpusBearingChain220.drop 5 ∧
   ATGBearingChain220.drop 6 ≠ CorpusBearingChain220.drop 6) ∧
  chain220.length = 8

theorem Z220_holds : Z220_BearingGap := by
  exact ⟨statement220, amplification_breaks_race220,
    certificate_side_free220, atg_chain220_length,
    corpus_chain220_length, bearing_chains_differ220,
    chain220_length⟩

theorem round220_thm1 : Statement220 := statement220

/-- The exact diagnosis with the assumption list in the type
    (README hard rule). -/
theorem round220_thm2 (Q : Nat) (hQ : 31 ≤ Q) (s : Nat) :
    (∃ A, s + 1 ≤ oddGap204 primePred182 Q 0 (twoPow148 A) ∧
       ¬ ATGStabW204 primePred182 Q 0 (twoPow148 A) s) ∧
    (DensityStability209 primePred182 Q 0 (oddCount204 Q) 0) := by
  exact ⟨amplification_breaks_race220 Q hQ s,
    corpus_free_density_stability209 primePred182 Q 0⟩

end GoldbachATG.Rounds.Round220
