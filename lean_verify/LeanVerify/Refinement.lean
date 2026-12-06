import LeanVerify.Correctness
namespace LeanVerify
def leviathan_deep_poolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (leviathan_deep_poolMint leviathan_deep_poolInit 2 (2 * leviathan_deep_poolUnitCostWei)).isSome = true := by decide
example : leviathan_deep_poolMint { leviathan_deep_poolInit with locked := 2 } 1 leviathan_deep_poolUnitCostWei = none := by decide
example : leviathan_deep_poolAcceptOwner leviathan_deep_poolInit 0 = none := by decide
end LeanVerify
