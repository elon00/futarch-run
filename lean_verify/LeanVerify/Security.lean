import LeanVerify.Invariants
namespace LeanVerify
theorem futarch_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : futarch_runMint st amt val = none := by
  simp [futarch_runMint, hLock]

theorem futarch_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * futarch_runUnitCostWei) : futarch_runMint st amt val = none := by
  unfold futarch_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem futarch_run_zero_owner_rejected (st : ContractState) :
    futarch_runAcceptOwner st 0 = none := by
  simp [futarch_runAcceptOwner]
end LeanVerify
