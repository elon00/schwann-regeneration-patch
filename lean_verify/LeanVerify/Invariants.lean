import LeanVerify.Transitions
namespace LeanVerify
def schwann_regeneration_patchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= schwann_regeneration_patchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
