-- Grounded in schwann-regeneration-patch (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def schwann_regeneration_patchUnitCostWei : Nat := 100000
def schwann_regeneration_patchMaxCap : Nat := 10000
def schwann_regeneration_patchDecimals : Nat := 18
inductive SchwannRegenerationPatchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
