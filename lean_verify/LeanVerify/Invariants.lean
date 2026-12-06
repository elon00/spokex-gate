import LeanVerify.Transitions
namespace LeanVerify
def spokex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spokex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
