import LeanVerify.Correctness
namespace LeanVerify
def filterx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (filterx_gateMint filterx_gateInit 2 (2 * filterx_gateUnitCostWei)).isSome = true := by decide
example : filterx_gateMint { filterx_gateInit with locked := 2 } 1 filterx_gateUnitCostWei = none := by decide
example : filterx_gateAcceptOwner filterx_gateInit 0 = none := by decide
end LeanVerify
