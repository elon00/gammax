import LeanVerify.Invariants
namespace LeanVerify
theorem gammax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gammaxMint st amt val = none := by
  simp [gammaxMint, hLock]

theorem gammax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gammaxUnitCostWei) : gammaxMint st amt val = none := by
  unfold gammaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem gammax_zero_owner_rejected (st : ContractState) :
    gammaxAcceptOwner st 0 = none := by
  simp [gammaxAcceptOwner]
end LeanVerify
