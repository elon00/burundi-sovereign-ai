import LeanVerify.Invariants
namespace LeanVerify
theorem burundi_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : burundi_sovereign_aiExecute st n c sig = none := by
  simp [burundi_sovereign_aiExecute, hP]

theorem burundi_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    burundi_sovereign_aiExecute st n c false = none := by
  simp [burundi_sovereign_aiExecute]

theorem burundi_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : burundi_sovereign_aiExecute st n c sig = none := by
  unfold burundi_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
