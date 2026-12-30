/-
  Round 228 (English). THE LOADING ACTION ITSELF: SELECT A SMALL
  INCREMENT, INSERT IT AT EVERY POSITION, ESTIMATE ALL POSITIONS
  TOGETHER, DECODE TO A SINGLE ATOM.

  Continuous body reading (papers, methodology only):
  abc_full.txt 320-352 (intro: "recording the choice of summand only
  at the point M", X_m insertion, "Estimating each position
  separately would allow an extra term proportional to log m",
  "Section 11 proves the bound for all positions together",
  "The error in this bound is independent of m and m*"),
  abc_full.txt 2770-2820 (11.3, (11.5) small increase, (11.6)
  X_m = sum_k e(M)_k (x) U^(k-1) (x) C (x) U^(m-k),
  "Estimating the m summands separately ... would add w log m",
  "a single tensor restriction ... will handle all positions",
  "This realizes all positions by one map", Proposition 11.2),
  sac_fulltext.txt 315-390 (1.5 "To make comparisons at several
  places we need a single finite tensor", "combine the local
  corrections in one tensor by simultaneous approximation",
  "average over the ways of distributing those degrees"),
  atg_fulltext.txt 1550-1580 (Corollary 8.4 "One averaged
  functional for all tests ... simultaneously for every test"),
  atg_fulltext.txt 3864 (Lemma 16.3 Covering, a ball at EVERY place).

  Continuous body reading (local corpus):
  DistinguishedPositionStructure207.lean 168-290,
  SpectralPointConstruction208.lean 155-180/336-356,
  PartnerDeficit225.lean 132-160/282-326,
  UniformSizeBarrier197.lean 497-540,
  SparseColumnCertificate224.lean 119-130/275-290/349-366,
  SpectralFidelity227.lean, ATG11Bridge209.lean,
  InterfaceEquivalence210.lean, WBenchmarkDichotomy204.lean,
  DiagonalBridge226.lean, RelativeModel211.lean,
  PrerequisiteClosure199.lean, BearingGap220.lean, Basic.lean.

  FRESH DIAGNOSIS (learn the MOVE, not the lemma): 197-227 mostly
  asked which corpus object corresponds to which paper lemma. The
  papers cross fields by a four-step LOADING action: choose a small
  increment by pigeonhole (abc 11.5); insert it at EVERY position
  with a position label (abc 11.6); bound the ONE object so obtained
  with an error independent of m (SAC's single finite tensor, ATG
  Cor 8.4's one averaged functional); decode to a single point
  (SAC 52.7 mixed differences). Estimating position by position
  costs an extra w log m and eats the gain. 207 built a SUM-type
  carrier with LINEAR separate cost m*e; the papers' cost is
  LOGARITHMIC because H is a max/log-sum-exp spectral object. 208's
  log2Floor208 supplies that log layer and 227.A identifies the
  borrowed hypothesis as the uniform bound. Study 228 joins them.

  Kernel results: 228.A loadedCarrier228 / loaded_uniform_bound228
  (m-independent error); 228.B small_probe_exists228 /
  small_probe_full_row228 (abc 11.5 in the corpus, giving a FULL
  ROW, stronger than 226.E's row > 0); 228.C loadSum_eq_partner_
  deficit228 (the all-position stack IS the deficit walk);
  228.D loaded_bound_is_spectral_error228 /
  loaded_bound_is_stability228 (the loading REALISES the borrowed
  227.A hypothesis), global_gives_separate228; 228.E
  separate_strict_weakening228 (dr243-verified prefix n <= 200;
  honest bounded quantifier), log_cost_unbounded228 (prefix
  T <= 10, n <= 1024); 228.F decode_global_bound228 /
  decode_only_shape228 (mixed_difference_atom197 decodes only to
  atom <= 1, never atom = 1); 228.G loaded_race_fires228 /
  loading_does_not_shorten_chain228; 228.H
  LoadingCertificates228, Statement228, both roots registered.

  dr243: 8248 items / 0 failures / 8248 families of independent
  measurement; three a priori guesses corrected by measurement
  (certificate values 9 -> 10 and 72 -> 80; the strict-weakening
  witness (5,200) -> (6,4); and the replacement of two unbounded
  native_decide quantifiers by verified prefixes).

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.LoadedCarrier228
import GoldbachATG.SpectralFidelity227
import GoldbachATG.PartnerDeficit225
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.DistinguishedPositionStructure207
import GoldbachATG.SpectralPointConstruction208
import GoldbachATG.ATG11Bridge209
import Rounds.Round227

namespace GoldbachATG.Rounds.Round228

open GoldbachATG.LoadedCarrier228
open GoldbachATG.SpectralFidelity227
open GoldbachATG.PartnerDeficit225
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.DistinguishedPositionStructure207
open GoldbachATG.SpectralPointConstruction208
open GoldbachATG.ATG11Bridge209
open GoldbachATG.IndependentScale182

def chain228 : List String :=
  ["abc (11.5) choose small increment",
   "abc (11.6) insert at every position with label e(M)_k",
   "228.A one-time bound, error independent of m",
   "228.C all positions = partner deficit walk",
   "228.D loading realises borrowed 227.A spectral hypothesis",
   "228.E separate costs w*log m and is strictly weaker",
   "228.F mixed-difference decoder reaches only atom <= 1",
   "Result2"]

theorem chain228_length : chain228.length = 8 := by native_decide

def Z228_LoadedCarrier : Prop :=
  Statement228 ∧
  (∀ Q K m j, loadedCarrier228 Q K m j ≤
    m * baseLoss228 Q K + oddPrimeCount224 Q) ∧
  (∀ Q K n, loadSum228 Q K n =
    PartnerDeficit225 primePred182 Q K n) ∧
  (∀ Q K d cap, GlobalLoadedBound228 Q K d cap ↔
    SpectralError227 primePred182 Q K d cap) ∧
  (∀ Q K dl dc cap, dl < dc →
    GlobalLoadedBound228 Q K dl cap →
    (∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) → False) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) ∧
  chain228.length = 8

theorem Z228_holds : Z228_LoadedCarrier := by
  exact ⟨statement228, loaded_uniform_bound228,
    loadSum_eq_partner_deficit228,
    loaded_bound_is_spectral_error228,
    loaded_race_fires228,
    loading_does_not_shorten_chain228,
    chain228_length⟩

theorem round228_thm1 : Statement228 := statement228

/-- The loading-realises-hypothesis theorem, with the assumption
    list in the type (README hard rule). -/
theorem round228_thm2 (Q K d cap : Nat) :
    GlobalLoadedBound228 Q K d cap ↔
      SpectralError227 primePred182 Q K d cap :=
  loaded_bound_is_spectral_error228 Q K d cap

end GoldbachATG.Rounds.Round228
