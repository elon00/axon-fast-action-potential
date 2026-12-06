import LeanVerify.Security
namespace LeanVerify
theorem axon_fast_action_potential_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : axon_fast_action_potentialMint st amt val = some st') :
    st'.totalSupply <= axon_fast_action_potentialMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold axon_fast_action_potentialMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem axon_fast_action_potential_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : axon_fast_action_potentialMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold axon_fast_action_potentialMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
