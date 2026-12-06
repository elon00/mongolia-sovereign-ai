-- Grounded in mongolia-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def mongolia_sovereign_aiQuotaCap : Nat := 10000
def mongolia_sovereign_aiEpochUnit : Nat := 100000
inductive MongoliaSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
