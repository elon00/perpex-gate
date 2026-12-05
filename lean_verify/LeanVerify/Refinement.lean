import LeanVerify.Correctness
namespace LeanVerify
def perpex_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (perpex_gateMint perpex_gateInit 2 (2 * perpex_gateUnitCostWei)).isSome = true := by decide
example : perpex_gateMint { perpex_gateInit with locked := 2 } 1 perpex_gateUnitCostWei = none := by decide
example : perpex_gateAcceptOwner perpex_gateInit 0 = none := by decide
end LeanVerify
