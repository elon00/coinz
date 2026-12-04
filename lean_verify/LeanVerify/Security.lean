import LeanVerify.Invariants
namespace LeanVerify
theorem coinz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : coinzMint st amt val = none := by
  simp [coinzMint, hLock]

theorem coinz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * coinzUnitCostWei) : coinzMint st amt val = none := by
  unfold coinzMint
  simp [Nat.not_le_of_lt hUnder]

theorem coinz_zero_owner_rejected (st : ContractState) :
    coinzAcceptOwner st 0 = none := by
  simp [coinzAcceptOwner]
end LeanVerify
