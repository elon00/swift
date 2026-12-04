import LeanVerify.Invariants
namespace LeanVerify
theorem swift_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swiftMint st amt val = none := by
  simp [swiftMint, hLock]

theorem swift_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swiftUnitCostWei) : swiftMint st amt val = none := by
  unfold swiftMint
  simp [Nat.not_le_of_lt hUnder]

theorem swift_zero_owner_rejected (st : ContractState) :
    swiftAcceptOwner st 0 = none := by
  simp [swiftAcceptOwner]
end LeanVerify
