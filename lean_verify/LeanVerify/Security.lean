import LeanVerify.Invariants
namespace LeanVerify
theorem san_marino_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : san_marino_sovereign_aiExecute st n c sig = none := by
  simp [san_marino_sovereign_aiExecute, hP]

theorem san_marino_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    san_marino_sovereign_aiExecute st n c false = none := by
  simp [san_marino_sovereign_aiExecute]

theorem san_marino_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : san_marino_sovereign_aiExecute st n c sig = none := by
  unfold san_marino_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
