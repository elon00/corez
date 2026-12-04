-- Grounded in corez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def corezUnitCostWei : Nat := 1
def corezMaxCap : Nat := 10000
def corezDecimals : Nat := 9
inductive CorezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
