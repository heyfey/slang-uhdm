# slang-uhdm

A SystemVerilog to [UHDM](https://github.com/chipsalliance/UHDM) exporter built on [slang](https://github.com/MikePopoloski/slang).
It writes the same `.uhdm` database that [Surelog](https://github.com/chipsalliance/Surelog)
writes for the same sources, so any downstream UHDM consumer
([uhdm2rtlil](https://github.com/chipsalliance/uhdm2rtlil),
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
  spans, decompiled text, sizes, values, child order and the object every
  reference is bound to. A pair is EQUAL only
  when both say so.
- **A gated baseline.** `tests/sweep.sh` runs five stages and fails on any row
  that leaves equality against the committed csvs in `results/`. Every commit
  of the campaign passed the full gate first.
- **Downstream proof.** uhdm2rtlil's Yosys plugin synthesizes Surelog's and
  slang-uhdm's database through the same flow; the netlists must be
  byte-identical or proven equivalent.

Details: [GOLDEN_EQUIVALENCE.md](GOLDEN_EQUIVALENCE.md), [tests/README.md](tests/README.md).

## Test status

**This branch is a matrix in convergence, not a release.** Its pins are the
target: slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4. Every pin
move is recorded with the rows it opened: slang v12.2 with Surelog fixed
(`results/moved_by_slang-v12.2.txt`), Surelog and UHDM v1.92
(`results/moved_by_surelog-v1.92.txt`), Surelog and UHDM v1.94 together
with uhdm2rtlil v0.71.2 (`results/moved_by_surelog-v1.94.txt`), Surelog
and UHDM v1.95 together with uhdm2rtlil v0.71.3
(`results/moved_by_surelog-v1.95.txt`), then Surelog and UHDM v1.96
together with uhdm2rtlil v0.71.4 (`results/moved_by_surelog-v1.96.txt`).
UHDM's schema changed in the moves to v1.94 and to v1.95, so the prover had
to move with the anchor; it did not change in the move to v1.96, and
uhdm2rtlil v0.71.4 pins Surelog v1.96 itself.
The rows that are not equal are recorded as open in `results/`; the gate
holds every other row. The released matrices are the tags of the
Compatibility matrix below.

| Suite | Total | Both compile | Equal | Rate |
|---|---|---|---|---|
| Surelog suite | 973 | 629 | 598 | 95.1% |
| uhdm2rtlil | 1699 | 1591 | 1529 | 96.1% |
| sv-tests | 2346 | 1959 | 1791 | 91.4% |
| uhdm2rtlil downstream synthesis | 1699 | 1595 | 1582 | 99.2% |
| probe cases, `uhdm-cmp` | 52817 | 52817 | 52196 | 98.8% |
| probe cases, strict | 52817 | 52817 | 49960 | 94.6% |

Counts of the default mode, measured at the commit that recorded the
baselines of this pin set. The strict comparator compares the object every
reference is bound to (since the v1.94 matrix; the rows that opened then
are named in `results/opened_by_reference_target.txt`). The `uvm` rows of
sv-tests compile the UVM Surelog bundles, which is 1800.2-2020.3.1 since
Surelog v1.95.

Not claimed:

- **Sources slang rejects.** slang-uhdm compiles what slang compiles. Tests
  Surelog accepts and slang diagnoses are out of scope (see tests/README.md
  for the counts).
- **Four fenced tests** where slang and Surelog evaluate a constant
  differently before the exporter runs ([tests/FENCED.md](tests/FENCED.md)).
- **Two Surelog-suite tests** whose golden holds an evaluation of
  Surelog's that the exporter does not copy (`BlackParrotComplex`,
  `MacroPasteName`; a user decision, see "Known exceptions" in
  [tests/README.md](tests/README.md)).
- **Surelog's non-database output:** caching, logging, preprocessor dumps.

## Quick start

    git submodule update --init --recursive
    cmake -B build -DCMAKE_BUILD_TYPE=Release
    cmake --build build -j 4
    build/slang-uhdm -f design.f -o design.uhdm

Database options beyond slang's: `--elabuhdm` (Surelog's `-elabuhdm`),
`--nobuiltin`, `--sverilog`, `--single-unit`, `--nogc` (Surelog's `-nogc`:
keep the objects nothing reaches; by default they are collected before the
save, as Surelog does).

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

| slang-uhdm | built on [slang](https://github.com/MikePopoloski/slang) | writes [UHDM](https://github.com/chipsalliance/UHDM) | same database as [Surelog](https://github.com/chipsalliance/Surelog) | verified with [uhdm2rtlil](https://github.com/chipsalliance/uhdm2rtlil) |
|---|---|---|---|---|
| in convergence (this branch, `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`; see Test status) | v12.2 | v1.96 | v1.96 | v0.71.4 |
| not released (branch `dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`: 89.1% and 90.8% when the work moved on) | v12.2 | v1.95 | v1.95 | v0.71.3 |
| not released (branch `dev/slang-v12.2-surelog-v1.94-uhdm-v1.94-uhdm2rtlil-v0.71.2`: 88.1% and 88.6% when the work moved on) | v12.2 | v1.94 | v1.94 | v0.71.2 |
| not released (branch `dev/slang-v12.2-surelog-v1.92-uhdm-v1.92-uhdm2rtlil-v0.71`: 91.6% and 89.5% when the work moved on) | v12.2 | v1.92 | v1.92 | v0.71 |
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
