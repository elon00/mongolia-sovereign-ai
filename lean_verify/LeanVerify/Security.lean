import LeanVerify.Invariants
namespace LeanVerify
theorem mongolia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mongolia_sovereign_aiExecute st n c sig = none := by
  simp [mongolia_sovereign_aiExecute, hP]

theorem mongolia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mongolia_sovereign_aiExecute st n c false = none := by
  simp [mongolia_sovereign_aiExecute]

theorem mongolia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mongolia_sovereign_aiExecute st n c sig = none := by
  unfold mongolia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
