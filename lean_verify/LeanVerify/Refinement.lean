import LeanVerify.Correctness
namespace LeanVerify
def count_rumford_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (count_rumford_aiDisburse count_rumford_aiInitReserve 7 200).isSome = true := by decide
example : count_rumford_aiDisburse count_rumford_aiInitReserve 9 200 = none := by decide
example : count_rumford_aiDisburse count_rumford_aiInitReserve 7 600 = none := by decide
end LeanVerify
