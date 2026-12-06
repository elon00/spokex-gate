import LeanVerify.Correctness
namespace LeanVerify
def spokex_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spokex_gateMint spokex_gateInit 2 (2 * spokex_gateUnitCostWei)).isSome = true := by decide
example : spokex_gateMint { spokex_gateInit with locked := 2 } 1 spokex_gateUnitCostWei = none := by decide
example : spokex_gateAcceptOwner spokex_gateInit 0 = none := by decide
end LeanVerify
