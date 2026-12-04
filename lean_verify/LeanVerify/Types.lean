-- Grounded in hyperlink (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperlinkUnitCostWei : Nat := 100000
def hyperlinkMaxCap : Nat := 10000
def hyperlinkDecimals : Nat := 18
inductive HyperlinkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
