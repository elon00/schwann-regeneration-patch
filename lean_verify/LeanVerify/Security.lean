import LeanVerify.Invariants
namespace LeanVerify
theorem schwann_regeneration_patch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : schwann_regeneration_patchMint st amt val = none := by
  simp [schwann_regeneration_patchMint, hLock]

theorem schwann_regeneration_patch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * schwann_regeneration_patchUnitCostWei) : schwann_regeneration_patchMint st amt val = none := by
  unfold schwann_regeneration_patchMint
  simp [Nat.not_le_of_lt hUnder]

theorem schwann_regeneration_patch_zero_owner_rejected (st : ContractState) :
    schwann_regeneration_patchAcceptOwner st 0 = none := by
  simp [schwann_regeneration_patchAcceptOwner]
end LeanVerify
