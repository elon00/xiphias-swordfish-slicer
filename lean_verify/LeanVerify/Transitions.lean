import LeanVerify.State
namespace LeanVerify
def xiphias_swordfish_slicerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * xiphias_swordfish_slicerUnitCostWei then none
  else if st.totalSupply + amount > xiphias_swordfish_slicerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def xiphias_swordfish_slicerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
