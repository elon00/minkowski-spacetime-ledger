import LeanVerify.Correctness
namespace LeanVerify
def minkowski_spacetime_ledgerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (minkowski_spacetime_ledgerMint minkowski_spacetime_ledgerInit 2 (2 * minkowski_spacetime_ledgerUnitCostWei)).isSome = true := by decide
example : minkowski_spacetime_ledgerMint { minkowski_spacetime_ledgerInit with locked := 2 } 1 minkowski_spacetime_ledgerUnitCostWei = none := by decide
example : minkowski_spacetime_ledgerAcceptOwner minkowski_spacetime_ledgerInit 0 = none := by decide
end LeanVerify
