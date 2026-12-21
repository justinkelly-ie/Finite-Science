---
title: Finite-Science README
---

# Finite-Science

**Top-of-the-stack application and interface shell built purely from finite multisets of Black (`+1`) and Red (`-1`) boxes — no floating-point numbers, no pre-built grid walls, and no external clock.**

All mathematics, blind dynamics, non-perturbing observer lenses, and experimental verification suites are cleanly separated across a strict four-layer DAG so each library's `*-Wiki` tests only need to rerun when that library changes:

```text
FinSc-Box       (Layer 1: Pure Nested Box, RecBox, PolyNumber, Space n, Dec/Subset)
    │             └── Verified by FinSc-Box-Wiki
    ▼
FinSc-SpaceTime (Layer 2: Time.{Horizon, Stream}, Geometry.{Affine, Projective, GohSpread} + Blind Dynamics — App1, NoThrow)
    │             └── Verified by FinSc-SpaceTime-Wiki
    ▼
FinSc-Lens      (Layer 3: ExternalLens, Horizons, Proportion/Rotor Readouts & BlackBoxLab)
    │             └── Verified by FinSc-Lens-Wiki (includes full multi-observer experiment suite)
    ▼
FinSc-Physics   (Layer 4: Variational Mechanics, Gauge/Spin & Conservation Laws)
    │             └── Verified by FinSc-Physics-Wiki
    ▼
Finite-Science  (Top-of-Stack Application Facade & Eventual Interface Shell; optional Layer 5: FinSc-Action-Dynamics)
                  └── Documented by Finite-Science-Wiki
```

---

## Architecture & Incremental Verification

- **[`FinSc-Box`](../FinSc-Box)** & **[`FinSc-Box-Wiki`](../FinSc-Box-Wiki):** Domain-free nested `Box` & `RecBox` algebra, `PolyNumber`, `QuadraticTriple`, `MultisetCodec`, streaming peel-work ordering, and QuickCheck property tests.
- **[`FinSc-SpaceTime`](../FinSc-SpaceTime)** & **[`FinSc-SpaceTime-Wiki`](../FinSc-SpaceTime-Wiki):** `Time.{Horizon, Stream}` horizons/pacing, affine & projective rational trigonometry (`Proportion`, `Rotor`, `GohSpread`, Chromogeometry, Special Relativity, Regge curvature) plus frame-blind local evolution (`ClosedBox`, zero-tag 5-shape root codec).
- **[`FinSc-Lens`](../FinSc-Lens)** & **[`FinSc-Lens-Wiki`](../FinSc-Lens-Wiki/README.md):** Observer horizons (`HorizonSpec`, `Dec`/`Subset` boundary guards), `TopologicalRelic` skeletons, exact `Proportion` / `Rotor` readouts, polymorphic `BlackBoxLab`, and the complete multi-observer experimental audit suite (supports `--quick` for fast iteration).
- **[`FinSc-Physics`](../FinSc-Physics)** & **[`FinSc-Physics-Wiki`](../FinSc-Physics-Wiki):** Symplectic mechanics, sparse wave stencils, alternating-spinor nested-`Box` gauge holonomy, and flux-balance conservation laws.
- **[`FinSc-Action-Dynamics`](../FinSc-Action-Dynamics)** & **[`FinSc-Action-Dynamics-Wiki`](../FinSc-Action-Dynamics-Wiki):** Optional Layer 5 catalog of 90 physical laws and 10 exact rational empirical benchmarks.
- **[`Finite-Science`](src/FiniteScience.idr):** Kept intentionally lean as the top-of-stack application facade (`import FiniteScience`) and entry point (`FiniteScience.Main`), reserved for an eventual user/application interface without coupling to lower-layer test suites.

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
