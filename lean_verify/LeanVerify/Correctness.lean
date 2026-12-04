import LeanVerify.Security
namespace LeanVerify
theorem osmium_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : osmiumMint st amt val = some st') :
    st'.totalSupply <= osmiumMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold osmiumMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem osmium_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : osmiumMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold osmiumMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
