import LeanVerify.Security
namespace LeanVerify
theorem minkowski_spacetime_ledger_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : minkowski_spacetime_ledgerMint st amt val = some st') :
    st'.totalSupply <= minkowski_spacetime_ledgerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold minkowski_spacetime_ledgerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem minkowski_spacetime_ledger_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : minkowski_spacetime_ledgerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold minkowski_spacetime_ledgerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
