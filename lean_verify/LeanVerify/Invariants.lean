import LeanVerify.Transitions
namespace LeanVerify
def leviathan_deep_poolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= leviathan_deep_poolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
