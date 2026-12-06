import LeanVerify.Invariants
namespace LeanVerify
theorem tunnelx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tunnelx_runMint st amt val = none := by
  simp [tunnelx_runMint, hLock]

theorem tunnelx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tunnelx_runUnitCostWei) : tunnelx_runMint st amt val = none := by
  unfold tunnelx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem tunnelx_run_zero_owner_rejected (st : ContractState) :
    tunnelx_runAcceptOwner st 0 = none := by
  simp [tunnelx_runAcceptOwner]
end LeanVerify
