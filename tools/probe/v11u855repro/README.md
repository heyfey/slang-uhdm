# Pass 855 (verifier): the literal at a target, one function

Verdict: **ACCEPT** (a merge with no byte moved; no law, no fix, no case
under tests/probe). Base: the pushed head e40c4857f5 (passes 846, 843, 851,
task 853 and pass 850 as landed, with 850's verifier fixes). Direction
everywhere: LHS, `-`, golden = Surelog v2.3; RHS, `+` = ours.

The implementer's patch was moved onto this base by `git apply -3` without a
marker. Its src/ and include/ hunks are the implementer's patch line for line
(only the line offsets moved: the 1476 lines of the two diffs are equal once
the `@@` lines are dropped). Pass 850's verifier changed one hunk of
src/ModuleEmit.cpp (`clsKeepArgParent850v`, in the generate scope's `assign`,
before the GenCa call): it parents the literal ACTUALS of a kept class call,
a func_call Rhs; no clause of `litAtTarget` reads a func_call, so no
literal-at-target clause stands both at the call site and in the function, or
in neither. Its other fixes are in src/ExprEmit.cpp and src/UhdmExporter.cpp,
outside every moved site.

## 1. Byte identity (rebased.bin = verified.bin against pristine.bin, the base's build)

| measure | compared | differ |
|---|---|---|
| (a1) probe stage: the gate's probe stage (verified.bin) against a probe-stage sweep of pristine.bin, work directories of one length: every database and `.rc` file, and probe.csv | 74678 files (74665 databases, 13 `.rc`) | 0; probe.csv byte-identical; the seven pass-730 cases equal at one path |
| (a2) `scripts/evidence_census.py --md5 --list`, every tools/probe cell, both views (database md5, stderr md5, status), work directories of one length | 67090 runs per binary | 0 (65790 exit 0, 1062 exit 3, 234 exit 4, 4 exit 5, the same in both) |
| (a3) the suites: every database the gate kept against the control sweep's (control/base850, the base's sources), by md5 | surelog 7623, uhdm2rtlil 4989, sv-tests 8 | 0 of 12612 surelog and uhdm2rtlil databases (byte-identical although the control ran at another path); the 8 sv-tests databases (six hdlconvertor rows, rggen, tnoc) differ in bytes in every run (pristine.bin re-run at the gate's path length on the six hdlconvertor rows gives a third set of bytes each time, STRICT_EQUAL to the gate's) |
| (a3) the content scan of the gate against control/base850 | see section 7 | |
| (b) every moved law's switch and the default, the law's own cells, both views, trace on | 16796 run pairs (33592 runs) | 0 databases, 0 exit statuses, 0 traces |
| grid of section 4 (280 cells, both views) | 560 cell pairs | 0 |
| implementer's D1-D5 (10 cells, both views) | 20 | 0 |

(b) in detail: for every switch of the implementer's table (29 settings) and
the default, on the cells of the law's pass (`tests/probe` and `tools/probe`,
r and v directories; for 191 also the 183 and 191 directories of r10 and
r11), pristine.bin and rebased.bin were run back to back at output paths of
the same length with the pass's trace on (`R11U<pass>_TRACE`; pass 191's file
trace). Database md5, exit status and the trace lines (in order) are equal on
every pair. Each switch still moves bytes against the default on its own
cells (liveness, runs moved): 843 LITADJ 136, SIGNEXT 50, R11U843_OFF 226,
R11V843_OFF 104; 414 VARINITMASK 42, OFF 386; 529 UNSZLHSW 52, UNSZVALID 10,
U_OFF 140, V_OFF 16; 533 UNSZBINXZ 134, OFF 532; 585 NDAREAL 66, NDATIMELIT
66, OFF 285; 592 NDAMASK 34, NDAWIDTH 36, NDABASED 2, U_OFF 114, V_OFF 56;
424 TPVARINIT 22, OFF 302; 835 ADJUSTTARGET 92, INITREAD 14, INVALID 12,
U_OFF 248, V_OFF 46; 191 UNSIZEDPKG 46, OFF 134. The default runs printed
5240 trace lines (843 630, 414 562, 529 270, 533 1772, 585 364, 592 250, 424
768, 835 370, 191 254), the same lines in the same order for both binaries.
Driver: the scratch script `swtr.py` (its table of switches is the
implementer's).

## 2. Is the rule written once?

No. `litAtTarget` is ONE function with nine `LitSite` values in seven arms,
and the arms hold the old texts. It is a move of text into one place with one
real merge: ModuleCa and GenCa share one arm (one text of the 843 clause where
there were two). The two 191 halves share their target-width computation. All
the other clauses are still one copy per arm.

Clause by site, as the function reads now (`1` = the clause text is in that
arm; `f` = the same decision is in the arm in another form, with other
output; `-` = it does not apply there):

| clause | ModuleCa | GenCa | GenCaString | ModuleNda | GenNda | VarInit | ParamFold/Clone | VarRead |
|---|---|---|---|---|---|---|---|---|
| 843 sized/string literal at the bound target (`sizedLitRhs843` + `litAdjustAtTarget843`) | 1 (shared) | 1 (shared) | f (string only, size := Lhs width) | 1 (cell constant, + string parameter) | 1 (a copy of ModuleNda's text) | f (string at an integral variable) | - | - |
| bare decimal (size 64) := target width | - | - | - | 1 (+ 592 parameter read) | f (no 592, no 414) | f (+ 424 default type) | - | - |
| 414 UINT mask | - | - | - | 1 | - (gap D1) | 1 (a second copy) | - | - |
| 585 real keeps 64 / time decompile (calls) | - | - | - | 1 | 1 (a second call) | - | - | - |
| unbased unsized `'0` `'1` | - | - | - | 1 (from the literal: `'0` BIN) | f (from slang's value: UINT, gap D2) | - | - | - |
| 529 unsized based at the net width, 533 mask cell | - | - | - | 1 (top view) | f (the size -1 arm folds to UINT, gap D3) | - | - | - |
| signed re-encode (INT:<value>) + hexOct843 + 843v | - | - | - | 1 (net width, widening quirk) | - (gap D4) | f (own width, no hexOct843: gap D5) | - | - |
| 835 based literal at the variable's typespec + 835v | - | - | - | - | - | 1 | - | f (read half) |
| 191 constant at the Lhs width | - | - | - | - | - | - | 1 (two halves, one width) | - |

Count of clause texts (one decision written in one place counts one):
before 19 (S1 1, S2 1, S3 1, S4 6, S5 4, S6 4, S8 2); after 18 (the S1/S2
merge). Still written twice or more: the 843 cell adjust with
`strParam843` (ModuleNda and GenNda, the same text twice); the 585 calls
(twice); the bare-decimal sizing (three forms); the 414 mask (two copies);
the unbased-unsized rule (two forms that disagree, D2); the signed re-encode
(two forms, D4 D5); the string sizing (three forms: GenCaString, VarInit,
`sizedLitRhs843`); the `snap855` lambda (instrumentation, twice). The
implementer's report says the same in its own words ("each site's arms in the
order they ran"): the claim "one function" holds, the claim "written once"
does not, and the next pass is what makes it so.

### 2.1 The three models (`litAdjustAtTarget843`, `slAdjustBinConst`, `srlgAdjustSize`)

Measured on the grid (section 4): the same sized literal at the same target
type through a module `assign` (843 in the definition view, the instance
view's share S7 through `slAdjustBinConst`), a net declaration (843) and a
variable initializer (835 through `srlgAdjustSize`); 17 sized literal forms x
4 targets x 2 views, 137 rows (`models.txt`). The three agree on 102 rows and
with golden there. Where they disagree:

| literal at target | golden (all three sites) | ca (843 + S7) | nda (843) | var (srlgAdjustSize) |
|---|---|---|---|---|
| `4'b1x0z` at 8/40 bits (BIN with x/z, narrower) | widened `8'b00001x0z` at the target size (the instance view; the definition keeps 4) | = golden | keeps `4'b1x0z` size 4 (843 abstains on x/z) | = golden (but keeps 4 at the packed struct target t6) |
| `4'sh5` (signed positive HEX, narrower) | HEX:5 at the target size | = golden | = golden | keeps size 4 (835 abstains on `'s`) |
| `4'shA` (signed negative HEX, narrower) | HEX:A at the target size | keeps size 4 | INT:-6 size 4 (843v) | INT:-6 size 4 |
| `2'sb10`, `8'sb11110000` at an UNSIGNED target | INT:191 / INT:240 at the target size (the widening quirk) | = golden (instance) | = golden | INT:-2 size 2 / INT:-16 (own width) |
| the same at a SIGNED target (`logic signed [7:0]`) | INT:191 / INT:240 (the quirk, not the sign extension) | INT:-2 / INT:-16 | INT:-2 / INT:-16 (the `isSigned` arm) | = golden for `2'sb10` at the variable (own width -2) |

So the models are not three copies of one function as they stand: 843's
x/z abstention is narrower than golden where `slAdjustBinConst` and
`srlgAdjustSize` follow golden; `srlgAdjustSize`'s signed abstention and own
width are narrower than golden at the variable; and the signed-target arm of
the net declaration (`dt->getType().isSigned()`) sign-extends where golden
keeps the widening quirk at every target. Golden writes the same constant
at all three sites on every row of this table but one: a signed negative
BIN literal at a SIGNED variable keeps its own value and width (INT:-2 size
2, INT:-16) where the net and the `assign` take the widening quirk; that row
is golden's one boundary between the variable and the other two (it is the
SignedBinConst measurement the VarInit comment records). The merge of the
models starts from this table.

## 3. The disagreements between sites (the next pass's brief)

The implementer's five, confirmed in both views (pristine.bin and
rebased.bin the same bytes; module-body side STRICT_EQUAL in both views; the
other side differs from golden only at the constant):

| row | cell pair | golden | module side | other side | reading |
|---|---|---|---|---|---|
| D1 | r11u855repro cases/D1/m, D1/g `wire [1:0] w = 5` | UINT:1 | UINT:1 | GenNda UINT:5 | gap at GenNda |
| D2 | D2/m, D2/g `wire [3:0] w = '0` | BIN:0 `'0` | = | GenNda UINT:0 | gap at GenNda |
| D3 | D3/m, D3/g `wire [39:0] w = 'h5` | HEX:5 size 40 | = | GenNda UINT:5 | gap at GenNda |
| D4 | D4/m, D4/g `wire [7:0] w = 2'sb10` | INT:191 size 8 | = | GenNda BIN:10 size 2 | gap at GenNda |
| D5 | D5/n, D5/v `4'shA` at a signed 4-bit target | HEX:A | net = | VarInit INT:-6 | gap at VarInit |

The grid extends them. `grid.py` writes 35 literal forms (bare decimal narrow
and wide, a negated decimal, sized HEX/BIN/OCT/DEC narrower, equal and wider,
unsized `'h 'b 'o 'd` and a 33-bit one, signed positive and negative HEX and
BIN, x/z in HEX, BIN and unsized BIN, `'0 '1 'x 'z`, a real, a time literal, a
string, `'b1z`) x 8 sites (Mnda module net declaration, Mvar module variable
initializer, Mca module `assign`, Gnda / Gvar / Gcai / Gcao the same in
`if (1) begin : g` with the target declared in the block or in the module
body, Fnda a net declaration in a three-iteration generate-for) x the
targets every site admits (logic [7:0], logic signed [7:0], bit [7:0], int,
integer, a packed struct of 8 bits, real, string, logic [39:0]): 280 cells
(cases/G), both views; every cell slang-clean, Surelog without `ERR:` or
`SNT:`, no SURELOG_FAIL. `sites.py` reads the constant at each target (by
line and column) from the three dumps. The full pair table is
`sites_pairs.txt` (every pair of sites with the same literal and target type
where our two sites or golden's two differ; the rows where both of ours equal
golden are left out). In summary:

| pair of arms | where ours differ and golden does not (gap; the side golden agrees with) | where golden differs and ours do not (a boundary we miss) |
|---|---|---|
| GenNda (Gnda, and Fnda alike) vs ModuleNda | 84 rows, ModuleNda right: D1 family (`300` at 8 bits UINT:300 for UINT:44), D3 family (`'hA5` `'b101` `'o17` `'sb1010` `'h123456789` folded to UINT, at a signed target `UINT:0` with decompile `-91`), `'d5` (golden DEC:5 size -1, GenNda UINT:5), D4 family (`2'sb10`, `8'sb11110000`), D2 (`'0`), `'1` at a signed net (GenNda `UINT:0` decompile `-1`), `'b1z` (golden the 533 UINT ones cell; GenNda keeps `'b1z` size -1). 4 rows GenNda right (the packed struct net: ModuleNda leaves a 64-bit time literal and a 16-bit string in the definition view). 12 rows neither (`4'shA`: golden HEX:A at the target size; ModuleNda INT:-6 size 4, GenNda HEX:A size 4; `2'sb10`/`8'sb11110000` at a signed net: ModuleNda INT:-2/-16) | none |
| VarInit (Mvar) vs ModuleNda | 39 rows, ModuleNda right: `'b101` `'sb1010` (unsized based: VarInit keeps size -1), `2'sb10` `8'sb11110000` (own width), `4'sh5` (VarInit size 4), `10ns` (no constant at the target), `'b1z`; 6 rows VarInit right (`4'b1x0z`: ModuleNda keeps size 4) | 2 rows (`8'sb11110000` at a signed target: golden INT:240, the widening quirk, at the net and INT:-16 at the variable; ours INT:-16 at both, the net side wrong; `2'sb10` the same way with ours different at both sides) |
| GenCa (Gcao) vs ModuleCa | 36 net rows and 78 variable rows, ModuleCa right: the instance view's resize that S7 does at the module (`2'sb10` `8'sb11110000` widening quirk, `4'b1x0z` widened, `10ns` at the target width, `'b1z` ones cell, unsized based literals at the target width) is missing in the generate scope's elaborated cell | 8 net rows, 26 variable rows (golden's generate scope keeps a second, definition-view object of size -1 beside the resized one; ours one object) |
| GenCa target in the block (Gcai) vs GenCa target in the module (Gcao) | 4+4 rows (real targets) | 173 variable rows, 84 net rows: golden resizes only at a module-body target (843's measured boundary A17/A18), and ours keeps the literal at both in the cases the 843 clause does not reach (unsized, x/z, signed, time) |
| ModuleCa vs ModuleNda | 2 rows ModuleCa right (string at the struct net), 8 neither (`4'shA`) | 2 rows |
| generate variable (Gvar, not a `litAtTarget` site) vs VarInit | 30 rows, VarInit right: a `real` variable in a generate block has no constant at its initializer in ours | 54 rows |

Every gap row above has the module-body side equal to golden, except the
named `4'shA` and signed-target rows, where neither side is golden's (the
models' table, 2.1). No row is a boundary golden draws between a module
body's arm and a generate scope's arm for a net declaration: golden writes
the same constant at Mnda, Gnda and Fnda on every literal and target of the
grid (100 of 100 rows where any of ours differ). So D1 to D4 and the grid's
GenNda rows close by making GenNda's arm the ModuleNda arm (the 529 top-view
guard and the 843 cell test are its only differences), D5 and the VarInit
rows by the ModuleNda arm's 529, hexOct843 and widening-quirk clauses at the
variable, keeping the own-width signed re-encode only where golden keeps it
(`2'sb10` at a signed variable). Nothing is fixed in this pass.

## 4. The instance view's share (S7) against the definition view

From the same grid, the module `assign` cells, definition view (litAtTarget
ModuleCa) against instance view (S7) of the same constant (`s7_share.txt`):
840 rows; 204 where both ours and golden write a different constant in the
two views and ours equal golden in both; 567 the same in both views and
right. The rows where the instance view is wrong (33):

| literal at target | golden instance view | ours instance view |
|---|---|---|
| `2'sb10`, `8'sb11110000` at a signed net, at `integer` | INT:191 / INT:3221225471 (widening quirk at the target) | INT:-2 / INT:-16 at the literal's width |
| `'1` at a signed target (net, logic signed, int, integer) | UINT all ones at the target (255, 4294967295) | `UINT:0` with decompile `-1` (an encoding golden never writes) |
| `'1` at a `real` variable | UINT:18446744073709551615 size 64 | the definition's `'1` (BIN:1 size -1) |
| `1.5` at any target (default view) | REAL:1.500000 at the instance's cell | no constant at the target's location |
| `10ns` at a `real` variable | decompile `10` | no decompile |

These are base gaps of S7, not of the move; the reason the implementer kept
S7 out (the encoding is decided together with which object the cell holds)
stands: every row above also differs in whether the instance cell holds the
definition's object or a fresh one.

## 5. The four sites that did not move

- S7 (the instance view's share): sound. Section 4: the encoding there is
  tied to object identity (shared, fresh clone, clone of the definition's).
- S9 (`genCaCastFoldAdjustSize106`): sound. A cast's folded value with a
  design-final consumer; the literal is not at the target.
- S10 (`varInitOpCastKept404`, `varInitConcatOperandAdjustSize`) and S11
  (`fillLeafReadResizes729v`): sound as "not the literal at the target", but
  they write adjustSize's arms (BIN low digits, UINT mask, else the width) a
  third, fourth and fifth time: they belong to the models' merge (2.1), not
  to this function.

## 6. The path-length dependence of the pass 730 cases (item (e), the base's)

Reproduced on tests/probe/r11u730repro/cases/C/c01 (`localparam s_t D = '{
U: '{PARALLEL, DISABLED, ...} }` in a package, `assign o = D` in an
importing module): at `-o` paths of 62 to 95 characters both binaries write
f801bbcb..., at 96 to 102 characters 181fea9f... (rebased.bin; pristine.bin
alike). The 6 bytes that move: three ref_typespecs (indexes 16, 17, 21)
point at three packed_array_typespec copies of `f_t` (indexes 3, 5, 7) in
another pairing, and the copies' vpiParent the other way round (capnp decode
of the two databases: only `factoryPackedarraytypespec` and
`factoryReftypespec` differ). The three copies are equal in content, so
uhdm-dump is the same, `uhdm-cmp` reads the two equal (exit 0) and the
strict comparator reads STRICT_EQUAL 502 objects, with `--parent 1` too: no
comparator can read them unequal.

Cause: `structCopyEnumArrMemberDeep730` (src/UhdmExporter.cpp, a law
of pass 730) collects the struct copies to deep-copy by
`for (auto& kv : s.AllObjects())`, and `Serializer::AllObjects()` is an
IdMap sorted by object ADDRESS (UHDM Serializer.h, `IdMap::sort`). The deep
copies are minted in that order, so which reference gets the copy with the
lower index depends on where the heap put the struct copies, and the `-o`
string (allocated before the export) shifts the heap at a size-class
boundary. Shown: with `R11U730_STRUCTCOPYDEEP_OFF=1` both lengths write
be4f244c...; with the law on they differ. Every law trace of the run is the
same at both lengths (all passes' traces on). The repair for a later pass
(it moves bytes): walk the struct typespecs in creation order
(`Serializer::ForEachObject(uhdmstruct_typespec, ...)`) or sort `todo` by
`UhdmId()`. The same pattern (`s.AllObjects()` iterated, objects minted in
the loop) stands at many other sites (129 calls of `s.AllObjects()` in src/);
only the 730 one was measured to move bytes.

## 7. Gate, census and scan

The gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`,
verified.bin = rebased.bin, md5 db821fb7f3fe...) exit 0:

    probe      regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

No SLANG_CRASH row (Earlgrey_f49474bc ran and wrote its database). Probe
stage EQUAL=72323 NOT_EQUAL=325 SLANG_FAIL=3 STRICT_NOTEQUAL=2017 (74668),
the same as pristine.bin's own probe sweep. Stage one's census: runs=67090
deaths=4 exit5=4 exit4=234, the two known cells of
results/known_deaths.txt in both views (r11u853repro TU/tu03_packed_fn,
v11u511repro slfail/CQ/cq04_param: exit 5, `std::get: wrong index for
variant`, in slang), the same four with pristine.bin; this pass's 280 new
cells are in it and none dies. No uhdm2rtlil row's database moved (0 of 4989
differ from the control), so no downstream verdict can move.

The content scan (`scripts/content_scan.sh`, the strict comparator built
against UHDM v2.3, against control/base850): 74673 pairs with different
bytes (the probe databases embed the case path of another work directory),
74671 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (tests/probe r11u123canon
t07_nested_struct_dag16 and sv-tests tnoc, the two named in every scan),
**content moved: 0**. No open row moved.

Prediction, written before the gate: this pass moves no row; the committed
baselines are the pushed head's and control/base850 is that head's landing
sweep, so every stage reads `regressions=0 conversions=0 changes=0
only-fresh=0`; no SLANG_CRASH; the content scan lists no row whose content
moved (the t07 probe case and the eight sv-tests rows that read
RAW_STRICT_EQUAL or PATH_ONLY in every scan excepted); the census lists the
two known cells (four runs) and no other death.

## 8. Files

- `grid.py`, `sites.py`: the grid and its reader (no machine path; the
  directories are arguments).
- `cases/G/<literal>_<site>/dut.sv`: the 280 cells.
- `sites_pairs.txt`: the pair table of section 3; `models.txt`: section
  2.1; `s7_share.txt`: section 4.
- The implementer's directory `tools/probe/r11u855repro` unchanged.

## Landing check (master, land-change 1a)

The verified patch applied on the head without a conflict: the two
sources and the pass's two directories are the verifier's, byte for
byte. The head differs from the verifier's base in harness files and
documents only (the options every harness gives slang), so the base's
and the landing tree's exporter sources are the ones the verifier
compared. The landing binary is the tree's build.

This pass claims that nothing moves, so its landing check is the
gate itself, read against the sweep of the head: every database the
gate keeps, the probe cases' equal ones too, and the census of deaths
over every source under `tools/probe` in both views and every case
under `tests/probe` in the elaborated view.

### The landing gate

Full gate on the landing binary, exit 0:

    probe      regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    evidence cells: runs=141758 deaths=4 exit5=4 exit4=242
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream regressions=0
    svtests    regressions=0 conversions=1 changes=0

The four deaths are the two listed cells of pinned slang in both views.
The one conversion of the sv-tests stage is not this pass's: the same
gate carried a correction of that stage's harness (a database written
with exit status 4 is compared), which has its own commit. No row is
recorded as a crash.

Content scan against the sweep of the head: content moved on 0 pairs.
27 pairs differ in a path their database names and in nothing else (the
sv-tests rows whose databases hold the work directory).
