import LeanVerify.Transitions
namespace LeanVerify
def filterx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= filterx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
