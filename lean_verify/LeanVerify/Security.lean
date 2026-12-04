import LeanVerify.Invariants
namespace LeanVerify
theorem renew_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : renewMint st amt val = none := by
  simp [renewMint, hLock]

theorem renew_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * renewUnitCostWei) : renewMint st amt val = none := by
  unfold renewMint
  simp [Nat.not_le_of_lt hUnder]

theorem renew_zero_owner_rejected (st : ContractState) :
    renewAcceptOwner st 0 = none := by
  simp [renewAcceptOwner]
end LeanVerify
