import LeanVerify.State
namespace LeanVerify
def axon_fast_action_potentialMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * axon_fast_action_potentialUnitCostWei then none
  else if st.totalSupply + amount > axon_fast_action_potentialMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def axon_fast_action_potentialAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
