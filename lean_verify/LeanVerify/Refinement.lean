import LeanVerify.Correctness
namespace LeanVerify
def algorithms_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algorithms_aiMint algorithms_aiInit 2 (2 * algorithms_aiUnitCostWei)).isSome = true := by decide
example : algorithms_aiMint { algorithms_aiInit with locked := 2 } 1 algorithms_aiUnitCostWei = none := by decide
example : algorithms_aiAcceptOwner algorithms_aiInit 0 = none := by decide
end LeanVerify
