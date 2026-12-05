import LeanVerify.Transitions
namespace LeanVerify
def gasmaster_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasmaster_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
