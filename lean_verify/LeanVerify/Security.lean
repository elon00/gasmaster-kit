import LeanVerify.Invariants
namespace LeanVerify
theorem gasmaster_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasmaster_kitMint st amt val = none := by
  simp [gasmaster_kitMint, hLock]

theorem gasmaster_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasmaster_kitUnitCostWei) : gasmaster_kitMint st amt val = none := by
  unfold gasmaster_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasmaster_kit_zero_owner_rejected (st : ContractState) :
    gasmaster_kitAcceptOwner st 0 = none := by
  simp [gasmaster_kitAcceptOwner]
end LeanVerify
