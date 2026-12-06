import LeanVerify.Transitions
namespace LeanVerify
def xiphias_swordfish_slicerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= xiphias_swordfish_slicerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
