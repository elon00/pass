import LeanVerify.Correctness
namespace LeanVerify
def passInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (passMint passInit 2 (2 * passUnitCostWei)).isSome = true := by decide
example : passMint { passInit with locked := 2 } 1 passUnitCostWei = none := by decide
example : passAcceptOwner passInit 0 = none := by decide
end LeanVerify
