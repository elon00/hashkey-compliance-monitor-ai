import LeanVerify.Correctness
namespace LeanVerify
def hashkey_compliance_monitor_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_compliance_monitor_aiMint hashkey_compliance_monitor_aiInit 2 (2 * hashkey_compliance_monitor_aiUnitCostWei)).isSome = true := by decide
example : hashkey_compliance_monitor_aiMint { hashkey_compliance_monitor_aiInit with locked := 2 } 1 hashkey_compliance_monitor_aiUnitCostWei = none := by decide
example : hashkey_compliance_monitor_aiAcceptOwner hashkey_compliance_monitor_aiInit 0 = none := by decide
end LeanVerify
