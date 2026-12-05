import LeanVerify.Invariants
namespace LeanVerify
theorem andy_jassy_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : andy_jassy_aiMint st amt val = none := by
  simp [andy_jassy_aiMint, hLock]

theorem andy_jassy_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * andy_jassy_aiUnitCostWei) : andy_jassy_aiMint st amt val = none := by
  unfold andy_jassy_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem andy_jassy_ai_zero_owner_rejected (st : ContractState) :
    andy_jassy_aiAcceptOwner st 0 = none := by
  simp [andy_jassy_aiAcceptOwner]
end LeanVerify
