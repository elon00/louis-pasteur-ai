import LeanVerify.Transitions
namespace LeanVerify
def louis_pasteur_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= louis_pasteur_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
