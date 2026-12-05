-- Grounded in carbongreen-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def carbongreen_kitUnitCostWei : Nat := 100000
def carbongreen_kitMaxCap : Nat := 10000
def carbongreen_kitDecimals : Nat := 18
inductive CarbongreenKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
