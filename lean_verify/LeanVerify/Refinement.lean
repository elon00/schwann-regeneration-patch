import LeanVerify.Correctness
namespace LeanVerify
def schwann_regeneration_patchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (schwann_regeneration_patchMint schwann_regeneration_patchInit 2 (2 * schwann_regeneration_patchUnitCostWei)).isSome = true := by decide
example : schwann_regeneration_patchMint { schwann_regeneration_patchInit with locked := 2 } 1 schwann_regeneration_patchUnitCostWei = none := by decide
example : schwann_regeneration_patchAcceptOwner schwann_regeneration_patchInit 0 = none := by decide
end LeanVerify
