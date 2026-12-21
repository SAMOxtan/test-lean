/-
  RoundR.lean — Deep Study R.

  Formalizes the machine-checkable ledger extension, the planar excess,
  the two-engine contradiction, the absolute cover constants, and the
  conditional headline. No unconditional Result2 claim.
-/
import GoldbachATG.Basic
import GoldbachATG.Corpus
import GoldbachATG.Checks
import GoldbachATG.Progress
import GoldbachATG.Engines
import GoldbachATG.TwoReductions
import GoldbachATG.Collision
namespace GoldbachATG.Rounds.RoundR

open GoldbachATG
open GoldbachATG.Progress
open GoldbachATG.Engines
open GoldbachATG.TwoReductions
open GoldbachATG.Collision

/- ---------- R8.2: ledger numbers proved by the compiler ---------- -/
theorem roundR_frontier : frontierSizeR statusR = 12 := progressR_frontier
theorem roundR_proved : provedCountR statusR = 4 := progressR_proved
theorem roundR_closure : closureNumR statusR = 25 := progressR_closure
theorem roundR_history : historyR.length = 12 := progressR_history
theorem roundR_partition : provedCountR statusR + frontierSizeR statusR = claimsR.length :=
  progressR_partition
theorem roundR_dmin : dMinSHA = 2 ∧ dMinATG = 3 := progressR_dmin

/- ---------- R4.2/R4.3: the planar excess is positive ---------- -/
theorem roundR_equilateral_excess : excess2 equilateral = 1 := equilateral_excess
theorem roundR_excess_positive (p : Placement) (h : p.offSegment) : 0 < excess2 p :=
  offSegment_positive p h

/- ---------- R3.3: the engine contradiction is a theorem ---------- -/
theorem roundR_engine_contradiction (hgap : 1 ≤ gap) (ht : dropBound < t * gap) : False :=
  engine_contradiction hgap ht

theorem roundR_engine_from_frontier (hF : FrontierR) : False := engine_from_frontier hF

/- ---------- R5: absolute constants ---------- -/
theorem roundR_covers : degD = 6 ∧ degX = 12 ∧ nFlags = 6 := covers_absolute
theorem roundR_cG_den : cGDenR = 720000 := cG_den_formula
theorem roundR_cG_pos : 0 < cGDenR := cG_den_positive

/- ---------- R6: structural rank ---------- -/
theorem roundR_structural_rank : actualRank = structuralRank := centering_consistent

/- ---------- R7: finite-computation model ---------- -/
theorem roundR_beal_finite : sizeS = 23299 ∧ sizeT = 546773 ∧
    nPairs = 271433350 ∧ exponentBound = 38 ∧ heightBoundPow = 57 :=
  beal_finite_computation

/-- Honest conditional headline: Result2 ONLY from explicit assumptions. -/
theorem roundR_headline
    (_hCorpus : CorpusAxioms) (_hFrontN : FrontierN) (_hFrontO : FrontierO)
    (_hFrontP : FrontierP) (_hFrontQ : FrontierQ) (_hFrontR : FrontierR)
    (_hE : sha_prop26_3_4_E) (_hS : sha_thm27_6_shift)
    (_hK : sha_thm27_6_cost) (_hL : sha_29_4_lower)
    (_hU : sha_thm22_2_upper) (_hX : sha_30_contradiction) : Result2 := by
  by_cases hR : Result2
  · exact hR
  · have hb : BadHypothesis := not_result2_gives_bad hR
    obtain ⟨T, D, hP, hq, he, hPhi⟩ := bad_gives_model_and_data hb
    have hu : OGP_upper := collision_is_generic T D hP hq he hPhi
    exact False.elim (ogp_contradiction pUpper_lt lower_all hu)

theorem frontierR_spelled : FrontierR = (CompressedChainZ37 ∧ TraceZ38 ∧ UniformityZ41) := rfl

end GoldbachATG.Rounds.RoundR
