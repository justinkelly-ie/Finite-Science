module FiniteScience.Main

import FiniteScience

%default total

public export
stackSummaryLines : List String
stackSummaryLines =
  [ "==========================================================================="
  , "  FINITE-SCIENCE: Top-of-Stack Application & Interface Shell               "
  , "  (FinSc-Box -> FinSc-SpaceTime -> {FinSc-Physics -> Action-Dynamics, FinSc-Lens})"
  , "==========================================================================="
  , "  Diamond DAG loaded cleanly via `import FiniteScience`:"
  , "    * Layer 1 (FinSc-Box)             : Pure nested Box, RecBox, PolyNumber/Goh & Dec/Subset core"
  , "    * Layer 2 (FinSc-SpaceTime)       : Time.{Horizon, Stream}, Affine/Projective & 4-channel dynamics"
  , "    * Observer Branch (FinSc-Lens)    : ExternalLens, bounded horizons, readouts & Universe Lab"
  , "    * Kernel Branch   (FinSc-Physics) : Algebraic variational, planar/spin & conservation operators"
  , "    * Catalog Branch  (FinSc-Action-Dynamics) : 91 constructive laws & 10 empirical benchmarks"
  , "    * Top Shell       (Finite-Science): Unified application / UI entry point"
  , "  Run each library's companion `*-Wiki` binary to verify that package's tests."
  ]

public export
main : IO ()
main = traverse_ putStrLn stackSummaryLines
