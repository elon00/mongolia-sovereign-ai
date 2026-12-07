import LeanVerify.Correctness
namespace LeanVerify
def mongolia_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (mongolia_sovereign_aiExecute mongolia_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : mongolia_sovereign_aiExecute mongolia_sovereign_aiInitNode 101 5 false = none := by decide
example : mongolia_sovereign_aiExecute { mongolia_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
