import LeanVerify.Invariants
namespace LeanVerify
theorem osmium_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : osmiumMint st amt val = none := by
  simp [osmiumMint, hLock]

theorem osmium_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * osmiumUnitCostWei) : osmiumMint st amt val = none := by
  unfold osmiumMint
  simp [Nat.not_le_of_lt hUnder]

theorem osmium_zero_owner_rejected (st : ContractState) :
    osmiumAcceptOwner st 0 = none := by
  simp [osmiumAcceptOwner]
end LeanVerify
