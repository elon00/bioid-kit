import LeanVerify.Correctness
namespace LeanVerify
def bioid_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bioid_kitMint bioid_kitInit 2 (2 * bioid_kitUnitCostWei)).isSome = true := by decide
example : bioid_kitMint { bioid_kitInit with locked := 2 } 1 bioid_kitUnitCostWei = none := by decide
example : bioid_kitAcceptOwner bioid_kitInit 0 = none := by decide
end LeanVerify
