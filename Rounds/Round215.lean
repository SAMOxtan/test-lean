/-
  Round 215 (English). GROWTH-LAW PHASE TRANSITION OF THE CRT COVER.

  Continuous body reading: abs_fulltext.txt 6405-6430 ("Take the first
  t = tau*n in this progression at least 4G beyond ... The spacing of
  the progression is tau*prod_i m_i, so all the translations are bounded
  by exp(O_k((log G)^2))"), atg_fulltext.txt 853/953/1476,
  abc_full.txt 4241-4243, emw_fulltext.txt 3016, and the corpus's own
  180.C / 197.B / 212.B / 214 / 123.E / crt0_exact177.

  214 killed FIXED finite translate families by ONE CRT tower point.
  215 makes the surviving shape exact: the tower point is a FREE
  parameter k', so the obstruction is boundedness of the growth law
  along the progression S_n = {oddProd123 n * m - 1 : m >= 1}.
  215.A/B/C/D/E/F/G are the kernel-grade phase transition and the
  constructive-logic gap. dr229 (30 items / 0 failures / 24 families)
  measures the intermediate shape on the real scan and on P211.

  README hard rules: no `theorem Result2`; this round is registered in
  lakefile.toml roots. Result2 / Result1 remain OPEN.
-/
import GoldbachATG.GrowthLawPhase215
import GoldbachATG.FiniteCoverObstruction214
import GoldbachATG.ClassSplitDissolution212
import GoldbachATG.BonferroniCeiling123
import Rounds.Round214

namespace GoldbachATG.Rounds.Round215

open GoldbachATG.GrowthLawPhase215
open GoldbachATG.FiniteCoverObstruction214
open GoldbachATG.ClassSplitDissolution212
open GoldbachATG.BonferroniCeiling123

def chain215 : List String :=
  ["GrowingSupply215", "CRTObstruction215", "ClassUnbounded215",
   "crt_composite123", "oddProd_factor123", "cover_class_exact180",
   "primeB_not_eventually_periodic197", "Result2"]

theorem chain215_length : chain215.length = 8 := by native_decide

def Z215_GrowthLaw : Prop :=
  Statement215 ∧
  (∀ Bf K, CRTObstruction215 Bf → ¬ GrowingSupply215 Bf K) ∧
  (∀ K, GrowingSupply215 (fun k => k + 1) K ↔
     (∀ k, K ≤ k → PlainWitness212 (2 * (k + 1)))) ∧
  ClassUnbounded215 (fun k => k + 1) ∧
  CRTObstruction215 (fun _ => 44) ∧
  chain215.length = 8

theorem Z215_holds : Z215_GrowthLaw := by
  exact ⟨statement215, crt_obstruction_blocks_supply215,
    full_window_collapse215, full_window_escapes215,
    constant_law_obstructed215, chain215_length⟩

theorem round215_thm1 : Statement215 := statement215

/-- The constructive necessary condition, with the assumption list in
    the type (README hard rule). -/
theorem round215_thm2 (Bf : Nat → Nat) (K : Nat)
    (hS : GrowingSupply215 Bf K) : ¬ CRTObstruction215 Bf :=
  supply_refutes_obstruction215 Bf K hS

end GoldbachATG.Rounds.Round215
