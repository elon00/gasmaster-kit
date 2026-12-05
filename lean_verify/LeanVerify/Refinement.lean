import LeanVerify.Correctness
namespace LeanVerify
def gasmaster_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gasmaster_kitMint gasmaster_kitInit 2 (2 * gasmaster_kitUnitCostWei)).isSome = true := by decide
example : gasmaster_kitMint { gasmaster_kitInit with locked := 2 } 1 gasmaster_kitUnitCostWei = none := by decide
example : gasmaster_kitAcceptOwner gasmaster_kitInit 0 = none := by decide
end LeanVerify
