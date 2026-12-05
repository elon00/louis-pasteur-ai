import LeanVerify.Invariants
namespace LeanVerify
theorem louis_pasteur_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : louis_pasteur_aiMint st amt val = none := by
  simp [louis_pasteur_aiMint, hLock]

theorem louis_pasteur_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * louis_pasteur_aiUnitCostWei) : louis_pasteur_aiMint st amt val = none := by
  unfold louis_pasteur_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem louis_pasteur_ai_zero_owner_rejected (st : ContractState) :
    louis_pasteur_aiAcceptOwner st 0 = none := by
  simp [louis_pasteur_aiAcceptOwner]
end LeanVerify
