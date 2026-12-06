import LeanVerify.Transitions
namespace LeanVerify
def richard_dawkins_aiCurvePrice (supply : Nat) : Nat :=
  richard_dawkins_aiInitialPrice + richard_dawkins_aiSlope * supply
end LeanVerify
