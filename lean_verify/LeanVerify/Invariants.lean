import LeanVerify.Transitions
namespace LeanVerify
def erithacus_redbreast_sentinelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= erithacus_redbreast_sentinelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
