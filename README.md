---
title: Finite-Science README
---

# Finite-Science

**Top-of-the-stack application and interface shell built purely from finite multisets of Black (`+1`) and Red (`-1`) boxes — no floating-point numbers, no pre-built grid walls, and no external clock.**

All mathematics, blind dynamics, observer-independent physical laws, and non-perturbing external observer lenses are cleanly separated across a diamond DAG so each library's `*-Wiki` tests only need to rerun when its upstream branch changes:

```text
                FinSc-Box       (Layer 1: Pure Nested Box, RecBox, PolyNumber/Goh, Space n, Dec/Subset)
                    │             └── Verified by FinSc-Box-Wiki
                    ▼
             FinSc-SpaceTime    (Layer 2: Time.{Horizon, Stream}, Geometry.{Affine, Projective} + 4-Channel Dynamics)
               ╱         ╲        └── Verified by FinSc-SpaceTime-Wiki
              ▼           ▼
   FinSc-Physics        FinSc-Lens (External Observer Branch: ExternalLens, Horizons, Readouts & Universe Lab)
 (Operator Kernel)          │      └── Verified by FinSc-Lens-Wiki
        │                   │
        ▼                   │
FinSc-Action-Dynamics       │
 (91 Laws & Catalog)        │
        │                   │
         ╲                 ╱
          ▼               ▼
           Finite-Science       (Top-of-Stack Application Facade & Eventual Interface Shell)
                                  └── Verified by Finite-Science-Wiki
```

---

## Architecture & Incremental Verification

- **[`FinSc-Box`](../FinSc-Box)** & **[`FinSc-Box-Wiki`](../FinSc-Box-Wiki):** Domain-free nested `Box` & `RecBox` algebra, `PolyNumber` & Cigler–Herbig Goh spread divisor factorization (`spreadZ`, `gohPsiFactor`), `QuadraticTriple`, `MultisetCodec`, streaming peel-work ordering, and QuickCheck property tests.
- **[`FinSc-SpaceTime`](../FinSc-SpaceTime)** & **[`FinSc-SpaceTime-Wiki`](../FinSc-SpaceTime-Wiki):** `Time.{Horizon, Stream}` horizons/pacing, affine & projective rational trigonometry (`Proportion`, `Rotor`, Chromogeometry, Special Relativity, Regge curvature) plus frame-blind 4-channel local evolution (`ClosedBox`, zero-tag 5-shape root codec).
- **[`FinSc-Lens`](../FinSc-Lens)** & **[`FinSc-Lens-Wiki`](../FinSc-Lens-Wiki/README.md):** External observer branch (`ExternalLens`, `zoomedStateLens`, `HorizonSpec`, `Dec`/`Subset` boundary guards), `SupportResidue` skeletons, exact `Proportion` / `Rotor` readouts, linear `Universe` runners, and the multi-observer experimental audit suite (supports `--quick`).
- **[`FinSc-Physics`](../FinSc-Physics)** & **[`FinSc-Physics-Wiki`](../FinSc-Physics-Wiki):** Observer-independent algebraic physics operator kernel: symplectic mechanics, sparse wave stencils, coordinate-free planar/quaternion/grade-flip spinor holonomy, flux-balance conservation laws, and the `FirstFiveTicks` `0D -> 3+1D` `App1` emergence trace.
- **[`FinSc-Action-Dynamics`](../FinSc-Action-Dynamics)** & **[`FinSc-Action-Dynamics-Wiki`](../FinSc-Action-Dynamics-Wiki):** Observer-independent catalog of 91 constructive physical laws and 10 exact rational empirical benchmarks.
- **[`Finite-Science`](src/FiniteScience.idr):** Top-of-stack application facade (`import FiniteScience`) uniting both branches (`FinScActionDynamics` + `FinScLens`) for an eventual user/application interface.

---

## Building & Running

### Prerequisites
- [Idris 2](https://github.com/idris-lang/Idris2) `>= 0.8.0` (Chez Scheme backend) on your `PATH`, including `base` and `linear`.

### Build in Topological Order

```bash
# 1. Layer 1: Core Multiset & Nested Box Algebra
cd FinSc-Box && idris2 --build finsc-box.ipkg && idris2 --install finsc-box.ipkg && cd ..

# 2. Layer 2: Rational Geometry & Blind Local Evolution
cd FinSc-SpaceTime && idris2 --build finsc-spacetime.ipkg && idris2 --install finsc-spacetime.ipkg && cd ..

# 3. Layer 3: Non-Perturbing Observer Library & BlackBoxLab
cd FinSc-Lens && idris2 --build finsc-lens.ipkg && idris2 --install finsc-lens.ipkg && cd ..

# 4. Layer 4: Core Physics Laws
cd FinSc-Physics && idris2 --build finsc-physics.ipkg && idris2 --install finsc-physics.ipkg && cd ..

# 5. Top-of-Stack Application Shell
cd Finite-Science && idris2 --build finite-science.ipkg && ./build/exec/finite-science
```

To run tests for any individual layer, build and run its corresponding `*-Wiki` repository (`finsc-box-wiki`, `finsc-spacetime-wiki`, `finsc-lens-wiki`, or `finite-science-wiki`).

## License

Released under the MIT License.
