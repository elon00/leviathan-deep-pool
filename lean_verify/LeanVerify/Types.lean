-- Grounded in leviathan-deep-pool (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def leviathan_deep_poolUnitCostWei : Nat := 100000
def leviathan_deep_poolMaxCap : Nat := 10000
def leviathan_deep_poolDecimals : Nat := 18
inductive LeviathanDeepPoolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
