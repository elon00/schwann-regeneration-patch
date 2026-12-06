import LeanVerify.Security
namespace LeanVerify
theorem schwann_regeneration_patch_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : schwann_regeneration_patchMint st amt val = some st') :
    st'.totalSupply <= schwann_regeneration_patchMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold schwann_regeneration_patchMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem schwann_regeneration_patch_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : schwann_regeneration_patchMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold schwann_regeneration_patchMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
