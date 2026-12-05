-- Grounded in louis-pasteur-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def louis_pasteur_aiUnitCostWei : Nat := 1
def louis_pasteur_aiMaxCap : Nat := 10000
def louis_pasteur_aiDecimals : Nat := 9
inductive LouisPasteurAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
