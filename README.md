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
databases are equal. "Equal" is measured, never asserted, and the tests
where it does not hold are counted and listed with their cause.

- **Surelog is the golden.** The pinned Surelog writes the reference
  database. Surelog, UHDM and slang are never patched.
- **Two comparators must agree.** `uhdm-cmp` (UHDM's own structural compare)
  and `uhdm-strictcmp` (ours), which also compares full names, file names,
  spans, decompiled text, sizes, values, child order and the object every
  reference is bound to. A pair is EQUAL only when both say so.
- **A gated baseline.** `tests/sweep.sh` runs five stages and fails on any row
  that leaves equality against the committed csvs in `results/`. Every
  change to the exporter passed the full gate before it was committed.
- **Downstream proof.** uhdm2rtlil's Yosys plugin synthesizes Surelog's and
  slang-uhdm's database through the same flow. The netlists must be
  byte-identical or proven equivalent.

Details: [GOLDEN_EQUIVALENCE.md](GOLDEN_EQUIVALENCE.md), [tests/README.md](tests/README.md).

## Test status

Measured with slang v12.3, Surelog and UHDM v2.3 and uhdm2rtlil v0.71.5,
which are not released yet. The numbers of a release are in the README of
its tag.

| Suite | Total | Both compile | Equal | Rate |
|---|---|---|---|---|
| Surelog suite | 6396 | 5489 | 4359 | 79.4% |
| uhdm2rtlil | 2886 | 2538 | 2487 | 98.0% |
| sv-tests | 2346 | 1971 | 1952 | 99.0% |
| uhdm2rtlil downstream synthesis | 2886 | 2545 | 2535 | 99.6% |
| probe cases, `uhdm-cmp` | 74849 | 74849 | 74521 | 99.6% |
| probe cases, strict | 74849 | 74849 | 72504 | 96.9% |

- A test of the Surelog suite that runs a batch of commands counts once
  per command: 5404 commands of 18 tests, which entered the gate with
  this measurement.
- 1200 tests of the three suites compile in both tools and are not equal.
  In 32 the cause lies in slang or in Surelog. 1168 are gaps of the
  exporter.
- 862 of the gaps are tests that slang compiles only with the options the
  gate gives it, 800 of them commands of the batch tests. They entered the
  gate when it began to pass those options.
- The other gaps: 285 commands of the batch tests, 12 small tests of the four
  nested corpora of uhdm2rtlil (`sv_tests`, `yosys_issues`,
  `sv_elab_issues`, `slang_issues`), 2 designs of the Surelog suite,
  2 tests of a construct of 1800-2023, 4 tests whose Verilog files
  use a SystemVerilog keyword as a name and 1 test with a construct the
  exporter does not write yet.
- 3 more tests of uhdm2rtlil compile in slang only with the test's own
  flags, and there they are not equal yet. They are open rows.
- [results/README.md](results/README.md#tests-that-are-not-equal) lists them, each with its cause.
- Of the 10 downstream tests that are not equivalent, 3 are among the 32
  with a known cause, 3 are those open rows, 3 are among the tests the
  gate's options opened and 1 is a nested test whose databases are equal
  without the downstream flags.
- On 2 more sources slang-uhdm writes no database because pinned slang
  or pinned UHDM ends the run. They are failing tests with a known cause
  and no rows of the suites.
- The probe cases are this project's own minimal sources, one rule of
  Surelog's output each.

Not claimed:

- **Sources slang rejects.** slang-uhdm compiles what slang compiles. The
  gate gives slang the options under which it accepts what Surelog accepts,
  such as `--ignore-unknown-modules` and `--allow-use-before-declare`
  ([GOLDEN_EQUIVALENCE.md](GOLDEN_EQUIVALENCE.md), 2.12, has the list). Tests
  that slang still diagnoses are out of scope (see tests/README.md for the
  counts).
- **Surelog's non-database output:** caching, logging, preprocessor dumps.

## Quick start

    git submodule update --init --recursive
    cmake -B build -DCMAKE_BUILD_TYPE=Release
    cmake --build build -j 4
    build/slang-uhdm -f design.f -o design.uhdm

The build needs GCC 11 or newer and CMake 3.28 to 3.31.

Database options beyond slang's: `--elabuhdm` (Surelog's `-elabuhdm`),
`--nobuiltin`, `--sverilog`, `--single-unit`, `--nogc` (Surelog's `-nogc`:
keep the objects nothing reaches, which are collected before the save by
default, as Surelog does).

To reproduce the verification: `make -C third_party/Surelog release`,
`(cd third_party/uhdm2rtlil && make)`, `scripts/setup_svtests.sh`, then
`tests/sweep.sh`. The first run builds every golden and is the long one.
Later runs are served from the cache.

## Versions

Each slang-uhdm release is built on one slang and one UHDM, writes the same
database as one Surelog version, and is verified with one uhdm2rtlil version.
The four are pinned as submodules under `third_party/`. A `.uhdm` file
interops only with the UHDM version that wrote it (`slang-uhdm --version`
prints it).

| slang-uhdm | built on [slang](https://github.com/MikePopoloski/slang) | writes [UHDM](https://github.com/chipsalliance/UHDM) | same database as [Surelog](https://github.com/chipsalliance/Surelog) | verified with [uhdm2rtlil](https://github.com/chipsalliance/uhdm2rtlil) |
|---|---|---|---|---|
| `slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4` | v12.2 | v1.96 | v1.96 | v0.71.4 |
| `slang-v12.1-surelog-v1.87-uhdm-v1.87-uhdm2rtlil-v0.68` | v12.1 | v1.87 | v1.87 | v0.68 |
| `slang-v12.0-surelog-v1.87-uhdm-v1.87-uhdm2rtlil-v0.68` | v12.0 | v1.87 | v1.87 | v0.68 |

A release is tagged with its matrix name, and its branch is `dev/<matrix>`.
The default build compiles slang and UHDM in-tree from the submodules.
`-DSLANG_UHDM_USE_SYSTEM_DEPS=ON` links packages installed at a prefix instead.
Surelog and uhdm2rtlil are built only to run the gate.

## Documentation

| Document | Content |
|---|---|
| [GOLDEN_EQUIVALENCE.md](GOLDEN_EQUIVALENCE.md) | the target, the two modes, the flag policy |
| [tests/README.md](tests/README.md) | the gate: stages, statuses, baselines, golden cache |
| [results/README.md](results/README.md) | the measured baselines of the pinned versions, the tests that are not equal |
| [tests/LAWS.md](tests/LAWS.md) | every law, its pass, commits, switches and cases |
| [AGENTS.md](AGENTS.md), [.agents/skills/](.agents/skills/) | how agents work here: the rules, and the skills to claim EQUAL, fix one test, converge a group |

## License

MIT.
