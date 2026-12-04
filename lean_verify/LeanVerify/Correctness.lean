import LeanVerify.Security
namespace LeanVerify
theorem gammax_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gammaxMint st amt val = some st') :
    st'.totalSupply <= gammaxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gammaxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gammax_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gammaxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gammaxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
