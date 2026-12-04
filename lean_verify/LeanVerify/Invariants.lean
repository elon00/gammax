import LeanVerify.Transitions
namespace LeanVerify
def gammaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gammaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
