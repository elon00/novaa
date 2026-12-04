import LeanVerify.Correctness
namespace LeanVerify
def novaaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (novaaMint novaaInit 2 (2 * novaaUnitCostWei)).isSome = true := by decide
example : novaaMint { novaaInit with locked := 2 } 1 novaaUnitCostWei = none := by decide
example : novaaAcceptOwner novaaInit 0 = none := by decide
end LeanVerify
