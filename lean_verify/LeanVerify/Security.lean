import LeanVerify.Invariants
namespace LeanVerify
theorem carbongreen_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : carbongreen_kitMint st amt val = none := by
  simp [carbongreen_kitMint, hLock]

theorem carbongreen_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * carbongreen_kitUnitCostWei) : carbongreen_kitMint st amt val = none := by
  unfold carbongreen_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem carbongreen_kit_zero_owner_rejected (st : ContractState) :
    carbongreen_kitAcceptOwner st 0 = none := by
  simp [carbongreen_kitAcceptOwner]
end LeanVerify
