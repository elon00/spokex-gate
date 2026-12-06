-- Grounded in spokex-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spokex_gateUnitCostWei : Nat := 100000
def spokex_gateMaxCap : Nat := 10000
def spokex_gateDecimals : Nat := 18
inductive SpokexGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
