import LeanVerify.Invariants
namespace LeanVerify
theorem cyberx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cyberxMint st amt val = none := by
  simp [cyberxMint, hLock]

theorem cyberx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cyberxUnitCostWei) : cyberxMint st amt val = none := by
  unfold cyberxMint
  simp [Nat.not_le_of_lt hUnder]

theorem cyberx_zero_owner_rejected (st : ContractState) :
    cyberxAcceptOwner st 0 = none := by
  simp [cyberxAcceptOwner]
end LeanVerify
