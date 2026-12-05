import LeanVerify.Transitions
namespace LeanVerify
def justus_von_liebig_aiCurvePrice (supply : Nat) : Nat :=
  justus_von_liebig_aiInitialPrice + justus_von_liebig_aiSlope * supply
end LeanVerify
