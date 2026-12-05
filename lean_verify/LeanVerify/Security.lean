import LeanVerify.Invariants
namespace LeanVerify
theorem auditcert_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : auditcert_gateMint st amt val = none := by
  simp [auditcert_gateMint, hLock]

theorem auditcert_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * auditcert_gateUnitCostWei) : auditcert_gateMint st amt val = none := by
  unfold auditcert_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem auditcert_gate_zero_owner_rejected (st : ContractState) :
    auditcert_gateAcceptOwner st 0 = none := by
  simp [auditcert_gateAcceptOwner]
end LeanVerify
