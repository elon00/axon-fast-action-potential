-- Grounded in axon-fast-action-potential (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def axon_fast_action_potentialUnitCostWei : Nat := 100000
def axon_fast_action_potentialMaxCap : Nat := 10000
def axon_fast_action_potentialDecimals : Nat := 18
inductive AxonFastActionPotentialErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
