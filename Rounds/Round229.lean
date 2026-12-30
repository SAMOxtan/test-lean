/-
  Round 229 (English). THE CROSS-DOMAIN MECHANISM ITSELF: ONE SCALAR
  SERVING TWO SITES, A LOSS-TRANSFER LAW BETWEEN THE TWO DOMAINS, AND
  A POINTWISE CONCLUSION THAT 228'S DECODER COULD NOT REACH.

  Continuous body reading (papers, methodology only):
  abc_full.txt 2182-2210 (Theorem 9.1 Adelic comparison: P_v(X) <=
  H(X) + theta log F_v(X) at EVERY place AND
  sum_v n_v (E P_v(X) - H(X)) >= 0; two opposite inequalities on the
  SAME X, "the same H works for all theta");
  abc_full.txt 2329-2377 (Proposition 9.3 Placewise choice, proof by
  Lemma 9.2 and binomial grouping, error independent of m);
  abc_full.txt 2378-2400 (9.3 Comparison with the residue field,
  Proposition 9.4, "A matrix of rank r between a,b has value
  |ab| log r", the LOWER bound comes from ANOTHER DOMAIN);
  sac_fulltext.txt 919-975 (Theorem 2.11 Height inequality with
  Newton cuts, Lemma 2.12 Simultaneous approximation and its CRT /
  lattice covering radius / product-m proof: "The cuts can discard
  different terms at different places, while the global inequality
  requires a single tensor over K", "(lambda/n) log|1/m|_p <=
  delta/2");
  abc_full.txt 286-355 (transporting identities, decoder,
  characteristic p lower bound);
  sac_fulltext.txt 2950-2990 (Definition 6.12 Realization and
  evaluation, "Independence of realizations");
  tate_divisors_full.txt 777-800 (Definitions 2.18/2.19,
  Theorem 2.20, spectral functional over k = F_p).

  Corpus reading: BonferroniCeiling123.lean 402-480,
  DyadicUnfolding177.lean 222, SACGramCertificate180.lean 296-320,
  WBenchmarkDichotomy204.lean 116-170,
  SparseColumnCertificate224.lean 119-176/275-290/349-366,
  UniformSizeBarrier197.lean 497-540, LoadedCarrier228.lean,
  PartnerDeficit225.lean, SpectralPointConstruction208.lean,
  SpectralFidelity227.lean, ATG11Bridge209.lean,
  InterfaceEquivalence210.lean, DiagonalBridge226.lean,
  RelativeModel211.lean, Basic.lean.

  FRESH DIAGNOSIS (not another lemma match): 228 reconstructed the
  LOADING action, which is the papers' ORGANISATIONAL form, not the
  reason they cross fields. The engine is: two coordinates (places /
  characteristics / domains) carry comparison laws of OPPOSITE
  direction, coupled by ONE common object, with the loss at one site
  compensated by the gain at another under a UNIFORM error bound.
  Rounds 197-228 stayed INSIDE one corpus coordinate. Domain A here
  is the CRT tower / residue classes (oddProd123, oddProd_factor123,
  crt_composite123, covered180, crtPoint123); Domain B is the
  geometric/loading side (log2Floor208, F208/H208, probeLoss228,
  loadSum228, PartnerDeficit225, row197, atom197,
  mixed_difference_atom197). The SAME prime predicate
  CoreAttack112.primeB = primePred182 is read by BOTH.

  Kernel results: 229.A primeIndicator229, oddPrimeCount_step229,
  primeIndicator_even229, atom_le_primeIndicator229; 229.B
  simultaneousScalar229 / simultaneous_sites229 / scalar_cost229 /
  common_label229 (SAC Lemma 2.12 in corpus); 229.C
  site_transfer_point229 and site_transfer_sum229 (SAC Theorem 2.11
  and abc (9.1) as an EXACT identity, with predicate-sensitive error
  terms); 229.D columnHits_pos_iff229 and
  site_transfer_pointwise229 (the pointwise breakthrough: if domain
  A supplies a prime column and the cross-site loss increment is
  strictly below n, some j<n has row197 ... (Q+2) > 0 - breaking
  228.F's "decoder reaches only atom <= 1"); 229.E
  site_transfer_is_real_scan229 / predicate_sensitivity229 (not a
  shape law); 229.F domain_coupling_race229,
  loading_does_not_shorten_chain229, SiteCertificates229,
  Statement229, both roots registered.

  dr244: 5531 items / 0 failures / 5531 families; 1265 REAL
  instances satisfy the pointwise theorem's hypotheses and all
  verify its conclusion; three a priori guesses corrected by
  measurement (atom 2,5 -> 2,3; P211 atom 4,9 -> 4,5; column hits
  6,6 -> 5,4). The certificate is a CLOSED kernel check, the
  hypotheses are not shapes.

  README hard rules: no `theorem Result2`; registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.SiteTransfer229
import GoldbachATG.LoadedCarrier228
import GoldbachATG.SpectralFidelity227
import GoldbachATG.PartnerDeficit225
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.BonferroniCeiling123
import GoldbachATG.ATG11Bridge209
import Rounds.Round228

namespace GoldbachATG.Rounds.Round229

open GoldbachATG.SiteTransfer229
open GoldbachATG.LoadedCarrier228
open GoldbachATG.SpectralFidelity227
open GoldbachATG.PartnerDeficit225
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.BonferroniCeiling123
open GoldbachATG.ATG11Bridge209
open GoldbachATG.IndependentScale182
open GoldbachATG.UniformSizeBarrier197

def chain229 : List String :=
  ["SAC Lemma 2.12 one scalar c_v = z_v/m for all sites",
   "229.B oddProd123 n = prod (2i+1), cost 2n+3 per new site",
   "abc Theorem 9.1 two opposite comparisons on the SAME X",
   "229.C exact site-transfer identity (SAC Theorem 2.11)",
   "error term = primeIndicator229 and atom197, predicate-sensitive",
   "229.D cross-site increment < n forces a POINTWISE row hit",
   "228.F ceiling atom<=1 broken by a two-domain comparison",
   "Result2"]

theorem chain229_length : chain229.length = 8 := by native_decide

def Z229_SiteTransfer : Prop :=
  Statement229 ∧
  (∀ n i, 1 ≤ i → i ≤ n →
    ∃ c, simultaneousScalar229 n = (2 * i + 1) * c) ∧
  (∀ n, simultaneousScalar229 (n + 1) =
    simultaneousScalar229 n * (2 * n + 3)) ∧
  (∀ Q K n, (Q + 1) % 2 ≠ 1 →
    loadSum228 (Q + 2) K n + columnHits229 primePred182 K (Q + 2) n =
      loadSum228 Q K n + n * primeIndicator229 (Q + 2)) ∧
  (∀ Q K n, (Q + 1) % 2 ≠ 1 →
    primeIndicator229 (Q + 2) = 1 →
    loadSum228 (Q + 2) K n < loadSum228 Q K n + n →
    ∃ j, j < n ∧ 0 < row197 primePred182 (K + j) (Q + 2)) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) ∧
  chain229.length = 8

theorem Z229_holds : Z229_SiteTransfer := by
  exact ⟨statement229, simultaneous_sites229, scalar_cost229,
    site_transfer_sum229, site_transfer_pointwise229,
    loading_does_not_shorten_chain229, chain229_length⟩

theorem round229_thm1 : Statement229 := statement229

/-- The headline, with the assumption list in the type (README hard
    rule), so the conditional nature cannot be hidden. -/
theorem round229_thm2 (Q K n : Nat)
    (he : (Q + 1) % 2 ≠ 1)
    (hprime : primeIndicator229 (Q + 2) = 1)
    (hgap : loadSum228 (Q + 2) K n < loadSum228 Q K n + n) :
    ∃ j, j < n ∧ 0 < row197 primePred182 (K + j) (Q + 2) :=
  site_transfer_pointwise229 Q K n he hprime hgap

end GoldbachATG.Rounds.Round229
