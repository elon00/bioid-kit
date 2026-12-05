-- Grounded in bioid-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bioid_kitUnitCostWei : Nat := 100000
def bioid_kitMaxCap : Nat := 10000
def bioid_kitDecimals : Nat := 18
inductive BioidKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
