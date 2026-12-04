import LeanVerify.Invariants
namespace LeanVerify
theorem corez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : corezMint st amt val = none := by
  simp [corezMint, hLock]

theorem corez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * corezUnitCostWei) : corezMint st amt val = none := by
  unfold corezMint
  simp [Nat.not_le_of_lt hUnder]

theorem corez_zero_owner_rejected (st : ContractState) :
    corezAcceptOwner st 0 = none := by
  simp [corezAcceptOwner]
end LeanVerify
