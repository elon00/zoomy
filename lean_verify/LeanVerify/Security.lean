import LeanVerify.Invariants
namespace LeanVerify
theorem zoomy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zoomyMint st amt val = none := by
  simp [zoomyMint, hLock]

theorem zoomy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zoomyUnitCostWei) : zoomyMint st amt val = none := by
  unfold zoomyMint
  simp [Nat.not_le_of_lt hUnder]

theorem zoomy_zero_owner_rejected (st : ContractState) :
    zoomyAcceptOwner st 0 = none := by
  simp [zoomyAcceptOwner]
end LeanVerify
