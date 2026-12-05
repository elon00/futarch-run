-- Grounded in futarch-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def futarch_runUnitCostWei : Nat := 100000
def futarch_runMaxCap : Nat := 10000
def futarch_runDecimals : Nat := 18
inductive FutarchRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
