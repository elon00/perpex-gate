import LeanVerify.Invariants
namespace LeanVerify
theorem perpex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : perpex_gateMint st amt val = none := by
  simp [perpex_gateMint, hLock]

theorem perpex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * perpex_gateUnitCostWei) : perpex_gateMint st amt val = none := by
  unfold perpex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem perpex_gate_zero_owner_rejected (st : ContractState) :
    perpex_gateAcceptOwner st 0 = none := by
  simp [perpex_gateAcceptOwner]
end LeanVerify
