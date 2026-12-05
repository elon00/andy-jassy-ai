-- Grounded in andy-jassy-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def andy_jassy_aiUnitCostWei : Nat := 1
def andy_jassy_aiMaxCap : Nat := 10000
def andy_jassy_aiDecimals : Nat := 9
inductive AndyJassyAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
