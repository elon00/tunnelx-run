import LeanVerify.Transitions
namespace LeanVerify
def tunnelx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tunnelx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
