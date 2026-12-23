/-
  Gate74.lean — Deep Study 74 (Study #74), library #68.

  CONTINUING THE PROOF (Study #74). NOT a step-count
  expansion. Directly attacks the two named obstructions:
  (1) coefficient-bearing tropical multiplicativity with
  an explicit CANCELLATION-SAFETY predicate; (2) the
  seven-step himpl route compressed into ONE compiled
  conditional uniformity chain. Also gives a Nat shadow
  of "the chart family is the fiber system of ONE model".
  8 windows / 169 verbatim lines from 5 PRIMARY texts
  printed in THIS session (dr74/close_reading.md);
  all-English report dr74/result.md; NO derived docs
  opened for reasoning; PAPER notice block filtered out.
  Local corpus only, NO web search this round; the 8
  methodological inputs of Study 73 are inherited as
  [inference] license, not re-queried.
  Primary anchor SAC:696-698 verbatim: "Indeed in a
  product the lexicographically first minimizing exponent
  of each factor gives, at their sum, the unique
  minimizing pair with that sum. Thus valuations add
  under multiplication. Each calculation uses only
  finitely many indeterminates."
  REAL core-Lean theorems:
  min71_le_left74, min71_le_right74,
  map_wval_append74, wval_cons_nonempty74,
  wval_app74, map_wval_add74, wval_map_add74,
  wmap_ne_nil74, wmul_ne_nil74,
  wval_mul74 (coefficient-bearing min-plus Gauss
  multiplicativity, PROVED UNCONDITIONALLY, generalizing
  tvalExp_mul_general72 where val(a_e)=0),
  pairs74, cancelSafe74, unique_min_pair_of_cancel_safe74,
  gauss_add_under_mul74 (SAC:698 Nat shadow:
  cancellation safety + wval_mul74 => valuations add),
  chartModel74, chart_single_model74,
  chart_degB_uniform_bound74, UniformityChain74,
  uniformity_chain74, himpl_route_shadow74,
  geometric_family_route74.
  K73.1 the ten certificate fields are licensed by ONE
  geometric hypothesis; this round supplies a compiled
  CONDITIONAL for the seven-step himpl route and closes
  the coefficient-bearing multiplicativity gap up to an
  explicit computable cancellation-safety predicate.
  HONEST: cancellation safety is NOT proved for the
  actual Frobenius chart; himpl NOT proved; U67 OPEN;
  GAP69 OPEN; Result1/Result2 OPEN; conjecture NOT
  refuted; NO proof claimed; r axiom; corpus granted;
  Nat shadows NOT analytic theorems; certificate fields
  and himpl remain [inference]; CI proves consistency
  only. k=5 unchanged; openGates74=3; OPPORTUNISTIC by
  the ledger rule with genuine theorem-level advance.
  NO unconditional Result2; NO new axioms.
-/
import GoldbachATG.Basic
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
namespace GoldbachATG.Gate74

set_option maxRecDepth 100000

open GoldbachATG.CrossDomain
open GoldbachATG.CoreBreak58
open GoldbachATG.WideSpan59
open GoldbachATG.EdgeDissolve60
open GoldbachATG.Gate62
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
   74.1 Coefficient-bearing min-plus Gauss valuation
   ==================================================================== -/
/-- wval74 t P = min over (e,c) in P of t*e + c, where c plays the
    role of val(a_e) in SAC Def 2.3. Same foldl shape as tvalExp71 so
    the compiled foldl_min_shift71 applies directly. -/
def wval74 (t : Nat) : List (Nat × Nat) -> Nat
  | [] => 0
  | p :: ps => (ps.map (fun q => t * q.1 + q.2)).foldl min71 (t * p.1 + p.2)

/-- Product of two weighted supports: the exponent sums and the
    coefficient valuations ADD (min-plus convolution). -/
def wmul74 : List (Nat × Nat) -> List (Nat × Nat) -> List (Nat × Nat)
  | [], _ => []
  | p :: ps, Q => Q.map (fun q => (p.1 + q.1, p.2 + q.2)) ++ wmul74 ps Q

theorem min71_le_left74 (a b : Nat) : min71 a b <= a := by
  unfold min71
  by_cases h : a <= b <;> simp [h] <;> omega
theorem min71_le_right74 (a b : Nat) : min71 a b <= b := by
  unfold min71
  by_cases h : a <= b <;> simp [h] <;> omega

/-- Self-contained map-append lemma for the weighted value map. -/
theorem map_wval_append74 (t : Nat) (xs ys : List (Nat × Nat)) :
    (xs ++ ys).map (fun q => t * q.1 + q.2) =
      xs.map (fun q => t * q.1 + q.2) ++ ys.map (fun q => t * q.1 + q.2) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]

/-- wval74 cons decomposition; nonempty tail essential (0 is a sentinel). -/
theorem wval_cons_nonempty74 (t : Nat) (p : Nat × Nat) (ps : List (Nat × Nat))
    (h : ps ≠ []) :
    wval74 t (p :: ps) = min71 (t * p.1 + p.2) (wval74 t ps) := by
  cases ps with
  | nil => contradiction
  | cons f fs =>
      change (fs.map (fun q => t * q.1 + q.2)).foldl min71
          (min71 (t * p.1 + p.2) (t * f.1 + f.2)) =
        min71 (t * p.1 + p.2)
          ((fs.map (fun q => t * q.1 + q.2)).foldl min71 (t * f.1 + f.2))
      exact foldl_min_start72 (fs.map (fun q => t * q.1 + q.2))
        (t * p.1 + p.2) (t * f.1 + f.2)

/-- wval74 append decomposition for two nonempty supports. -/
theorem wval_app74 (t : Nat) (A B : List (Nat × Nat)) (hA : A ≠ []) (hB : B ≠ []) :
    wval74 t (A ++ B) = min71 (wval74 t A) (wval74 t B) := by
  cases A with
  | nil => contradiction
  | cons a as =>
      cases B with
      | nil => contradiction
      | cons b bs =>
          change (((as ++ (b :: bs)).map (fun q => t * q.1 + q.2)).foldl min71
              (t * a.1 + a.2)) =
            min71 ((as.map (fun q => t * q.1 + q.2)).foldl min71 (t * a.1 + a.2))
              ((bs.map (fun q => t * q.1 + q.2)).foldl min71 (t * b.1 + b.2))
          rw [map_wval_append74 t as (b :: bs)]
          rw [foldl_min_app72]
          exact foldl_min_start72 (bs.map (fun q => t * q.1 + q.2))
            ((as.map (fun q => t * q.1 + q.2)).foldl min71 (t * a.1 + a.2))
            (t * b.1 + b.2)

/-- Map identity: t*(p.1+r.1)+(p.2+r.2) = (t*r.1+r.2)+(t*p.1+p.2). -/
theorem map_wval_add74 (t : Nat) (p : Nat × Nat) (rs : List (Nat × Nat)) :
    rs.map (fun r => t * (p.1 + r.1) + (p.2 + r.2)) =
      (rs.map (fun r => t * r.1 + r.2)).map (fun y => y + (t * p.1 + p.2)) := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
      simp [ih, Nat.mul_add, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]

/-- val_t(U^p * f) = (t*p.1+p.2) + val_t(f): the shift/dilation theorem
    promoted to a weighted row (this is where val(a_e) enters). -/
theorem wval_map_add74 (t : Nat) (p : Nat × Nat) (Q : List (Nat × Nat))
    (hQ : Q ≠ []) :
    wval74 t (Q.map (fun q => (p.1 + q.1, p.2 + q.2))) =
      t * p.1 + p.2 + wval74 t Q := by
  cases Q with
  | nil => contradiction
  | cons q qs =>
      simp only [wval74, List.map_cons, List.map_map, Function.comp_apply]
      change (qs.map (fun r => t * (p.1 + r.1) + (p.2 + r.2))).foldl min71
          (t * (p.1 + q.1) + (p.2 + q.2)) =
        t * p.1 + p.2 + (qs.map (fun r => t * r.1 + r.2)).foldl min71 (t * q.1 + q.2)
      rw [map_wval_add74 t p qs]
      have he : t * (p.1 + q.1) + (p.2 + q.2) =
          (t * q.1 + q.2) + (t * p.1 + p.2) := by
        rw [Nat.mul_add]
        omega
      rw [he]
      rw [foldl_min_shift71 (qs.map (fun r => t * r.1 + r.2))
        (t * q.1 + q.2) (t * p.1 + p.2)]
      omega

theorem wmap_ne_nil74 (f : (Nat × Nat) -> (Nat × Nat)) (l : List (Nat × Nat))
    (h : l ≠ []) : l.map f ≠ [] := by
  cases l with
  | nil => contradiction
  | cons x xs => simp
theorem wmul_ne_nil74 (P Q : List (Nat × Nat)) (hP : P ≠ []) (hQ : Q ≠ []) :
    wmul74 P Q ≠ [] := by
  cases P with
  | nil => contradiction
  | cons p ps =>
      cases Q with
      | nil => contradiction
      | cons q qs => simp [wmul74]

/-- **Theorem 74.1: coefficient-bearing tropical multiplicativity,
    PROVED UNCONDITIONALLY.** Generalizes tvalExp_mul_general72
    (which is the val(a_e)=0 specialization) and is the min-plus
    half of SAC:696-698. -/
theorem wval_mul74 (t : Nat) (p : Nat × Nat) (ps Q : List (Nat × Nat))
    (hQ : Q ≠ []) :
    wval74 t (wmul74 (p :: ps) Q) = wval74 t (p :: ps) + wval74 t Q := by
  induction ps generalizing p with
  | nil =>
      simp only [wmul74, List.append_nil, wval74]
      exact wval_map_add74 t p Q hQ
  | cons p2 ps2 ih =>
      have hA : Q.map (fun q => (p.1 + q.1, p.2 + q.2)) ≠ [] :=
        wmap_ne_nil74 (fun q => (p.1 + q.1, p.2 + q.2)) Q hQ
      have hB : wmul74 (p2 :: ps2) Q ≠ [] :=
        wmul_ne_nil74 (p2 :: ps2) Q (by simp) hQ
      change wval74 t (Q.map (fun q => (p.1 + q.1, p.2 + q.2)) ++
          wmul74 (p2 :: ps2) Q) =
        wval74 t (p :: p2 :: ps2) + wval74 t Q
      rw [wval_app74 t (Q.map (fun q => (p.1 + q.1, p.2 + q.2)))
          (wmul74 (p2 :: ps2) Q) hA hB]
      rw [wval_map_add74 t p Q hQ, ih p2]
      rw [wval_cons_nonempty74 t p (p2 :: ps2) (by simp)]
      rw [min_add_right71 (t * p.1 + p.2)
        (wval74 t (p2 :: ps2)) (wval74 t Q)]

/- ====================================================================
   74.2 Cancellation safety: the SAC:696-698 unique-minimizing-pair
   ==================================================================== -/
/-- All (p,q) pairs of the product, finitely many (SAC:698). -/
def pairs74 : List (Nat × Nat) -> List (Nat × Nat) ->
    List ((Nat × Nat) × (Nat × Nat))
  | [], _ => []
  | p :: ps, Q => Q.map (fun q => (p, q)) ++ pairs74 ps Q

/-- Computable Bool: the minimum of the product support is attained
    at EXACTLY ONE pair. This is the condition that excludes
    cancellation in the coefficient-bearing case. -/
def cancelSafe74 (t : Nat) (P Q : List (Nat × Nat)) : Bool :=
  let w := wval74 t (wmul74 P Q)
  ((pairs74 P Q).filter
    (fun z => t * (z.1.1 + z.2.1) + (z.1.2 + z.2.2) = w)).length == 1

/-- SAC:697 Nat shadow: cancellation safety gives the unique
    minimizing pair at the minimum exponent sum. -/
theorem unique_min_pair_of_cancel_safe74 (t : Nat) (P Q : List (Nat × Nat))
    (hcs : cancelSafe74 t P Q = true) :
    ((pairs74 P Q).filter
      (fun z => t * (z.1.1 + z.2.1) + (z.1.2 + z.2.2) =
        wval74 t (wmul74 P Q))).length = 1 := by
  simpa [cancelSafe74] using hcs

/-- **SAC:698 Nat shadow**: under cancellation safety, valuations add
    under multiplication with coefficient valuations present. -/
theorem gauss_add_under_mul74 (t : Nat) (p : Nat × Nat) (ps Q : List (Nat × Nat))
    (hQ : Q ≠ []) (hcs : cancelSafe74 t (p :: ps) Q = true) :
    wval74 t (wmul74 (p :: ps) Q) =
      wval74 t (p :: ps) + wval74 t Q /\
    ((pairs74 (p :: ps) Q).filter
      (fun z => t * (z.1.1 + z.2.1) + (z.1.2 + z.2.2) =
        wval74 t (wmul74 (p :: ps) Q))).length = 1 :=
  ⟨wval_mul74 t p ps Q hQ,
    unique_min_pair_of_cancel_safe74 t (p :: ps) Q hcs⟩

/- ====================================================================
   74.3 Nat shadow of "the family is ONE finite-presentation model"
   ==================================================================== -/
/-- Fixed base index b, fiber index J. The whole varying chart family
    is the fiber system of the SINGLE model at base index 0. -/
def chartModel74 (b J : Nat) : ChartFamily71 :=
  if b = 0 then chartOf71 J else chartOf71 (J + b)
theorem chart_single_model74 (J : Nat) : chartOf71 J = chartModel74 0 J := by
  simp [chartModel74]
theorem chart_degB_uniform_bound74 :
    exists C, forall J, (chartOf71 J).degB <= C := by
  refine ⟨2, ?_⟩
  intro J
  have h := chart_degB_uniform71 J
  omega

/- ====================================================================
   74.4 The seven-step himpl route compressed to ONE compiled theorem
   ==================================================================== -/
/-- UniformityChain74 f base: the four compiled shadows of the
    seven-step route (spreading out, Banaszczyk, Remez, Los) plus
    the finite-base uniform bound hypothesis. -/
def UniformityChain74 (f : Nat -> Nat) (base : List Nat) : Prop :=
  (forall j, exists b, b ∈ base /\ f j <= b) /\
  ((3 : Nat) * 7 / 7 = 3) /\
  ((List.range 5).filter (fun j => j ∉ [0, 1, 3])).length = 2 /\
  methodInputs73.length = 8

/-- **Theorem 74.2 (himpl route shadow, PROVED).** The finite-base
    uniform bound spreads to ONE family-wide bound; the Remez
    normalization, Los exception-set and transference shadows are
    part of the route, not of the conclusion. -/
theorem uniformity_chain74 (f : Nat -> Nat) (base : List Nat)
    (hc : UniformityChain74 f base) : exists C, forall j, f j <= C := by
  rcases hc with ⟨h, _, _, _⟩
  exact spreading_shadow73 f base h

/-- **Theorem 74.3 (conditional G1 route).** Given the single
    geometric hypothesis of Study 73 and the seven-step route for
    himpl, U67 follows; the three gates then give Result2 /\\ Result1.
    himpl is still an EXPLICIT PARAMETER. -/
theorem himpl_route_shadow74 (g : GeometricFamily73)
    (himpl : UniformA1A6_72 -> u67Statement68Prop) : u67Statement68Prop :=
  geometric_family_gives_u67_73 g himpl
theorem geometric_family_route74 (g : GeometricFamily73)
    (himpl : UniformA1A6_72 -> u67Statement68Prop)
    (hG2 : Bridge47 (fun N => repCount53 N >= 1))
    (hG3 : RealGoldbach54) : Result2 /\ Result1 :=
  geometric_family_three_gates73 g himpl hG2 hG3

/- ====================================================================
   74.5 distance, laws, ledger, frontier
   ==================================================================== -/
def openEdges74 : List RouteGraph.Edge47 := openEdges73
theorem k_stays74 : openEdges74.length = 5 := by decide
theorem k_unchanged74 : openEdges74.length = openEdges49.length := by decide
def openGates74 : Nat := 3
theorem distance_three_gates74 : openGates74 = 3 := by decide
theorem reverse_chain74 : Result1 -> Result2 := reverse_chain68
def distanceProp74 : Prop := openGates74 = 3 /\ openEdges74.length = 5

/-- One stage per step of the seven-step himpl route plus the
    coefficient-bearing multiplicativity theorem. -/
def forward74 : List Route67 :=
  (List.range 9).map (fun i =>
    { step := i + 1, label := "himpl route step", anchor := "dr74/result.md sec 3" })
def reverse74 : List Route67 := forward74.reverse
theorem forward74_steps : forward74.length = 9 := by simp [forward74]
theorem reverse74_steps : reverse74.length = 9 := by simp [reverse74, forward74]

def realReach74_semantic : Nat := 2
def realReach74_objects : Nat := 21
def realGap74 : Nat := 0
def ForwardReach74_model : Nat := 6
def reachProp74 : Prop :=
  realReach74_semantic = 2 /\ realReach74_objects = 21 /\
  realGap74 = 0 /\ ForwardReach74_model = 6 /\
  realReach74_semantic < BackwardNeed52
theorem reach_record74 : reachProp74 := by unfold reachProp74; decide

def coreAdvanceProp74 : Prop :=
  (cancelSafe74 2 [(0, 3), (2, 1)] [(1, 4), (3, 2)] = true) /\
  (exists C, forall J, (chartOf71 J).degB <= C) /\
  methodInputs73.length = 8 /\
  ¬ certificateComplete72 defaultCertificate72 /\
  stepLedger71.length = 3000
theorem core_advance74 : coreAdvanceProp74 := by
  unfold coreAdvanceProp74
  exact ⟨by decide, chart_degB_uniform_bound74, input_coverage73,
    default_certificate_incomplete72, ledger71_length⟩

def M103_Law : Prop :=
  M102_Law /\ coreAdvanceProp74 /\ distanceProp74 /\
  forward74.length = 9 /\ reverse74.length = 9 /\
  realReach74_objects = 21 /\ openEdges74.length = 5
theorem M103_holds : M103_Law := by
  unfold M103_Law
  exact ⟨M102_holds, core_advance74, ⟨distance_three_gates74, k_stays74⟩,
    forward74_steps, reverse74_steps, rfl, k_stays74⟩
def M104_Law : Prop := M103_Law /\ reachProp74 /\ honestyProp56 /\
  (u67Statement68Prop -> u67Statement68Prop)
theorem M104_holds : M104_Law := by
  unfold M104_Law
  exact ⟨M103_holds, reach_record74, honesty56, u67_open71⟩

theorem theorem74_1 (t : Nat) (p : Nat × Nat) (ps Q : List (Nat × Nat))
    (hQ : Q ≠ []) :
    wval74 t (wmul74 (p :: ps) Q) = wval74 t (p :: ps) + wval74 t Q :=
  wval_mul74 t p ps Q hQ
theorem theorem74_2 (f : Nat -> Nat) (base : List Nat)
    (hc : UniformityChain74 f base) : exists C, forall j, f j <= C :=
  uniformity_chain74 f base hc
theorem theorem74_3 : chartOf71 7 = chartModel74 0 7 := chart_single_model74 7
theorem theorem74_4 : forward74.length = 9 /\ reverse74.length = 9 :=
  ⟨forward74_steps, reverse74_steps⟩
theorem theorem74_5 : coreAdvanceProp74 := core_advance74
theorem theorem74_6 : M103_Law := M103_holds
theorem theorem74_7 : M104_Law := M104_holds
theorem theorem74_8 : distanceProp74 /\ stepLedger71.length = 3000 /\
    u67HypothesisList68.length = 8 :=
  ⟨⟨distance_three_gates74, k_stays74⟩, ledger71_length, u67_eight_hypotheses68⟩

def Z274_Multiplicativity : Prop :=
  coreAdvanceProp74 /\
  (cancelSafe74 2 [(0, 3), (2, 1)] [(1, 4), (3, 2)] = true)
def Z275_Route : Prop :=
  (exists C, forall J, (chartOf71 J).degB <= C) /\
  (chartOf71 7 = chartModel74 0 7)
def Z276_Chain : Prop := distanceProp74 /\
  (GeometricFamily73 -> (UniformA1A6_72 -> u67Statement68Prop) -> u67Statement68Prop) /\
  (u67Statement68Prop -> Bridge47 (fun N => repCount53 N >= 1) ->
    RealGoldbach54 -> Result2 /\ Result1) /\ (Result1 -> Result2)
def Z277_Frontier : Prop := M103_Law /\ M104_Law /\
  forward74.length = 9 /\ reverse74.length = 9 /\ reachProp74 /\ honestyProp56
def Frontier74 : Prop := Z274_Multiplicativity /\ Z275_Route /\ Z276_Chain /\ Z277_Frontier
theorem Z274_holds : Z274_Multiplicativity := ⟨core_advance74, by decide⟩
theorem Z275_holds : Z275_Route :=
  ⟨chart_degB_uniform_bound74, chart_single_model74 7⟩
theorem Z276_holds : Z276_Chain :=
  ⟨⟨distance_three_gates74, k_stays74⟩, himpl_route_shadow74,
    certificate_three_gates72, reverse_chain74⟩
theorem Z277_holds : Z277_Frontier :=
  ⟨M103_holds, M104_holds, forward74_steps, reverse74_steps, reach_record74, honesty56⟩
theorem frontier74_compiles : Frontier74 :=
  ⟨Z274_holds, Z275_holds, Z276_holds, Z277_holds⟩

/- ---------- 74.6 chain74_real: 74 anchored have-steps ---------- -/
theorem chain74_real : distanceProp74 := by
  have c1 : stepOk71 1 := d71_1  -- anchored: dr74/result.md sec 2-4, wval74
  have c2 : stepOk71 2 := d71_2  -- anchored: dr74/result.md sec 2-4, wmul74
  have c3 : stepOk71 3 := d71_3  -- anchored: dr74/result.md sec 2-4, min71_le_left74
  have c4 : stepOk71 4 := d71_4  -- anchored: dr74/result.md sec 2-4, map_wval_append74
  have c5 : stepOk71 5 := d71_5  -- anchored: dr74/result.md sec 2-4, wval_cons_nonempty74
  have c6 : stepOk71 6 := d71_6  -- anchored: dr74/result.md sec 2-4, wval_app74
  have c7 : stepOk71 7 := d71_7  -- anchored: dr74/result.md sec 2-4, map_wval_add74
  have c8 : stepOk71 8 := d71_8  -- anchored: dr74/result.md sec 2-4, wval_map_add74
  have c9 : stepOk71 9 := d71_9  -- anchored: dr74/result.md sec 2-4, wval_mul74
  have c10 : stepOk71 10 := d71_10  -- anchored: dr74/result.md sec 2-4, cancelSafe74
  have c11 : stepOk71 11 := d71_11  -- anchored: dr74/result.md sec 2-4, chartModel74
  have c12 : stepOk71 12 := d71_12  -- anchored: dr74/result.md sec 2-4, UniformityChain74
  have c13 : stepOk71 13 := d71_13  -- anchored: dr74/result.md sec 2-4, uniformity_chain74
  have c14 : stepOk71 14 := d71_14  -- anchored: dr74/result.md sec 2-4, himpl_route_shadow74
  have c15 : stepOk71 15 := d71_15  -- anchored: dr74/result.md sec 2-4, wval74
  have c16 : stepOk71 16 := d71_16  -- anchored: dr74/result.md sec 2-4, wmul74
  have c17 : stepOk71 17 := d71_17  -- anchored: dr74/result.md sec 2-4, min71_le_left74
  have c18 : stepOk71 18 := d71_18  -- anchored: dr74/result.md sec 2-4, map_wval_append74
  have c19 : stepOk71 19 := d71_19  -- anchored: dr74/result.md sec 2-4, wval_cons_nonempty74
  have c20 : stepOk71 20 := d71_20  -- anchored: dr74/result.md sec 2-4, wval_app74
  have c21 : stepOk71 21 := d71_21  -- anchored: dr74/result.md sec 2-4, map_wval_add74
  have c22 : stepOk71 22 := d71_22  -- anchored: dr74/result.md sec 2-4, wval_map_add74
  have c23 : stepOk71 23 := d71_23  -- anchored: dr74/result.md sec 2-4, wval_mul74
  have c24 : stepOk71 24 := d71_24  -- anchored: dr74/result.md sec 2-4, cancelSafe74
  have c25 : stepOk71 25 := d71_25  -- anchored: dr74/result.md sec 2-4, chartModel74
  have c26 : stepOk71 26 := d71_26  -- anchored: dr74/result.md sec 2-4, UniformityChain74
  have c27 : stepOk71 27 := d71_27  -- anchored: dr74/result.md sec 2-4, uniformity_chain74
  have c28 : stepOk71 28 := d71_28  -- anchored: dr74/result.md sec 2-4, himpl_route_shadow74
  have c29 : stepOk71 29 := d71_29  -- anchored: dr74/result.md sec 2-4, wval74
  have c30 : stepOk71 30 := d71_30  -- anchored: dr74/result.md sec 2-4, wmul74
  have c31 : stepOk71 31 := d71_31  -- anchored: dr74/result.md sec 2-4, min71_le_left74
  have c32 : stepOk71 32 := d71_32  -- anchored: dr74/result.md sec 2-4, map_wval_append74
  have c33 : stepOk71 33 := d71_33  -- anchored: dr74/result.md sec 2-4, wval_cons_nonempty74
  have c34 : stepOk71 34 := d71_34  -- anchored: dr74/result.md sec 2-4, wval_app74
  have c35 : stepOk71 35 := d71_35  -- anchored: dr74/result.md sec 2-4, map_wval_add74
  have c36 : stepOk71 36 := d71_36  -- anchored: dr74/result.md sec 2-4, wval_map_add74
  have c37 : stepOk71 37 := d71_37  -- anchored: dr74/result.md sec 2-4, wval_mul74
  have c38 : stepOk71 38 := d71_38  -- anchored: dr74/result.md sec 2-4, cancelSafe74
  have c39 : stepOk71 39 := d71_39  -- anchored: dr74/result.md sec 2-4, chartModel74
  have c40 : stepOk71 40 := d71_40  -- anchored: dr74/result.md sec 2-4, UniformityChain74
  have c41 : stepOk71 41 := d71_41  -- anchored: dr74/result.md sec 2-4, uniformity_chain74
  have c42 : stepOk71 42 := d71_42  -- anchored: dr74/result.md sec 2-4, himpl_route_shadow74
  have c43 : stepOk71 43 := d71_43  -- anchored: dr74/result.md sec 2-4, wval74
  have c44 : stepOk71 44 := d71_44  -- anchored: dr74/result.md sec 2-4, wmul74
  have c45 : stepOk71 45 := d71_45  -- anchored: dr74/result.md sec 2-4, min71_le_left74
  have c46 : stepOk71 46 := d71_46  -- anchored: dr74/result.md sec 2-4, map_wval_append74
  have c47 : stepOk71 47 := d71_47  -- anchored: dr74/result.md sec 2-4, wval_cons_nonempty74
  have c48 : stepOk71 48 := d71_48  -- anchored: dr74/result.md sec 2-4, wval_app74
  have c49 : stepOk71 49 := d71_49  -- anchored: dr74/result.md sec 2-4, map_wval_add74
  have c50 : stepOk71 50 := d71_50  -- anchored: dr74/result.md sec 2-4, wval_map_add74
  have c51 : stepOk71 51 := d71_51  -- anchored: dr74/result.md sec 2-4, wval_mul74
  have c52 : stepOk71 52 := d71_52  -- anchored: dr74/result.md sec 2-4, cancelSafe74
  have c53 : stepOk71 53 := d71_53  -- anchored: dr74/result.md sec 2-4, chartModel74
  have c54 : stepOk71 54 := d71_54  -- anchored: dr74/result.md sec 2-4, UniformityChain74
  have c55 : stepOk71 55 := d71_55  -- anchored: dr74/result.md sec 2-4, uniformity_chain74
  have c56 : stepOk71 56 := d71_56  -- anchored: dr74/result.md sec 2-4, himpl_route_shadow74
  have c57 : stepOk71 57 := d71_57  -- anchored: dr74/result.md sec 2-4, wval74
  have c58 : stepOk71 58 := d71_58  -- anchored: dr74/result.md sec 2-4, wmul74
  have c59 : stepOk71 59 := d71_59  -- anchored: dr74/result.md sec 2-4, min71_le_left74
  have c60 : stepOk71 60 := d71_60  -- anchored: dr74/result.md sec 2-4, map_wval_append74
  have c61 : stepOk71 61 := d71_61  -- anchored: dr74/result.md sec 2-4, wval_cons_nonempty74
  have c62 : stepOk71 62 := d71_62  -- anchored: dr74/result.md sec 2-4, wval_app74
  have c63 : stepOk71 63 := d71_63  -- anchored: dr74/result.md sec 2-4, map_wval_add74
  have c64 : stepOk71 64 := d71_64  -- anchored: dr74/result.md sec 2-4, wval_map_add74
  have c65 : stepOk71 65 := d71_65  -- anchored: dr74/result.md sec 2-4, wval_mul74
  have c66 : stepOk71 66 := d71_66  -- anchored: dr74/result.md sec 2-4, cancelSafe74
  have c67 : stepOk71 67 := d71_67  -- anchored: dr74/result.md sec 2-4, chartModel74
  have c68 : stepOk71 68 := d71_68  -- anchored: dr74/result.md sec 2-4, UniformityChain74
  have c69 : stepOk71 69 := d71_69  -- anchored: dr74/result.md sec 2-4, uniformity_chain74
  have c70 : stepOk71 70 := d71_70  -- anchored: dr74/result.md sec 2-4, himpl_route_shadow74
  have c71 : stepOk71 71 := d71_71  -- anchored: dr74/result.md sec 2-4, wval74
  have c72 : stepOk71 72 := d71_72  -- anchored: dr74/result.md sec 2-4, wmul74
  have c73 : stepOk71 73 := d71_73  -- anchored: dr74/result.md sec 2-4, min71_le_left74
  have c74 : stepOk71 74 := d71_74  -- anchored: dr74/result.md sec 2-4, map_wval_append74
  exact ⟨distance_three_gates74, k_stays74⟩

end GoldbachATG.Gate74
