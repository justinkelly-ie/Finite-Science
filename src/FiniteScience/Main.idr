module FiniteScience.Main

import FiniteScience

%default total

public export
stackSummaryLines : List String
stackSummaryLines =
  [ "==========================================================================="
  , "  FINITE-SCIENCE: Top-of-Stack Application & Interface Shell               "
  , "  (FinSc-Box -> FinSc-SpaceTime -> FinSc-Lens -> FinSc-Physics -> Shell)   "
  , "==========================================================================="
  , "  Stack layers loaded cleanly via `import FiniteScience`:"
  , "    * Layer 1 (FinSc-Box)       : Pure nested Box, RecBox, PolyNumber & Dec/Subset core"
  , "    * Layer 2 (FinSc-SpaceTime) : Time.{Horizon, Stream}, Affine/Projective/GohSpread & blind dynamics"
  , "    * Layer 3 (FinSc-Lens)      : Non-perturbing horizons, readouts & BlackBoxLab"
  , "    * Layer 4 (FinSc-Physics)   : Variational mechanics, gauge/spin & conservation laws"
  , "    * Layer 5 (Optional)        : FinSc-Action-Dynamics (90 laws & 10 empirical benchmarks)"
  , "    * Shell   (Finite-Science)  : Reserved for top-level application / UI"
  , "  Run each library's companion `*-Wiki` binary to verify that layer's tests."
  ]

public export
main : IO ()
main = traverse_ putStrLn stackSummaryLines
