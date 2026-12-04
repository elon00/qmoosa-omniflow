import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_omniflow_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_omniflowMint st amt val = none := by
  simp [qmoosa_omniflowMint, hLock]

theorem qmoosa_omniflow_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_omniflowUnitCostWei) : qmoosa_omniflowMint st amt val = none := by
  unfold qmoosa_omniflowMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_omniflow_zero_owner_rejected (st : ContractState) :
    qmoosa_omniflowAcceptOwner st 0 = none := by
  simp [qmoosa_omniflowAcceptOwner]
end LeanVerify
