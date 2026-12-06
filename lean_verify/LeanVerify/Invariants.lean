import LeanVerify.Transitions
namespace LeanVerify
def axon_fast_action_potentialSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= axon_fast_action_potentialMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
