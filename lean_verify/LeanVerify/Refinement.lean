import LeanVerify.Correctness
namespace LeanVerify
def corezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (corezMint corezInit 2 (2 * corezUnitCostWei)).isSome = true := by decide
example : corezMint { corezInit with locked := 2 } 1 corezUnitCostWei = none := by decide
example : corezAcceptOwner corezInit 0 = none := by decide
end LeanVerify
