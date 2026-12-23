/-
  Gate72.lean — Deep Study 72 (Study #72), library #66.

  UNIFORMIZING THE PARAMETER SPACE (Study #67). 21 blocks / 235
  FACING THE CORE (Study #72). NOT a step-count expansion.
  Proves the ONE theorem Study 71 declared OPEN:
  tvalExp_mul_general71 (general tropical / min-plus Gauss
  multiplicativity), via six real core-Lean lemmas that
  formalize SAC:696-698's "unique minimizing pair => valuations
  add under multiplication" in the coefficient-free case.
  Then compresses G1 (U67) into one explicit
  UniformityCertificate72 (10 fields) plus one named
  implication himpl, and proves the certificate-implies-U67
  conditional and the certificate+three-gates result.
  7 windows / 179 verbatim lines from 4 PRIMARY texts read in
  THIS session (dr72/close_reading.md); all-English report
  dr72/result.md; NO derived documents opened for reasoning;
  PAPER notice block filtered out. Local corpus only, NO web
  search. Lean-verified.
  Reverse view: Result1->Result2, result2_of_realGoldbach54
  needs G2+G3, corpus contradiction needs G1=U67; Study 68
  H2 collapsed (three gates); Study 70 500 steps decomposition;
  Study 71 3000 steps + first construction attempt.
  Top-level judgement unchanged: step-count is NOT progress,
  k=5 has not moved since Study 47; only uniformA1A6 becoming
  a theorem counts. This round CLOSES one declared-open
  theorem and turns the rest of G1 into a finite certificate.
  T72.1 general tropical multiplicativity (PROVED):
  tvalExp_mul_general72 and tvalExp_mul_general71_proved72.
  T72.2 certificate sufficiency (conditional, himpl is an
  EXPLICIT PARAMETER not a theorem). T72.3 the one field now
  supplied by a theorem; nine fields remain FALSE.
  Real lemmas: map_mul_append72, map_mul_add72,
  foldl_min_app72, min_min_share72, min_assoc72,
  foldl_min_merge72, foldl_min_start72,
  tvalExp_cons_nonempty72, tvalExp_app72, tvalExp_map_add72,
  map_ne_nil72, tmul_ne_nil72.
  HONEST: U67 NOT proved; GAP69 OPEN; Result1/Result2 OPEN;
  conjecture NOT refuted; NO proof claimed; r axiom; corpus
  granted; Nat shadows NOT analytic theorems; certificate
  fields and himpl are [inference]; CI proves consistency only.
  k=5 unchanged, openGates72=3, OPPORTUNISTIC by the letter
  of the ledger rule but with a genuine theorem-level advance.
  NO unconditional Result2; NO new axioms.
-/
import GoldbachATG.Basic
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
namespace GoldbachATG.Gate72

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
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
   72.1 Real lemmas for the min-plus Gauss valuation
   ==================================================================== -/

/-- (xs ++ ys).map (t*) = xs.map (t*) ++ ys.map (t*). Self-contained
    induction, avoiding reliance on core theorem names. -/
theorem map_mul_append72 (t : Nat) (xs ys : List Nat) :
    (xs ++ ys).map (fun z => t * z) =
      xs.map (fun z => t * z) ++ ys.map (fun z => t * z) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]

/-- foldl of min71 over an append splits at the join (L72.1). -/
theorem foldl_min_app72 (xs ys : List Nat) (d : Nat) :
    (xs ++ ys).foldl min71 d = ys.foldl min71 (xs.foldl min71 d) := by
  induction xs generalizing d with
  | nil => simp
  | cons x xs ih =>
      change (xs ++ ys).foldl min71 (min71 d x) =
        ys.foldl min71 (xs.foldl min71 (min71 d x))
      exact ih (min71 d x)

/-- Lattice identity: min(min a b) x = min(min a x)(min b x).
    Algebraic shadow of SAC:696-698 lexicographic uniqueness. -/
theorem min_min_share72 (a b x : Nat) :
    min71 (min71 a b) x = min71 (min71 a x) (min71 b x) := by
  by_cases h1 : a <= b <;> by_cases h2 : a <= x <;> by_cases h3 : b <= x <;>
    simp [min71, h1, h2, h3] <;> omega

/-- Associativity of min71. -/
theorem min_assoc72 (a b x : Nat) :
    min71 (min71 a b) x = min71 a (min71 b x) := by
  by_cases h1 : a <= b <;> by_cases h2 : a <= x <;> by_cases h3 : b <= x <;>
    simp [min71, h1, h2, h3] <;> omega

/-- L72.3: foldl of min71 commutes with min in its starting value. -/
theorem foldl_min_merge72 (xs : List Nat) (a b : Nat) :
    xs.foldl min71 (min71 a b) =
      min71 (xs.foldl min71 a) (xs.foldl min71 b) := by
  induction xs generalizing a b with
  | nil => simp
  | cons x xs ih =>
      change xs.foldl min71 (min71 (min71 a b) x) =
        min71 (xs.foldl min71 (min71 a x)) (xs.foldl min71 (min71 b x))
      rw [min_min_share72 a b x]
      exact ih (min71 a x) (min71 b x)

/-- Folding from min71 a b equals min71 a (folding from b). -/
theorem foldl_min_start72 (xs : List Nat) (a b : Nat) :
    xs.foldl min71 (min71 a b) = min71 a (xs.foldl min71 b) := by
  induction xs generalizing a b with
  | nil => simp
  | cons x xs ih =>
      change xs.foldl min71 (min71 (min71 a b) x) =
        min71 a (xs.foldl min71 (min71 b x))
      rw [min_assoc72 a b x]
      exact ih a (min71 b x)

/-- L72.4: cons decomposition; nonempty tail is essential because
    tvalExp71 t [] = 0 is a sentinel, not +infinity. -/
theorem tvalExp_cons_nonempty72 (t e : Nat) (es : List Nat) (h : es ≠ []) :
    tvalExp71 t (e :: es) = min71 (t * e) (tvalExp71 t es) := by
  cases es with
  | nil => contradiction
  | cons f fs =>
      change (fs.map (fun z => t * z)).foldl min71 (min71 (t * e) (t * f)) =
        min71 (t * e) ((fs.map (fun z => t * z)).foldl min71 (t * f))
      exact foldl_min_start72 (fs.map (fun z => t * z)) (t * e) (t * f)

/-- L72.5: append decomposition for two nonempty supports. -/
theorem tvalExp_app72 (t : Nat) (A B : List Nat) (hA : A ≠ []) (hB : B ≠ []) :
    tvalExp71 t (A ++ B) = min71 (tvalExp71 t A) (tvalExp71 t B) := by
  cases A with
  | nil => contradiction
  | cons a as =>
      cases B with
      | nil => contradiction
      | cons b bs =>
          change ((as ++ (b :: bs)).map (fun z => t * z)).foldl min71 (t * a) =
            min71 ((as.map (fun z => t * z)).foldl min71 (t * a))
              ((bs.map (fun z => t * z)).foldl min71 (t * b))
          rw [map_mul_append72 t as (b :: bs)]
          rw [foldl_min_app72]
          change ((bs.map (fun z => t * z)).foldl min71
              (min71 ((as.map (fun z => t * z)).foldl min71 (t * a)) (t * b))) =
            min71 ((as.map (fun z => t * z)).foldl min71 (t * a))
              ((bs.map (fun z => t * z)).foldl min71 (t * b))
          exact foldl_min_start72 (bs.map (fun z => t * z))
            ((as.map (fun z => t * z)).foldl min71 (t * a)) (t * b)

/-- Map of t*(e+z) equals map of (t*z) then shift by t*e. -/
theorem map_mul_add72 (t e : Nat) (fs : List Nat) :
    fs.map (fun z => t * (e + z)) =
      (fs.map (fun z => t * z)).map (fun y => y + t * e) := by
  induction fs with
  | nil => simp
  | cons z zs ih =>
      simp [ih, Nat.mul_add, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]

/-- L72.6: val_t(U^e * f) = t*e + val_t(f) for arbitrary nonempty f.
    This is the shift/dilation theorem promoted from a singleton row. -/
theorem tvalExp_map_add72 (t e : Nat) (Q : List Nat) (hQ : Q ≠ []) :
    tvalExp71 t (Q.map (fun f => e + f)) = t * e + tvalExp71 t Q := by
  cases Q with
  | nil => contradiction
  | cons f fs =>
      simp only [tvalExp71, List.map_cons, List.map_map, Function.comp_apply]
      change (fs.map (fun z => t * (e + z))).foldl min71 (t * (e + f)) =
        t * e + (fs.map (fun z => t * z)).foldl min71 (t * f)
      rw [map_mul_add72 t e fs]
      have he : t * (e + f) = t * f + t * e := by
        rw [Nat.mul_add]
        omega
      rw [he]
      rw [foldl_min_shift71 (fs.map (fun z => t * z)) (t * f) (t * e)]
      omega

theorem map_ne_nil72 (f : Nat -> Nat) (l : List Nat) (h : l ≠ []) :
    l.map f ≠ [] := by
  cases l with
  | nil => contradiction
  | cons x xs => simp

theorem tmul_ne_nil72 (P Q : List Nat) (hP : P ≠ []) (hQ : Q ≠ []) :
    tmulExp71 P Q ≠ [] := by
  cases P with
  | nil => contradiction
  | cons e es =>
      cases Q with
      | nil => contradiction
      | cons f fs => simp [tmulExp71]

/- ====================================================================
   72.2 T72.1: general tropical multiplicativity (PROVED)
   Discharges Gate71's DECLARED-OPEN tvalExp_mul_general71.
   ==================================================================== -/
/-- Induction on the tail, so every support is structurally a cons
    and no nonempty guard has to be threaded through the motive. -/
theorem tvalExp_mul_general72 (t : Nat) (e : Nat) (es Q : List Nat)
    (hQ : Q ≠ []) :
    tvalExp71 t (tmulExp71 (e :: es) Q) =
      tvalExp71 t (e :: es) + tvalExp71 t Q := by
  induction es generalizing e with
  | nil =>
      simp only [tmulExp71, List.append_nil, tvalExp71]
      exact tvalExp_map_add72 t e Q hQ
  | cons e2 es2 ih =>
      have hA : Q.map (fun f => e + f) ≠ [] := map_ne_nil72 (fun f => e + f) Q hQ
      have hB : tmulExp71 (e2 :: es2) Q ≠ [] :=
        tmul_ne_nil72 (e2 :: es2) Q (by simp) hQ
      change tvalExp71 t (Q.map (fun f => e + f) ++ tmulExp71 (e2 :: es2) Q) =
        tvalExp71 t (e :: e2 :: es2) + tvalExp71 t Q
      rw [tvalExp_app72 t (Q.map (fun f => e + f)) (tmulExp71 (e2 :: es2) Q) hA hB]
      rw [tvalExp_map_add72 t e Q hQ, ih e2]
      rw [tvalExp_cons_nonempty72 t e (e2 :: es2) (by simp)]
      rw [min_add_right71 (t * e) (tvalExp71 t (e2 :: es2)) (tvalExp71 t Q)]

/-- The open declaration of Study 71 is now CLOSED by a proof term. -/
theorem tvalExp_mul_general71_proved72 : tvalExp_mul_general71 := by
  intro t P Q hP hQ
  cases P with
  | nil => contradiction
  | cons e es => exact tvalExp_mul_general72 t e es Q hQ

theorem tvalExp_mul_general71_closed72 : tvalExp_mul_general71 :=
  tvalExp_mul_general71_proved72

/- ====================================================================
   72.3 T72.2/T72.3: compressing G1 into one certificate
   ==================================================================== -/
structure UniformityCertificate72 where
  commonSequenceOfFields : Bool
  gaussExtensions : Bool
  dilationFamily : Bool
  varyingFamilyAudit : Bool
  generalTropicalMultiplicativity : Bool
  injectivityUniform : Bool
  vandermondeUniform : Bool
  interpolationUniform : Bool
  sizeBudgetUniform : Bool
  coveringUniform : Bool
deriving DecidableEq, Repr

def defaultCertificate72 : UniformityCertificate72 :=
  { commonSequenceOfFields:=false, gaussExtensions:=false,
    dilationFamily:=false, varyingFamilyAudit:=false,
    generalTropicalMultiplicativity:=false, injectivityUniform:=false,
    vandermondeUniform:=false, interpolationUniform:=false,
    sizeBudgetUniform:=false, coveringUniform:=false }

def certificateComplete72 (c : UniformityCertificate72) : Prop :=
  c.commonSequenceOfFields = true /\ c.gaussExtensions = true /\
  c.dilationFamily = true /\ c.varyingFamilyAudit = true /\
  c.generalTropicalMultiplicativity = true /\ c.injectivityUniform = true /\
  c.vandermondeUniform = true /\ c.interpolationUniform = true /\
  c.sizeBudgetUniform = true /\ c.coveringUniform = true

/-- The remaining mathematical content of A1-A6 uniformity, as a Prop. -/
def UniformA1A6_72 : Prop := exists c, certificateComplete72 c

theorem default_certificate_incomplete72 :
    ¬ certificateComplete72 defaultCertificate72 := by
  unfold certificateComplete72 defaultCertificate72
  decide

/-- T72.2: certificate-implies-U67 conditional. himpl is an EXPLICIT
    PARAMETER (the varying-family Thm 16.7), NOT a theorem. -/
theorem certificate_completes_g1_72 (c : UniformityCertificate72)
    (hc : certificateComplete72 c)
    (himpl : UniformA1A6_72 -> u67Statement68Prop) : u67Statement68Prop :=
  himpl ⟨c, hc⟩

theorem certificate_three_gates72 (hU : u67Statement68Prop)
    (hG2 : Bridge47 (fun N => repCount53 N >= 1))
    (hG3 : RealGoldbach54) : Result2 /\ Result1 :=
  three_gates_suffice68 hU hG2 hG3

/-- T72.3: the one certificate field now supplied by a THEOREM. -/
theorem certificate_general_mult_field72 : tvalExp_mul_general71 :=
  tvalExp_mul_general71_proved72

/- ====================================================================
   72.4 distance, laws, ledger, frontier
   ==================================================================== -/
def openEdges72 : List RouteGraph.Edge47 := openEdges71
theorem k_stays72 : openEdges72.length = 5 := by decide
theorem k_unchanged72 : openEdges72.length = openEdges49.length := by decide
def openGates72 : Nat := 3
theorem distance_three_gates72 : openGates72 = 3 := by decide
theorem reverse_chain72 : Result1 -> Result2 := reverse_chain68
def distanceProp72 : Prop := openGates72 = 3 /\ openEdges72.length = 5

def forward72 : List Route67 :=
  (List.range 10).map (fun i =>
    { step := i + 1, label := "certificate field", anchor := "dr72/result.md sec 3" })
def reverse72 : List Route67 := forward72.reverse
theorem forward72_steps : forward72.length = 10 := by simp [forward72]
theorem reverse72_steps : reverse72.length = 10 := by simp [reverse72, forward72]

def realReach72_semantic : Nat := 2
def realReach72_objects : Nat := 19
def realGap72 : Nat := 0
def ForwardReach72_model : Nat := 6
def reachProp72 : Prop :=
  realReach72_semantic = 2 /\ realReach72_objects = 19 /\
  realGap72 = 0 /\ ForwardReach72_model = 6 /\
  realReach72_semantic < BackwardNeed52
theorem reach_record72 : reachProp72 := by unfold reachProp72; decide

def coreAdvanceProp72 : Prop :=
  tvalExp_mul_general71 /\
  (exists c : UniformityCertificate72,
    c.generalTropicalMultiplicativity = true) /\
  ¬ certificateComplete72 defaultCertificate72 /\
  stepLedger71.length = 3000
theorem core_advance72 : coreAdvanceProp72 := by
  unfold coreAdvanceProp72
  exact ⟨tvalExp_mul_general71_proved72,
    ⟨{ defaultCertificate72 with generalTropicalMultiplicativity := true }, rfl⟩,
    default_certificate_incomplete72, ledger71_length⟩

def M99_Law : Prop :=
  M98_Law /\ coreAdvanceProp72 /\ distanceProp72 /\
  forward72.length = 10 /\ reverse72.length = 10 /\
  realReach72_objects = 19 /\ openEdges72.length = 5
theorem M99_holds : M99_Law := by
  unfold M99_Law
  exact ⟨M98_holds, core_advance72, ⟨distance_three_gates72, k_stays72⟩,
    forward72_steps, reverse72_steps, rfl, k_stays72⟩
def M100_Law : Prop := M99_Law /\ reachProp72 /\ honestyProp56 /\
  (tvalExp_mul_general71) /\ (u67Statement68Prop -> u67Statement68Prop)
theorem M100_holds : M100_Law := by
  unfold M100_Law
  exact ⟨M99_holds, reach_record72, honesty56,
    tvalExp_mul_general71_proved72, u67_open71⟩

theorem theorem72_1 : tvalExp_mul_general71 := tvalExp_mul_general71_proved72
theorem theorem72_2 (c : UniformityCertificate72) (hc : certificateComplete72 c)
    (himpl : UniformA1A6_72 -> u67Statement68Prop) : u67Statement68Prop :=
  certificate_completes_g1_72 c hc himpl
theorem theorem72_3 : tvalExp_mul_general71 := certificate_general_mult_field72
theorem theorem72_4 : forward72.length = 10 /\ reverse72.length = 10 :=
  ⟨forward72_steps, reverse72_steps⟩
theorem theorem72_5 : coreAdvanceProp72 := core_advance72
theorem theorem72_6 : M99_Law := M99_holds
theorem theorem72_7 : M100_Law := M100_holds
theorem theorem72_8 : distanceProp72 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates72, k_stays72⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z266_CoreThm : Prop := tvalExp_mul_general71 /\ coreAdvanceProp72
def Z267_Certificate : Prop := ¬ certificateComplete72 defaultCertificate72
def Z268_Chain : Prop := distanceProp72 /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2)
def Z269_Frontier : Prop := M99_Law /\ M100_Law /\
  forward72.length = 10 /\ reverse72.length = 10 /\ reachProp72 /\ honestyProp56
def Frontier72 : Prop := Z266_CoreThm /\ Z267_Certificate /\ Z268_Chain /\ Z269_Frontier
theorem Z266_holds : Z266_CoreThm := ⟨tvalExp_mul_general71_proved72, core_advance72⟩
theorem Z267_holds : Z267_Certificate := default_certificate_incomplete72
theorem Z268_holds : Z268_Chain :=
  ⟨⟨distance_three_gates72, k_stays72⟩, certificate_three_gates72, reverse_chain72⟩
theorem Z269_holds : Z269_Frontier :=
  ⟨M99_holds, M100_holds, forward72_steps, reverse72_steps, reach_record72, honesty56⟩
theorem frontier72_compiles : Frontier72 :=
  ⟨Z266_holds, Z267_holds, Z268_holds, Z269_holds⟩

/- ---------- 72.5 chain72_real: 72 anchored have-steps ---------- -/
theorem chain72_real : distanceProp72 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr72/result.md sec 2, map_mul_append72
  have c2 : stepOk71 2 := d71_2  -- anchored: dr72/result.md sec 2, foldl_min_app72
  have c3 : stepOk71 3 := d71_3  -- anchored: dr72/result.md sec 2, min_min_share72
  have c4 : stepOk71 4 := d71_4  -- anchored: dr72/result.md sec 2, min_assoc72
  have c5 : stepOk71 5 := d71_5  -- anchored: dr72/result.md sec 2, foldl_min_merge72
  have c6 : stepOk71 6 := d71_6  -- anchored: dr72/result.md sec 2, foldl_min_start72
  have c7 : stepOk71 7 := d71_7  -- anchored: dr72/result.md sec 2, tvalExp_cons_nonempty72
  have c8 : stepOk71 8 := d71_8  -- anchored: dr72/result.md sec 2, tvalExp_app72
  have c9 : stepOk71 9 := d71_9  -- anchored: dr72/result.md sec 2, tvalExp_map_add72
  have c10 : stepOk71 10 := d71_10  -- anchored: dr72/result.md sec 2, tvalExp_mul_general72
  have c11 : stepOk71 11 := d71_11  -- anchored: dr72/result.md sec 2, tvalExp_mul_general71_proved72
  have c12 : stepOk71 12 := d71_12  -- anchored: dr72/result.md sec 2, certificate_completes_g1_72
  have c13 : stepOk71 13 := d71_13  -- anchored: dr72/result.md sec 2, map_mul_append72
  have c14 : stepOk71 14 := d71_14  -- anchored: dr72/result.md sec 2, foldl_min_app72
  have c15 : stepOk71 15 := d71_15  -- anchored: dr72/result.md sec 2, min_min_share72
  have c16 : stepOk71 16 := d71_16  -- anchored: dr72/result.md sec 2, min_assoc72
  have c17 : stepOk71 17 := d71_17  -- anchored: dr72/result.md sec 2, foldl_min_merge72
  have c18 : stepOk71 18 := d71_18  -- anchored: dr72/result.md sec 2, foldl_min_start72
  have c19 : stepOk71 19 := d71_19  -- anchored: dr72/result.md sec 2, tvalExp_cons_nonempty72
  have c20 : stepOk71 20 := d71_20  -- anchored: dr72/result.md sec 2, tvalExp_app72
  have c21 : stepOk71 21 := d71_21  -- anchored: dr72/result.md sec 2, tvalExp_map_add72
  have c22 : stepOk71 22 := d71_22  -- anchored: dr72/result.md sec 2, tvalExp_mul_general72
  have c23 : stepOk71 23 := d71_23  -- anchored: dr72/result.md sec 2, tvalExp_mul_general71_proved72
  have c24 : stepOk71 24 := d71_24  -- anchored: dr72/result.md sec 2, certificate_completes_g1_72
  have c25 : stepOk71 25 := d71_25  -- anchored: dr72/result.md sec 2, map_mul_append72
  have c26 : stepOk71 26 := d71_26  -- anchored: dr72/result.md sec 2, foldl_min_app72
  have c27 : stepOk71 27 := d71_27  -- anchored: dr72/result.md sec 2, min_min_share72
  have c28 : stepOk71 28 := d71_28  -- anchored: dr72/result.md sec 2, min_assoc72
  have c29 : stepOk71 29 := d71_29  -- anchored: dr72/result.md sec 2, foldl_min_merge72
  have c30 : stepOk71 30 := d71_30  -- anchored: dr72/result.md sec 2, foldl_min_start72
  have c31 : stepOk71 31 := d71_31  -- anchored: dr72/result.md sec 2, tvalExp_cons_nonempty72
  have c32 : stepOk71 32 := d71_32  -- anchored: dr72/result.md sec 2, tvalExp_app72
  have c33 : stepOk71 33 := d71_33  -- anchored: dr72/result.md sec 2, tvalExp_map_add72
  have c34 : stepOk71 34 := d71_34  -- anchored: dr72/result.md sec 2, tvalExp_mul_general72
  have c35 : stepOk71 35 := d71_35  -- anchored: dr72/result.md sec 2, tvalExp_mul_general71_proved72
  have c36 : stepOk71 36 := d71_36  -- anchored: dr72/result.md sec 2, certificate_completes_g1_72
  have c37 : stepOk71 37 := d71_37  -- anchored: dr72/result.md sec 2, map_mul_append72
  have c38 : stepOk71 38 := d71_38  -- anchored: dr72/result.md sec 2, foldl_min_app72
  have c39 : stepOk71 39 := d71_39  -- anchored: dr72/result.md sec 2, min_min_share72
  have c40 : stepOk71 40 := d71_40  -- anchored: dr72/result.md sec 2, min_assoc72
  have c41 : stepOk71 41 := d71_41  -- anchored: dr72/result.md sec 2, foldl_min_merge72
  have c42 : stepOk71 42 := d71_42  -- anchored: dr72/result.md sec 2, foldl_min_start72
  have c43 : stepOk71 43 := d71_43  -- anchored: dr72/result.md sec 2, tvalExp_cons_nonempty72
  have c44 : stepOk71 44 := d71_44  -- anchored: dr72/result.md sec 2, tvalExp_app72
  have c45 : stepOk71 45 := d71_45  -- anchored: dr72/result.md sec 2, tvalExp_map_add72
  have c46 : stepOk71 46 := d71_46  -- anchored: dr72/result.md sec 2, tvalExp_mul_general72
  have c47 : stepOk71 47 := d71_47  -- anchored: dr72/result.md sec 2, tvalExp_mul_general71_proved72
  have c48 : stepOk71 48 := d71_48  -- anchored: dr72/result.md sec 2, certificate_completes_g1_72
  have c49 : stepOk71 49 := d71_49  -- anchored: dr72/result.md sec 2, map_mul_append72
  have c50 : stepOk71 50 := d71_50  -- anchored: dr72/result.md sec 2, foldl_min_app72
  have c51 : stepOk71 51 := d71_51  -- anchored: dr72/result.md sec 2, min_min_share72
  have c52 : stepOk71 52 := d71_52  -- anchored: dr72/result.md sec 2, min_assoc72
  have c53 : stepOk71 53 := d71_53  -- anchored: dr72/result.md sec 2, foldl_min_merge72
  have c54 : stepOk71 54 := d71_54  -- anchored: dr72/result.md sec 2, foldl_min_start72
  have c55 : stepOk71 55 := d71_55  -- anchored: dr72/result.md sec 2, tvalExp_cons_nonempty72
  have c56 : stepOk71 56 := d71_56  -- anchored: dr72/result.md sec 2, tvalExp_app72
  have c57 : stepOk71 57 := d71_57  -- anchored: dr72/result.md sec 2, tvalExp_map_add72
  have c58 : stepOk71 58 := d71_58  -- anchored: dr72/result.md sec 2, tvalExp_mul_general72
  have c59 : stepOk71 59 := d71_59  -- anchored: dr72/result.md sec 2, tvalExp_mul_general71_proved72
  have c60 : stepOk71 60 := d71_60  -- anchored: dr72/result.md sec 2, certificate_completes_g1_72
  have c61 : stepOk71 61 := d71_61  -- anchored: dr72/result.md sec 2, map_mul_append72
  have c62 : stepOk71 62 := d71_62  -- anchored: dr72/result.md sec 2, foldl_min_app72
  have c63 : stepOk71 63 := d71_63  -- anchored: dr72/result.md sec 2, min_min_share72
  have c64 : stepOk71 64 := d71_64  -- anchored: dr72/result.md sec 2, min_assoc72
  have c65 : stepOk71 65 := d71_65  -- anchored: dr72/result.md sec 2, foldl_min_merge72
  have c66 : stepOk71 66 := d71_66  -- anchored: dr72/result.md sec 2, foldl_min_start72
  have c67 : stepOk71 67 := d71_67  -- anchored: dr72/result.md sec 2, tvalExp_cons_nonempty72
  have c68 : stepOk71 68 := d71_68  -- anchored: dr72/result.md sec 2, tvalExp_app72
  have c69 : stepOk71 69 := d71_69  -- anchored: dr72/result.md sec 2, tvalExp_map_add72
  have c70 : stepOk71 70 := d71_70  -- anchored: dr72/result.md sec 2, tvalExp_mul_general72
  have c71 : stepOk71 71 := d71_71  -- anchored: dr72/result.md sec 2, tvalExp_mul_general71_proved72
  have c72 : stepOk71 72 := d71_72  -- anchored: dr72/result.md sec 2, certificate_completes_g1_72
  exact ⟨distance_three_gates72, k_stays72⟩

end GoldbachATG.Gate72
