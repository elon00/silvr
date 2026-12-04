import LeanVerify.Transitions
namespace LeanVerify
def silvrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= silvrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
