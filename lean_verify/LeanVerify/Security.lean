import LeanVerify.Invariants
namespace LeanVerify
theorem topological_qubit_kernel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : topological_qubit_kernelMint st amt val = none := by
  simp [topological_qubit_kernelMint, hLock]

theorem topological_qubit_kernel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * topological_qubit_kernelUnitCostWei) : topological_qubit_kernelMint st amt val = none := by
  unfold topological_qubit_kernelMint
  simp [Nat.not_le_of_lt hUnder]

theorem topological_qubit_kernel_zero_owner_rejected (st : ContractState) :
    topological_qubit_kernelAcceptOwner st 0 = none := by
  simp [topological_qubit_kernelAcceptOwner]
end LeanVerify
