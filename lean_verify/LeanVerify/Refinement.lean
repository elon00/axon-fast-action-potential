import LeanVerify.Correctness
namespace LeanVerify
def axon_fast_action_potentialInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (axon_fast_action_potentialMint axon_fast_action_potentialInit 2 (2 * axon_fast_action_potentialUnitCostWei)).isSome = true := by decide
example : axon_fast_action_potentialMint { axon_fast_action_potentialInit with locked := 2 } 1 axon_fast_action_potentialUnitCostWei = none := by decide
example : axon_fast_action_potentialAcceptOwner axon_fast_action_potentialInit 0 = none := by decide
end LeanVerify
