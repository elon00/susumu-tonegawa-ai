import LeanVerify.Transitions
namespace LeanVerify
def susumu_tonegawa_aiCurvePrice (supply : Nat) : Nat :=
  susumu_tonegawa_aiInitialPrice + susumu_tonegawa_aiSlope * supply
end LeanVerify
