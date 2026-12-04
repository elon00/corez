import LeanVerify.Transitions
namespace LeanVerify
def corezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= corezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
