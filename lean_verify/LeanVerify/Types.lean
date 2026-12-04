-- Grounded in osmium (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def osmiumUnitCostWei : Nat := 1
def osmiumMaxCap : Nat := 10000
def osmiumDecimals : Nat := 9
inductive OsmiumErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
