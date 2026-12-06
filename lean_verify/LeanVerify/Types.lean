-- Grounded in topological-qubit-kernel (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def topological_qubit_kernelUnitCostWei : Nat := 100000
def topological_qubit_kernelMaxCap : Nat := 10000
def topological_qubit_kernelDecimals : Nat := 18
inductive TopologicalQubitKernelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
