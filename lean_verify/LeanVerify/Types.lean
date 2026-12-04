-- Grounded in swift (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def swiftUnitCostWei : Nat := 1
def swiftMaxCap : Nat := 10000
def swiftDecimals : Nat := 9
inductive SwiftErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
