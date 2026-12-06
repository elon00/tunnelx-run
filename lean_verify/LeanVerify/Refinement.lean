import LeanVerify.Correctness
namespace LeanVerify
def tunnelx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tunnelx_runMint tunnelx_runInit 2 (2 * tunnelx_runUnitCostWei)).isSome = true := by decide
example : tunnelx_runMint { tunnelx_runInit with locked := 2 } 1 tunnelx_runUnitCostWei = none := by decide
example : tunnelx_runAcceptOwner tunnelx_runInit 0 = none := by decide
end LeanVerify
