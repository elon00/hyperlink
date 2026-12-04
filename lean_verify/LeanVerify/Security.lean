import LeanVerify.Invariants
namespace LeanVerify
theorem hyperlink_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperlinkMint st amt val = none := by
  simp [hyperlinkMint, hLock]

theorem hyperlink_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperlinkUnitCostWei) : hyperlinkMint st amt val = none := by
  unfold hyperlinkMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperlink_zero_owner_rejected (st : ContractState) :
    hyperlinkAcceptOwner st 0 = none := by
  simp [hyperlinkAcceptOwner]
end LeanVerify
