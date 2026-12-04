import LeanVerify.Correctness
namespace LeanVerify
def pulsarInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pulsarMint pulsarInit 2 (2 * pulsarUnitCostWei)).isSome = true := by decide
example : pulsarMint { pulsarInit with locked := 2 } 1 pulsarUnitCostWei = none := by decide
example : pulsarAcceptOwner pulsarInit 0 = none := by decide
end LeanVerify
