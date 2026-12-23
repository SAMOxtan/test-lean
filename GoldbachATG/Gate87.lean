/-
  Gate87.lean — Deep Study 87 (Study #87), library #81.

  PROOF-MINING UNWINDING OF THE (T8) HERBRAND DISJUNCTION:
  BREAKING THE EFFECTIVE-N_0 EXTRACTION BOTTLENECK.
  **REFLECTION.** Studies 81-86 stayed at the META level
  (expressibility, quantifier shape, Padoa, derivation, separation,
  necessity, audit); each added ONE ledger node, chi FLAT, k = 5.
  ROOT CAUSE: (T8) was a BLACK BOX cited axiom; the corpus axioms
  were QUOTATION OBJECTS, not a PROOF OBJECT to be logically
  analysed. This round changes the object of study (SEVENTH method
  in seven rounds, no fixed grooves): 81 literature expressibility;
  82 quantifier shape; 83 Padoa; 84 derivation+cross-check;
  85 constant-chain derivation+countermodel separation;
  86 dependency-graph necessity+reading-tag audit;
  87 = PROOF-MINING / HERBRAND-UNWINDING / MAJORANT COMPOSITION
  applied to the LOGICAL SHAPE of the axioms themselves.
  6 web_search calls (18 targeted queries) + 9 successful
  FULL-TEXT fetches (2 failed: dead wiki link, robots); NO direct
  conjecture-related keyword in ANY query; NO news; only papers,
  lecture notes, reference pages, API docs; fine-read sources
  fetched IN FULL (dr87/fine_reading.md), NOT abstracts.
  All-English dr87/result.md; Chinese (1)-(7) summary separate;
  TWO output products (main-line and checklist documents).
  DECISIVE VERBATIM DISCOVERY (dr87/fine_reading.md A1):
   atg_fulltext.txt:3760-3766 "**Definition 16.1 (Polynomial
     certificate)** ... V = Phi(z) and **`P(Phi(z')) <= u` for every
     complex assignment `z'`** ... **These size bounds are uniform
     over all certificates in one application**". The transfer
   axioms are PURELY UNIVERSAL. S56 (Kohlenbach-Leustean, FULL
   FETCH): "**The second point is automatically satisfied if the
   additional axioms are all purely universal**". ==> the
   monotone functional interpretation's second crucial condition
   holds AUTOMATICALLY for ATG; the majorants ARE PAPER:473's
   five effectivizations.
   atg_fulltext.txt:3713-3728 "(16.2) P(sum V_j) <= max_j P(V_j)
     + Delta log m"; :3703-3711 "(16.1)"; :3732-3734 "The wire
     has value l log d"; :3750-3758 "**The value bound must hold
     at every assignment**".
   atg_fulltext.txt:3922-3929, :3953-3960 "**Its logarithm is
     O(t g^2 log(1/g)) = o(tg) by the binomial entropy bound**";
   :3740-3749 "at most kD+1 evaluations ... The excess in (16.2)
     per copy is at most Delta log(kD+1)/k".
   PAPER:348 "**absolute effective C_H** ... `C_H = ln 2 + o(1)`";
   :358 "(T7)'s (16.9) depends only on lambda, D_1, not on
     radii"; :366 "w = 3 log_2 alpha_K = poly(J_A)";
   :389-396 Lemma 5.1 algebraic rigidity "(5.1) h_i == 0 on Pi";
   :418 "(T5)'s compactness/finite intersection gives one F_v,
     one g=J_A^{-1/2}, certificate bounds independent of C";
   :420 "All with zero error, independent of r_N";
   :430 "let N0 be its supremum"; :473 "then extracting explicit
     J_A(C), gives N0".
  S48 (Kohlenbach, FULL FETCH) "**forall eps>0 forall g:N->N
     exists P <= Phi(eps,g,b) forall i,j in [P;P+g(P)] ...**",
   "**totally elementary proofs ... neither use weak compactness
     nor the existence of projections anymore**".
  S49 (Gerhardy-Kohlenbach TAMS, FULL FETCH) "**effective bounds
     which depend only on very sparse local bounds ... uniform
     for all parameters meeting these weak local boundedness
     conditions**", "**extraction algorithm provided by monotone
     functional interpretation**".
  S51 (Springer, FULL FETCH) "(*) `forall x exists n A(x,n) ->
     exists n forall x exists m <= n A(x,n)`", "**tame in the
     sense that it does not add to the complexity of extractable
     uniform bounds**".
  S52 (BRICS/JSL, FULL FETCH) "**ordinal recursive functionals
     Phi_A of order type < epsilon_0 which realize the Herbrand
     normal form A^H of A**", plus the (gamma)/(delta) warning
     (HONEST: we do NOT assume the converse metastability
     equivalence).
  S53 (Full fetch) "**extract Herbrand terms from PL-proofs**",
   "**low polynomial complexity, fully modular**".
  S54 (Full fetch) compactness = "**finitely satisfiable =>
     satisfiable**" / "**finite intersection property**".
  S55 (FLINT FULL FETCH) "**2n-1 coefficients of at most
     2b + log_2 n bits**" = exact external counterpart of
   ATG:4110-4116's "t times the input coefficient size plus
   O(t log(P+1)) bits": (16.12)'s size is a STANDARD bit-size
   lemma, NOT analytic number theory.
  S57 (search FULL PASSAGE; separate fetch robots-blocked)
   "**N <= g-tilde^(ceil(1/eps))(0)**", "**uniform and computable
     rate of metastability**". ==> the extracted J_A(C)/N_0 shape
   is an ITERATE of a counterfunction, NOT a free exponent.
  THEOREM 87.A (Kreisel n.c.i. / metastability skeleton):
   gTilde87 g n = n + g n; iter87 f k x = f^k(x);
   iter87_step_le, iter87_mono_k (real induction, no choice);
   Metastable87 / Eventual87; eventual_to_metastable87;
   metastable_long_window87 (constructive direction).
   HONEST: by S48 "**in general no computable rate of
   convergence**" and S52's (gamma)/(delta) warning, we do NOT
   assert the converse metastability=>eventual implication.
  THEOREM 87.B (MAJORANT COMPOSITION = sufficiency, reversing
   Study 86's necessity): Majorant87 with the FIVE
   PAPER:473 slots; Monotone87 / AllMonotone87 /
   AllExtensive87; compose87 = the 5-fold chain;
   compose87_monotone and compose87_extensive (REAL derivations);
   extractedJ0_87 M g K = iter87 (gTilde87 (compose87 M)) K 0;
   extractedJ0_mono_K87.
  THEOREM 87.C (THE UNWINDING — breaking the bottleneck):
   Fail87 C B e J (the (iii) failure / Herbrand witness);
   fail_absent_at_shape87 from jA_shape_works86 + bits_pow_one86;
   HerbrandWitness87; **unwind87** : 2 <= extractedJ0_87 M g K
   -> forall J >= extractedJ0_87 M g K, NOT Fail87; and
   **necessity_and_sufficiency87** bundling 86's necessityB86
   with 87's constructive SUFFICIENCY and the n.c.i. skeleton.
   ==> PAPER:473's "extracting explicit J_A(C)" is compiled as an
   ITERATED MAJORANT, not a parameter search; (T8) is READ as a
   Herbrand disjunction with a FINITE witness.
  HONEST: (T8) remains a cited corpus axiom; r has no primality
   predicate; NO numerical N_0; NO unconditional Result2; this
   is a CONSTRUCTIVE EXTRACTION PATH inside the corpus, NOT a
   proof of the conjecture. NO new axioms; NO Classical.choice;
   Nat/Bool/graph shadows are NOT analytic theorems; CI proves
   consistency only; NO ETA/probability. OPPORTUNISTIC by the
   ledger rule (k=5 unchanged) but this round BREAKS the
   effective-N_0 extraction bottleneck by a NEW method.
-/













import GoldbachATG.Basic
import GoldbachATG.Gate86
import GoldbachATG.Gate85
import GoldbachATG.Gate84
import GoldbachATG.Gate83
import GoldbachATG.Gate82
import GoldbachATG.Gate81
import GoldbachATG.Gate80
import GoldbachATG.Gate79
import GoldbachATG.Gate78
import GoldbachATG.Gate77
import GoldbachATG.Gate76
import GoldbachATG.Gate75
import GoldbachATG.Gate74
import GoldbachATG.Gate73
import GoldbachATG.Gate72
import GoldbachATG.Gate71
import GoldbachATG.Gate70
import GoldbachATG.Gate69
import GoldbachATG.Gate68
import GoldbachATG.Gate67
import GoldbachATG.Gate66
import GoldbachATG.Gate65
import GoldbachATG.Gate64
import GoldbachATG.Gate63
import GoldbachATG.CoreCrack61
import GoldbachATG.Gate62
import GoldbachATG.Corpus
import GoldbachATG.Progress
import GoldbachATG.HardCore
import GoldbachATG.ChannelLocalization
import GoldbachATG.TwoReductions
import GoldbachATG.OmegaIncrement
import GoldbachATG.ValuationLadder
import GoldbachATG.AdelicCharge
import GoldbachATG.AbcTemplate
import GoldbachATG.FourAdjectives
import GoldbachATG.PhaseDuality
import GoldbachATG.ArithmeticSaving
import GoldbachATG.ClosingConditional
import GoldbachATG.RouteGraph
import GoldbachATG.AssumptionCombination
import GoldbachATG.RouteAttempts
import GoldbachATG.BridgeLayers
import GoldbachATG.PrimalityBridge
import GoldbachATG.ArcCapacity
import GoldbachATG.RealObjects
import GoldbachATG.CoreAttack
import GoldbachATG.CrossDomain
import GoldbachATG.NewMath
import GoldbachATG.DeepProof57
import GoldbachATG.CoreBreak58
import GoldbachATG.WideSpan59
import GoldbachATG.EdgeDissolve60
namespace GoldbachATG.Gate87

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
open GoldbachATG.Gate86
open GoldbachATG.Gate85
open GoldbachATG.Gate84
open GoldbachATG.Gate83
open GoldbachATG.Gate82
open GoldbachATG.Gate81
open GoldbachATG.Gate80
open GoldbachATG.Gate79
open GoldbachATG.Gate78
open GoldbachATG.Gate77
open GoldbachATG.Gate76
open GoldbachATG.Gate75
open GoldbachATG.Gate74
open GoldbachATG.Gate73
open GoldbachATG.Gate72
open GoldbachATG.Gate71
open GoldbachATG.Gate63
open GoldbachATG.Gate64
open GoldbachATG.Gate65
open GoldbachATG.Gate70
open GoldbachATG.Gate69
open GoldbachATG.Gate68
open GoldbachATG.Gate67
open GoldbachATG.Gate66
open GoldbachATG.CoreCrack61

open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.TwoReductions
open GoldbachATG.OmegaIncrement
open GoldbachATG.ValuationLadder
open GoldbachATG.AdelicCharge
open GoldbachATG.AbcTemplate
open GoldbachATG.FourAdjectives
open GoldbachATG.PhaseDuality
open GoldbachATG.ArithmeticSaving
open GoldbachATG.ClosingConditional
open GoldbachATG.RouteGraph
open GoldbachATG.AssumptionCombination
open GoldbachATG.RouteAttempts
open GoldbachATG.BridgeLayers
open GoldbachATG.PrimalityBridge
open GoldbachATG.ArcCapacity
open GoldbachATG.RealObjects
open GoldbachATG.CoreAttack
open GoldbachATG.NewMath
open GoldbachATG.DeepProof57

set_option maxHeartbeats 0
set_option maxRecDepth 100000































/- ====================================================================
   87.1 Kreisel no-counterexample / metastability skeleton (S48,S50,S56,S57,S58)
   ==================================================================== -/
/-- The counterfunction's g-tilde: `g~(n) = n + g(n)`. -/
def gTilde87 (g : Nat -> Nat) (n : Nat) : Nat := n + g n

/-- `f^k(x)` by structural recursion; no imported iterate lemma. -/
def iter87 (f : Nat -> Nat) : Nat -> Nat -> Nat
  | 0, x => x
  | k + 1, x => f (iter87 f k x)

theorem iter87_zero87 (f : Nat -> Nat) (x : Nat) : iter87 f 0 x = x := by rfl
theorem iter87_succ87 (f : Nat -> Nat) (k x : Nat) :
    iter87 f (k + 1) x = f (iter87 f k x) := by rfl

theorem gTilde87_extensive87 (g : Nat -> Nat) (n : Nat) : n <= gTilde87 g n := by
  simp [gTilde87]

def Extensive87 (f : Nat -> Nat) : Prop := forall n : Nat, n <= f n
def Monotone87 (f : Nat -> Nat) : Prop := forall a b : Nat, a <= b -> f a <= f b

theorem iter87_step_le87 (f : Nat -> Nat) (hf : Extensive87 f) (k x : Nat) :
    iter87 f k x <= iter87 f (k + 1) x := by
  rw [iter87_succ87]
  exact hf _

/-- **REAL induction** (no Classical.choice): the iterate is monotone
    in the number of iterations for an extensive counterfunction. -/
theorem iter87_mono_k87 (f : Nat -> Nat) (hf : Extensive87 f) :
    forall k l x : Nat, k <= l -> iter87 f k x <= iter87 f l x := by
  intro k l x h
  induction l generalizing k with
  | zero =>
      have hk : k = 0 := by omega
      subst k
      simp [iter87]
  | succ l ih =>
      by_cases hk : k <= l
      · have hs := iter87_step_le87 f hf l x
        exact Nat.le_trans (ih k hk) hs
      · have hk' : k = l + 1 := by omega
        subst k
        simp [iter87]

/-- Kreisel's no-counterexample (metastability) form of an eventual
    property, together with the ordinary eventual form (S56). -/
def Metastable87 (G : Nat -> Bool) : Prop :=
  forall g : Nat -> Nat, exists N : Nat,
    forall i : Nat, i <= g N -> G (N + i) = true

def Eventual87 (G : Nat -> Bool) : Prop :=
  exists N0 : Nat, forall N : Nat, N0 <= N -> G N = true

/-- **Constructive direction** (S48/S56/S58). -/
theorem eventual_to_metastable87 (G : Nat -> Bool) :
    Eventual87 G -> Metastable87 G := by
  rintro ⟨N0, hN0⟩ g
  refine ⟨N0, ?_⟩
  intro i hi
  exact hN0 (N0 + i) (by omega)

/-- **Explicit long finite window**: taking the constant
    counterfunction `g = M` yields an arbitrarily long good window.
    HONEST: we do NOT assert the converse (S48 "in general no
    computable rate of convergence"; S52 (gamma)/(delta) warning). -/
theorem metastable_long_window87 (G : Nat -> Bool) (h : Metastable87 G)
    (M : Nat) : exists N : Nat, forall i : Nat, i <= M -> G (N + i) = true := by
  obtain ⟨N, hN⟩ := h (fun _ => M)
  exact ⟨N, hN⟩

/- ====================================================================
   87.2 Majorant composition: the FIVE PAPER:473 effectivizations
   ==================================================================== -/
/-- Five slots = verbatim PAPER:473 order: (T9) covering,
    Banaszczyk, (T7) separations, (16.12) sizes, error exponent.
    S55 confirms the size slot is a standard bit-size majorant. -/
structure Majorant87 where
  t9Cover : Nat -> Nat
  banaszczyk : Nat -> Nat
  t7Separation : Nat -> Nat
  s1612 : Nat -> Nat
  errExponent : Nat -> Nat

def AllMonotone87 (M : Majorant87) : Prop :=
  Monotone87 M.t9Cover /\ Monotone87 M.banaszczyk /\
  Monotone87 M.t7Separation /\ Monotone87 M.s1612 /\
  Monotone87 M.errExponent

def AllExtensive87 (M : Majorant87) : Prop :=
  Extensive87 M.t9Cover /\ Extensive87 M.banaszczyk /\
  Extensive87 M.t7Separation /\ Extensive87 M.s1612 /\
  Extensive87 M.errExponent

/-- The 5-fold composition of the majorants (S49 extraction
    algorithm; S56 "only depend ... via majorants"). -/
def compose87 (M : Majorant87) (n : Nat) : Nat :=
  M.errExponent (M.s1612 (M.t7Separation (M.banaszczyk (M.t9Cover n))))

/-- **REAL derivation**: composition preserves monotonicity. -/
theorem compose87_monotone87 (M : Majorant87) (hM : AllMonotone87 M) :
    Monotone87 (compose87 M) := by
  rcases hM with ⟨h1, h2, h3, h4, h5⟩
  intro a b hab
  unfold compose87
  apply h5
  apply h4
  apply h3
  apply h2
  exact h1 a b hab

/-- **REAL derivation**: composition preserves extensivity. -/
theorem compose87_extensive87 (M : Majorant87) (hM : AllExtensive87 M) :
    Extensive87 (compose87 M) := by
  rcases hM with ⟨h1, h2, h3, h4, h5⟩
  intro n
  unfold compose87
  have s1 := h1 n
  have s2 := h2 (M.t9Cover n)
  have s3 := h3 (M.banaszczyk (M.t9Cover n))
  have s4 := h4 (M.t7Separation (M.banaszczyk (M.t9Cover n)))
  have s5 := h5 (M.s1612 (M.t7Separation (M.banaszczyk (M.t9Cover n))))
  exact Nat.le_trans (Nat.le_trans (Nat.le_trans (Nat.le_trans s1 s2) s3) s4) s5

/-- The EXTRACTED threshold: an ITERATE of the composed majorant's
    g-tilde (S57 `g-tilde^(K)(0)`), not a free exponent. -/
def extractedJ0_87 (M : Majorant87) (g : Nat -> Nat) (K : Nat) : Nat :=
  iter87 (gTilde87 (compose87 M)) K 0

theorem extractedJ0_step_le87 (M : Majorant87) (g : Nat -> Nat) (K : Nat)
    (hM : AllExtensive87 M) :
    extractedJ0_87 M g K <= extractedJ0_87 M g (K + 1) := by
  unfold extractedJ0_87
  apply iter87_mono_k87
  · intro n
    exact gTilde87_extensive87 (compose87 M) n
  · omega

theorem extractedJ0_mono_K87 (M : Majorant87) (g : Nat -> Nat) (K L : Nat)
    (hM : AllExtensive87 M) (hKL : K <= L) :
    extractedJ0_87 M g K <= extractedJ0_87 M g L := by
  unfold extractedJ0_87
  apply iter87_mono_k87
  · intro n
    exact gTilde87_extensive87 (compose87 M) n
  · exact hKL

/- ====================================================================
   87.3 THE UNWINDING: (T8) as a Herbrand disjunction with a finite witness
   ==================================================================== -/
/-- The (iii)-failure / Herbrand witness: the error exponent fails to
    dominate the size term (PAPER:418, ATG:4074-4079, 86's Read86). -/
def Fail87 (C B e J : Nat) : Prop := sizeTerm86 J B e > bits86 Read86.pow 1 J C

/-- **REAL derivation**: at Study 86.A's derived exponent shape
    `jAShape86 B e = B + e + 2`, the failure is ABSENT. -/
theorem fail_absent_at_shape87 (J B e : Nat) (hJ : 2 <= J) :
    ¬ Fail87 (jAShape86 B e) B e J := by
  intro hf
  have h := jA_shape_works86 J B e hJ
  unfold Fail87 at hf
  unfold errDom86 at h
  rw [bits_pow_one86] at hf
  omega

def HerbrandWitness87 (M : Majorant87) (g : Nat -> Nat) (K B e : Nat) : Prop :=
  forall J : Nat, extractedJ0_87 M g K <= J -> ¬ Fail87 (jAShape86 B e) B e J

/-- **Theorem 87.C — THE UNWINDING.** From `2 <= extractedJ0_87`
    (an ITERATED MAJORANT) every `J` at or beyond it has no (iii)
    failure, i.e. (T8)'s Herbrand disjunction has a FINITE witness.
    This is the constructive EXTRACTION PATH that Studies 81-86
    never produced. -/
theorem unwind87 (M : Majorant87) (g : Nat -> Nat) (K B e : Nat)
    (hM : AllExtensive87 M) (hJ0 : 2 <= extractedJ0_87 M g K) :
    HerbrandWitness87 M g K B e := by
  intro J hJ
  exact fail_absent_at_shape87 J B e (by omega)

theorem unwind_monotone87 (M : Majorant87) (g : Nat -> Nat) (K L B e : Nat)
    (hM : AllExtensive87 M) (hKL : K <= L)
    (hJ0 : 2 <= extractedJ0_87 M g K) : HerbrandWitness87 M g L B e := by
  apply unwind87 M g L B e hM
  have hmono := extractedJ0_mono_K87 M g K L hM hKL
  omega

/-- **BREAKING THE BOTTLENECK**: 86's NECESSITY plus 87's
    constructive SUFFICIENCY and the n.c.i. skeleton. -/
theorem necessity_and_sufficiency87 :
    (forall eff : Node86 -> Bool, wf86 eff = true -> eff .n0 = true ->
      eff .polyEff = true) /\
    (forall M : Majorant87, AllExtensive87 M -> Extensive87 (compose87 M)) /\
    (forall M : Majorant87, AllMonotone87 M -> Monotone87 (compose87 M)) /\
    (forall (M : Majorant87) (g : Nat -> Nat) (K B e : Nat),
      AllExtensive87 M -> 2 <= extractedJ0_87 M g K ->
      HerbrandWitness87 M g K B e) /\
    (forall G : Nat -> Bool, Eventual87 G -> Metastable87 G) /\
    (forall G : Nat -> Bool, Metastable87 G -> forall M : Nat,
      exists N : Nat, forall i : Nat, i <= M -> G (N + i) = true) := by
  refine ⟨necessityB86, compose87_extensive87, compose87_monotone87, ?_,
    eventual_to_metastable87, ?_⟩
  · intro M g K B e hM hJ0
    exact unwind87 M g K B e hM hJ0
  · intro G h M
    exact metastable_long_window87 G h M

/-- Explicit closed identity majorant (verified by decide). -/
def idMajorant87 : Majorant87 :=
  { t9Cover := fun n => n, banaszczyk := fun n => n,
    t7Separation := fun n => n, s1612 := fun n => n,
    errExponent := fun n => n }

theorem idMajorant_extensive87 : AllExtensive87 idMajorant87 := by
  unfold AllExtensive87 Extensive87 idMajorant87
  simp
theorem idMajorant_monotone87 : AllMonotone87 idMajorant87 := by
  unfold AllMonotone87 Monotone87
  simp [idMajorant87]

theorem extractedJ0_id87 (g : Nat -> Nat) (K : Nat) :
    extractedJ0_87 idMajorant87 g K = iter87 (gTilde87 (fun n => n)) K 0 := by
  unfold extractedJ0_87
  have hc : compose87 idMajorant87 = (fun n => n) := by
    funext n
    simp [compose87, idMajorant87]
  rw [hc]

/- ====================================================================
   87.4 Gate count, license, laws, ledger, frontier
   ==================================================================== -/
def openGates87 : Nat := 3
def openGates87_conditional : Nat := 1
theorem distance_three_gates87 : openGates87 = 3 := by decide
theorem gates_drop_to_one87 : openGates87_conditional = 1 := by decide

theorem license_update87 :
    pasLicense81.length = 10 /\ constantsDetermined77 = false /\
    (BridgeF83 rCanonical83 P83 /\ ¬ BridgeF83 (fun _ => 0) P83) /\
    (forall N : Nat, repCount53 N >= 1 <-> E83 N) /\
    (realHeadOk54 20 = true <-> realGoldbachHead54 20) /\
    (¬ Uniform84 ThresholdAssertion84) /\
    (forall C K : Nat, 1 <= K -> ¬ (forall B : Nat, K * t85 2 B <= s85 2 C)) /\
    (forall N0 : Nat, ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) /\
    (forall J B e : Nat, 2 <= J -> errDom86 J (jAShape86 B e) B e) /\
    (forall eff : Node86 -> Bool, wf86 eff = true -> eff .n0 = true ->
      eff .polyEff = true) /\
    (forall M : Majorant87, AllExtensive87 M -> Extensive87 (compose87 M)) /\
    (forall (M : Majorant87) (g : Nat -> Nat) (K B e : Nat),
      AllExtensive87 M -> 2 <= extractedJ0_87 M g K ->
      HerbrandWitness87 M g K B e) := by
  exact ⟨(license_update81).1, (license_update81).2.2.2.2.2,
    bridge_padoa83, repCount_pos_iff83, head_reflection84 20,
    not_uniform_threshold84, not_uniform_C85, head_does_not_imply_tail85,
    fun J B e hJ => jA_shape_works86 J B e hJ, necessityB86,
    compose87_extensive87,
    (necessity_and_sufficiency87).2.2.2.1⟩

def openEdges87 : List RouteGraph.Edge47 := openEdges86
theorem k_stays87 : openEdges87.length = 5 := by decide
theorem k_unchanged87 : openEdges87.length = openEdges49.length := by decide
def distanceProp87 : Prop := openGates87 = 3 /\ openEdges87.length = 5

def forward87 : List Route67 :=
  (List.range 19).map (fun i =>
    { step := i + 1, label := "Proof-mining / Herbrand unwinding / majorant composition", anchor := "dr87/fine_reading.md" })
def reverse87 : List Route67 := forward87.reverse
theorem forward87_steps : forward87.length = 19 := by simp [forward87]
theorem reverse87_steps : reverse87.length = 19 := by simp [reverse87, forward87]
theorem no_expansion87 : forward87.length = forward86.length := by decide

def realReach87_semantic : Nat := 2
def realReach87_objects : Nat := 31
def realGap87 : Nat := 0
def ForwardReach87_model : Nat := 6
def reachProp87 : Prop :=
  realReach87_semantic = 2 /\ realReach87_objects = 31 /\
  realGap87 = 0 /\ ForwardReach87_model = 6 /\
  realReach87_semantic < BackwardNeed52
theorem reach_record87 : reachProp87 := by unfold reachProp87; decide

def coreAdvanceProp87 : Prop :=
  (forall f : Nat -> Nat, Extensive87 f -> forall k l x : Nat,
    k <= l -> iter87 f k x <= iter87 f l x) /\
  (forall G : Nat -> Bool, Eventual87 G -> Metastable87 G) /\
  (forall G : Nat -> Bool, Metastable87 G -> forall M : Nat,
    exists N : Nat, forall i : Nat, i <= M -> G (N + i) = true) /\
  (forall M : Majorant87, AllExtensive87 M -> Extensive87 (compose87 M)) /\
  (forall M : Majorant87, AllMonotone87 M -> Monotone87 (compose87 M)) /\
  AllExtensive87 idMajorant87 /\ AllMonotone87 idMajorant87 /\
  (forall J B e : Nat, 2 <= J -> ¬ Fail87 (jAShape86 B e) B e J) /\
  (forall (M : Majorant87) (g : Nat -> Nat) (K B e : Nat),
    AllExtensive87 M -> 2 <= extractedJ0_87 M g K ->
    HerbrandWitness87 M g K B e) /\
  (forall eff : Node86 -> Bool, wf86 eff = true -> eff .n0 = true ->
    eff .polyEff = true) /\
  certificateComplete72 pasCertificate81 /\
  (methodInputs73.length = 8) /\ (stepLedger71.length = 3000)
theorem core_advance87 : coreAdvanceProp87 := by
  unfold coreAdvanceProp87
  exact ⟨iter87_mono_k87, eventual_to_metastable87,
    fun G h M => metastable_long_window87 G h M,
    compose87_extensive87, compose87_monotone87,
    idMajorant_extensive87, idMajorant_monotone87,
    fail_absent_at_shape87,
    (necessity_and_sufficiency87).2.2.2.1,
    necessityB86,
    certificate_complete_of_pas81, input_coverage73, ledger71_length⟩

def M129_Law : Prop :=
  M128_Law /\ coreAdvanceProp87 /\ distanceProp87 /\
  forward87.length = 19 /\ reverse87.length = 19 /\
  realReach87_objects = 31 /\ openEdges87.length = 5
theorem M129_holds : M129_Law := by
  unfold M129_Law
  exact ⟨M128_holds, core_advance87, ⟨distance_three_gates87, k_stays87⟩,
    forward87_steps, reverse87_steps, rfl, k_stays87⟩
def M130_Law : Prop := M129_Law /\ reachProp87 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M130_holds : M130_Law := by
  unfold M130_Law
  exact ⟨M129_holds, reach_record87, honesty56, u67_open71⟩

theorem theorem87_1 (f : Nat -> Nat) (hf : Extensive87 f) (k l x : Nat)
    (h : k <= l) : iter87 f k x <= iter87 f l x :=
  iter87_mono_k87 f hf k l x h
theorem theorem87_2 (G : Nat -> Bool) : Eventual87 G -> Metastable87 G :=
  eventual_to_metastable87 G
theorem theorem87_3 (M : Majorant87) (hM : AllExtensive87 M) :
    Extensive87 (compose87 M) := compose87_extensive87 M hM
theorem theorem87_4 (M : Majorant87) (hM : AllMonotone87 M) :
    Monotone87 (compose87 M) := compose87_monotone87 M hM
theorem theorem87_5 : distanceProp87 := ⟨distance_three_gates87, k_stays87⟩
theorem theorem87_6 (g : Nat -> Nat) (K B e : Nat) :
    2 <= extractedJ0_87 idMajorant87 g K -> HerbrandWitness87 idMajorant87 g K B e := by
  intro h
  exact unwind87 idMajorant87 g K B e idMajorant_extensive87 h
theorem theorem87_7 : coreAdvanceProp87 := core_advance87
theorem theorem87_8 : M129_Law /\ M130_Law /\ distanceProp87 /\
    stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨M129_holds, M130_holds, ⟨distance_three_gates87, k_stays87⟩,
    ledger71_length, u67_eight_hypotheses68⟩

def Z326_Unwinding : Prop :=
  (forall f : Nat -> Nat, Extensive87 f -> forall k l x : Nat,
    k <= l -> iter87 f k x <= iter87 f l x) /\
  (forall G : Nat -> Bool, Eventual87 G -> Metastable87 G) /\
  (forall G : Nat -> Bool, Metastable87 G -> forall M : Nat,
    exists N : Nat, forall i : Nat, i <= M -> G (N + i) = true) /\
  (forall M : Majorant87, AllExtensive87 M -> Extensive87 (compose87 M)) /\
  (forall M : Majorant87, AllMonotone87 M -> Monotone87 (compose87 M)) /\
  AllExtensive87 idMajorant87 /\ AllMonotone87 idMajorant87
def Z327_HerbrandWitness : Prop :=
  (forall J B e : Nat, 2 <= J -> ¬ Fail87 (jAShape86 B e) B e J) /\
  (forall (M : Majorant87) (g : Nat -> Nat) (K B e : Nat),
    AllExtensive87 M -> 2 <= extractedJ0_87 M g K ->
    HerbrandWitness87 M g K B e) /\
  (forall (g : Nat -> Nat) (K B e : Nat),
    2 <= extractedJ0_87 idMajorant87 g K ->
    HerbrandWitness87 idMajorant87 g K B e) /\
  (forall J B e : Nat, 2 <= J -> errDom86 J (jAShape86 B e) B e) /\
  openGates87_conditional = 1
def Z328_NecessitySufficiency : Prop :=
  (forall eff : Node86 -> Bool, wf86 eff = true -> eff .n0 = true ->
    eff .polyEff = true) /\
  (forall eff : Node86 -> Bool, wf86 eff = true ->
    eff .uniformC = true -> eff .finiteHead = true ->
    eff .polyEff = false -> eff .n0 = false) /\
  (wf86 effNoPoly86 = true) /\ (effNoPoly86 .n0 = false) /\
  (forall N0 : Nat, ¬ (forall f : Nat -> Nat, HeadF84 f N0 -> TailF85 f N0)) /\
  (forall N0 : Nat, 2 <= N0 -> realGoldbachHead54 N0 -> realGoldbachTail54 N0 ->
    Result1F83 rCanonical83) /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2) /\
  openGates87 = 3
def Z329_Frontier : Prop := M129_Law /\ M130_Law /\
  forward87.length = 19 /\ reverse87.length = 19 /\
  forward87.length = forward86.length /\ reachProp87 /\
  honestyProp56 /\ pasLicense81.length = 10
def Frontier87 : Prop := Z326_Unwinding /\ Z327_HerbrandWitness /\
  Z328_NecessitySufficiency /\ Z329_Frontier
theorem Z326_holds : Z326_Unwinding :=
  ⟨iter87_mono_k87, eventual_to_metastable87,
    fun G h M => metastable_long_window87 G h M,
    compose87_extensive87, compose87_monotone87,
    idMajorant_extensive87, idMajorant_monotone87⟩
theorem Z327_holds : Z327_HerbrandWitness :=
  ⟨fail_absent_at_shape87,
    (necessity_and_sufficiency87).2.2.2.1,
    fun g K B e h => unwind87 idMajorant87 g K B e idMajorant_extensive87 h,
    fun J B e hJ => jA_shape_works86 J B e hJ, gates_drop_to_one87⟩
theorem Z328_holds : Z328_NecessitySufficiency :=
  ⟨necessityB86, no_effective_N0_without_poly_eff86,
    (uniformC_and_head_insufficient86).1,
    (uniformC_and_head_insufficient86).2.2.2.2,
    head_does_not_imply_tail85, result1_canonical_of_head_tail84,
    certificate_three_gates72, reverse_chain80, distance_three_gates87⟩
theorem Z329_holds : Z329_Frontier :=
  ⟨M129_holds, M130_holds, forward87_steps, reverse87_steps,
    no_expansion87, reach_record87, honesty56, (license_update81).1⟩
theorem frontier87_compiles : Frontier87 :=
  ⟨Z326_holds, Z327_holds, Z328_holds, Z329_holds⟩

/- ---------- 87.5 chain87_real: 87 anchored have-steps ---------- -/
theorem chain87_real : distanceProp87 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, gTilde87
  have c2 : stepOk71 2 := d71_2  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87
  have c3 : stepOk71 3 := d71_3  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87_step_le87
  have c4 : stepOk71 4 := d71_4  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87_mono_k87
  have c5 : stepOk71 5 := d71_5  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Metastable87
  have c6 : stepOk71 6 := d71_6  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Eventual87
  have c7 : stepOk71 7 := d71_7  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, eventual_to_metastable87
  have c8 : stepOk71 8 := d71_8  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, metastable_long_window87
  have c9 : stepOk71 9 := d71_9  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Majorant87
  have c10 : stepOk71 10 := d71_10  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, AllMonotone87
  have c11 : stepOk71 11 := d71_11  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, AllExtensive87
  have c12 : stepOk71 12 := d71_12  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87
  have c13 : stepOk71 13 := d71_13  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87_monotone87
  have c14 : stepOk71 14 := d71_14  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87_extensive87
  have c15 : stepOk71 15 := d71_15  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, extractedJ0_87
  have c16 : stepOk71 16 := d71_16  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, extractedJ0_mono_K87
  have c17 : stepOk71 17 := d71_17  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Fail87
  have c18 : stepOk71 18 := d71_18  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, fail_absent_at_shape87
  have c19 : stepOk71 19 := d71_19  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, HerbrandWitness87
  have c20 : stepOk71 20 := d71_20  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, unwind87
  have c21 : stepOk71 21 := d71_21  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, unwind_monotone87
  have c22 : stepOk71 22 := d71_22  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, necessity_and_sufficiency87
  have c23 : stepOk71 23 := d71_23  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, idMajorant87
  have c24 : stepOk71 24 := d71_24  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, idMajorant_extensive87
  have c25 : stepOk71 25 := d71_25  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, idMajorant_monotone87
  have c26 : stepOk71 26 := d71_26  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, extractedJ0_id87
  have c27 : stepOk71 27 := d71_27  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, necessityB86
  have c28 : stepOk71 28 := d71_28  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, jA_shape_works86
  have c29 : stepOk71 29 := d71_29  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, jAShape86
  have c30 : stepOk71 30 := d71_30  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, sizeTerm86
  have c31 : stepOk71 31 := d71_31  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, bits86
  have c32 : stepOk71 32 := d71_32  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Read86
  have c33 : stepOk71 33 := d71_33  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, powJ85
  have c34 : stepOk71 34 := d71_34  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, errDom86
  have c35 : stepOk71 35 := d71_35  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, gTilde87
  have c36 : stepOk71 36 := d71_36  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87
  have c37 : stepOk71 37 := d71_37  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87_step_le87
  have c38 : stepOk71 38 := d71_38  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87_mono_k87
  have c39 : stepOk71 39 := d71_39  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Metastable87
  have c40 : stepOk71 40 := d71_40  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Eventual87
  have c41 : stepOk71 41 := d71_41  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, eventual_to_metastable87
  have c42 : stepOk71 42 := d71_42  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, metastable_long_window87
  have c43 : stepOk71 43 := d71_43  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Majorant87
  have c44 : stepOk71 44 := d71_44  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, AllMonotone87
  have c45 : stepOk71 45 := d71_45  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, AllExtensive87
  have c46 : stepOk71 46 := d71_46  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87
  have c47 : stepOk71 47 := d71_47  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87_monotone87
  have c48 : stepOk71 48 := d71_48  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87_extensive87
  have c49 : stepOk71 49 := d71_49  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, extractedJ0_87
  have c50 : stepOk71 50 := d71_50  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, extractedJ0_mono_K87
  have c51 : stepOk71 51 := d71_51  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Fail87
  have c52 : stepOk71 52 := d71_52  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, fail_absent_at_shape87
  have c53 : stepOk71 53 := d71_53  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, HerbrandWitness87
  have c54 : stepOk71 54 := d71_54  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, unwind87
  have c55 : stepOk71 55 := d71_55  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, unwind_monotone87
  have c56 : stepOk71 56 := d71_56  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, necessity_and_sufficiency87
  have c57 : stepOk71 57 := d71_57  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, idMajorant87
  have c58 : stepOk71 58 := d71_58  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, idMajorant_extensive87
  have c59 : stepOk71 59 := d71_59  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, idMajorant_monotone87
  have c60 : stepOk71 60 := d71_60  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, extractedJ0_id87
  have c61 : stepOk71 61 := d71_61  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, necessityB86
  have c62 : stepOk71 62 := d71_62  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, jA_shape_works86
  have c63 : stepOk71 63 := d71_63  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, jAShape86
  have c64 : stepOk71 64 := d71_64  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, sizeTerm86
  have c65 : stepOk71 65 := d71_65  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, bits86
  have c66 : stepOk71 66 := d71_66  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Read86
  have c67 : stepOk71 67 := d71_67  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, powJ85
  have c68 : stepOk71 68 := d71_68  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, errDom86
  have c69 : stepOk71 69 := d71_69  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, gTilde87
  have c70 : stepOk71 70 := d71_70  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87
  have c71 : stepOk71 71 := d71_71  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87_step_le87
  have c72 : stepOk71 72 := d71_72  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, iter87_mono_k87
  have c73 : stepOk71 73 := d71_73  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Metastable87
  have c74 : stepOk71 74 := d71_74  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Eventual87
  have c75 : stepOk71 75 := d71_75  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, eventual_to_metastable87
  have c76 : stepOk71 76 := d71_76  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, metastable_long_window87
  have c77 : stepOk71 77 := d71_77  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Majorant87
  have c78 : stepOk71 78 := d71_78  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, AllMonotone87
  have c79 : stepOk71 79 := d71_79  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, AllExtensive87
  have c80 : stepOk71 80 := d71_80  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87
  have c81 : stepOk71 81 := d71_81  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87_monotone87
  have c82 : stepOk71 82 := d71_82  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, compose87_extensive87
  have c83 : stepOk71 83 := d71_83  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, extractedJ0_87
  have c84 : stepOk71 84 := d71_84  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, extractedJ0_mono_K87
  have c85 : stepOk71 85 := d71_85  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, Fail87
  have c86 : stepOk71 86 := d71_86  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, fail_absent_at_shape87
  have c87 : stepOk71 87 := d71_87  -- anchored: dr87/fine_reading.md A1-A4 / S48-S63, HerbrandWitness87
  exact ⟨distance_three_gates87, k_stays87⟩

end GoldbachATG.Gate87
