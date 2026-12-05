import LeanVerify.Invariants
namespace LeanVerify
theorem justus_von_liebig_ai_curve_price_nonzero (supply : Nat) :
    justus_von_liebig_aiCurvePrice supply > 0 := by
  unfold justus_von_liebig_aiCurvePrice justus_von_liebig_aiInitialPrice
  omega

theorem justus_von_liebig_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : justus_von_liebig_aiDisburse st caller amt = none := by
  simp [justus_von_liebig_aiDisburse, hAuth]

theorem justus_von_liebig_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : justus_von_liebig_aiDisburse st caller amt = none := by
  unfold justus_von_liebig_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
