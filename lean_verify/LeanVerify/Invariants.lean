import LeanVerify.Transitions
namespace LeanVerify
def bioid_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bioid_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
