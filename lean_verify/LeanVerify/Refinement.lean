import LeanVerify.Correctness
namespace LeanVerify
def renewInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (renewMint renewInit 2 (2 * renewUnitCostWei)).isSome = true := by decide
example : renewMint { renewInit with locked := 2 } 1 renewUnitCostWei = none := by decide
example : renewAcceptOwner renewInit 0 = none := by decide
end LeanVerify
