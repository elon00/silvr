import LeanVerify.Invariants
namespace LeanVerify
theorem silvr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : silvrMint st amt val = none := by
  simp [silvrMint, hLock]

theorem silvr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * silvrUnitCostWei) : silvrMint st amt val = none := by
  unfold silvrMint
  simp [Nat.not_le_of_lt hUnder]

theorem silvr_zero_owner_rejected (st : ContractState) :
    silvrAcceptOwner st 0 = none := by
  simp [silvrAcceptOwner]
end LeanVerify
