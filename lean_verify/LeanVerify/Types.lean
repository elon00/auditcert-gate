-- Grounded in auditcert-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def auditcert_gateUnitCostWei : Nat := 100000
def auditcert_gateMaxCap : Nat := 10000
def auditcert_gateDecimals : Nat := 18
inductive AuditcertGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
