import LeanVerify.Correctness
namespace LeanVerify
def zoomyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zoomyMint zoomyInit 2 (2 * zoomyUnitCostWei)).isSome = true := by decide
example : zoomyMint { zoomyInit with locked := 2 } 1 zoomyUnitCostWei = none := by decide
example : zoomyAcceptOwner zoomyInit 0 = none := by decide
end LeanVerify
