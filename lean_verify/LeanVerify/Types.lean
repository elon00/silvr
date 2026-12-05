-- Grounded in silvr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def silvrUnitCostWei : Nat := 1
def silvrMaxCap : Nat := 10000
def silvrDecimals : Nat := 9
inductive SilvrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
