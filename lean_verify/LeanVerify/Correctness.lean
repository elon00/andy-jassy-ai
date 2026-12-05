import LeanVerify.Security
namespace LeanVerify
theorem andy_jassy_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : andy_jassy_aiMint st amt val = some st') :
    st'.totalSupply <= andy_jassy_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold andy_jassy_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem andy_jassy_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : andy_jassy_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold andy_jassy_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
