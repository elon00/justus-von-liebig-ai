import LeanVerify.Correctness
namespace LeanVerify
def justus_von_liebig_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (justus_von_liebig_aiDisburse justus_von_liebig_aiInitReserve 7 200).isSome = true := by decide
example : justus_von_liebig_aiDisburse justus_von_liebig_aiInitReserve 9 200 = none := by decide
example : justus_von_liebig_aiDisburse justus_von_liebig_aiInitReserve 7 600 = none := by decide
end LeanVerify
