-- Grounded in erithacus-redbreast-sentinel (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def erithacus_redbreast_sentinelUnitCostWei : Nat := 100000
def erithacus_redbreast_sentinelMaxCap : Nat := 10000
def erithacus_redbreast_sentinelDecimals : Nat := 18
inductive ErithacusRedbreastSentinelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
