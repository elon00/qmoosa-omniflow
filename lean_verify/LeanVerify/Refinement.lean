import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_omniflowInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_omniflowMint qmoosa_omniflowInit 2 (2 * qmoosa_omniflowUnitCostWei)).isSome = true := by decide
example : qmoosa_omniflowMint { qmoosa_omniflowInit with locked := 2 } 1 qmoosa_omniflowUnitCostWei = none := by decide
example : qmoosa_omniflowAcceptOwner qmoosa_omniflowInit 0 = none := by decide
end LeanVerify
