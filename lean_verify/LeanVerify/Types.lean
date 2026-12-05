-- Grounded in hashkey-compliance-monitor-ai (contracts/HKCOMPProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_compliance_monitor_aiUnitCostWei : Nat := 100000
def hashkey_compliance_monitor_aiMaxCap : Nat := 10000
def hashkey_compliance_monitor_aiDecimals : Nat := 9
inductive HashkeyComplianceMonitorAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
