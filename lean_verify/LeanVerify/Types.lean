-- Grounded in xiphias-swordfish-slicer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def xiphias_swordfish_slicerUnitCostWei : Nat := 100000
def xiphias_swordfish_slicerMaxCap : Nat := 10000
def xiphias_swordfish_slicerDecimals : Nat := 18
inductive XiphiasSwordfishSlicerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
