-- Grounded in cyberx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cyberxUnitCostWei : Nat := 1
def cyberxMaxCap : Nat := 10000
def cyberxDecimals : Nat := 9
inductive CyberxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
