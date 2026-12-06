import LeanVerify.Correctness
namespace LeanVerify
def erithacus_redbreast_sentinelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (erithacus_redbreast_sentinelMint erithacus_redbreast_sentinelInit 2 (2 * erithacus_redbreast_sentinelUnitCostWei)).isSome = true := by decide
example : erithacus_redbreast_sentinelMint { erithacus_redbreast_sentinelInit with locked := 2 } 1 erithacus_redbreast_sentinelUnitCostWei = none := by decide
example : erithacus_redbreast_sentinelAcceptOwner erithacus_redbreast_sentinelInit 0 = none := by decide
end LeanVerify
