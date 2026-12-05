import LeanVerify.Transitions
namespace LeanVerify
def count_rumford_aiCurvePrice (supply : Nat) : Nat :=
  count_rumford_aiInitialPrice + count_rumford_aiSlope * supply
end LeanVerify
