import LeanVerify.Correctness
namespace LeanVerify
def silvrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (silvrMint silvrInit 2 (2 * silvrUnitCostWei)).isSome = true := by decide
example : silvrMint { silvrInit with locked := 2 } 1 silvrUnitCostWei = none := by decide
example : silvrAcceptOwner silvrInit 0 = none := by decide
end LeanVerify
