import LeanVerify.Correctness
namespace LeanVerify
def carbongreen_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (carbongreen_kitMint carbongreen_kitInit 2 (2 * carbongreen_kitUnitCostWei)).isSome = true := by decide
example : carbongreen_kitMint { carbongreen_kitInit with locked := 2 } 1 carbongreen_kitUnitCostWei = none := by decide
example : carbongreen_kitAcceptOwner carbongreen_kitInit 0 = none := by decide
end LeanVerify
