import LeanVerify.Correctness
namespace LeanVerify
def diskxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (diskxMint diskxInit 2 (2 * diskxUnitCostWei)).isSome = true := by decide
example : diskxMint { diskxInit with locked := 2 } 1 diskxUnitCostWei = none := by decide
example : diskxAcceptOwner diskxInit 0 = none := by decide
end LeanVerify
