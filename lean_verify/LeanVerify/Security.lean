import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_compliance_monitor_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_compliance_monitor_aiMint st amt val = none := by
  simp [hashkey_compliance_monitor_aiMint, hLock]

theorem hashkey_compliance_monitor_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_compliance_monitor_aiUnitCostWei) : hashkey_compliance_monitor_aiMint st amt val = none := by
  unfold hashkey_compliance_monitor_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_compliance_monitor_ai_zero_owner_rejected (st : ContractState) :
    hashkey_compliance_monitor_aiAcceptOwner st 0 = none := by
  simp [hashkey_compliance_monitor_aiAcceptOwner]
end LeanVerify
