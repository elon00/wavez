-- Grounded in wavez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wavezUnitCostWei : Nat := 1
def wavezMaxCap : Nat := 10000
def wavezDecimals : Nat := 9
inductive WavezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
