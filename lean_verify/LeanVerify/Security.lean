import LeanVerify.Invariants
namespace LeanVerify
theorem count_rumford_ai_curve_price_nonzero (supply : Nat) :
    count_rumford_aiCurvePrice supply > 0 := by
  unfold count_rumford_aiCurvePrice count_rumford_aiInitialPrice
  omega

theorem count_rumford_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : count_rumford_aiDisburse st caller amt = none := by
  simp [count_rumford_aiDisburse, hAuth]

theorem count_rumford_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : count_rumford_aiDisburse st caller amt = none := by
  unfold count_rumford_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
