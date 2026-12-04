import LeanVerify.Correctness
namespace LeanVerify
def gammaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gammaxMint gammaxInit 2 (2 * gammaxUnitCostWei)).isSome = true := by decide
example : gammaxMint { gammaxInit with locked := 2 } 1 gammaxUnitCostWei = none := by decide
example : gammaxAcceptOwner gammaxInit 0 = none := by decide
end LeanVerify
