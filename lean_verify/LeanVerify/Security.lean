import LeanVerify.Invariants
namespace LeanVerify
theorem spokex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spokex_gateMint st amt val = none := by
  simp [spokex_gateMint, hLock]

theorem spokex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spokex_gateUnitCostWei) : spokex_gateMint st amt val = none := by
  unfold spokex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem spokex_gate_zero_owner_rejected (st : ContractState) :
    spokex_gateAcceptOwner st 0 = none := by
  simp [spokex_gateAcceptOwner]
end LeanVerify
