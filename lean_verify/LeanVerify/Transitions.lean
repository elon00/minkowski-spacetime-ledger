import LeanVerify.State
namespace LeanVerify
def minkowski_spacetime_ledgerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * minkowski_spacetime_ledgerUnitCostWei then none
  else if st.totalSupply + amount > minkowski_spacetime_ledgerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def minkowski_spacetime_ledgerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
