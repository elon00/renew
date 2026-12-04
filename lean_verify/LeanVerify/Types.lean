-- Grounded in renew (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def renewUnitCostWei : Nat := 1
def renewMaxCap : Nat := 10000
def renewDecimals : Nat := 9
inductive RenewErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
