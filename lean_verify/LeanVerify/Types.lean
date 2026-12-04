-- Grounded in qmoosa-omniflow (contracts/OmniFlowPaymaster.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_omniflowUnitCostWei : Nat := 100000
def qmoosa_omniflowMaxCap : Nat := 10000
def qmoosa_omniflowDecimals : Nat := 9
inductive QmoosaOmniflowErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
