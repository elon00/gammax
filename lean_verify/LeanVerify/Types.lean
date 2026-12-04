-- Grounded in gammax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gammaxUnitCostWei : Nat := 1
def gammaxMaxCap : Nat := 10000
def gammaxDecimals : Nat := 9
inductive GammaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
