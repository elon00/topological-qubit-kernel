import LeanVerify.Transitions
namespace LeanVerify
def topological_qubit_kernelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= topological_qubit_kernelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
