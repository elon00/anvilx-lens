import LeanVerify.Transitions
namespace LeanVerify
def anvilx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anvilx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
