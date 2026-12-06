import LeanVerify.Correctness
namespace LeanVerify
def richard_dawkins_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (richard_dawkins_aiDisburse richard_dawkins_aiInitReserve 7 200).isSome = true := by decide
example : richard_dawkins_aiDisburse richard_dawkins_aiInitReserve 9 200 = none := by decide
example : richard_dawkins_aiDisburse richard_dawkins_aiInitReserve 7 600 = none := by decide
end LeanVerify
