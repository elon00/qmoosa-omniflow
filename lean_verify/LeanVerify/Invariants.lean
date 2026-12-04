import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_omniflowSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_omniflowMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
