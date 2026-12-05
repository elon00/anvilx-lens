import LeanVerify.Invariants
namespace LeanVerify
theorem anvilx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anvilx_lensMint st amt val = none := by
  simp [anvilx_lensMint, hLock]

theorem anvilx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anvilx_lensUnitCostWei) : anvilx_lensMint st amt val = none := by
  unfold anvilx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem anvilx_lens_zero_owner_rejected (st : ContractState) :
    anvilx_lensAcceptOwner st 0 = none := by
  simp [anvilx_lensAcceptOwner]
end LeanVerify
