import LeanVerify.Correctness
namespace LeanVerify
def topological_qubit_kernelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (topological_qubit_kernelMint topological_qubit_kernelInit 2 (2 * topological_qubit_kernelUnitCostWei)).isSome = true := by decide
example : topological_qubit_kernelMint { topological_qubit_kernelInit with locked := 2 } 1 topological_qubit_kernelUnitCostWei = none := by decide
example : topological_qubit_kernelAcceptOwner topological_qubit_kernelInit 0 = none := by decide
end LeanVerify
