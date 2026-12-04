-- Grounded in pulsar (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pulsarUnitCostWei : Nat := 100000
def pulsarMaxCap : Nat := 10000
def pulsarDecimals : Nat := 18
inductive PulsarErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
