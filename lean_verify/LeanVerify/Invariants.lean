import LeanVerify.Transitions
namespace LeanVerify
def hyperlinkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperlinkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
