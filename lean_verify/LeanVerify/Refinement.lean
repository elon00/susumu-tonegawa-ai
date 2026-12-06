import LeanVerify.Correctness
namespace LeanVerify
def susumu_tonegawa_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (susumu_tonegawa_aiDisburse susumu_tonegawa_aiInitReserve 7 200).isSome = true := by decide
example : susumu_tonegawa_aiDisburse susumu_tonegawa_aiInitReserve 9 200 = none := by decide
example : susumu_tonegawa_aiDisburse susumu_tonegawa_aiInitReserve 7 600 = none := by decide
end LeanVerify
