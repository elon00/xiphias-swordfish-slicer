import LeanVerify.Correctness
namespace LeanVerify
def xiphias_swordfish_slicerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (xiphias_swordfish_slicerMint xiphias_swordfish_slicerInit 2 (2 * xiphias_swordfish_slicerUnitCostWei)).isSome = true := by decide
example : xiphias_swordfish_slicerMint { xiphias_swordfish_slicerInit with locked := 2 } 1 xiphias_swordfish_slicerUnitCostWei = none := by decide
example : xiphias_swordfish_slicerAcceptOwner xiphias_swordfish_slicerInit 0 = none := by decide
end LeanVerify
