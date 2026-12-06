import LeanVerify.Invariants
namespace LeanVerify
theorem axon_fast_action_potential_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : axon_fast_action_potentialMint st amt val = none := by
  simp [axon_fast_action_potentialMint, hLock]

theorem axon_fast_action_potential_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * axon_fast_action_potentialUnitCostWei) : axon_fast_action_potentialMint st amt val = none := by
  unfold axon_fast_action_potentialMint
  simp [Nat.not_le_of_lt hUnder]

theorem axon_fast_action_potential_zero_owner_rejected (st : ContractState) :
    axon_fast_action_potentialAcceptOwner st 0 = none := by
  simp [axon_fast_action_potentialAcceptOwner]
end LeanVerify
