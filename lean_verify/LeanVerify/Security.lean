import LeanVerify.Invariants
namespace LeanVerify
theorem knot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : knotMint st amt val = none := by
  simp [knotMint, hLock]

theorem knot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * knotUnitCostWei) : knotMint st amt val = none := by
  unfold knotMint
  simp [Nat.not_le_of_lt hUnder]

theorem knot_zero_owner_rejected (st : ContractState) :
    knotAcceptOwner st 0 = none := by
  simp [knotAcceptOwner]
end LeanVerify
