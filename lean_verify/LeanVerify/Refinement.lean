import LeanVerify.Correctness
namespace LeanVerify
def louis_pasteur_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (louis_pasteur_aiMint louis_pasteur_aiInit 2 (2 * louis_pasteur_aiUnitCostWei)).isSome = true := by decide
example : louis_pasteur_aiMint { louis_pasteur_aiInit with locked := 2 } 1 louis_pasteur_aiUnitCostWei = none := by decide
example : louis_pasteur_aiAcceptOwner louis_pasteur_aiInit 0 = none := by decide
end LeanVerify
