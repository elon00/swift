import LeanVerify.Transitions
namespace LeanVerify
def swiftSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swiftMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
