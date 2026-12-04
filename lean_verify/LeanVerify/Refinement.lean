import LeanVerify.Correctness
namespace LeanVerify
def hyperlinkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperlinkMint hyperlinkInit 2 (2 * hyperlinkUnitCostWei)).isSome = true := by decide
example : hyperlinkMint { hyperlinkInit with locked := 2 } 1 hyperlinkUnitCostWei = none := by decide
example : hyperlinkAcceptOwner hyperlinkInit 0 = none := by decide
end LeanVerify
