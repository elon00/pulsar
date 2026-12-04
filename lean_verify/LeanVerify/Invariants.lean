import LeanVerify.Transitions
namespace LeanVerify
def pulsarSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pulsarMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
