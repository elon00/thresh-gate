import LeanVerify.Correctness
namespace LeanVerify
def thresh_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thresh_gateMint thresh_gateInit 2 (2 * thresh_gateUnitCostWei)).isSome = true := by decide
example : thresh_gateMint { thresh_gateInit with locked := 2 } 1 thresh_gateUnitCostWei = none := by decide
example : thresh_gateAcceptOwner thresh_gateInit 0 = none := by decide
end LeanVerify
