import LeanVerify.Invariants
namespace LeanVerify
theorem jonas_salk_ai_curve_price_nonzero (supply : Nat) :
    jonas_salk_aiCurvePrice supply > 0 := by
  unfold jonas_salk_aiCurvePrice jonas_salk_aiInitialPrice
  omega

theorem jonas_salk_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : jonas_salk_aiDisburse st caller amt = none := by
  simp [jonas_salk_aiDisburse, hAuth]

theorem jonas_salk_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : jonas_salk_aiDisburse st caller amt = none := by
  unfold jonas_salk_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
