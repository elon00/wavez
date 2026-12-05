import LeanVerify.Invariants
namespace LeanVerify
theorem wavez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wavezMint st amt val = none := by
  simp [wavezMint, hLock]

theorem wavez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wavezUnitCostWei) : wavezMint st amt val = none := by
  unfold wavezMint
  simp [Nat.not_le_of_lt hUnder]

theorem wavez_zero_owner_rejected (st : ContractState) :
    wavezAcceptOwner st 0 = none := by
  simp [wavezAcceptOwner]
end LeanVerify
