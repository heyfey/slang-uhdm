# r11u608repro — one source, one database: does slang-uhdm write the same bytes every time?

Pass 608, investigator and implementer. Question: does one slang-uhdm binary,
on the same sources and flags, always write the same database, whatever the
output path, the working directory, the environment, the address-space
layout and the load? No independent verifier had run when this README was
written (the campaign's verifier follows).

Answer: **no, and the cause is one mechanism**. `Serializer::AllObjects()`
(UHDM `Serializer.h`, `IdMap`) is a vector sorted by object ADDRESS. The
exporter walks it at about 110 sites; where a walk MINTS objects or
REGISTERS strings (a setter, or a `VpiFullName()` getter that computes and
caches a name the object does not store), the order of the walk is the
order of the new object ids or of the symbol table. Heap addresses follow
the allocations made before: the length of the `-o` path string (a
different malloc size class), and the threads of slang's parse (a design
with many files: the load moves their timing). Every variation found is an
ORDER: no row's dump content (the design tree) and no verdict moved.

## 1. Reproduction (pristine binary of the base)

Scripts here, run from the repository root with absolute output roots:

- `listrows.py <repo> | python3 scripts/fence.py > rows.tsv`: every row
  of the gate as `id \t cwd \t json(args)`, the harness's own argument
  translation (default and testflags of the Surelog suite and of uhdm2rtlil,
  the downstream stage's flags, every probe case).
- `scan.sh <bin> <rows> <root> <jobs> <settings...>` (`one.sh`, `run1.sh`):
  5 runs per row and setting, md5 per run; `report.py` tables it.
  Settings: `base` (run to run), `olen` (the `-o` path 37 to 185 characters
  longer), `odepth` (3 to 15 directory levels deeper), `envi` (`env -i`),
  `envlong` (a 20 to 100 kB environment variable), `envhome` (another
  `HOME`, `LANG`, `LC_ALL`), `noaslr` (`setarch -R`), `binpath` (the binary
  copied under paths 29 to 145 characters long), `srccopy` (the test
  directory copied elsewhere and run from there). All runs 6 at a time
  (load 6 on a 6-core machine, beside the other passes' sweeps).
- `fullscan.sh <bin> <rows> <root>` (`lenrow.sh`): every row with total
  `-o` path lengths 60/100/120/200 (probe: 60/120), 6 at a time; keeps the
  databases of a row only when they differ.
- `classify.sh <root> <rowno>` (`blocks.py`, `idlist.cpp` built against
  the UHDM library of `build/`, `UHDM_DUMP` and `IDLIST` in the environment):
  SYMBOLS = uhdm-dump identical and the objects in UhdmId order identical
  (type, name, line, parent): only the symbol table's order differs;
  IDS = dump identical, object creation order differs; WEAKORDER = the dump
  differs only in the order of the weakly referenced (unowned) top-level
  objects (the sorted blocks are identical); CONTENT = anything else.
  Which symbols moved: `capnp decode --packed` of both files with
  `UHDM.capnp`, the `symbols` lists diffed. Which site wrote them: gdb on
  the binary (not stripped), a python breakpoint on the `Vpi*Name(string_view)`
  setters and a FinishBreakpoint on `BaseClass::ComputeFullName`, the
  string suffix as the condition; for a site inlined into `exportDesign`,
  the switch-name strings `lea`-loaded around the return address.

### 1a. Sample: 210 rows (the named rows, ibex_top_tracing, 60 Surelog, 60 uhdm2rtlil, 80 probe; seed 608), 5 runs a setting

| setting | rows with more than one md5 (pristine) | class |
|---|---|---|
| base (run to run) | 0 | |
| olen | 0 (within the setting; see across) | |
| odepth | 1 (lrm_nested_module default) | SYMBOLS |
| envi | 0 | |
| envlong | 0 | |
| envhome | 0 | |
| noaslr | 0 | |
| binpath | 2 (lrm_nested_module default, genfor_local_unpacked_array_pattern_assign default) | SYMBOLS |
| srccopy | 180 of 207 | path strings only (`vpiFile`; after the copy's directory is replaced by one token all 179 rows with a database read the same dump) |
| across all settings but srccopy | 4 rows: the two above, struct_param_func_config default and testflags | SYMBOLS / WEAKORDER |

The environment, ASLR and the binary's own path do not move the bytes by
themselves; the binary path moved two rows because the `binpath` output
path (`.../binpath/r<k>/...`) is one character class longer than `base`'s.
struct_param_func_config default: md5 cc2bfa for a total `-o` length of
96 to 111 characters, 2fd9a3 for 60 to 95 and 112 and more (absolute
path, run from the test directory); testflags rows of three others switch
at 114 to 128. The master's 104/106/169 runs used another directory and a
relative or shorter path, so they could sit in one band.

### 1b. Load: downstream ibex_top_tracing (observation 1)

The downstream stage's flags (`-DSYNTHESIS --filterprotected ... --top
ibex_top_tracing`), one output path length, 18 runs 6 at a time:
pristine 16 x 9515a4 and 2 x b5a45d (SYMBOLS: two symbols
`work@prim_ram_1p.gen_wmask.wmask_i.k` / `.DataBitsPerMask` move; the path
length alone does not move this row: 6 lengths, one md5). The load moves the
heap through slang's parse threads.

### 1c. Every row at four path lengths (48 519 row-modes, pristine)

23 rows have more than one md5 (998 row-modes have no database: slang
rejects them, not counted):

| row | class | site |
|---|---|---|
| surelog SimpleUVM default, testflags | SYMBOLS | § unitClsAggTdLastWriter235 clone half (a `std::set` of pointers) |
| uhdm2rtlil comb_case_whole_unpacked_array_write default, testflags | SYMBOLS | § defGenSelRefChainName287 |
| uhdm2rtlil ff_whole_array_reset_varselect_elem_write testflags | SYMBOLS | § defGenSelRefChainName287 |
| uhdm2rtlil fill_const_instance_port default | SYMBOLS | § defGenSelRefChainName287 |
| uhdm2rtlil genfor_local_unpacked_array_pattern_assign testflags | SYMBOLS | § defGenSelRefChainName287 |
| uhdm2rtlil lrm_nested_module default | SYMBOLS | § nestedDefChainName193 |
| uhdm2rtlil struct_param_func_config default, testflags | WEAKORDER | § structCopyNestedAnnotDeep232 (the deep copies' mint order) |
| downstream ff_nested_cfg_guard | IDS | § structCopyNestedAnnotDeep232 |
| downstream ff_whole_array_reset_varselect_elem_write | SYMBOLS | § defGenSelRefChainName287 |
| downstream struct_param_func_config | WEAKORDER | § structCopyNestedAnnotDeep232 |
| probe r11u177verify S/s05_left_bound_positional_default | SYMBOLS | § tsHierPathElemNoName134 (the `VpiFullName()` getter registers a computed name) |
| probe r11u199verify N/n05_gen_inside, r11u307repro NR/r09_inner_twice_each, v11u295repro VN/vn08_toplevel_and_nested, v11u297repro VN/vn05_inner_uses_iface_port, VN/vn10_inner_twice_in_outer_twice, v11u307repro VD/vd23_genfor_local_op, VD/vd25_second_body_op, VR/vr02_inner_twice_first_once_second | SYMBOLS | § nestedDefChainName193 / § defGenSelRefChainName287 (no row varies after their fix) |

No CONTENT row. The surelog suite has one varying row (SimpleUVM); every
other is uhdm2rtlil, downstream or probe.

## 2. The three observations

1. **Downstream ibex_top_tracing alternates between sweeps: reproduced**
   under load (1b): SYMBOLS, § defGenSelRefChainName287 (the
   `gen_wmask` names). Fixed: 18 runs of the fixed binary, one md5.
2. **Verifier 602: lrm_nested_module and 12 probe databases differed
   between two gates of one patch: reproduced as a mechanism**. Two gates
   write into work directories of different path lengths; lrm_nested_module
   and the nine probe rows of 1c (nested-definition and generate-select
   names) move with the `-o` length (SYMBOLS). Which 12 probe cases the
   verifier saw is not recorded; every probe case that varies at two path
   lengths is in 1c.
3. **Verifier 605: four uhdm2rtlil rows depend on the `-o` path length:
   reproduced** (struct_param_func_config default and testflags,
   ff_whole_array_reset_varselect_elem_write testflags,
   genfor_local_unpacked_array_pattern_assign testflags). In
   struct_param_func_config the "NAMES of two ref_typespec objects" that
   changed are a positional reading of the dump: the weakly referenced
   copies of `p::ucfg_t` are listed by UhdmId, the copies were minted in
   another order, so the k-th listed copy has another parent; sorted, the
   blocks are identical (WEAKORDER). The others are SYMBOLS. The master's
   non-reproduction: its three lengths fell in one malloc band (1a).

No verdict moved in any variant: SYMBOLS and IDS dumps are identical,
WEAKORDER blocks are identical as a set; struct_param_func_config reads
uhdm-cmp equal and STRICT_EQUAL in both variants (the baseline records
`CMP_EQUAL ... equal` for both modes).

## 3. Surelog's golden

Surelog run three times on struct_param_func_config into output
directories of 1, 56 and 1 characters: one md5. The cached golden differs
from these only in the absolute source path of the checkout it was built in
(`vpiFile`, `vpiRefFile`; uhdm-dump identical after the checkout root is
replaced by one token). Golden is stable; nothing upstream to name.

## 4. Fixes (byte stability; no content clause)

Each walks the same objects in CREATION order (UhdmId, the serializer's
counter) instead of address order; every decision in each loop is per
object, so only the order of minted ids or registered symbols moves. With
the switch set (or `R11U608_OFF`) the walk is the address order of before;
the named rows at two path lengths with `R11U608_OFF=1` give the pristine
binary's md5. The helper is `objsByCreation608` in `src/law/LawState.h`.

| law | site | switch |
|---|---|---|
| § nestAnnotCopyIdOrder608 | ParamEmit.cpp, § structCopyNestedAnnotDeep232's `copies` | R11U608_NESTANNOTORDER_OFF |
| § nestNameIdOrder608 | UhdmExporter.cpp, § nestedDefChainName193's walk | R11U608_NESTNAMEORDER_OFF |
| § defGenSelNameIdOrder608 | UhdmExporter.cpp, defGenSelRefChainName287 | R11U608_DEFGENSELORDER_OFF |
| § unitClsCloneIdOrder608 | UhdmExporter.cpp, typedefParentModel134, § unitClsAggTdLastWriter235's `unitClsMoved235` set | R11U608_UNITCLSCLONEORDER_OFF |
| § tsHpNameIdOrder608 | UhdmExporter.cpp, tsHierPathElemNoName134 | R11U608_TSHPNAMEORDER_OFF |

There is no golden boundary: none of these changes what golden is
compared with (the dump is the same in every order), so `CLAUSES` holds
one abstention line per law pointing at this README.

## 5. What remains

- The other ~100 `AllObjects()` walks are not changed: no row of the 48 519
  showed them move at four path lengths and under load 6. Those that mint
  objects or read a full name a reference does not store (the getter
  registers it) could move bytes on a design or a layout this scan did not
  reach; the same helper fixes each in one line once seen.
- sv-tests rows were not scanned (their databases hold the work
  directory's path by construction, class c).
- Path strings (class c): a database names its sources by absolute path,
  so a copy of the tests in another directory writes other `vpiFile`
  strings; expected, and the harness already compares across checkouts with
  the judges, which ignore the directory.

## 6. Measurements after the fixes (final binary)

- The sample (1a again, srccopy left out: its differences are path strings
  only): base, olen, odepth, envi, envlong, envhome, noaslr, binpath each
  **0** rows with more than one md5; across all settings 0 (pristine: odepth
  1, binpath 2, across settings 4).
- Every row at four path lengths (1c again, 48 519 row-modes): **0 rows**
  with more than one md5 (pristine: 23).
- The 22 rows of 1c at seven lengths (74 to 200), serially: one md5 each.
- Downstream ibex_top_tracing, 18 runs 6 at a time: one md5 (pristine: 2).
- Switch-off identity: the 22 rows at two lengths, final binary with
  `R11U608_OFF=1` against the pristine binary: byte-identical.
- Byte movers against the pristine binary, same output path (the
  120-character column of both scans): 164 rows (149 probe cases,
  8 uhdm2rtlil, 6 downstream, 1 Surelog suite: SimpleUVM testflags).
  Rerun into one 150-character path: 146 SYMBOLS, 8 WEAKORDER, 6 IDS,
  4 byte-identical at that length; **no CONTENT**. These are the rows whose
  address order differed from creation order at that length; the fixed
  bytes are the creation-order ones at every length.
- Stages `probe surelog uhdm2rtlil` (frozen final binary): exit 0;
  `regressions=0 conversions=0 changes=0` in each of the three. No verdict
  moved. Not run: svtests (no fix site is reached only by sv-tests rows;
  SimpleUVM's § 235 site is the UVM-class one, so UVM sv-tests rows can
  move BYTES only, never a verdict: the dump is the same), downstream (byte
  movers in it: the six downstream rows above; their verdict is computed
  from the synthesized netlist of an identical dump).

## 7. Sightings by other passes (the same mechanism)

Eleven probe cases seen by passes 609 and 612 to change bytes between
sweeps with an equal dump (r10v182repro v182_g_names; r11u174repro a07;
r11u177verify s05; r11u291repro n08; r11u297repro m05; v11u298repro vn08;
v11u307repro vd05, vd18, vd25, vr02; v11u562repro a15): 40 serial runs of
each into one fixed `-o` path give ONE md5, on the pristine binary and on
the final binary. So the bytes follow the heap layout: the work directory
of the sweep (its path length) and, under a parallel load, slang's parse
threads (downstream ibex_top_tracing: 2 of 18 at one path, 6 at a time).
A sweep differs from another sweep, or from a rerun alone, without any
content change.

- Nine of the eleven are byte movers of section 6 (sites § 193 / § 287 /
  § 134 hier-path getter, now in creation order).
- Two are not fixed by this pass; each reads two md5 over the lengths
  64 to 220 on the final binary too:
  - r11u291repro AN/n08_var_no_assign, SYMBOLS (`m.b`): the walk of
    § anonAggMemberChainName291 over `AllObjects()` reads
    `ref_typespec::VpiFullName`, which registers the name. The same
    `objsByCreation608` walk fixes it (tried; not in the gated binary).
  - r10v182repro v182_g_names, WEAKORDER: the walk of
    § pkgCloneLocalRefBind9 over `AllObjects()` MINTS the `func_call` of
    § builtinArrayReadBindsMintedFuncCall182, so their ids follow the
    addresses.
- Pass 612's downstream ibex_top_tracing sighting is observation 1
  (§ 287 gen_wmask names): fixed (section 6).
