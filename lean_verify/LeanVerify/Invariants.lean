import LeanVerify.Transitions
namespace LeanVerify
def zoomySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zoomyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
