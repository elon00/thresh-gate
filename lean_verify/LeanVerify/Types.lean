-- Grounded in thresh-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thresh_gateUnitCostWei : Nat := 100000
def thresh_gateMaxCap : Nat := 10000
def thresh_gateDecimals : Nat := 18
inductive ThreshGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
