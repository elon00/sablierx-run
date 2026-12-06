import LeanVerify.Invariants
namespace LeanVerify
theorem sablierx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sablierx_runMint st amt val = none := by
  simp [sablierx_runMint, hLock]

theorem sablierx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sablierx_runUnitCostWei) : sablierx_runMint st amt val = none := by
  unfold sablierx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem sablierx_run_zero_owner_rejected (st : ContractState) :
    sablierx_runAcceptOwner st 0 = none := by
  simp [sablierx_runAcceptOwner]
end LeanVerify
