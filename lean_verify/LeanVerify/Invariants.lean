import LeanVerify.Transitions
namespace LeanVerify
def burundi_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= burundi_sovereign_aiQuotaCap
end LeanVerify
