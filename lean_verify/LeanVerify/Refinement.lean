import LeanVerify.Correctness
namespace LeanVerify
def jonas_salk_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (jonas_salk_aiDisburse jonas_salk_aiInitReserve 7 200).isSome = true := by decide
example : jonas_salk_aiDisburse jonas_salk_aiInitReserve 9 200 = none := by decide
example : jonas_salk_aiDisburse jonas_salk_aiInitReserve 7 600 = none := by decide
end LeanVerify
