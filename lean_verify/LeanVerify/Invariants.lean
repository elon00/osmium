import LeanVerify.Transitions
namespace LeanVerify
def osmiumSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= osmiumMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
