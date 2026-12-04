-- Grounded in novaa (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def novaaUnitCostWei : Nat := 1
def novaaMaxCap : Nat := 10000
def novaaDecimals : Nat := 9
inductive NovaaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
