import LeanVerify.Invariants
namespace LeanVerify
theorem pass_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : passMint st amt val = none := by
  simp [passMint, hLock]

theorem pass_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * passUnitCostWei) : passMint st amt val = none := by
  unfold passMint
  simp [Nat.not_le_of_lt hUnder]

theorem pass_zero_owner_rejected (st : ContractState) :
    passAcceptOwner st 0 = none := by
  simp [passAcceptOwner]
end LeanVerify
