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
databases are equal, except a short list of tests whose cause lies in one
of the two tools (see Test status). "Equal" is measured, never asserted.

- **Surelog is the golden.** The pinned Surelog writes the reference
  database. Surelog, UHDM and slang are never patched.
- **Two comparators must agree.** `uhdm-cmp` (UHDM's own structural compare)
  and `uhdm-strictcmp` (ours), which also compares full names, file names,
  spans, decompiled text, sizes, values, child order and the object every
  reference is bound to. A pair is EQUAL only
  when both say so.
- **A gated baseline.** `tests/sweep.sh` runs five stages and fails on any row
  that leaves equality against the committed csvs in `results/`. Every
  change to the exporter passed the full gate before it was committed.
- **Downstream proof.** uhdm2rtlil's Yosys plugin synthesizes Surelog's and
  slang-uhdm's database through the same flow; the netlists must be
  byte-identical or proven equivalent.

Details: [GOLDEN_EQUIVALENCE.md](GOLDEN_EQUIVALENCE.md), [tests/README.md](tests/README.md).

## Test status

Pins of this branch: slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil
v0.71.4. The counts are those of the committed baselines in `results/`,
measured by the gate on these pins (default mode).

| Suite | Total | Both compile | Equal | Rate |
|---|---|---|---|---|
| Surelog suite | 973 | 629 | 621 | 98.7% |
| uhdm2rtlil | 1699 | 1591 | 1580 | 99.3% |
| sv-tests | 2346 | 1959 | 1952 | 99.6% |
| uhdm2rtlil downstream synthesis | 1699 | 1595 | 1593 | 99.9% |
| probe cases, `uhdm-cmp` | 62238 | 62238 | 61878 | 99.4% |
| probe cases, strict | 62238 | 62238 | 59811 | 96.1% |

- **Total** is every test of the suite. **Both compile** are the tests
  slang and Surelog both accept: only these can be compared. **Equal**
  are the tests whose two databases both comparators read equal.
- **26 compared tests are not equal**: 8 of the Surelog suite, 11 of
  uhdm2rtlil, 7 of sv-tests. Each has a known cause outside the
  exporter: 18 are blocked by Surelog (its database contradicts IEEE
  1800-2017 there, and the exporter does not copy a wrong value), 4 by
  slang, 1 by both preprocessors, and 3 are fenced tests (below).
  [tests/README.md](tests/README.md#known-exceptions) lists them with
  the blocking tool and a one-line cause.
- **Downstream synthesis:** the 2 tests that are not equivalent are
  among those 26.
- **Probe cases** are this project's own minimal sources, one rule of
  Surelog's output each. They are the evidence behind the exporter's
  rules, not a release criterion; their rates are stated as measured.
- The `uvm` tests of sv-tests compile the UVM that Surelog bundles
  (1800.2-2020.3.1).

Not claimed:

- **Sources slang rejects.** slang-uhdm compiles what slang compiles. Tests
  Surelog accepts and slang diagnoses are out of scope (see tests/README.md
  for the counts).
- **Four fenced tests** where slang and Surelog evaluate a constant
  differently before the exporter runs ([tests/FENCED.md](tests/FENCED.md)).
- **The 23 known exceptions** counted above.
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
| not tagged yet (this branch, `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`; see Test status) | v12.2 | v1.96 | v1.96 | v0.71.4 |
| v0.12.1 (branch `slang-v12.1-surelog-v1.87-uhdm-v1.87-uhdm2rtlil-v0.68`) | v12.1 | v1.87 | v1.87 | v0.68 |
| v0.12.0 (branch `slang-v12.0-surelog-v1.87-uhdm-v1.87-uhdm2rtlil-v0.68`) | v12.0 | v1.87 | v1.87 | v0.68 |

The pin sets between these (Surelog v1.88, v1.92, v1.94 and v1.95) were
not released; their `dev/` branches remain. The release number follows
slang's: v0.12.2 is built on slang v12.2, v0.12.1 on slang v12.1, v0.12.0
on slang v12.0.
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
