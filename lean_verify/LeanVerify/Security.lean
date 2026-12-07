import LeanVerify.Invariants
namespace LeanVerify
theorem leviathan_deep_pool_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : leviathan_deep_poolMint st amt val = none := by
  simp [leviathan_deep_poolMint, hLock]

theorem leviathan_deep_pool_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * leviathan_deep_poolUnitCostWei) : leviathan_deep_poolMint st amt val = none := by
  unfold leviathan_deep_poolMint
  simp [Nat.not_le_of_lt hUnder]

theorem leviathan_deep_pool_zero_owner_rejected (st : ContractState) :
    leviathan_deep_poolAcceptOwner st 0 = none := by
  simp [leviathan_deep_poolAcceptOwner]
end LeanVerify
