import LeanVerify.Transitions
namespace LeanVerify
def futarch_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= futarch_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
