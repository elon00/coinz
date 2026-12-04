import LeanVerify.Correctness
namespace LeanVerify
def coinzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (coinzMint coinzInit 2 (2 * coinzUnitCostWei)).isSome = true := by decide
example : coinzMint { coinzInit with locked := 2 } 1 coinzUnitCostWei = none := by decide
example : coinzAcceptOwner coinzInit 0 = none := by decide
end LeanVerify
