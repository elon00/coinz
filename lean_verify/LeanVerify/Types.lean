-- Grounded in coinz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def coinzUnitCostWei : Nat := 1
def coinzMaxCap : Nat := 10000
def coinzDecimals : Nat := 9
inductive CoinzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
