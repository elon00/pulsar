import LeanVerify.Invariants
namespace LeanVerify
theorem pulsar_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pulsarMint st amt val = none := by
  simp [pulsarMint, hLock]

theorem pulsar_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pulsarUnitCostWei) : pulsarMint st amt val = none := by
  unfold pulsarMint
  simp [Nat.not_le_of_lt hUnder]

theorem pulsar_zero_owner_rejected (st : ContractState) :
    pulsarAcceptOwner st 0 = none := by
  simp [pulsarAcceptOwner]
end LeanVerify
