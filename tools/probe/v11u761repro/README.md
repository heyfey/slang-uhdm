# Pass 761, verifier (v11u761repro): ACCEPT-WITH-FIX

Base 4027cffc7 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch, moved onto the base by the master, is applied
uncommitted; the verifier's fix is two abstentions of
§ wideImpDefaultKeepsPkgTs761 (UhdmExporter.cpp). Every cell was run in both
modes (default, `-elabuhdm` / `--elabuhdm`) on the base binary and the
verified binary against golden, and read by object identity (all objects by
kind, name, line, parent kind; golden / base / ours), not by verdict alone.
Surelog was never run on ibex, Earlgrey_0_1, Tnoc, BlackBePipeInt or a UVM
row; the rows were read against their cached goldens.

## Verdict per law

| law | verdict | what was measured |
|---|---|---|
| § modWritersNameOrder761 | ACCEPT | held-out grid O (14 cells + a two-file cell in both command-line orders): every order axis converts; program declines (base residue) |
| § pkgImportedTopStretch761 | ACCEPT | held-out grid I (10 cells): 6 convert, 4 base residues the law does not touch or moves toward golden |
| § wideImpDefaultKeepsPkgTs761 | ACCEPT-WITH-FIX | the master's s02 breaks it (a parameter read in an operation; a typedef-named source); fixed by § wideDefOpReadKeeps761v and § wideDefKeywordSrc761v |
| § dimBoundTernLeafEnc761 | ACCEPT | held-out grid E (18 cells): 17 convert or stay equal, e09 (a port dimension) moves toward golden |

## 1. The merge (master's item 1)

- rebased.bin is the tree's build at the start (md5 6480fdd81d93...).
  The 66 cases under tests/probe/r11u761repro read STRICT_EQUAL in both
  modes on the verified binary, and the verified binary writes the same
  bytes as rebased.bin on all 66 (both modes): the merge holds.
- Switch-off identity (verified binary, 141 cells x 2 modes = 282 runs:
  the implementer's 76 cells, the verifier's 63, the master's s01 and s02):
  `R11U761_OFF=1 R11V761_OFF=1` gives base.bin's bytes on 282 of 282;
  `R11V761_OFF=1` alone gives rebased.bin's bytes on 282 of 282; every run
  exits 0 and `uhdm-dump` reads every database.
- Each switch alone (cells of tests/probe/r11u761repro, tools/probe/r11u761repro
  and grid W, both modes): R11U761_MODWRITERORDER_OFF gives the base's bytes
  on F and G and the verified bytes elsewhere; R11U761_IMPTOPSTRETCH_OFF the
  same on H; R11U761_WIDEIMPDEFTS_OFF on K and W; R11U761_TERNLEAFENC_OFF on D.
- Rows ibex_top and ibex_top_tracing, both modes, run from one working
  directory (the row's own, as the sweep runs it): all-off = base.bin's bytes
  (4 of 4); verified = rebased.bin's bytes (the fix does not reach the rows).

## 2. The master's s02: the break and the fix

s02 (lc761/cases/s02...): on rebased.bin the trace reads
`§ wideImpDefaultKeepsPkgTs761 Key <- key_pkg::KeyDefault` once (top.u_l.Key)
and `Odd <- key_pkg::OddDefault` twice (u_l.Odd, u_w.u_leaf.Odd).

- `Odd` (`logic [64:0]`, literal range): golden types the constant with a
  copy of the package typespec at 10:13 in both instances: the law is right.
- `Key` under top.u_l (left at default, `key_t` = `logic [KEY_W-1:0]`):
  golden writes a NAMELESS logic_typespec without a location, range
  UINT 127:0 (the base writes the same); the law replaced it with a copy of
  the package's `key_t`, whose bound `KEY_W-1` it did not reduce (the source
  type is not written `logic [...]`): the two `operation 4:18 ^range` above
  golden's count and the lost location-less typespec, range and constants.
- `Key` under top.u_w (wrap's own default): golden `key_t` 4:11; base and
  ours the same (the law does not fire: the Rhs is already a package copy).
- Which property: one-property pairs on grid W.
  w01 (unread, `logic [127:0]` both sides): golden copies 3:13.
  w05 (w01 plus `assign o = P ^ 128'h1`): golden nameless, no location; the
  base already writes it; rebased.bin wrote the copy (wider than golden).
  w13 (read in an operation AND whole in an always_ff): golden nameless.
  k29 (read whole in an always_ff) and k30 (read in a variable initializer):
  golden copies. So: a read as the operand of an operation in a continuous
  assignment types the constant nameless.
  w02 (only the package parameter typed `k_t`): golden writes a copy named
  `k_t` (the typedef alias form, bound reduced), rebased.bin a copy named
  `pk::k_t` (a key neither golden nor the base has); w08 the same with
  `[W-1:0]` plus an unreduced `W-1` operation.
  w12 / w14 (`bit [127:0]`, `bit [W-1:0]`): golden copies, bound reduced;
  rebased.bin did not reduce `bit [W-1:0]` (w14: three keys above both).
- Fix (UhdmExporter.cpp, inside the law's loop):
  - § wideDefOpReadKeeps761v (R11V761_WIDEOPREAD_OFF): when the Rhs's
    typespec is nameless and without a location (the base's typespec for a
    parameter read in an operation), the law leaves it. Pair w01 / w05.
  - § wideDefKeywordSrc761v (R11V761_WIDEKEYWORDSRC_OFF): the law applies
    only when the package parameter's type is written with the `logic` or
    `bit` keyword; a `bit` copy's bound is reduced as a `logic` one's.
    Pair w01 / w02; residues w02, w08 (base bytes).
  - A third guard (abstain when a copy's bound stayed an operation) was
    built, fired on no cell of any grid (s02, W, K, five bound forms) and was
    taken out.
- s02 on the verified binary, both modes: no FLAG; idnew 0; the only moved
  keys are the two `Odd` copies, toward golden (`logic_typespec '' 10:13
  ^ref_typespec` golden 11, base 7, ours 9; its range and two constants
  13 / 9 / 11). The three lost keys and the three keys above are gone:
  `logic_typespec '' 0:0`, `range '' 0:0`, `constant '' 0:0` and
  `operation '' 4:18 ^range`, `constant '' 4:24 ^operation`,
  `ref_obj 'KEY_W' 4:18` read base = ours. The plain dump diff is longer
  (2319 to 2335 default, 2463 to 2479 elaborated) by line order alone.
- Grid W on the verified binary (26 cells): 10 STRICT_EQUAL in both modes
  (w01 w07 w12 w14 w15 w16 w17 w18 w19 w21), w20 moves toward golden (its
  residue is the base's), the other 15 give the base's bytes. No FLAG.

## 3. § modWritersNameOrder761: the order (master's item 3)

Held-out grid O (two writer modules, function formals of `pk::s_t`, top
instantiates both), both modes:

| cell | axis | base | verified |
|---|---|---|---|
| o01 / o01r | `m_b` against `mb` (underscore 0x5F sorts before letters), both file orders | NOTEQUAL | EQUAL |
| o02 | `m1` against `ma` (digit) | NOTEQUAL | EQUAL |
| o03 / o03r | `m` against `ma` (a name that is a prefix of another), both file orders | NOTEQUAL | EQUAL |
| o14 (tools, two files) | `ma` and `mb` in two files, both command-line orders | NOTEQUAL | EQUAL (4 of 4) |
| o05 | the writer `mz` instantiated only under an untaken generate-if | NOTEQUAL | EQUAL |
| o13 | the writer `mz` never instantiated | NOTEQUAL | EQUAL |
| o07 | the writer a module nested in `ma` | NOTEQUAL | EQUAL |
| o10 | a task formal in `mb` against a function formal in `ma` | NOTEQUAL | EQUAL |
| o08 | `mb` has a module PORT of the type (no subroutine) | EQUAL | EQUAL (a port does not write) |
| o09 | `mb` has a local variable of the type | EQUAL | EQUAL (a variable does not write) |
| o12 | `mb` has a function RETURN type of the type | EQUAL | EQUAL (a return type does not write) |
| o11 | two typedefs of one package, last writers `mb` and `mc` | NOTEQUAL | EQUAL |
| o06 | a program writer beside a module writer | CMP_FAIL | CMP_FAIL, same bytes (declines) |

The master's s01 (zeta, alpha, mid in that file order): EQUAL in both
modes on the verified binary (STRICT_NOTEQUAL on the base).

The three probe rows the implementer's gate moved, on the verified binary:
r11u176 q11_two_modules and v11u176 q06_qual_and_import_other_mod convert
(both modes; object keys: q11 beyond 1 to 0, missing 1 to 0; q06 4/2 to
3/1); v11u193 pm01_two_writers moves toward golden (dump lines 588 to 570
default, 650 to 620 elaborated; keys beyond 12 to 11, missing 78 to 73).
The older laws agree with this one: § tfArgQualOutsideWriter176 says the
later writer wins inside one module (q03, q05), and § tfArgOutsideCopyOrder193
already states that Surelog compiles "the modules in the definition map's
NAME order" and moves the elaborated package's object at each writer's
compile; § modWritersNameOrder761 applies the same order to the choice of
writer across modules. No contradiction.

## 4. § pkgImportedTopStretch761 (master's item 4)

Held-out grid I (from h01's package `pk` and an importer `pk2`), both modes:

| cell | axis | base | verified |
|---|---|---|---|
| i01 | a chain: pk3 imports pk2 imports pk | NOTEQUAL | EQUAL |
| i02 | pk2 imports and EXPORTS pk::* | NOTEQUAL | EQUAL |
| i05 | pk2 reads `s_t` in a parameter | NOTEQUAL | EQUAL |
| i06 | two unpacked dimensions `[2][3]` | NOTEQUAL | EQUAL |
| i08 | the module imports the importer pk2 | NOTEQUAL | EQUAL |
| i09 | the unpacked signal is a module port | EQUAL | EQUAL |
| i03 | pk2 imports only the PARAMETER `pk::P` | CMP_FAIL | CMP_FAIL, nearer (dump 347 to 337; keys unchanged); the base lists a typedef copy under pk2 that golden lacks |
| i04 / i10 | `typedef s_t a_t` and a signal of `a_t`, with and without the importer | CMP_FAIL | same bytes: golden stretches the aliased struct, the base never does (a gap of the base's, named) |
| i07 | the signal inside a generate-for | CMP_FAIL | same bytes: golden does not stretch there either |

## 5. § dimBoundTernLeafEnc761 (master's item 5)

s02's three dimensions over constant conditionals, both instances (u_l with
`Wb` 0, u_w.u_leaf with `Wb` 1): `[STAGES+1]` golden UINT size 64 at
`STAGES` (21:25-21:31), values 2 and 3: ours the same after (size 32 and the
whole span before). `[DEPTH]` (arm `STAGES + 2`) and `[STAGES]`: golden
size 32 over the whole name; ours the same before and after (the law reads
only a name under an addition). The two instances fold differently, as golden.

Held-out grid E (from d01), both modes: picked arm a parameter (e01, e18
`int unsigned`), a nested conditional (e02), a sized literal (e03),
`$clog2` (e12); declared `int unsigned` (e04), `logic [3:0]` (e05); a
comparison as the condition (e13); bound forms `[S]` (e06), `[S-1]` (e07,
e20 unsigned), `[S*2]` (e14), `[0:S]` (e17), `[0:S+1]` (e19), packed
`[S+1:0]` (e08); a generate-scope localparam (e10); two instances, the
condition overridden in one (e11): all STRICT_EQUAL on the verified binary
(14 converted, e06 e08 equal on both). e09 (a port's dimension
`input logic i [S+1]` with a header localparam): nearer (dump 37 to 33,
the folded bound now golden's), its residue is the definition listing's
typespecs (the base's). With an override (e11, d03) the arm picked is the
overridden condition's, as § 756's pattern law reads it.

## 6. The next cause (master's item 6)

s02 passes `Perm` (160-bit `perm_t`, 2-D packed) down through `wrap`:
golden's top.u_w.u_leaf.Perm constant is HEX, WITHOUT a parent, with a
nameless ref_typespec onto `perm_t` 6:11; ours HEX, parented at the
param_assign, with a named ref_typespec onto a nameless int_typespec. So the
cell reproduces the parent and typespec half; golden writes HEX here, not
BIN: s02 does not reproduce the BIN encoding of ibex_core 42:67 either.

## 7. `--parent 1` (master's item 7)

Every cell of the verifier's and the implementer's grids, the three probe
rows of item 3 and s01 / s02 that `uhdm-cmp` reads equal on the base (148
cell-modes): `uhdm-strictcmp --parent 1` reads none of them worse on the
verified binary than on the base (0 of 148).

## Grid invariants and what flips them

All cells: one package (flipped: i01 three, s02 key_pkg); one top
(o05 a generate, o13 none for one writer); modules only (o06 program, o07
nested, G05/G12 interfaces); one file (o14 two files, both orders); default
`logic` vectors (w12 w14 `bit`, w21 `signed`, w02 typedef); literal and
`W-1` bounds (w17 w18 w19 w20 forms); unread parameters (w05 w13 reads);
one instance (w07, e11, s02 two).

## Residues (ranked)

1. w02, w08 (a typedef-named wide source): golden's alias copy `k_t`; base bytes.
2. w05, w09, w10, w11, w13 (read in an operation) and w03, w04, w06: base residues elsewhere in the cell; base bytes.
3. i04 / i10: the base never stretches an aliased struct (golden does).
4. i03: the base lists a typedef copy under an importer of the parameter only.
5. o06: a program writer (the base's CMP_FAIL).
6. e09, w20: nearer, base residues remain.
7. s02 Perm passed down (item 6): the next cause.

## Slips

One case file (E/e07_minus, whose first size was illegal: `[S-1]` with S 1)
was corrected with `sed -i` instead of being written whole; its content is
the one recorded here and in the gate.

## Surelog bugs

None found; every cell is a rule of golden's, no LRM-decidable error.

## Gate

Prediction, written before the gate (verified binary md5 c9c57db09a30...,
stages probe, surelog, uhdm2rtlil, svtests; R11U761_TRACE set to record
every case and row each law fires on):
- probe: regressions=0; conversions: r11u176repro PQ/q11_two_modules and
  v11u176repro PQ/q06_qual_and_import_other_mod; change: v11u193repro
  PM/pm01_two_writers; fresh rows: the 66 cases of r11u761repro and the 46
  of v11u761repro, all EQUAL.
- surelog: regressions=0, conversions=0, changes=0; Earlgrey_0_1 and
  BlackBePipeInt EQUAL in both modes.
- uhdm2rtlil: regressions=0, conversions=0, changes=0; ibex_top and
  ibex_top_tracing NOT_EQUAL in both modes; genvar_param_slice_by_struct_array_member EQUAL.
- svtests: regressions=0, conversions=0, changes=0.
- content scan against control/4027cffc7: ibex_top and ibex_top_tracing in
  both modes (toward golden), the three probe rows above, the pass's own
  cases; the known noise (163 sv-tests rows STRICT_EQUAL by work-directory
  bytes, the probe row t07).

Result (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil
svtests"`, exit 0):
- probe: `regressions=0 conversions=2 changes=1 only-fresh=112
  only-committed=0`; CONVERSION r11u176repro/cases/PQ/q11_two_modules,
  CONVERSION v11u176repro/cases/PQ/q06_qual_and_import_other_mod, CHANGE
  v11u193repro/cases/PM/pm01_two_writers line(14) -> line(6); the 112
  fresh rows (66 + 46 cases) EQUAL. As predicted.
- surelog: `regressions=0 conversions=0 changes=0`; Earlgrey_0_1 and
  BlackBePipeInt CMP_EQUAL / strict equal in both modes.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`; ibex_top and
  ibex_top_tracing CMP_NOTEQUAL in both modes;
  genvar_param_slice_by_struct_array_member equal in both modes.
- svtests: `regressions=0 conversions=0 changes=0`.

Where each law fired in the gate (R11U761_TRACE over every run):
§ modWritersNameOrder761 on 35 outputs: the F, G and O cases of the two
passes, the three probe rows above (toward golden: two convert, pm01 8
lines nearer) and ibex_top / ibex_top_tracing in both modes; on no other
probe case and no other suite row. § wideImpDefaultKeepsPkgTs761 on 24: the
pass's K and W cases and the four ibex outputs. § dimBoundTernLeafEnc761 on
65, § pkgImportedTopStretch761 on 828 (it registers every struct typedef of
an imported package; the stretch writes only where a module signal has an
unpacked dimension): the content scan below lists the rows whose content
moved. The verifier's two abstentions fired on no gate run: the cells where
they fire (w02 w05 w08 w09 w10 w11 w13, s02) are residues under tools/probe
or the master's, where they keep the base's typespec.

Content scan (`scripts/content_scan.sh` against control/4027cffc7, the
strict comparator of the tree, md5-identical to the brief's strictcmp.bin):
content moved 119 = 112 ONLY_SWEEP (the fresh cases of both passes) and 7
rows, all predicted, plus two RAW_STRICT_EQUAL noise rows:

| row | scan | reading against golden |
|---|---|---|
| probe r11u176repro PQ/q11_two_modules | STRICT_NOTEQUAL line (control) | converts (gate CONVERSION) |
| probe v11u176repro PQ/q06_qual_and_import_other_mod | STRICT_NOTEQUAL line | converts (gate CONVERSION) |
| probe v11u193repro PM/pm01_two_writers | STRICT_NOTEQUAL line | toward: line(14) to line(6), keys beyond 12 to 11, missing 78 to 73 |
| uhdm2rtlil ibex_top default / testflags | STRICT_NOTEQUAL file | toward: order-free dump distance 59811/2011 to 59577/1922 (golden-only/ours-only, rows run from their own directory); uhdm-cmp still the whole module_inst |
| uhdm2rtlil ibex_top_tracing default / testflags | NOT_EQUAL stage1 | toward: 73884/2700 to 73632/2593; first divergence now ibex_core.sv 42:67 (the RndCnstLfsrPerm BIN constant, cause 5) |
| probe r11u123canon arms/t07_nested_struct_dag16 | RAW_STRICT_EQUAL | noise: base.bin and the verified binary write identical bytes in both modes |
| svtests generated/tnoc | RAW_STRICT_EQUAL | noise: base.bin and the verified binary write identical bytes on the row's own command line (no law of the pass traced there) |

No equal row moved. The uhdm2rtlil rows whose bytes moved while their
verdict stayed not equal (where a downstream verdict could move): ibex_top
and ibex_top_tracing, both modes.

## Landing check (master, land-change 1a)

The verified patch was written on the head before pass 759 and is
landed on the head after it: a three-way apply without a conflict;
the change of each of the three sources equals the verifier's tree
line for line. On the landing binary, against the control binary of
the head, both modes, every run of our binary exits 0 and no
Surelog log of a cell holds an error:

- The 112 equal cases of this pass (implementer's 66, verifier's
  46): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master. `landing/z01` (wide package
  parameters as defaults of typed module parameters, read whole and
  inside operations, two instances, an override passed down a
  wrapper, dimension bounds through constant conditionals): the
  cell that broke § wideImpDefaultKeepsPkgTs761 before the
  verifier's fix; it stays not equal and moves nearer golden in
  both modes (order-free distance 1335 to 1277 dump lines; the
  plain diff of the dumps is 16 lines longer, from line order
  alone), with no key above golden's and the control's count and no
  golden object lost. `landing/z02` (a package struct typedef
  written by subroutine formals of three modules whose file order
  is not their name order): converts in both modes.
- 39 further held-out cells of passes 745 to 759 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate with pass 760 on the binary that holds both passes,
exit 0, `regressions=0` on all five stages. Of this pass: no suite
row changes its verdict; two open probe cases convert (r11u176repro
PQ q11_two_modules, v11u176repro PQ q06_qual_and_import_other_mod),
one changes within its status (v11u193repro PM pm01_two_writers: 14
line differences to 6), all three as the verifier's gate read them;
the 112 new probe cases read EQUAL. Content scan against the control
sweep of the head: ibex_top and ibex_top_tracing of the uhdm2rtlil
suite in both modes (not equal before and after, nearer golden by
the verifier's reading), the three probe cases and the new cases.
No equal row moves by this pass.
