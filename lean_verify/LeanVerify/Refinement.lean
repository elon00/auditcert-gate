import LeanVerify.Correctness
namespace LeanVerify
def auditcert_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (auditcert_gateMint auditcert_gateInit 2 (2 * auditcert_gateUnitCostWei)).isSome = true := by decide
example : auditcert_gateMint { auditcert_gateInit with locked := 2 } 1 auditcert_gateUnitCostWei = none := by decide
example : auditcert_gateAcceptOwner auditcert_gateInit 0 = none := by decide
end LeanVerify
