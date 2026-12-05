-- Grounded in gasmaster-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasmaster_kitUnitCostWei : Nat := 100000
def gasmaster_kitMaxCap : Nat := 10000
def gasmaster_kitDecimals : Nat := 18
inductive GasmasterKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
