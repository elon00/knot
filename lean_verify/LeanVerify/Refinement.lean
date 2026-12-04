import LeanVerify.Correctness
namespace LeanVerify
def knotInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (knotMint knotInit 2 (2 * knotUnitCostWei)).isSome = true := by decide
example : knotMint { knotInit with locked := 2 } 1 knotUnitCostWei = none := by decide
example : knotAcceptOwner knotInit 0 = none := by decide
end LeanVerify
