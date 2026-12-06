-- Grounded in tunnelx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tunnelx_runUnitCostWei : Nat := 100000
def tunnelx_runMaxCap : Nat := 10000
def tunnelx_runDecimals : Nat := 18
inductive TunnelxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
