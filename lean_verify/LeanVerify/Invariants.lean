import LeanVerify.Transitions
namespace LeanVerify
def hashkey_compliance_monitor_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_compliance_monitor_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
