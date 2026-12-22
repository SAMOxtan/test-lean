/-
  Round38.lean — Deep Study 38 (Study #38, round file #29).

  Constructive Goldbach-side round: explicit 10-step candidate-G chain,
  valuation ladder, quantified signedness deficit Theta(P^{1/10}),
  20-link chain skeleton, M29*/M30*, 30 laws, 14x6 = 84 matrix,
  10-stage anatomy, 58-node ledger. No unconditional Result2.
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
import GoldbachATG.DivisibilityExcess
import GoldbachATG.ValuationLadder
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.Round38

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.SharedLink
open GoldbachATG.HardCore
open GoldbachATG.ChannelLocalization
open GoldbachATG.BetaBudget
open GoldbachATG.Conservation36
open GoldbachATG.DivisibilityExcess
open GoldbachATG.ValuationLadder
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- 38.7: numeric ledger ---------- -/
theorem round38_frontier : frontierSize38 status38 = 33 := progress38_frontier
theorem round38_proved : provedCount38 status38 = 25 := progress38_proved
theorem round38_closure : closureNum38 status38 = 43 := progress38_closure
theorem round38_history : history38.length = 33 := progress38_history
theorem round38_partition : provedCount38 status38 + frontierSize38 status38 = claims38.length :=
  progress38_partition
theorem round38_dmin : dMinSHA = 2 ∧ dMinATG = 3 ∧ dMinLEO = 3 ∧
    dMinRank = 1 ∧ dMinLEO_T = 2 := progressT_dmin
theorem round38_chi_rises : closureNum38 status38 = closureNum37 status37 + 1 :=
  progress38_chi_rises

/- ---------- 38.2: Theorem 38.1 ---------- -/
theorem round38_ten_steps : steps38.length = 10 := ten_steps38
theorem round38_nine_corpus : (steps38.filter corpusStep38).length = 9 :=
  nine_corpus_steps38
theorem round38_one_open : (steps38.filter (fun s => !(corpusStep38 s))).length = 1 :=
  one_open_step38
theorem round38_step10_scope :
    (steps38.filter (fun s => !(corpusStep38 s))) = [.spectralExcess] := step10_scope
theorem round38_step10_frontier : ReadElimination34 → Result2 := step10_is_frontier

/- ---------- 38.3: Theorem 38.2 ---------- -/
theorem round38_q_bounded (q P cInv : Nat) (hq : QFromP38 q P)
    (hP : PBound38 P cInv) (hmono : q ^ 30 ≤ P ^ 3) : q ^ 30 ≤ cInv :=
  q_bounded_by_cInv q P cInv hq hP hmono
theorem round38_deficit_ge (q q0 nu sL d : Nat)
    (hq0q : q0 ≤ q) (hq0 : 1 + sL + d ≤ q0) (hnu : SignedCap38 nu sL) :
    DeficitRel38 d nu q := deficit_38_ge q q0 nu sL d hq0q hq0 hnu
theorem round38_deficit_le (q nu d cBound : Nat)
    (hd : DeficitRel38 d nu q) (hq : q ≤ cBound) : d ≤ cBound :=
  deficit_38_le q nu d cBound hd hq
theorem round38_signed_cap (nu sL cap : Nat)
    (hnu : SignedCap38 nu sL) (hcap : sL ≤ cap) : nu ≤ 1 + cap :=
  signed_cap_from_window nu sL cap hnu hcap
theorem round38_capacity_not_signedness (q S needed nu sL d : Nat)
    (hS : q ≤ S) (hneed : needed ≤ S) (hd : DeficitRel38 d nu q)
    (hnu : SignedCap38 nu sL) : needed ≤ S ∧ DeficitRel38 d nu q :=
  capacity_not_signedness q S needed nu sL d hS hneed hd hnu

/- ---------- 38.5: laws, mechanisms, stages ---------- -/
theorem round38_M29s : M29s_Law := M29s_holds
theorem round38_M30s : M30s_Law := M30s_holds
theorem round38_thirty_laws : methodology_laws38.length = 30 :=
  methodology_laws38_count
theorem round38_two_new_laws :
    (methodology_laws38.filter (fun l => l = .m29s || l = .m30s)).length = 2 :=
  two_new_laws38
theorem round38_fourteen_mechanisms : mechanisms38.length = 14 := mechanisms38_count
theorem round38_matrix84 : mechanisms38.length * systems32.length = 84 :=
  mechanism_matrix38_size
theorem round38_ten_stages : stages38.length = 10 := ten_stages38
theorem round38_four_rejected : rejected38.length = 4 := four_new_rejected38

/- ---------- 38.6: frontier ---------- -/
theorem round38_Z130 : Z130_CandidateG := Z130_holds
theorem round38_Z131 : Z131_SignednessDeficit := Z131_holds
theorem round38_Z132 : Z132_Chain20 := Z132_holds
theorem round38_Z133 : Z133_Methods := Z133_holds
theorem round38_frontier_compiles : Frontier38 := frontier38_compiles
theorem round38_contraction (hp : GoldbachPacking) : ¬ BadHypothesis :=
  contraction38 hp
theorem round38_still_irreducible : ReadElimination34 → Result2 :=
  frontier38_still_irreducible

/- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem round38_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hFrontS : FrontierS) (_hFrontT : FrontierT) (_hFrontU : FrontierU)
    (_hFrontW : FrontierW) (_hFrontX : FrontierX) (_hFrontY : FrontierY)
    (_hFrontZ : FrontierZ) (_hFront25 : Frontier25) (_hFront26 : Frontier26)
    (_hFront27 : Frontier27) (_hFront28 : Frontier28) (_hFront29 : Frontier29)
    (_hFront30 : Frontier30) (_hFront31 : Frontier31) (_hFront32 : Frontier32)
    (_hFront33 : Frontier33) (_hFront34 : Frontier34) (_hFront35 : Frontier35)
    (_hFront36 : Frontier36) (_hFront37 : Frontier37) (_hFront38 : Frontier38)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction)
    (_hPacking : GoldbachPacking) (_hRead : ReadElimination34) : Result2 :=
  read_elimination_to_result2 _hRead

end GoldbachATG.Rounds.Round38
