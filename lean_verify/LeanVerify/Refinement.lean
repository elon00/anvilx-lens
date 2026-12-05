import LeanVerify.Correctness
namespace LeanVerify
def anvilx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anvilx_lensMint anvilx_lensInit 2 (2 * anvilx_lensUnitCostWei)).isSome = true := by decide
example : anvilx_lensMint { anvilx_lensInit with locked := 2 } 1 anvilx_lensUnitCostWei = none := by decide
example : anvilx_lensAcceptOwner anvilx_lensInit 0 = none := by decide
end LeanVerify
