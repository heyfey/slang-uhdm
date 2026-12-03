# slang-uhdm

A SystemVerilog to [UHDM](https://github.com/chipsalliance/UHDM) exporter built on [slang](https://github.com/MikePopoloski/slang).
It writes the same `.uhdm` database that [Surelog](https://github.com/chipsalliance/Surelog)
writes for the same sources, so any downstream UHDM consumer
([uhdm2rtlil](https://github.com/alainmarcel/uhdm2rtlil),
[sv-pathfinder](https://github.com/heyfey/sv-pathfinder)) can use slang
in place of `surelog -parse`.

    slang-uhdm -f design.f -o design.uhdm     # the full slang command line, plus -o

## Every result is verified

The claim: for every test slang and Surelog both compile, the two generated
databases are equal. "Equal" is measured, never asserted.

- **Surelog is the golden.** The pinned Surelog writes the reference
  database. Surelog, UHDM and slang are never patched.
- **Two comparators must agree.** `uhdm-cmp` (UHDM's own structural compare)
  and `uhdm-strictcmp` (ours), which also compares full names, file names,
  spans, decompiled text, sizes, values and child order. A pair is EQUAL only
  when both say so.
- **A gated baseline.** `tests/sweep.sh` runs five stages and fails on any row
  that leaves equality against the committed csvs in `results/`. Every commit
  of the campaign passed the full gate first.
- **Downstream proof.** uhdm2rtlil's Yosys plugin synthesizes Surelog's and
  slang-uhdm's database through the same flow; the netlists must be
  byte-identical or proven equivalent.

Details: [GOLDEN_EQUIVALENCE.md](GOLDEN_EQUIVALENCE.md), [tests/README.md](tests/README.md).

## Test status

**This branch is a matrix in convergence, not a release.** Its target is
slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71. The pins stand at
slang v12.2 with Surelog and UHDM still at v1.88: slang moved first and alone,
so that every row it moved is known (`results/moved_by_slang-v12.2.txt`, 274
rows); the Surelog move is the next step (bump-matrix skill). The rows that
are not equal are recorded as open in `results/`; the gate holds every other
row. The released matrices are the tags of the Compatibility matrix below.

| Suite | Total | Both compile | Equal | Rate |
|---|---|---|---|---|
| Surelog suite | 883 | 566 | 496 | 87.6% |
| uhdm2rtlil | 1533 | 1461 | 1267 | 86.7% |
| sv-tests | 2346 | 1941 | 1785 | 92.0% |
| uhdm2rtlil downstream synthesis | 1533 | 1465 | 1438 | 98.2% |
| probe cases, `uhdm-cmp` | 37022 | 37022 | 36103 | 97.5% |
| probe cases, strict | 37022 | 37022 | 33956 | 91.7% |

Counts of the default mode, measured at the commit that recorded the
baselines of this pin set.

Not claimed:

- **Sources slang rejects.** slang-uhdm compiles what slang compiles. Tests
  Surelog accepts and slang diagnoses are out of scope (see tests/README.md
  for the counts).
- **Four fenced tests** where slang and Surelog evaluate a constant
  differently before the exporter runs ([tests/FENCED.md](tests/FENCED.md)).
- **Surelog's non-database output:** caching, logging, preprocessor dumps.

## Quick start

    git submodule update --init --recursive
    cmake -B build -DCMAKE_BUILD_TYPE=Release
    cmake --build build -j 4
    build/slang-uhdm -f design.f -o design.uhdm

Database options beyond slang's: `--elabuhdm` (Surelog's `-elabuhdm`),
`--nobuiltin`, `--sverilog`, `--single-unit`.

To reproduce the verification: `make -C third_party/Surelog release`,
`(cd third_party/uhdm2rtlil && make)` (both take `CPU_CORES=<N>`),
`scripts/setup_svtests.sh`, then `tests/sweep.sh`. The first run builds every golden and is the long one;
later runs are served from the cache.

## Compatibility matrix

Each slang-uhdm release is built on one slang and one UHDM, writes the same
database as one Surelog version, and is verified with one uhdm2rtlil version.
The four are pinned as submodules under `third_party/`. A `.uhdm` file
interops only with the UHDM version that wrote it (`slang-uhdm --version`
prints it).

| slang-uhdm | built on [slang](https://github.com/MikePopoloski/slang) | writes [UHDM](https://github.com/chipsalliance/UHDM) | same database as [Surelog](https://github.com/chipsalliance/Surelog) | verified with [uhdm2rtlil](https://github.com/alainmarcel/uhdm2rtlil) |
|---|---|---|---|---|
| in convergence (this branch, `dev/slang-v12.2-surelog-v1.92-uhdm-v1.92-uhdm2rtlil-v0.71`; the row is the target, see Test status for the pins now) | v12.2 | v1.92 | v1.92 | v0.71 |
| not released (branch `dev/slang-v12.1-surelog-v1.88-uhdm-v1.88-uhdm2rtlil-v0.71`: 88.9% and 86.8% when the work moved on) | v12.1 | v1.88 | v1.88 | v0.71 |
| v0.12.1 (branch `slang-v12.1-surelog-v1.87-uhdm-v1.87-uhdm2rtlil-v0.68`) | v12.1 | v1.87 | v1.87 | v0.68 |
| v0.12.0 (branch `slang-v12.0-surelog-v1.87-uhdm-v1.87-uhdm2rtlil-v0.68`) | v12.0 | v1.87 | v1.87 | v0.68 |

The release number follows slang's: v0.12.2 is built on slang v12.2, v0.12.1 on slang v12.1, v0.12.0 on slang v12.0.
The default build compiles slang and UHDM in-tree from the submodules;
`-DSLANG_UHDM_USE_SYSTEM_DEPS=ON` links packages installed at a prefix instead.
Surelog and uhdm2rtlil are built only to run the gate.

## Documentation

| Document | Content |
|---|---|
| [GOLDEN_EQUIVALENCE.md](GOLDEN_EQUIVALENCE.md) | the target, the two modes, the flag policy |
| [tests/README.md](tests/README.md) | the gate: stages, statuses, baselines, golden cache |
| [tests/LAWS.md](tests/LAWS.md) | every law, its pass, commits, switches and cases |
| [tests/FENCED.md](tests/FENCED.md) | the four fenced tests |
| [AGENTS.md](AGENTS.md), [.agents/skills/](.agents/skills/) | how agents work here: the rules, and the skills to claim EQUAL, fix one test, converge a group |

## License

MIT.
