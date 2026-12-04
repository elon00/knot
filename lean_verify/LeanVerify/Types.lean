-- Grounded in knot (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def knotUnitCostWei : Nat := 1
def knotMaxCap : Nat := 10000
def knotDecimals : Nat := 9
inductive KnotErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
