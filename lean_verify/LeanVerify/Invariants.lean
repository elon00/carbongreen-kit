import LeanVerify.Transitions
namespace LeanVerify
def carbongreen_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= carbongreen_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
