import LeanVerify.Invariants
namespace LeanVerify
theorem minkowski_spacetime_ledger_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : minkowski_spacetime_ledgerMint st amt val = none := by
  simp [minkowski_spacetime_ledgerMint, hLock]

theorem minkowski_spacetime_ledger_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * minkowski_spacetime_ledgerUnitCostWei) : minkowski_spacetime_ledgerMint st amt val = none := by
  unfold minkowski_spacetime_ledgerMint
  simp [Nat.not_le_of_lt hUnder]

theorem minkowski_spacetime_ledger_zero_owner_rejected (st : ContractState) :
    minkowski_spacetime_ledgerAcceptOwner st 0 = none := by
  simp [minkowski_spacetime_ledgerAcceptOwner]
end LeanVerify
