import LeanVerify.Correctness
namespace LeanVerify
def sablierx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sablierx_runMint sablierx_runInit 2 (2 * sablierx_runUnitCostWei)).isSome = true := by decide
example : sablierx_runMint { sablierx_runInit with locked := 2 } 1 sablierx_runUnitCostWei = none := by decide
example : sablierx_runAcceptOwner sablierx_runInit 0 = none := by decide
end LeanVerify
