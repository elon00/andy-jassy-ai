import LeanVerify.Transitions
namespace LeanVerify
def andy_jassy_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= andy_jassy_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
