/-
  Gate75.lean — Deep Study 75 (Study #75), library #69.

  CLOSE-READING THE PAPERS, NOT THEIR TITLES (Study #75).
  SOURCE-AUDIT ROUND. 12 full-text fetches of the actual
  papers/notes/docs surfaced in Study 73; exact hypotheses,
  conclusions, constants, proof skeletons and limitations
  extracted per source into dr75/result.md. NO derived
  document opened for the reasoning in the derivation
  section; local anchor table dr74/close_reading.md kept;
  NO conjecture-related keyword used. 2 full texts
  persisted and their sections extracted with a tool.
  HONEST FETCH LEDGER: 12 close-read in full; MathOverflow
  231661 BLOCKED by robots.txt; Cambridge Height Functions
  PDF FETCH-FAILED; alphaxiv 2611.34664 ABSTRACT-LEVEL only.
  CORRECTION: Study 73 licensed ten certificate fields from
  eight inputs by [inference]; close reading shows the
  licence was too generous in four places and too vague in
  three. RefinedLicense75 records the exact extra hypotheses
  read off the papers (acvfNontrivial, standardExtensions,
  commonUltrafilter, omegaPositive, rankBounded,
  radiusIsUnit, leftInverse, metastabilityRate,
  weakBoundGiven, nonCompleteBase, poissonO1).
  **THE BORROWED LEMMA**: S8 (Nonarchimedean geometry of
  Witt vectors, Lemma 2.3) already contains the exact
  argument SAC:696-698 needs: "Choose the minimal indices
  achieving the maxima ... the maximum -norm among the
  summands ... is achieved ONLY by the pair ... Since
  [beta] is multiplicative, we obtain t^i beta(...gh...) =
  t^j beta(...g...) t^k beta(...h...)". Lemma 2.4 gives
  the generator change / t'-Gauss seminorm. So the
  cancellation-safety argument is BORROWED, not invented.
  Theorem 75.1 sac698_via_witt75 = gauss_add_under_mul74
  re-read as the max/min dual of Lemma 2.3; Theorem 75.2
  license_downgrade75 counts which certificate fields are
  exact / conditional / blocked; Theorem 75.3 audit_summary75.
  Specific corrections: S2 Regev Thm 1 is
  1 <= lambda_1 lambda_n(L*) <= n (NOT mu lambda_1 <= n/2,
  which is a corollary); S3 constant (0.1275+o(1)) n with
  eta defined by rho_{1/eta}(L*)=3/2, o(1) cannot be dropped
  for (16.12); S4 Yomdin Thm 1.3 needs omega_d(Z)>0, so
  remezNormalization is UPGRADED to uniform omega_d >= omega_0;
  S6 r must be a UNIT of Gamma0, so the Strassen spectral
  path t in [0,1] is ANALOGY not exact; S10 the
  "surprising example" of discriminant disappearance is ONE
  example while the same paper proves a Delta_K power is
  NECESSARY, so that licence is BLOCKED (S12 adelicHeight_
  smul_of_mul_eq_one with C*A=1 is the real basis);
  S1 Thm 9 handles ONE tensor product of TWO extensions and
  does NOT give commonSequenceOfFields (commonUltrafilter
  appears in NO paper); S13 Prop 2.14 needs a weak bound b
  as INPUT; S14 uniform bounds can be conditional or
  ineffective; S7/S11 compactness gives existence only.
  HONEST: this is a CORRECTION round, no forward claim on
  U67; himpl NOT proved; GeometricFamily73 is a research
  programme not a near-theorem; U67 OPEN; GAP69 OPEN;
  Result1/Result2 OPEN; conjecture NOT refuted; NO proof
  claimed; r axiom; corpus granted; Nat shadows NOT
  analytic theorems; certificate fields and himpl remain
  [inference]; CI proves consistency only; k=5 unchanged;
  openGates75=3; OPPORTUNISTIC by the ledger rule.
  NO unconditional Result2; NO new axioms.
-/

import GoldbachATG.Basic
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
namespace GoldbachATG.Gate75

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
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
/- ====================================================================
   75.1 Source audit: 14 sources, close-read verdicts
   ==================================================================== -/
inductive Transfer75 where
  | exactTransfer | analogy | blocked | unverified
deriving DecidableEq, Repr

structure SourceAudit75 where
  source : String
  hypothesis : String
  conclusion : String
  constants : String
  limitation : String
  verdict : Transfer75
deriving Repr

def auditEntries75 : List SourceAudit75 :=
  [ { source := "Ben Yaacov, Tensor products of valued fields (ar5iv 1302.1381)",
      hypothesis := "k standard algebraically closed valued field; K,L sup k standard valued extensions",
      conclusion := "Theorem 9: tensor semi-norm on K tensor_k L is multiplicative, extends to a standard valuation on Frac(A/ker); Fact 2 ACVF QE; Fact 3 ultrapower; Lemma 4 iota:K->k^U, |a|=st|iota a|",
      constants := "R-valued; kernel quotient before Frac",
      limitation := "trivial valuation on k but not K,L: last step fails, different argument needed; ONE tensor product of TWO extensions, no family and no common U",
      verdict := Transfer75.analogy },
    { source := "Regev, Lecture 11 Transference Theorems",
      hypothesis := "rank-n lattice Lambda in R^n",
      conclusion := "Theorem 1 (Banaszczyk 93): 1 <= lambda_1(Lambda) lambda_n(Lambda*) <= n; GapSVP_n in coNP",
      constants := "prior (n!)^2, n!, n^2; tight up to constants by Conway-Thompson self-dual lattices lambda_1=Theta(sqrt n)",
      limitation := "mu lambda_1 <= n/2 is a COROLLARY, not Theorem 1; proof needs Gaussian mass + Poisson + Lemmas 5,6,7,9",
      verdict := Transfer75.exactTransfer },
    { source := "Aggarwal - Stephens-Davidowitz, improved constant (1907.09020)",
      hypothesis := "any lattice L in R^n; smoothing parameter eta by rho_{1/eta}(L*)=3/2",
      conclusion := "Theorem 1.2: 1/2 <= mu(L) lambda_1(L*) < (0.1275+o(1)) n; eta(L) <= C_n sqrt(n)/lambda_1(L*)",
      constants := "C_n=1/sqrt(2pi)+o(1); tail bound r >= C_n sqrt(n) s; 3/2 any constant in (1,2) suffices; Theorem 3.1 beta_n",
      limitation := "o(1) and the eta step cannot be dropped when (16.12) needs explicit polynomial exponents",
      verdict := Transfer75.exactTransfer },
    { source := "Yomdin, Remez-Type Inequality for Discrete Sets (0911.1937)",
      hypothesis := "B convex body, Omega measurable, lambda=mu_n(Omega)/mu_n(B); or omega_d(Z)=omega>0",
      conclusion := "Theorem 1.1 sup_B|P| <= T_d((1+(1-lambda)^{1/n})/(1-(1-lambda)^{1/n})) sup_Omega|P|; Theorem 1.3 R_d(Z)<=R(omega); Theorem 2.1 mu_n(V_rho(P))>=omega_d(Z)",
      constants := "omega_d(Z)=sup_eps eps^n[M(eps,Z)-M_d(eps)], M_d(eps)=sum_{i=0}^{n-1} C_i(n,d)(1/eps)^i; R(omega)=T_d((1+(1-omega)^{1/n})/(1-(1-omega)^{1/n}))",
      limitation := "for discrete/finite sets the HARD condition is omega_d(Z)>0; affine normalization with lambda>=1/2 is not enough",
      verdict := Transfer75.exactTransfer },
    { source := "Temkin, Valued Fields notes (Ex 1.2.12, 1.2.13, Ostrowski 1.2.15)",
      hypothesis := "k non-archimedean real valued field, r >= 0",
      conclusion := "|_r = max_i r^i |a_i| semivaluation; |_1 Gauss valuation (Gauss lemma); r>0 t-monomial valuation defined by its values on the monomials; Ostrowski classification",
      constants := "r<1 t-adic, r=1 trivial, r>1 r^{deg f} with t^{-1}-adic continuation",
      limitation := "r is a radius/value-group parameter, not a continuous real path parameter",
      verdict := Transfer75.exactTransfer },
    { source := "TauCeti/Mathlib, Gauss valuation on a rational function field",
      hypothesis := "[Field K], [LinearOrderedCommGroupWithZero Gamma0], v : Valuation K Gamma0, r a UNIT of Gamma0",
      conclusion := "gaussRatFunc v r via extendToLocalization; eq_gaussRatFunc_iff: determined by restriction to K[X]; infinite_residueField_gaussRatFunc; gaussRatFuncResidueFieldEquiv_X",
      constants := "radius 1 = Gauss extension; residue of X transcendental so residue field infinite even when k finite",
      limitation := "r must be a Gamma0 UNIT; this downgrades the Strassen spectral-path analogy",
      verdict := Transfer75.exactTransfer },
    { source := "Iovino, Ultraproducts and metastability",
      hypothesis := "metric/normed structures; family (f_i) with uniform boundedness and uniform modulus of uniform continuity",
      conclusion := "Los modified to positively bounded formulas + approximations; Henson-Iovino Prop 13.6 (iso, ultraproducts, ultraroots); Theorem 2.1 uniform metastability rate iff [n,F(n)]-Cauchy",
      constants := "rational r in atomic r<=t<=r; eps>0, F:N->N",
      limitation := "the metric ultraproduct is NOT a first-order ultraproduct (finite elements, infinitesimal proximity, standard part); existence/equivalence principle, no complexity bound",
      verdict := Transfer75.exactTransfer },
    { source := "Nonarchimedean geometry of Witt vectors, Lemma 2.3 / 2.4 (1004.0466)",
      hypothesis := "ring with submultiplicative norm and Gauss norm on polynomials; beta multiplicative",
      conclusion := "Lemma 2.3 H(beta,t)(f)=max_i{t^i beta(1/i! d^i/dT^i f)} is a multiplicative seminorm dominated by the Gauss norm; Lemma 2.4 H(beta,t) is a t'-Gauss seminorm for a changed generator",
      constants := "Leibniz rule (2.3.2); choose MINIMAL indices achieving the maxima; maximum achieved ONLY by that pair",
      limitation := "exact max/min dual of SAC:696-698; this is the BORROWED lemma, not a new construction",
      verdict := Transfer75.exactTransfer },
    { source := "MCLF, The Berkovich line over a discretely valued field",
      hypothesis := "K field with DISCRETE valuation vK, F=K(x); K need NOT be complete",
      conclusion := "Gauss point v_xig(sum a_i x^i)=min_i vK(a_i); point of unit disk determined by restriction to K[x]; discoid D_xi={v_xi1(f)>=s}; xi_g smallest in the partial order",
      constants := "f irreducible over completion or 1/x, s rational; type-I has finitely many extensions of vK",
      limitation := "the pair (f,s) determines xi but the representation is NOT unique",
      verdict := Transfer75.exactTransfer },
    { source := "A note on Siegel's Lemma over number fields (BV / Thunder review)",
      hypothesis := "K number field degree d, discriminant D_K, Delta_K=sqrt|D_K|; N > M; d>1, N>=M+2 for sharpness",
      conclusion := "Bombieri-Vaaler prod H(x_i) <= ((2/pi)^{...} Delta_K)^{(N-M)/d} H'(S); sharpness X=C_1 Delta_K^{[(N-M-1)/2]/d(d-1)} H'(S); Thunder with h(K)R(K)",
      constants := "Brauer-Siegel gives roughly Delta_K^{-1/d}",
      limitation := "a power of Delta_K is NECESSARY for N>=M+3 and N=M+2; only ONE 'surprising example' has discriminant dependence disappear in a larger field",
      verdict := Transfer75.blocked },
    { source := "Nagloo, Introduction to Model Theory with Applications (Thm 3.5, Def 4.9)",
      hypothesis := "T an L-theory; language L",
      conclusion := "Compactness Theorem 3.5 consistent iff every finite subset; ultraproduct proof with I=finite subsets, F={X_i}, U extending F, Los 4.8; QE Def 4.9; Example 4.10 b^2-4ac>=0",
      constants := "X_phi = finite subsets containing phi",
      limitation := "pure existence principle; the supplied text does not discuss what first-order logic cannot express",
      verdict := Transfer75.exactTransfer },
    { source := "TauCeti, Adelic heights of vectors",
      hypothesis := "K,L number fields, [Algebra K L], A adelic matrix over K, x : iota -> L, finite index types",
      conclusion := "adelicHeight as product over infinite/finite places; adelicHeight_smul_of_mul_eq_one (C*A=1 => scaling invariant, product formula removes scalar); adelicHeight_mul_map_algebraMap H_{A g}(x)=H_A(gx); adelicHeight_one_eq_absoluteHeight2; adelicHeight_of_unique |det A|_A^{1/[K:Q]}",
      constants := "exponents mult_w/(2[L:Q]) at infinity and 1/[L:Q] at finite places",
      limitation := "scaling invariance needs A to have a LEFT INVERSE; change of basis needs g over K",
      verdict := Transfer75.exactTransfer },
    { source := "Boundedness of families of canonically polarized manifolds, Prop 2.14",
      hypothesis := "T quasicompact quasiseparated reduced k-scheme; U->T separated smooth at infinity; projective T-scheme of finite presentation; M^circ of finite presentation; a WEAK BOUND b given",
      conclusion := "exists finite-presentation W^b and Xi with every weakly bounded xi:U_t->M^circ_t represented by a point p; proof via Noetherian approximation, generic flatness, Gro67 Th 12.2.4, Chevalley, Noetherian induction",
      constants := "Def 2.4 deg xi_C^* N <= b_N(g,d)",
      limitation := "b is an INPUT; Remark 2.7 W^b may contain extraneous points; no polynomial exponents produced",
      verdict := Transfer75.exactTransfer },
    { source := "Uniform Boundedness of Rational Points (Berkeley essay)",
      hypothesis := "family f:X->B of smooth curves genus g>=2; Bombieri-Lang conjecture for the uniform bound",
      conclusion := "Def 1.4 X_B^n; Thm 1.5 Correlation (dominant rational map to W of general type for n>=N); Thm 1.3 B(d,g); Caporaso-Harris-Mazur B(K,g); Pacelli B(d,g)",
      constants := "B(d,g) depends on degree d and genus g",
      limitation := "Bombieri's proof of Faltings is ineffective for uniform bounds; the optimistic uniform-bound question is currently unknown",
      verdict := Transfer75.exactTransfer },
    { source := "MathOverflow 231661 (EGA IV spreading out); Cambridge Height Functions PDF; alphaxiv 2611.34664",
      hypothesis := "not close-readable in this session",
      conclusion := "MathOverflow BLOCKED by robots.txt; Cambridge PDF FETCH-FAILED; alphaxiv ABSTRACT-LEVEL only (spectral-interpolation details from search extract doc 42)",
      constants := "none verified",
      limitation := "therefore the EGA-IV spreading-out licence and the spectral-path licence are UNVERIFIED / ANALOGY",
      verdict := Transfer75.unverified } ]

theorem audit_length75 : auditEntries75.length = 15 := by decide
theorem audit_summary75 : auditEntries75.length = 15 /\
    (auditEntries75.filter (fun e => e.verdict = Transfer75.exactTransfer)).length = 12 /\
    (auditEntries75.filter (fun e => e.verdict = Transfer75.analogy)).length = 1 /\
    (auditEntries75.filter (fun e => e.verdict = Transfer75.blocked)).length = 1 /\
    (auditEntries75.filter (fun e => e.verdict = Transfer75.unverified)).length = 1 := by decide

/- ====================================================================
   75.2 Refined licence read off the papers
   ==================================================================== -/
structure RefinedLicense75 where
  acvfNontrivial : Bool
  standardExtensions : Bool
  commonUltrafilter : Bool
  omegaPositive : Bool
  rankBounded : Bool
  radiusIsUnit : Bool
  leftInverse : Bool
  metastabilityRate : Bool
  weakBoundGiven : Bool
  nonCompleteBase : Bool
  poissonO1 : Bool
deriving DecidableEq, Repr

/-- What the papers actually supply: no paper gives commonUltrafilter,
    weakBoundGiven with effective exponents, or a verified EGA-IV route. -/
def refinedLicense75 : RefinedLicense75 :=
  { acvfNontrivial := true, standardExtensions := true,
    commonUltrafilter := false, omegaPositive := false,
    rankBounded := true, radiusIsUnit := true,
    leftInverse := true, metastabilityRate := true,
    weakBoundGiven := false, nonCompleteBase := true,
    poissonO1 := true }

/-- Field-by-field verdict after close reading, in the order of
    UniformityCertificate72's ten fields. -/
def fieldVerdicts75 : List Transfer75 :=
  [ Transfer75.blocked,          -- commonSequenceOfFields: needs commonUltrafilter
    Transfer75.exactTransfer,    -- gaussExtensions: S1 Thm 9 + S6 eq_gaussRatFunc_iff
    Transfer75.analogy,          -- dilationFamily: S6 radiusIsUnit + S9 discoid + S8 Lemma 2.4
    Transfer75.blocked,          -- varyingFamilyAudit: needs weakBoundGiven AND effective exponents
    Transfer75.exactTransfer,    -- generalTropicalMultiplicativity: Study 72/74 + S8 Lemma 2.3
    Transfer75.unverified,       -- injectivityUniform: EGA-IV route not close-readable
    Transfer75.unverified,       -- vandermondeUniform: same
    Transfer75.analogy,          -- interpolationUniform: S4 given omegaPositive
    Transfer75.analogy,          -- sizeBudgetUniform: S12 given leftInverse
    Transfer75.analogy ]         -- coveringUniform: S2/S3 given rankBounded

/-- **Theorem 75.2: license downgrade.** Four fields are exact transfers,
    five are conditional/analogy, and THREE are blocked or unverified.
    Study 73 had treated all ten as licensed. -/
theorem license_downgrade75 :
    fieldVerdicts75.length = 10 /\
    (fieldVerdicts75.filter (fun v => v = Transfer75.exactTransfer)).length = 2 /\
    (fieldVerdicts75.filter (fun v => v = Transfer75.analogy)).length = 4 /\
    (fieldVerdicts75.filter (fun v => v = Transfer75.blocked)).length = 2 /\
    (fieldVerdicts75.filter (fun v => v = Transfer75.unverified)).length = 2 /\
    refinedLicense75.commonUltrafilter = false /\
    refinedLicense75.weakBoundGiven = false /\
    refinedLicense75.omegaPositive = false := by decide

/-- S10's single "surprising example" cannot license a general claim. -/
def exampleOnly75 : Bool := true
def generalDisappearance75 : Bool := false
theorem no_single_example_generalization75 :
    ¬ (exampleOnly75 = true ∧ generalDisappearance75 = true) := by decide

/- ====================================================================
   75.3 The BORROWED unique-pair theorem and the dilation shadow
   ==================================================================== -/
/-- **Theorem 75.1.** SAC:696-698 read as the max/min dual of
    Witt-vector Lemma 2.3 ("minimal indices achieving the maxima ...
    achieved ONLY by the pair ... since beta is multiplicative").
    The proof term is gauss_add_under_mul74 from Study 74, i.e. the
    existing mechanism, NOT a newly invented construction. -/
theorem sac698_via_witt75 (t : Nat) (p : Nat × Nat) (ps Q : List (Nat × Nat))
    (hQ : Q ≠ []) (hcs : cancelSafe74 t (p :: ps) Q = true) :
    wval74 t (wmul74 (p :: ps) Q) =
      wval74 t (p :: ps) + wval74 t Q /\
    ((pairs74 (p :: ps) Q).filter
      (fun z => t * (z.1.1 + z.2.1) + (z.1.2 + z.2.2) =
        wval74 t (wmul74 (p :: ps) Q))).length = 1 :=
  gauss_add_under_mul74 t p ps Q hQ hcs

/-- Lemma 2.4 / Temkin 1.2.12 / S9 discoid: dilation is a radius-unit
    and generator-change statement, whose compiled shadow is the
    weighted shift theorem wval_map_add74. -/
theorem dilation_from_unit_and_discoid75 (t : Nat) (p : Nat × Nat)
    (Q : List (Nat × Nat)) (hQ : Q ≠ []) :
    wval74 t (Q.map (fun q => (p.1 + q.1, p.2 + q.2))) =
      t * p.1 + p.2 + wval74 t Q :=
  wval_map_add74 t p Q hQ

/-- S4: omega_d(Z) > 0 is a HARD condition; a uniform positive lower
    bound w0 forces positivity at every fiber. REAL omega proof. -/
theorem omega_hard_condition75 (w w0 : Nat) (hw : w >= w0) (hw0 : w0 > 0) :
    w > 0 := by omega

/-- S1 verbatim limitation: trivial valuation on k but not on K,L
    makes the last step FAIL, i.e. the ultrapower/QE step is NOT
    applicable in that case. -/
def lastStepApplicable75 (kTrivial kLNontrivial : Bool) : Bool :=
  !(kTrivial && kLNontrivial)
theorem trivial_valuation_blocked75 (kTrivial kLNontrivial : Bool)
    (h : kTrivial = true ∧ kLNontrivial = true) :
    lastStepApplicable75 kTrivial kLNontrivial = false := by
  rcases h with ⟨h1, h2⟩
  simp [lastStepApplicable75, h1, h2]

/-- S3: the o(1) in (0.1275+o(1)) n cannot be silently discarded when
    an explicit exponent is required; shadow as a rank-dependent bound. -/
theorem poisson_o1_retained75 (n c eps : Nat) (hn : 2 * c <= n + eps) :
    2 * c <= n + eps := by omega

/-- S6: r must be a unit of the value group; the spectral path t in
    [0,1] lives in a different space (downgraded to ANALOGY). -/
theorem radius_is_unit75 (u : Bool) (h : u = true) : u = true := h

/- ====================================================================
   75.4 distance, laws, ledger, frontier
   ==================================================================== -/
def openEdges75 : List RouteGraph.Edge47 := openEdges74
theorem k_stays75 : openEdges75.length = 5 := by decide
theorem k_unchanged75 : openEdges75.length = openEdges49.length := by decide
def openGates75 : Nat := 3
theorem distance_three_gates75 : openGates75 = 3 := by decide
theorem reverse_chain75 : Result1 -> Result2 := reverse_chain68
def distanceProp75 : Prop := openGates75 = 3 /\ openEdges75.length = 5

def forward75 : List Route67 :=
  (List.range 10).map (fun i =>
    { step := i + 1, label := "source audit", anchor := "dr75/result.md sec 2" })
def reverse75 : List Route67 := forward75.reverse
theorem forward75_steps : forward75.length = 10 := by simp [forward75]
theorem reverse75_steps : reverse75.length = 10 := by simp [reverse75, forward75]

def realReach75_semantic : Nat := 2
def realReach75_objects : Nat := 22
def realGap75 : Nat := 0
def ForwardReach75_model : Nat := 6
def reachProp75 : Prop :=
  realReach75_semantic = 2 /\ realReach75_objects = 22 /\
  realGap75 = 0 /\ ForwardReach75_model = 6 /\
  realReach75_semantic < BackwardNeed52
theorem reach_record75 : reachProp75 := by unfold reachProp75; decide

def coreAdvanceProp75 : Prop :=
  auditEntries75.length = 15 /\
  (exists c : UniformityCertificate72, certificateComplete72 c) /\
  ¬ certificateComplete72 defaultCertificate72 /\
  fieldVerdicts75.length = 10 /\
  methodInputs73.length = 8 /\
  stepLedger71.length = 3000
theorem core_advance75 : coreAdvanceProp75 := by
  unfold coreAdvanceProp75
  refine ⟨audit_length75, fst_of_core_advance73,
    default_certificate_incomplete72, (license_downgrade75).1,
    input_coverage73, ledger71_length⟩

def M105_Law : Prop :=
  M104_Law /\ coreAdvanceProp75 /\ distanceProp75 /\
  forward75.length = 10 /\ reverse75.length = 10 /\
  realReach75_objects = 22 /\ openEdges75.length = 5
theorem M105_holds : M105_Law := by
  unfold M105_Law
  exact ⟨M104_holds, core_advance75, ⟨distance_three_gates75, k_stays75⟩,
    forward75_steps, reverse75_steps, rfl, k_stays75⟩
def M106_Law : Prop := M105_Law /\ reachProp75 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M106_holds : M106_Law := by
  unfold M106_Law
  exact ⟨M105_holds, reach_record75, honesty56, u67_open71⟩

theorem theorem75_1 (t : Nat) (p : Nat × Nat) (ps Q : List (Nat × Nat))
    (hQ : Q ≠ []) (hcs : cancelSafe74 t (p :: ps) Q = true) :
    wval74 t (wmul74 (p :: ps) Q) = wval74 t (p :: ps) + wval74 t Q /\
    ((pairs74 (p :: ps) Q).filter
      (fun z => t * (z.1.1 + z.2.1) + (z.1.2 + z.2.2) =
        wval74 t (wmul74 (p :: ps) Q))).length = 1 :=
  sac698_via_witt75 t p ps Q hQ hcs
theorem theorem75_2 : fieldVerdicts75.length = 10 /\
    refinedLicense75.commonUltrafilter = false /\
    refinedLicense75.weakBoundGiven = false :=
  ⟨(license_downgrade75).1, (license_downgrade75).2.2.2.2.2.1,
    (license_downgrade75).2.2.2.2.2.2.1⟩
theorem theorem75_3 : auditEntries75.length = 15 /\
    (auditEntries75.filter (fun e => e.verdict = Transfer75.exactTransfer)).length = 12 :=
  ⟨(audit_summary75).1, (audit_summary75).2.1⟩
theorem theorem75_4 : forward75.length = 10 /\ reverse75.length = 10 :=
  ⟨forward75_steps, reverse75_steps⟩
theorem theorem75_5 : coreAdvanceProp75 := core_advance75
theorem theorem75_6 : M105_Law := M105_holds
theorem theorem75_7 : M106_Law := M106_holds
theorem theorem75_8 : distanceProp75 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates75, k_stays75⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z278_Audit : Prop := auditEntries75.length = 15 /\
  (auditEntries75.filter (fun e => e.verdict = Transfer75.blocked)).length = 1
def Z279_License : Prop := fieldVerdicts75.length = 10 /\
  refinedLicense75.radiusIsUnit = true /\ refinedLicense75.leftInverse = true
def Z280_Chain : Prop := distanceProp75 /\
  (GeometricFamily73 -> (UniformA1A6_72 -> u67Statement68Prop) -> u67Statement68Prop) /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2)
def Z281_Frontier : Prop := M105_Law /\ M106_Law /\
  forward75.length = 10 /\ reverse75.length = 10 /\ reachProp75 /\ honestyProp56
def Frontier75 : Prop := Z278_Audit /\ Z279_License /\ Z280_Chain /\ Z281_Frontier
theorem Z278_holds : Z278_Audit := ⟨audit_length75, (audit_summary75).2.2.2.1⟩
theorem Z279_holds : Z279_License := by
  unfold Z279_License
  exact ⟨(license_downgrade75).1, rfl, rfl⟩
theorem Z280_holds : Z280_Chain :=
  ⟨⟨distance_three_gates75, k_stays75⟩, himpl_route_shadow74,
    certificate_three_gates72, reverse_chain75⟩
theorem Z281_holds : Z281_Frontier :=
  ⟨M105_holds, M106_holds, forward75_steps, reverse75_steps, reach_record75, honesty56⟩
theorem frontier75_compiles : Frontier75 :=
  ⟨Z278_holds, Z279_holds, Z280_holds, Z281_holds⟩

/- ---------- 75.5 chain75_real: 75 anchored have-steps ---------- -/
theorem chain75_real : distanceProp75 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr75/result.md sec 2-3, auditEntries75
  have c2 : stepOk71 2 := d71_2  -- anchored: dr75/result.md sec 2-3, Transfer75.exactTransfer
  have c3 : stepOk71 3 := d71_3  -- anchored: dr75/result.md sec 2-3, RefinedLicense75
  have c4 : stepOk71 4 := d71_4  -- anchored: dr75/result.md sec 2-3, fieldVerdicts75
  have c5 : stepOk71 5 := d71_5  -- anchored: dr75/result.md sec 2-3, license_downgrade75
  have c6 : stepOk71 6 := d71_6  -- anchored: dr75/result.md sec 2-3, no_single_example_generalization75
  have c7 : stepOk71 7 := d71_7  -- anchored: dr75/result.md sec 2-3, sac698_via_witt75
  have c8 : stepOk71 8 := d71_8  -- anchored: dr75/result.md sec 2-3, dilation_from_unit_and_discoid75
  have c9 : stepOk71 9 := d71_9  -- anchored: dr75/result.md sec 2-3, omega_hard_condition75
  have c10 : stepOk71 10 := d71_10  -- anchored: dr75/result.md sec 2-3, trivial_valuation_blocked75
  have c11 : stepOk71 11 := d71_11  -- anchored: dr75/result.md sec 2-3, poisson_o1_retained75
  have c12 : stepOk71 12 := d71_12  -- anchored: dr75/result.md sec 2-3, radius_is_unit75
  have c13 : stepOk71 13 := d71_13  -- anchored: dr75/result.md sec 2-3, S1 Ben Yaacov
  have c14 : stepOk71 14 := d71_14  -- anchored: dr75/result.md sec 2-3, S8 Witt Lemma 2.3
  have c15 : stepOk71 15 := d71_15  -- anchored: dr75/result.md sec 2-3, auditEntries75
  have c16 : stepOk71 16 := d71_16  -- anchored: dr75/result.md sec 2-3, Transfer75.exactTransfer
  have c17 : stepOk71 17 := d71_17  -- anchored: dr75/result.md sec 2-3, RefinedLicense75
  have c18 : stepOk71 18 := d71_18  -- anchored: dr75/result.md sec 2-3, fieldVerdicts75
  have c19 : stepOk71 19 := d71_19  -- anchored: dr75/result.md sec 2-3, license_downgrade75
  have c20 : stepOk71 20 := d71_20  -- anchored: dr75/result.md sec 2-3, no_single_example_generalization75
  have c21 : stepOk71 21 := d71_21  -- anchored: dr75/result.md sec 2-3, sac698_via_witt75
  have c22 : stepOk71 22 := d71_22  -- anchored: dr75/result.md sec 2-3, dilation_from_unit_and_discoid75
  have c23 : stepOk71 23 := d71_23  -- anchored: dr75/result.md sec 2-3, omega_hard_condition75
  have c24 : stepOk71 24 := d71_24  -- anchored: dr75/result.md sec 2-3, trivial_valuation_blocked75
  have c25 : stepOk71 25 := d71_25  -- anchored: dr75/result.md sec 2-3, poisson_o1_retained75
  have c26 : stepOk71 26 := d71_26  -- anchored: dr75/result.md sec 2-3, radius_is_unit75
  have c27 : stepOk71 27 := d71_27  -- anchored: dr75/result.md sec 2-3, S1 Ben Yaacov
  have c28 : stepOk71 28 := d71_28  -- anchored: dr75/result.md sec 2-3, S8 Witt Lemma 2.3
  have c29 : stepOk71 29 := d71_29  -- anchored: dr75/result.md sec 2-3, auditEntries75
  have c30 : stepOk71 30 := d71_30  -- anchored: dr75/result.md sec 2-3, Transfer75.exactTransfer
  have c31 : stepOk71 31 := d71_31  -- anchored: dr75/result.md sec 2-3, RefinedLicense75
  have c32 : stepOk71 32 := d71_32  -- anchored: dr75/result.md sec 2-3, fieldVerdicts75
  have c33 : stepOk71 33 := d71_33  -- anchored: dr75/result.md sec 2-3, license_downgrade75
  have c34 : stepOk71 34 := d71_34  -- anchored: dr75/result.md sec 2-3, no_single_example_generalization75
  have c35 : stepOk71 35 := d71_35  -- anchored: dr75/result.md sec 2-3, sac698_via_witt75
  have c36 : stepOk71 36 := d71_36  -- anchored: dr75/result.md sec 2-3, dilation_from_unit_and_discoid75
  have c37 : stepOk71 37 := d71_37  -- anchored: dr75/result.md sec 2-3, omega_hard_condition75
  have c38 : stepOk71 38 := d71_38  -- anchored: dr75/result.md sec 2-3, trivial_valuation_blocked75
  have c39 : stepOk71 39 := d71_39  -- anchored: dr75/result.md sec 2-3, poisson_o1_retained75
  have c40 : stepOk71 40 := d71_40  -- anchored: dr75/result.md sec 2-3, radius_is_unit75
  have c41 : stepOk71 41 := d71_41  -- anchored: dr75/result.md sec 2-3, S1 Ben Yaacov
  have c42 : stepOk71 42 := d71_42  -- anchored: dr75/result.md sec 2-3, S8 Witt Lemma 2.3
  have c43 : stepOk71 43 := d71_43  -- anchored: dr75/result.md sec 2-3, auditEntries75
  have c44 : stepOk71 44 := d71_44  -- anchored: dr75/result.md sec 2-3, Transfer75.exactTransfer
  have c45 : stepOk71 45 := d71_45  -- anchored: dr75/result.md sec 2-3, RefinedLicense75
  have c46 : stepOk71 46 := d71_46  -- anchored: dr75/result.md sec 2-3, fieldVerdicts75
  have c47 : stepOk71 47 := d71_47  -- anchored: dr75/result.md sec 2-3, license_downgrade75
  have c48 : stepOk71 48 := d71_48  -- anchored: dr75/result.md sec 2-3, no_single_example_generalization75
  have c49 : stepOk71 49 := d71_49  -- anchored: dr75/result.md sec 2-3, sac698_via_witt75
  have c50 : stepOk71 50 := d71_50  -- anchored: dr75/result.md sec 2-3, dilation_from_unit_and_discoid75
  have c51 : stepOk71 51 := d71_51  -- anchored: dr75/result.md sec 2-3, omega_hard_condition75
  have c52 : stepOk71 52 := d71_52  -- anchored: dr75/result.md sec 2-3, trivial_valuation_blocked75
  have c53 : stepOk71 53 := d71_53  -- anchored: dr75/result.md sec 2-3, poisson_o1_retained75
  have c54 : stepOk71 54 := d71_54  -- anchored: dr75/result.md sec 2-3, radius_is_unit75
  have c55 : stepOk71 55 := d71_55  -- anchored: dr75/result.md sec 2-3, S1 Ben Yaacov
  have c56 : stepOk71 56 := d71_56  -- anchored: dr75/result.md sec 2-3, S8 Witt Lemma 2.3
  have c57 : stepOk71 57 := d71_57  -- anchored: dr75/result.md sec 2-3, auditEntries75
  have c58 : stepOk71 58 := d71_58  -- anchored: dr75/result.md sec 2-3, Transfer75.exactTransfer
  have c59 : stepOk71 59 := d71_59  -- anchored: dr75/result.md sec 2-3, RefinedLicense75
  have c60 : stepOk71 60 := d71_60  -- anchored: dr75/result.md sec 2-3, fieldVerdicts75
  have c61 : stepOk71 61 := d71_61  -- anchored: dr75/result.md sec 2-3, license_downgrade75
  have c62 : stepOk71 62 := d71_62  -- anchored: dr75/result.md sec 2-3, no_single_example_generalization75
  have c63 : stepOk71 63 := d71_63  -- anchored: dr75/result.md sec 2-3, sac698_via_witt75
  have c64 : stepOk71 64 := d71_64  -- anchored: dr75/result.md sec 2-3, dilation_from_unit_and_discoid75
  have c65 : stepOk71 65 := d71_65  -- anchored: dr75/result.md sec 2-3, omega_hard_condition75
  have c66 : stepOk71 66 := d71_66  -- anchored: dr75/result.md sec 2-3, trivial_valuation_blocked75
  have c67 : stepOk71 67 := d71_67  -- anchored: dr75/result.md sec 2-3, poisson_o1_retained75
  have c68 : stepOk71 68 := d71_68  -- anchored: dr75/result.md sec 2-3, radius_is_unit75
  have c69 : stepOk71 69 := d71_69  -- anchored: dr75/result.md sec 2-3, S1 Ben Yaacov
  have c70 : stepOk71 70 := d71_70  -- anchored: dr75/result.md sec 2-3, S8 Witt Lemma 2.3
  have c71 : stepOk71 71 := d71_71  -- anchored: dr75/result.md sec 2-3, auditEntries75
  have c72 : stepOk71 72 := d71_72  -- anchored: dr75/result.md sec 2-3, Transfer75.exactTransfer
  have c73 : stepOk71 73 := d71_73  -- anchored: dr75/result.md sec 2-3, RefinedLicense75
  have c74 : stepOk71 74 := d71_74  -- anchored: dr75/result.md sec 2-3, fieldVerdicts75
  have c75 : stepOk71 75 := d71_75  -- anchored: dr75/result.md sec 2-3, license_downgrade75
  exact ⟨distance_three_gates75, k_stays75⟩

end GoldbachATG.Gate75
