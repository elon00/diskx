-- Grounded in diskx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def diskxUnitCostWei : Nat := 1
def diskxMaxCap : Nat := 10000
def diskxDecimals : Nat := 9
inductive DiskxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
