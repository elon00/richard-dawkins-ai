import LeanVerify.Invariants
namespace LeanVerify
theorem richard_dawkins_ai_curve_price_nonzero (supply : Nat) :
    richard_dawkins_aiCurvePrice supply > 0 := by
  unfold richard_dawkins_aiCurvePrice richard_dawkins_aiInitialPrice
  omega

theorem richard_dawkins_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : richard_dawkins_aiDisburse st caller amt = none := by
  simp [richard_dawkins_aiDisburse, hAuth]

theorem richard_dawkins_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : richard_dawkins_aiDisburse st caller amt = none := by
  unfold richard_dawkins_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
