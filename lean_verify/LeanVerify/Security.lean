import LeanVerify.Invariants
namespace LeanVerify
theorem filterx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : filterx_gateMint st amt val = none := by
  simp [filterx_gateMint, hLock]

theorem filterx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * filterx_gateUnitCostWei) : filterx_gateMint st amt val = none := by
  unfold filterx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem filterx_gate_zero_owner_rejected (st : ContractState) :
    filterx_gateAcceptOwner st 0 = none := by
  simp [filterx_gateAcceptOwner]
end LeanVerify
