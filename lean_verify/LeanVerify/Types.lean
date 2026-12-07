-- Grounded in minkowski-spacetime-ledger (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def minkowski_spacetime_ledgerUnitCostWei : Nat := 100000
def minkowski_spacetime_ledgerMaxCap : Nat := 10000
def minkowski_spacetime_ledgerDecimals : Nat := 18
inductive MinkowskiSpacetimeLedgerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
