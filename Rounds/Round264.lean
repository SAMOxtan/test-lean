/-
  Round 264 (English). P4 DECISIVE ATTACK: TOWER SITE AXIS COLLAPSES INTO
  PARAMETER RADIUS.

  User directive: "start the deep attack; each round deliver 2 documents;
  every summary must restate the proof chain with [proved]/[missing] marks".

  Derived identity (dr283, 869/869 instances, 0 violations):
      F_{A(n+1)}(m) = F_{A(n)}(s*m),  s = modulusStep152 n = 2n+3
  so FrontMinDiv219 (A(n+1)) m = FrontMinDiv219 (A(n)) (s*m). The tower
  switch is a REPARAMETRISATION, not a new arithmetic object. Consequently
  FD1 (the site axis) is not an independent freedom: dr281's multi-place
  gain 49 and dr282's Delta(n) are radius truncation. The full collapse
  front_base_form264 / minDiv_base_form264 / site_returns_to_base264 sends
  every site n >= 2 to the BASE site 2 at an explicit scaled parameter,
  and inflated_readout_priced264 prices that readout by pairCap263 n (s*J).

  See GoldbachATG/TowerReparametrisation264.lean; dr283/report.json.
-/
import GoldbachATG.TowerReparametrisation264

namespace GoldbachATG.Rounds.Round264

open GoldbachATG.TowerReparametrisation264

theorem round264 : Statement264 := statement264

theorem round264_certificate : Certificate264 := certificate264

def round264_verdict : List String := verdict264

theorem round264_verdict_length : round264_verdict.length = 9 := by
  native_decide

end GoldbachATG.Rounds.Round264
