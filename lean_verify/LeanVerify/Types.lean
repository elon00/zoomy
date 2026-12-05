-- Grounded in zoomy (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zoomyUnitCostWei : Nat := 1
def zoomyMaxCap : Nat := 10000
def zoomyDecimals : Nat := 9
inductive ZoomyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
