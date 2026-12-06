-- Grounded in perpex-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def perpex_gateUnitCostWei : Nat := 100000
def perpex_gateMaxCap : Nat := 10000
def perpex_gateDecimals : Nat := 18
inductive PerpexGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
