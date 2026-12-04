import LeanVerify.Correctness
namespace LeanVerify
def cyberxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cyberxMint cyberxInit 2 (2 * cyberxUnitCostWei)).isSome = true := by decide
example : cyberxMint { cyberxInit with locked := 2 } 1 cyberxUnitCostWei = none := by decide
example : cyberxAcceptOwner cyberxInit 0 = none := by decide
end LeanVerify
