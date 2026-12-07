import LeanVerify.Transitions
namespace LeanVerify
def minkowski_spacetime_ledgerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= minkowski_spacetime_ledgerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
