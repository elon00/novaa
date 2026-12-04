import LeanVerify.Transitions
namespace LeanVerify
def novaaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= novaaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
