import LeanVerify.Transitions
namespace LeanVerify
def mongolia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mongolia_sovereign_aiQuotaCap
end LeanVerify
