import LeanVerify.Transitions
namespace LeanVerify
def algorithms_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algorithms_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
