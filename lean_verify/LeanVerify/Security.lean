import LeanVerify.Invariants
namespace LeanVerify
theorem bioid_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bioid_kitMint st amt val = none := by
  simp [bioid_kitMint, hLock]

theorem bioid_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bioid_kitUnitCostWei) : bioid_kitMint st amt val = none := by
  unfold bioid_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem bioid_kit_zero_owner_rejected (st : ContractState) :
    bioid_kitAcceptOwner st 0 = none := by
  simp [bioid_kitAcceptOwner]
end LeanVerify
