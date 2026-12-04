import LeanVerify.Correctness
namespace LeanVerify
def swiftInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swiftMint swiftInit 2 (2 * swiftUnitCostWei)).isSome = true := by decide
example : swiftMint { swiftInit with locked := 2 } 1 swiftUnitCostWei = none := by decide
example : swiftAcceptOwner swiftInit 0 = none := by decide
end LeanVerify
