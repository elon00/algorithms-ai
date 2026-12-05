import LeanVerify.Invariants
namespace LeanVerify
theorem algorithms_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algorithms_aiMint st amt val = none := by
  simp [algorithms_aiMint, hLock]

theorem algorithms_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algorithms_aiUnitCostWei) : algorithms_aiMint st amt val = none := by
  unfold algorithms_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem algorithms_ai_zero_owner_rejected (st : ContractState) :
    algorithms_aiAcceptOwner st 0 = none := by
  simp [algorithms_aiAcceptOwner]
end LeanVerify
