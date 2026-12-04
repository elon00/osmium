import LeanVerify.Correctness
namespace LeanVerify
def osmiumInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (osmiumMint osmiumInit 2 (2 * osmiumUnitCostWei)).isSome = true := by decide
example : osmiumMint { osmiumInit with locked := 2 } 1 osmiumUnitCostWei = none := by decide
example : osmiumAcceptOwner osmiumInit 0 = none := by decide
end LeanVerify
