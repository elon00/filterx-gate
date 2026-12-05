-- Grounded in filterx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def filterx_gateUnitCostWei : Nat := 100000
def filterx_gateMaxCap : Nat := 10000
def filterx_gateDecimals : Nat := 18
inductive FilterxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
