import LeanVerify.Security
namespace LeanVerify
theorem topological_qubit_kernel_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : topological_qubit_kernelMint st amt val = some st') :
    st'.totalSupply <= topological_qubit_kernelMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold topological_qubit_kernelMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem topological_qubit_kernel_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : topological_qubit_kernelMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold topological_qubit_kernelMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
