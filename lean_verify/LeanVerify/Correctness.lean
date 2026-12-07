import LeanVerify.Security
namespace LeanVerify
theorem xiphias_swordfish_slicer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : xiphias_swordfish_slicerMint st amt val = some st') :
    st'.totalSupply <= xiphias_swordfish_slicerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold xiphias_swordfish_slicerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem xiphias_swordfish_slicer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : xiphias_swordfish_slicerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold xiphias_swordfish_slicerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
