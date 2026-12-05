import LeanVerify.Transitions
namespace LeanVerify
def auditcert_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= auditcert_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
