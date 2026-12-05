import LeanVerify.Correctness
namespace LeanVerify
def wavezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wavezMint wavezInit 2 (2 * wavezUnitCostWei)).isSome = true := by decide
example : wavezMint { wavezInit with locked := 2 } 1 wavezUnitCostWei = none := by decide
example : wavezAcceptOwner wavezInit 0 = none := by decide
end LeanVerify
