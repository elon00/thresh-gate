import LeanVerify.Transitions
namespace LeanVerify
def thresh_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thresh_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
