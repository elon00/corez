import LeanVerify.Security
namespace LeanVerify
theorem corez_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : corezMint st amt val = some st') :
    st'.totalSupply <= corezMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold corezMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem corez_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : corezMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold corezMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
