import LeanVerify.Correctness
namespace LeanVerify
def andy_jassy_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (andy_jassy_aiMint andy_jassy_aiInit 2 (2 * andy_jassy_aiUnitCostWei)).isSome = true := by decide
example : andy_jassy_aiMint { andy_jassy_aiInit with locked := 2 } 1 andy_jassy_aiUnitCostWei = none := by decide
example : andy_jassy_aiAcceptOwner andy_jassy_aiInit 0 = none := by decide
end LeanVerify
