import LeanVerify.Invariants
namespace LeanVerify
theorem thresh_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thresh_gateMint st amt val = none := by
  simp [thresh_gateMint, hLock]

theorem thresh_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thresh_gateUnitCostWei) : thresh_gateMint st amt val = none := by
  unfold thresh_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem thresh_gate_zero_owner_rejected (st : ContractState) :
    thresh_gateAcceptOwner st 0 = none := by
  simp [thresh_gateAcceptOwner]
end LeanVerify
