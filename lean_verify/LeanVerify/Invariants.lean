import LeanVerify.Transitions
namespace LeanVerify
def coinzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= coinzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
