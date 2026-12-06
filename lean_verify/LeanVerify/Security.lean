import LeanVerify.Invariants
namespace LeanVerify
theorem susumu_tonegawa_ai_curve_price_nonzero (supply : Nat) :
    susumu_tonegawa_aiCurvePrice supply > 0 := by
  unfold susumu_tonegawa_aiCurvePrice susumu_tonegawa_aiInitialPrice
  omega

theorem susumu_tonegawa_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : susumu_tonegawa_aiDisburse st caller amt = none := by
  simp [susumu_tonegawa_aiDisburse, hAuth]

theorem susumu_tonegawa_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : susumu_tonegawa_aiDisburse st caller amt = none := by
  unfold susumu_tonegawa_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
