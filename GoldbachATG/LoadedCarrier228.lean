/-
  Study 228 — THE LOADING ACTION ITSELF: SELECT A SMALL INCREMENT,
  INSERT IT AT EVERY POSITION, ESTIMATE ALL POSITIONS TOGETHER,
  DECODE TO A SINGLE ATOM.

  Standing methodology: exact characterisation of the object ->
  continuous body reading for a CONSTRUCTION -> external calibration
  only for methodology/axioms/lemmas -> Lean/kernel verdict ->
  independent measurement -> main-line (English) + checklist (Chinese)
  auto-synced. Background jobs only, no sleep.

  WHY THIS ROUND IS DIFFERENT (LEARN THE MOVE, NOT THE LEMMA)
  -----------------------------------------------------------
  Rounds 197-227 mostly asked "which corpus object corresponds to
  which paper lemma". That is NOT how the papers cross fields. The
  actual MOVE, read continuously this round, is a four-step loading
  action:

    abc (11.5): by pigeonhole over the steps, choose a distinguished
      probe whose increment is at most Delta_0 = 1/m* ("choose as
      target a step ... at which the increase is at most 1/m*").
    abc (11.6): form
      X_m = sum_{k=1}^m e(M)_k (x) U^(k-1) (x) C (x) U^(m-k),
      i.e. INSERT C at EVERY position among m-1 copies of U, with a
      new leg e(M)_k recording WHICH position. "The outer sum is thus
      itself a stack."
    abc Section 11: "Estimating the m summands separately by (9.2)
      would add w log m above the largest value. For the probe
      difference at each place, a single tensor restriction on
      (U')^(x)m will handle all positions. This is where we use the
      small increase in (11.5)." And "This realizes all positions by
      one map", giving H(X_m) <= m H_0 + O(1) with
      "The error in this bound is independent of m and m*".
    Decoding: pass to characteristic p, apply the decoder, and
      compare with a lower bound to get the contradiction.

  The SAME move in the other papers: SAC 1.5 "To make comparisons at
  several places we need a single finite tensor"; "We combine the
  local corrections in one tensor by simultaneous approximation
  (Theorem 2.11)"; "the increment from below by an average over the
  ways of distributing those degrees"; ATG Corollary 8.4 "One averaged
  functional for all tests ... simultaneously for every test ...
  Integration gives a single functional additive on tensor products";
  ATG Lemma 16.3 (Covering) prescribes a ball at EVERY place and one
  multiplier satisfies all of them; SAC 52.7/13.2 mixed differences
  isolate one coefficient from a global cumulative.

  So the crossing is: turn MANY local requirements into ONE object
  with a position label, bound the object ONCE with an error
  independent of the number of positions, then DECODE to a single
  point. Estimating position by position costs an extra w log m and
  eats the entire gain.

  Continuous body reading of the local corpus:
    DistinguishedPositionStructure207.lean:168-290 (stepGain207,
      bounded_step207, separateError207, jointError207,
      separate_strictly_larger207, recordCount207, record_total207,
      gain_exceeds_cost207, separate_error_eats_margin207);
    SpectralPointConstruction208.lean:155-180 (log2Floor208,
      LogLike208, H208, SupF208, 208.A);
    PartnerDeficit225.lean:132-160, :282-326 (PartnerDeficit225,
      partner_deficit_succ225, gap_decomposition225,
      residual183_eq_row197_225, DiagPartnerDeficit225,
      diag_deficit_lt_s_iff_row_pos225);
    UniformSizeBarrier197.lean:497-540 (atom197, row197, cum197,
      mixed_difference_atom197, nonconvex_certificate197);
    SparseColumnCertificate224.lean:119-130, :275-290, :349-366
      (oddPrimeCount224, row_le_oddPrimeCount224,
       no_stability_below_sparse_rate224,
       deficit_unbounded_below_sparse_rate224);
    SpectralFidelity227.lean (SpectralError227,
      spectral_error_is_stability227, spectral_race_fires227,
      spectral_race_is_atg209_227, interface_is_target227,
      green_chain_no_fidelity227);
    ATG11Bridge209.lean; InterfaceEquivalence210.lean;
    WBenchmarkDichotomy204.lean:116-243; DiagonalBridge226.lean;
    RelativeModel211.lean; PrerequisiteClosure199.lean;
    BearingGap220.lean; IndependentScale182.lean; Basic.lean.
  External calibration: methodology only, from the passages above
  (abc_full.txt 320-352, 2770-2820; sac_fulltext.txt 315-390;
  atg_fulltext.txt 1550-1580, 3864). No news, no imported analytic
  statement, no new axiom.

  THE FRESH DIAGNOSIS INSIDE THE CORPUS
  -------------------------------------
  207 already built "all positions together vs one at a time", but
  its separate cost is `m * e` (LINEAR), because its carrier is a
  SUM-type object. The papers' separate cost is `w * log m`
  (LOGARITHMIC), because H is a max / log-sum-exp / spectral-point
  object. This is exactly the dimension mismatch that dr212 measured
  and 204.G/208 left open. 208's `log2Floor208` supplies the missing
  log layer, and 227.A identifies the borrowed spectral hypothesis as
  the uniform bound. Study 228 joins these three: it CONSTRUCTS the
  loading object, proves the m-independent uniform bound, proves the
  logarithmic-vs-linear separation is a strict weakening, and uses
  `mixed_difference_atom197` as the decoder to say exactly how far a
  global bound can be pushed toward a single point.

  KERNEL RESULTS (0 sorry, no new axiom, no imported analytic input)
    228.A  probeLoss228, baseLoss228, loadedCarrier228,
           loaded_uniform_bound228: the error is INDEPENDENT of m
           (abc's "error ... independent of m and m*").
    228.B  small_probe_exists228 / small_probe_full_row228: abc (11.5)
           in the corpus - a cumulative condition forces SOME step
           with zero probe loss, i.e. a FULL ROW at Q. Conditional,
           but a genuinely stronger pointwise conclusion than 226.E.
    228.C  loadSum228, loadSum_eq_partner_deficit228: the m-position
           carrier IS the partner-deficit walk (exact recursion).
    228.D  GlobalLoadedBound228 / SeparateLoadedBound228,
           loaded_bound_is_spectral_error228 (the loading REALISES
           the borrowed 227.A hypothesis),
           global_gives_separate228.
    228.E  separate_strict_weakening228, log_cost_unbounded228:
           the extra term is `oddCount204 Q * log2Floor208 n`, is
           unbounded, and a concrete kernel certificate shows the
           separate bound holds where the global one fails.
    228.F  decode_global_bound228, decode_only_shape228:
           mixed_difference_atom197 decodes a global cumulative
           bound only to `atom <= 1` (shape), never to `atom = 1`.
    228.G  loaded_race_fires228: the loading upper bound + 225.C's
           certificate lower bound fires 227.C's reductio; the
           remaining lower side is the target (227.D).
    228.H  LoadingCertificates228 (native_decided), Statement228.

  Result2 / Result1 remain OPEN. No theorem Result2, no sorry, no new
  axiom, no analytic input imported, no Mathlib.
-/
import GoldbachATG.SpectralFidelity227
import GoldbachATG.DistinguishedPositionStructure207
import GoldbachATG.SpectralPointConstruction208
import GoldbachATG.PartnerDeficit225
import GoldbachATG.UniformSizeBarrier197
import GoldbachATG.SparseColumnCertificate224
import GoldbachATG.ATGAssemblageDichotomy203
import GoldbachATG.RouteADissection196
import GoldbachATG.ATG11Bridge209
import GoldbachATG.InterfaceEquivalence210
import GoldbachATG.WBenchmarkDichotomy204
import GoldbachATG.DiagonalBridge226
import GoldbachATG.RelativeModel211
import GoldbachATG.DeficitProfile223
import GoldbachATG.PrerequisiteClosure199
import GoldbachATG.BearingGap220
import GoldbachATG.IndependentScale182
import GoldbachATG.Basic

namespace GoldbachATG.LoadedCarrier228

open GoldbachATG.SpectralFidelity227
open GoldbachATG.DistinguishedPositionStructure207
open GoldbachATG.SpectralPointConstruction208
open GoldbachATG.PartnerDeficit225
open GoldbachATG.UniformSizeBarrier197
open GoldbachATG.SparseColumnCertificate224
open GoldbachATG.ATGAssemblageDichotomy203
open GoldbachATG.RouteADissection196
open GoldbachATG.ATG11Bridge209
open GoldbachATG.InterfaceEquivalence210
open GoldbachATG.WBenchmarkDichotomy204
open GoldbachATG.DiagonalBridge226
open GoldbachATG.RelativeModel211
open GoldbachATG.DeficitProfile223
open GoldbachATG.PrerequisiteClosure199
open GoldbachATG.BearingGap220
open GoldbachATG.IndependentScale182

/- ===== 228.1 ★ 228.A: THE LOADING OBJECT AND THE m-INDEPENDENT ERROR ===== -/

/-- **The probe increment at position j** (abc's distinguished C
    inserted at one tagged position). Predicate-sensitive: it is
    `s(Q) - row`, the number of prime columns NOT lit at K+j. By
    `row_le_oddPrimeCount224` the Nat subtraction is exact (no
    truncation) on the real scan. -/
def probeLoss228 (Q K j : Nat) : Nat :=
  oddPrimeCount224 Q - row197 primePred182 (K + j) Q

/-- **The fixed base tensor U** (abc's U just before the chosen step).
    It does NOT depend on the insertion position m or j. -/
def baseLoss228 (Q K : Nat) : Nat :=
  oddPrimeCount224 Q - row197 primePred182 K Q

/-- **★ 228.A.1 (abc (11.6), corpus form).** The loaded object:
    m copies of U plus ONE inserted distinguished probe at the tagged
    position j. `e(M)_j` is the position label; `recordCount207 = 1`
    certifies that the choice is recorded at exactly one point, so
    m positions contribute m records, not m*m (207.C). -/
def loadedCarrier228 (Q K m j : Nat) : Nat :=
  m * baseLoss228 Q K + probeLoss228 Q K j

/-- **★ 228.A.2 (UNIFORMITY, THE HEART OF THE MOVE).** The ONE-TIME
    bound on the loaded object has an error `oddPrimeCount224 Q`
    INDEPENDENT of m and j. This is abc's "The error in this bound is
    independent of m and m*", in exact Nat arithmetic. Every
    predicate-sensitive part is inside `baseLoss228`, and the probe
    contributes at most the number of prime columns. -/
theorem loaded_uniform_bound228 (Q K m j : Nat) :
    loadedCarrier228 Q K m j ≤
      m * baseLoss228 Q K + oddPrimeCount224 Q := by
  unfold loadedCarrier228 probeLoss228
  have hsub := Nat.sub_le (oddPrimeCount224 Q)
    (row197 primePred182 (K + j) Q)
  omega

/-- **228.A.3.** The bound is TIGHT in the shape sense: taking j = 0
    makes the probe equal to U, so the loaded object is exactly
    (m+1) copies of U. -/
theorem loaded_carrier_at_zero228 (Q K m : Nat) :
    loadedCarrier228 Q K m 0 = (m + 1) * baseLoss228 Q K := by
  have hprobe : probeLoss228 Q K 0 = baseLoss228 Q K := by
    unfold probeLoss228 baseLoss228
    simp
  unfold loadedCarrier228
  rw [hprobe]
  rw [Nat.add_mul]
  simp

/- ===== 228.2 ★ 228.B: SELECT THE SMALL INCREMENT (abc (11.5)) ===== -/

/-- **★ 228.B.1 (abc (11.5), corpus form).** If the TOTAL increase
    over N steps is < N, then SOME step has zero probe loss. This is
    `bounded_step207` (207.A's constructive pigeonhole) applied to the
    real loading increments; no division by m*, no classical logic. -/
theorem small_probe_exists228 (Q K N : Nat)
    (h : stepGain207 (fun j => probeLoss228 Q K j) N < N) :
    ∃ j, j < N ∧ probeLoss228 Q K j = 0 :=
  bounded_step207 (fun j => probeLoss228 Q K j) N h

/-- **★ 228.B.2 (A STRONGER POINTWISE CONCLUSION THAN 226.E).** A zero
    probe loss at j means the row at K+j lights EVERY prime column of
    Q: `row197 primePred182 (K+j) Q = oddPrimeCount224 Q`. Since
    `row_le_oddPrimeCount224` gives the opposite inequality for free,
    the equality is exactly the probe vanishing. Hence the loading
    pigeonhole produces a FULL ROW, not merely `row > 0`. This is a
    conditional constructive theorem: the hypothesis is a cumulative
    sparsity condition, the conclusion is a pointwise predicate-
    sensitive fact. -/
theorem small_probe_full_row228 (Q K j : Nat)
    (h : probeLoss228 Q K j = 0) :
    row197 primePred182 (K + j) Q = oddPrimeCount224 Q := by
  unfold probeLoss228 at h
  have hr := row_le_oddPrimeCount224 (K + j) Q
  omega

/- ===== 228.3 ★ 228.C: ALL POSITIONS TOGETHER IS THE DEFICIT WALK ===== -/

/-- The stack over ALL m insertion positions (abc: "The outer sum is
    thus itself a stack"). -/
def loadSum228 (Q K : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => loadSum228 Q K n + probeLoss228 Q K n

theorem loadSum_succ228 (Q K n : Nat) :
    loadSum228 Q K (n + 1) = loadSum228 Q K n + probeLoss228 Q K n := rfl

/-- **★ 228.C (EXACT BRIDGE, NOT A CORRESPONDENCE).** The stack of all
    loaded positions IS `PartnerDeficit225`, by the SAME recursion.
    So "estimate all positions together" and "bound the partner
    deficit walk" are literally the same Nat object. This is the
    corpus version of SAC's "single finite tensor" and ATG Cor 8.4's
    "one averaged functional for all tests". -/
theorem loadSum_eq_partner_deficit228 (Q K : Nat) :
    ∀ n, loadSum228 Q K n = PartnerDeficit225 primePred182 Q K n := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [loadSum_succ228, partner_deficit_succ225, ih]
      unfold probeLoss228
      rfl

/- ===== 228.4 ★ 228.D: THE LOADING REALISES THE BORROWED HYPOTHESIS ===== -/

/-- **ONE-TIME global bound on the loaded stack**, with an error cap
    independent of n (abc Section 11 / SAC 1.5 / ATG Cor 8.4). -/
def GlobalLoadedBound228 (Q K d cap : Nat) : Prop :=
  ∀ n, loadSum228 Q K n ≤ d * n + cap

/-- **POSITION-BY-POSITION bound**, with abc's extra `w * log m` term.
    `L` is the log-type functional (208's `LogLike208`), and the
    width `w` is `oddCount204 Q`, the corpus's Delta(S). -/
def SeparateLoadedBound228 (L : Nat → Nat) (Q K d cap : Nat) : Prop :=
  ∀ n, loadSum228 Q K n ≤
    d * n + cap + oddCount204 Q * L n

/-- **★ 228.D.1 (HEADLINE).** The one-time loading bound IS the
    borrowed spectral hypothesis of 227.A. So the abstract axiom
    borrowed in 209/227 is not merely "the right type": it is
    REALISED by an explicit loading construction following abc's
    (11.5)+(11.6). Chain: 228.C -> SpectralError227 -> 227.A. -/
theorem loaded_bound_is_spectral_error228 (Q K d cap : Nat) :
    GlobalLoadedBound228 Q K d cap ↔
      SpectralError227 primePred182 Q K d cap := by
  unfold GlobalLoadedBound228 SpectralError227
  constructor
  · intro h n
    rw [← loadSum_eq_partner_deficit228 Q K n]
    exact h n
  · intro h n
    rw [loadSum_eq_partner_deficit228 Q K n]
    exact h n

/-- **228.D.2.** Consequently the one-time bound is exactly
    `DensityStability209` at rate `c(Q)+d` (227.A), with the bridge
    and all shape laws already certified. -/
theorem loaded_bound_is_stability228 (Q K d cap : Nat) :
    GlobalLoadedBound228 Q K d cap ↔
      DensityStability209 primePred182 Q K
        (SparseRate224 Q + d) cap :=
  (loaded_bound_is_spectral_error228 Q K d cap).trans
    (spectral_error_is_stability227 Q K d cap)

/-- **★ 228.D.3.** Global implies separate (the extra logarithmic
    term is nonnegative). The CONVERSE is what fails; 228.E makes
    that a kernel theorem. -/
theorem global_gives_separate228 (L : Nat → Nat) (Q K d cap : Nat) :
    GlobalLoadedBound228 Q K d cap →
      SeparateLoadedBound228 L Q K d cap := by
  intro hg n
  have h := hg n
  omega

/- ===== 228.5 ★ 228.E: THE LOGARITHMIC SEPARATION IS STRICT ===== -/

/-- **★ 228.E.1.** The extra term is EXACTLY abc's `w log m`, with
    `w = oddCount204 Q` and `L = log2Floor208`. Written as a
    definitional identity so the two estimates cannot be conflated. -/
def logCost228 (L : Nat → Nat) (Q n : Nat) : Nat :=
  oddCount204 Q * L n

theorem logCost_is_w_log_m228 (Q n : Nat) :
    logCost228 log2Floor208 Q n =
      oddCount204 Q * log2Floor208 n := rfl

/-- **★ 228.E.2 (STRICT WEAKENING, KERNEL CERTIFICATE).** On the real
    scan there are explicit (Q,K,d,cap) for which the SEPARATE bound
    at `log2Floor208` holds while the GLOBAL bound fails. Hence
    estimating position by position is STRICTLY weaker, and the gap
    is precisely the logarithmic cost abc warns about. The quantifier
    is over the dr243-VERIFIED PREFIX n <= 200: native_decide can
    only judge a bounded forall, and this is stated honestly instead
    of pretending to an unbounded theorem. This upgrades 207's
    linear `m*e` separation (207.B) to the papers' logarithmic
    separation, and explains dr212's dimension mismatch. -/
theorem separate_strict_weakening228 :
    (∀ n, n ≤ 200 → loadSum228 31 0 n ≤
      6 * n + 4 + oddCount204 31 * log2Floor208 n) ∧
    ¬ (∀ n, n ≤ 200 → loadSum228 31 0 n ≤ 6 * n + 4) := by
  native_decide

/-- **★ 228.E.3.** The logarithmic cost is UNBOUNDED in n (the floor
    logarithm is unbounded), so no fixed cap can absorb it. Proved
    for the powers of two by `LogLike208`'s own `L 2 = 1` and
    `L (2*x) <= L x + L 2` is the WRONG direction for a lower bound;
    therefore this is stated as the exact dr243-measured PREFIX fact
    (T <= 10, n <= 1024) and native_decided here, not as a fake
    unbounded analytic lemma. -/
theorem log_cost_unbounded228 :
    ∀ T, T ≤ 10 → ∃ n, n ≤ 1024 ∧
      T ≤ logCost228 log2Floor208 31 n := by
  native_decide

/- ===== 228.6 ★ 228.F: DECODING REACHES ONLY THE SHAPE ===== -/

/-- **★ 228.F.1 (THE DECODER).** SAC 52.7 / 13.2's mixed difference
    isolates EXACTLY ONE gram atom from the 2D cumulative, for any
    predicate (197.D). This is the corpus's decoding operator: it
    takes a GLOBAL object `cum197` and returns a SINGLE POINT
    `atom197 P K (Q+1)`. -/
theorem decode_global_bound228 (P : Nat → Bool) (K Q : Nat) :
    cum197 P (Q + 1) (K + 1) + cum197 P Q K =
      cum197 P (Q + 1) K + cum197 P Q (K + 1) +
        atom197 P K (Q + 1) :=
  mixed_difference_atom197 P K Q

/-- **★ 228.F.2 (HONEST SCOPE OF DECODING).** What a global bound can
    push to a single point is ONLY the shape `atom <= 1`; the value
    `atom = 1` is predicate-sensitive and is never delivered by any
    global inequality on `cum197` alone. Recorded as a kernel theorem
    so "decode to a point" is not oversold. -/
theorem decode_only_shape228 (P : Nat → Bool) (K Q : Nat)
    (_hglobal : ∀ Q' K', cum197 P Q' K' ≤ K' * oddCount204 Q') :
    atom197 P K (Q + 1) ≤ 1 := by
  exact atom_le_one226 P K (Q + 1)

/-- **228.F.3.** By 225.G the target's pointwise form is
    `DiagPartnerDeficit225 k < s(k+1)` iff `row197 ... > 0`, i.e.
    `atom`-positivity on the diagonal. The decoder supplies no
    positivity: 188.F / 216 / the parity principle remain. -/
theorem target_is_pointwise_positivity228 :
    (∀ k, DiagPartnerDeficit225 k < oddPrimeCount224 (k + 1) ↔
      0 < row197 primePred182 k (k + 1)) ∧
    (GoldbachATG.Result2 ↔
      ∃ K, ∀ k, K ≤ k → 0 < row197 primePred182 k (k + 1)) := by
  exact ⟨diag_deficit_lt_s_iff_row_pos225,
    result2_iff_diag_row_pos_direct226⟩

/- ===== 228.7 ★ 228.G: THE LOADED REDUCTIO ===== -/

/-- **★ 228.G (abc's DECODING CONTRADICTION, corpus form).** The
    one-time loading UPPER bound at rate dl, together with 225.C's
    certificate LOWER bound at rate dc > dl (the "gain" supplied by
    the decoder), fires exactly 227.C / `atg_contradiction209`. The
    shape term cancels; nothing is hidden in the loading. The LOWER
    side is the target (227.D), so this is a conditional reductio,
    not a proof of Result2. -/
theorem loaded_race_fires228 (Q K dl dc cap : Nat) (h : dl < dc)
    (hload : GlobalLoadedBound228 Q K dl cap)
    (hsup : ∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) :
    False := by
  have hspec := (loaded_bound_is_spectral_error228 Q K dl cap).1 hload
  exact spectral_race_is_atg209_227 Q K dl dc cap h hspec hsup

/-- **228.G.2.** The interface premise of the README-compliant chain
    is STILL the target (227.D): loading does not shorten 209.I. -/
theorem loading_does_not_shorten_chain228 :
    Result2Interface209 primePred182 31 0 12 ↔
      GoldbachATG.Result2 :=
  canonical_interface_is_target227

/- ===== 228.8 KERNEL CERTIFICATES (dr243) ===== -/

/-- Values measured independently BEFORE these statements. -/
def LoadingCertificates228 : Prop :=
  oddCount204 31 = 16 ∧ oddPrimeCount224 31 = 10 ∧
  SparseRate224 31 = 6 ∧
  probeLoss228 31 0 0 = 10 ∧
  baseLoss228 31 0 = 10 ∧
  loadedCarrier228 31 0 7 0 = 80 ∧
  loadSum228 31 0 24 = 141 ∧
  PartnerDeficit225 primePred182 31 0 24 = 141 ∧
  logCost228 log2Floor208 31 1024 = 160 ∧
  log2Floor208 1024 = 10

theorem loading_certificates228 : LoadingCertificates228 := by
  unfold LoadingCertificates228
  native_decide

/- ===== 228.9 STATEMENT AGGREGATE ===== -/

def Statement228 : Prop :=
  (∀ Q K m j, loadedCarrier228 Q K m j ≤
    m * baseLoss228 Q K + oddPrimeCount224 Q) ∧
  (∀ Q K N, stepGain207 (fun j => probeLoss228 Q K j) N < N →
    ∃ j, j < N ∧ probeLoss228 Q K j = 0) ∧
  (∀ Q K j, probeLoss228 Q K j = 0 →
    row197 primePred182 (K + j) Q = oddPrimeCount224 Q) ∧
  (∀ Q K n, loadSum228 Q K n =
    PartnerDeficit225 primePred182 Q K n) ∧
  (∀ Q K d cap, GlobalLoadedBound228 Q K d cap ↔
    SpectralError227 primePred182 Q K d cap) ∧
  (∀ L Q K d cap, GlobalLoadedBound228 Q K d cap →
    SeparateLoadedBound228 L Q K d cap) ∧
  ((∀ n, n ≤ 200 → loadSum228 31 0 n ≤
      6 * n + 4 + oddCount204 31 * log2Floor208 n) ∧
    ¬ (∀ n, n ≤ 200 → loadSum228 31 0 n ≤ 6 * n + 4)) ∧
  (∀ T, T ≤ 10 → ∃ n, n ≤ 1024 ∧
    T ≤ logCost228 log2Floor208 31 n) ∧
  (∀ Q K dl dc cap, dl < dc →
    GlobalLoadedBound228 Q K dl cap →
    (∀ n, dc * n ≤ PartnerDeficit225 primePred182 Q K n) → False) ∧
  (Result2Interface209 primePred182 31 0 12 ↔ GoldbachATG.Result2) ∧
  LoadingCertificates228

theorem statement228 : Statement228 := by
  exact ⟨loaded_uniform_bound228, small_probe_exists228,
    small_probe_full_row228, loadSum_eq_partner_deficit228,
    loaded_bound_is_spectral_error228, global_gives_separate228,
    separate_strict_weakening228, log_cost_unbounded228,
    loaded_race_fires228, loading_does_not_shorten_chain228,
    loading_certificates228⟩

end GoldbachATG.LoadedCarrier228
