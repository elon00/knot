import LeanVerify.Transitions
namespace LeanVerify
def knotSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= knotMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
