import LeanVerify.Invariants
namespace LeanVerify
theorem diskx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : diskxMint st amt val = none := by
  simp [diskxMint, hLock]

theorem diskx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * diskxUnitCostWei) : diskxMint st amt val = none := by
  unfold diskxMint
  simp [Nat.not_le_of_lt hUnder]

theorem diskx_zero_owner_rejected (st : ContractState) :
    diskxAcceptOwner st 0 = none := by
  simp [diskxAcceptOwner]
end LeanVerify
