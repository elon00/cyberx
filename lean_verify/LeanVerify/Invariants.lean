import LeanVerify.Transitions
namespace LeanVerify
def cyberxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cyberxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
