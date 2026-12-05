-- Grounded in algorithms-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algorithms_aiUnitCostWei : Nat := 1
def algorithms_aiMaxCap : Nat := 10000
def algorithms_aiDecimals : Nat := 9
inductive AlgorithmsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
