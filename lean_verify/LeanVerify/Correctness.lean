import LeanVerify.Security
namespace LeanVerify
theorem leviathan_deep_pool_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : leviathan_deep_poolMint st amt val = some st') :
    st'.totalSupply <= leviathan_deep_poolMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold leviathan_deep_poolMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem leviathan_deep_pool_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : leviathan_deep_poolMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold leviathan_deep_poolMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
