import LeanVerify.Invariants
namespace LeanVerify
theorem novaa_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : novaaMint st amt val = none := by
  simp [novaaMint, hLock]

theorem novaa_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * novaaUnitCostWei) : novaaMint st amt val = none := by
  unfold novaaMint
  simp [Nat.not_le_of_lt hUnder]

theorem novaa_zero_owner_rejected (st : ContractState) :
    novaaAcceptOwner st 0 = none := by
  simp [novaaAcceptOwner]
end LeanVerify
