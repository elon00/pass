import LeanVerify.Transitions
namespace LeanVerify
def passSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= passMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
