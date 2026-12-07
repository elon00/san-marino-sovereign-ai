import LeanVerify.Transitions
namespace LeanVerify
def san_marino_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= san_marino_sovereign_aiQuotaCap
end LeanVerify
