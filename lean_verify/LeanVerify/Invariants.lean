import LeanVerify.Transitions
namespace LeanVerify
def sablierx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sablierx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
