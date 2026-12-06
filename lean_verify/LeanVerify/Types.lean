-- Grounded in sablierx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sablierx_runUnitCostWei : Nat := 100000
def sablierx_runMaxCap : Nat := 10000
def sablierx_runDecimals : Nat := 18
inductive SablierxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
