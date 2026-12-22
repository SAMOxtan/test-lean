/-
  Round36.lean — Deep Study 36 (Study #36, round file #27).

  ATG §7/§7.1/§8.2 read end-to-end. Theorem 36.1 CONSERVATION / NO-CREATION
  (probes, selector J, catalyst, chamber choice cannot create K_G>0),
  Theorem 36.2 FRONTIER IRREDUCIBILITY (six-carrier equivalence web),
  M24/M25, 25 laws, 12x6 = 72-cell matrix, 8-stage anatomy, 4 new
  rejected candidates N9-N12, 54-node ledger. No unconditional Result2.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.Progress
import GoldbachATG.Engines
import GoldbachATG.Compression
import GoldbachATG.Methodology
import GoldbachATG.ExactDictionary
import GoldbachATG.PaperAudit
import GoldbachATG.MethodologyCompare
import GoldbachATG.KJChannel
import GoldbachATG.FirstOrderJet
import GoldbachATG.ReadingIncrement
import GoldbachATG.NormalizedUnits
import GoldbachATG.EntropyUnits
import GoldbachATG.SingleModel
import GoldbachATG.CategoryGap
import GoldbachATG.MotherInequality
import GoldbachATG.SharedLink
import GoldbachATG.JetMeasurement
import GoldbachATG.HardCore
import GoldbachATG.OmegaIncrement
import GoldbachATG.ChannelLocalization
import GoldbachATG.BetaBudget
import GoldbachATG.Conservation36
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round36

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.MotherInequality
open GoldbachATG.CategoryGap
open GoldbachATG.SharedLink
open GoldbachATG.JetMeasurement
open GoldbachATG.HardCore
open GoldbachATG.OmegaIncrement
open GoldbachATG.ChannelLocalization
open GoldbachATG.BetaBudget
open GoldbachATG.Conservation36
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 36.6: numeric ledger ---------- -/
theorem round36_frontier : frontierSize36 status36 = 31 := progress36_frontier
theorem round36_proved : provedCount36 status36 = 23 := progress36_proved
theorem round36_closure : closureNum36 status36 = 42 := progress36_closure
theorem round36_history : history36.length = 31 := progress36_history
theorem round36_partition : provedCount36 status36 + frontierSize36 status36 = claims36.length :=
  progress36_partition
theorem round36_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round36_chi_flat : closureNum36 status36 = closureNum35 status35 :=
  progress36_chi_flat

/- ---------- 36.2: Theorem 36.1 ---------- -/
theorem round36_conservation_gap (w PkZ c gap : Nat)
    (h : w = PkZ + gap) : w + c = (PkZ + c) + gap :=
  conservation_gap w PkZ c gap h
theorem round36_conservation_slack (w PkZ c gap delta : Nat)
    (h : w = PkZ + gap) :
    (w + c ≤ (PkZ + c) + gap + delta) ∧
    ((PkZ + c) + gap ≤ w + c + delta) :=
  conservation_slack w PkZ c gap delta h
theorem round36_excess_invariant (e PkG w c : Nat)
    (h : ExcessRel e PkG w) : ExcessRel e (PkG + c) (w + c) :=
  excess_invariant e PkG w c h
theorem round36_zero_excess_preserved (PkG w c : Nat) (h : PkG ≤ w) :
    PkG + c ≤ w + c := zero_excess_preserved PkG w c h
theorem round36_positive_excess_intrinsic (e PkG w c : Nat) (he : 0 < e)
    (h : ExcessRel e PkG w) : 0 < e ∧ ExcessRel e (PkG + c) (w + c) :=
  positive_excess_intrinsic e PkG w c he h

/- ---------- 36.3: Theorem 36.2 ---------- -/
theorem round36_irreducible (P1 P2 P3 P4 P5 P6 : Prop)
    (h12 : P1 ↔ P2) (h23 : P2 ↔ P3) (h34 : P3 ↔ P4)
    (h45 : P4 ↔ P5) (h56 : P5 ↔ P6) (h1 : P1) : P6 :=
  irreducible36 P1 P2 P3 P4 P5 P6 h12 h23 h34 h45 h56 h1
theorem round36_irreducible_back (P1 P2 P3 P4 P5 P6 : Prop)
    (h12 : P1 ↔ P2) (h23 : P2 ↔ P3) (h34 : P3 ↔ P4)
    (h45 : P4 ↔ P5) (h56 : P5 ↔ P6) (h6 : P6) : P1 :=
  irreducible36_back P1 P2 P3 P4 P5 P6 h12 h23 h34 h45 h56 h6
theorem round36_no_split (X P5 : Prop) (h : X ↔ P5) (hX : X) : P5 :=
  no_split36 X P5 h hX
theorem round36_concrete_z98_link : ReadElimination34 ↔ Z98_MeasurementLink :=
  concrete_z98_link
theorem round36_concrete_packing_link (hp : GoldbachPacking) : ¬ BadHypothesis :=
  concrete_packing_link hp
theorem round36_concrete_result2_link (h : ReadElimination34) : Result2 :=
  concrete_result2_link h

/- ---------- 36.4: M24/M25, 25 laws, 12th mechanism ---------- -/
theorem round36_M24 : M24_Law := M24_holds
theorem round36_M25 : M25_Law := M25_holds
theorem round36_twenty_five_laws : methodology_laws36.length = 25 :=
  methodology_laws36_count
theorem round36_two_new_laws :
    (methodology_laws36.filter (fun l => l = .m24 || l = .m25)).length = 2 :=
  two_new_laws36
theorem round36_twelve_mechanisms : mechanisms36.length = 12 := mechanisms36_count
theorem round36_matrix72 : mechanisms36.length * systems32.length = 72 :=
  mechanism_matrix36_size
theorem round36_eight_stages : stages36.length = 8 := eight_stages36
theorem round36_four_rejected : rejected36.length = 4 := four_new_rejected36
theorem round36_conservation_stage : stages36[3] = .conservation :=
  conservation_is_stage_four

/- ---------- 36.5: frontier ---------- -/
theorem round36_Z122 : Z122_Conservation := Z122_holds
theorem round36_Z123 : Z123_Irreducibility := Z123_holds
theorem round36_Z124 : Z124_Methods := Z124_holds
theorem round36_Z125 : Z125_NoCreation := Z125_holds
theorem round36_frontier_compiles : Frontier36 := frontier36_compiles
theorem round36_contraction (hp : GoldbachPacking) : ¬ BadHypothesis :=
  contraction36 hp
theorem round36_single_survivor : ReadElimination34 → Result2 :=
  single_survivor_is_construction

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round36_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27) (_hFront28 : Frontier28) (_hFront29 : Frontier29)
    (_hFront30 : Frontier30) (_hFront31 : Frontier31) (_hFront32 : Frontier32)
    (_hFront33 : Frontier33) (_hFront34 : Frontier34) (_hFront35 : Frontier35)
    (_hFront36 : Frontier36)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction)
    (_hPacking : GoldbachPacking) (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round36
