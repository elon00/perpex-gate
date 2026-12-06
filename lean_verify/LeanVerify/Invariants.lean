import LeanVerify.Transitions
namespace LeanVerify
def perpex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= perpex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
