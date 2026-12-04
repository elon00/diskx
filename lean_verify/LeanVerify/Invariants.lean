import LeanVerify.Transitions
namespace LeanVerify
def diskxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= diskxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
