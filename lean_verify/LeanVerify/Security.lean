import LeanVerify.Invariants
namespace LeanVerify
theorem xiphias_swordfish_slicer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : xiphias_swordfish_slicerMint st amt val = none := by
  simp [xiphias_swordfish_slicerMint, hLock]

theorem xiphias_swordfish_slicer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * xiphias_swordfish_slicerUnitCostWei) : xiphias_swordfish_slicerMint st amt val = none := by
  unfold xiphias_swordfish_slicerMint
  simp [Nat.not_le_of_lt hUnder]

theorem xiphias_swordfish_slicer_zero_owner_rejected (st : ContractState) :
    xiphias_swordfish_slicerAcceptOwner st 0 = none := by
  simp [xiphias_swordfish_slicerAcceptOwner]
end LeanVerify
