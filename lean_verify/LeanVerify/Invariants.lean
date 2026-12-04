import LeanVerify.Transitions
namespace LeanVerify
def wavezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wavezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
