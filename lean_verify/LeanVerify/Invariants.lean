import LeanVerify.Transitions
namespace LeanVerify
def renewSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= renewMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
