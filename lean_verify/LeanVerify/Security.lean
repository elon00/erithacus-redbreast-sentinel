import LeanVerify.Invariants
namespace LeanVerify
theorem erithacus_redbreast_sentinel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : erithacus_redbreast_sentinelMint st amt val = none := by
  simp [erithacus_redbreast_sentinelMint, hLock]

theorem erithacus_redbreast_sentinel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * erithacus_redbreast_sentinelUnitCostWei) : erithacus_redbreast_sentinelMint st amt val = none := by
  unfold erithacus_redbreast_sentinelMint
  simp [Nat.not_le_of_lt hUnder]

theorem erithacus_redbreast_sentinel_zero_owner_rejected (st : ContractState) :
    erithacus_redbreast_sentinelAcceptOwner st 0 = none := by
  simp [erithacus_redbreast_sentinelAcceptOwner]
end LeanVerify
