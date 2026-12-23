# v11u799repro: verifier of passes 798 and 799 together (compilation-unit concatenations, a reader's typespec clone, a named range bound)

This directory verifies BOTH passes, 798 (`tools/probe/r11u798repro`) and 799
(`tools/probe/r11u799repro`), as one: they are the two halves of the open
Surelog-suite row `FileLocalParam`. One verifier, one patch, one gate.

Verdict per law:

| law | verdict |
|---|---|
| § unitCatFold798 (`R11U798_UNITCATFOLD_OFF`) | ACCEPT-WITH-FIX: a range bound that is an expression (`[A-1:0]`) wrote an operation, a ref_obj and a constant under the range that neither golden nor the base has (fix § unitExprBoundAbstains799v); `signed` with no range wrote size 8, golden 32 (fix § unitCatSignedOnlySize799v) |
| § unitCatGenValued798 (`R11U798_CATGENVALUED_OFF`) | ACCEPT: no generate branch that golden does not elaborate (one empty-block residue, K/k09, the base's own rule, below) |
| § unitCatRhsOperation798 (`R11U798_CATRHSOP_OFF`) | ACCEPT |
| § unitParamReadTsClone799 (`R11U799_UNITREADTS_OFF`) | ACCEPT-WITH-FIX: under `--single-unit` (the gate's probe view and the row's) § unitParamRefRhsTs552's late stamp re-bound the reader's constant to the unit parameter's own typespec and the clone group was collected: FileLocalParam's last strict field and the implementer's u14 (fix § unitReadCloneOverStamp799v); an explicit cast `17'(MAP)` was stripped like an implicit conversion and took a clone golden does not write (fix § unitReadCastAbstains799v); an expression bound wrote the clone's range objects above golden (fix § unitExprBoundAbstains799v) |
| § unitBoundNameFold799 (`R11U799_UNITBOUNDFOLD_OFF`) | ACCEPT-WITH-FIX: a bound name whose referent's own range is an expression (c23) wrote `ref_obj B` under the range above golden and the base (fix § unitExprBoundAbstains799v) |
| § unitCatOverrideCopies799v (`R11V799_OVUNITCAT_OFF`) | new (verifier): an override actual naming a folded unit concatenation (G/g08) |

Base: HEAD 2386ab7e95 (land796.bin, md5 11714d09cc4b). The passes as delivered:
rebased.bin (md5 62e1aed36f88). Verified binary: the tree's build, md5
a39c321a16e9. Equality is judged with the garbage collection on (the default).

Direction in every diff: `<`, LHS = golden (Surelog v1.96); `>`, RHS = ours.

## Measure

The gate's probe view is `dut.sv --single-unit --nobuiltin` (parse) and the same
with `--elabuhdm`, against Surelog `-parse -nobuiltin -nocache -sv` (-elabuhdm).
The implementers ran their cells WITHOUT `--single-unit` (the cell runner's
default), where our default `fileUnit552` semantics hold; the bug of item 1 shows
only under `--single-unit`. Every cell here runs in both views with
`--single-unit`. Cells are judged by keys (kind, name, parent kind, span) with
idlist195 / idnew.py: ABOVE = a key whose patched count exceeds both golden's
and the base's; per cell the missing / surplus counts against golden
(kdist.py). Keys with the instance: tsobj and objmeasure.py of pass 791's
verifier.

## Item 1: FileLocalParam's last field

Cause: in the `--single-unit` view § unitParamRefRhsTs552 (Surelog v1.88
behaviour) stamps the reader's constant ref_typespec with the unit parameter's
OWN typespec. Its drain runs late in exportDesign, after the 799 rebind
(after `drainShareDefParamTs`), so D's constant pointed at MAP's own typespec
(its bound reference named `MAP`), and the clone group, unreachable, was
collected. Golden v1.96 binds D's constant to the clone. Not a property of the
row: the implementer's u14 (the row with a literal and no generate block) reads
STRICT_NOTEQUAL in the gate's view on the implementer's own binary; its
"EQUAL" was read without `--single-unit`.

Fix § unitReadCloneOverStamp799v (`R11V799_CLONEOVERSTAMP_OFF`): the 799
records survive the first rebind and are applied once more after 552's drain.
Pair: `tests/probe/r11u799repro/cases/U/u14_with_bound` (a bound naming a unit
parameter: the clone differs from the own typespec) against `U/u01_unit_typed`
(a literal bound: the stamp is invisible).

`row.sh` (FileLocalParam against the cached goldens), verified binary:

| flag set | rc | uhdm-cmp | strict |
|---|---|---|---|
| default (`dut.sv --single-unit`) | 0 | 0 | 0 |
| testflags (`--synth --elabuhdm dut.sv --single-unit --nobuiltin`) | 0 | 0 | 0 |

The remaining dump lines (128 / 30) are the order of the unreferenced builtin
typespec tail (not compared). rebased.bin: strict 1 in both (the field above).

## Item 2: the merge

The 59 own cases (28 of 798, 31 of 799) and both implementers' residue cells,
109 cells, both views, 218 runs:

| binary | tests/probe cases STRICT_EQUAL | notes |
|---|---|---|
| rebased.bin | 58 of 59 + u14 STRICT_NOTEQUAL | both views |
| verified | 59 of 59 | both views |

On the verified binary: 0 ABOVE and 0 LOST in every cell; a0_row and b09 hold
45 keys = golden's 45 (the surplus `ref_obj` under a range is gone); no crash,
every database written. The implementers' evidence cells a0_row, a2_concat,
b03, b04, b09, b12, b13 and c1_rangeref of 798 are now STRICT_EQUAL in both
views (they stay under tools/probe, the implementer's).

Switch-off identity, verified binary, all 201 cells of the three directories
(both views, 402 runs):

| switches | reference | same / runs |
|---|---|---|
| `R11U798_OFF=1 R11U799_OFF=1 R11V799_OFF=1` | land796.bin | 402 / 402 |
| `R11V799_OFF=1` | rebased.bin | 402 / 402 |
| `R11V799_CLONEOVERSTAMP_OFF=1` | verified | 268 / 402 (the 67 clone cells move) |
| `R11V799_READCAST_OFF=1` | verified | 400 / 402 (c06) |
| `R11V799_EXPRBOUND_OFF=1` | verified | 394 / 402 (c14, c23, f19, fr19) |
| `R11V799_SIGNEDSIZE_OFF=1` | verified | 396 / 402 (f22, f25, fr22) |
| `R11V799_OVUNITCAT_OFF=1` | verified | 388 / 402 (g08, g15, g16, g18, g20, g21, g22) |

Each implementer switch alone (measured on the first fixed binary, whose bytes
equal the verified binary's on the 218 implementer runs): UNITCATFOLD 64,
CATGENVALUED 18, CATRHSOP 30, UNITREADTS 52, UNITBOUNDFOLD 32 runs differ; each
only on cells its law traces.

Passes 794, 795, 796 and their verifiers: every cell keeps the base's bytes
(both views).

## Items 3 to 6: the attack grid

Held-out grid `cases/{C,F,FR,G,K,E}` (generator in the verifier's scratch; c23,
c24 and the G override cells by hand). Axes:

- declared type: range, `logic [..]`, `bit`, `reg`, `int`, `integer`, `byte`,
  `shortint`, `longint`, `signed`, `signed [..]`, a typedef, none; localparam and
  parameter; file scope, package (f23), module (f24);
- initializer: sized literals, one unsized decimal, parameters (f05), a mix
  (f06), nested (f03), a replication, a replication of a concatenation (f04),
  x/z digits (f01), a string (f02), wider and narrower than the declaration
  (f12 to f14);
- range bound: literal, a name (f20), an expression (f19), two dims (f18), a
  name whose own range is an expression (c23), a bit-select dim (c24);
- reader: module parameter, localparam, two modules (c01), two instances
  (c02), in a generate-for / -if (c03, c04), parenthesised (c05), cast (c06),
  `MAP + 1` (c07), a select (c08), a net or port dimension (c12, c13), an
  interface (c18), names not MAP / D (c19), declaration order (c20);
- generate: if with and without else, else taken, case, nested, for bound,
  never-valued parameters beside the concatenation (g10, g11), an override
  (g08, g14 to g22);
- together (K): the row with two readers, a second module, bound names over a
  typed concatenation, a reader deciding an if AND a for, `parameter`, the else
  arm, the instance outside the generate block, untyped, replication.

What every cell shares and the cell that flips it: one file (532's cross-file
cells, run whole: unchanged); `--single-unit` (the neighbours were also read
without it); a module named `top` (c19).

Classification (verified binary, both views):

| cells | base | verified | meaning |
|---|---|---|---|
| 65 now under tests/probe/v11u799repro | not equal | STRICT_EQUAL | the laws work |
| 27 residues under cases/ | not equal | not equal, keys missing ≤ base, surplus ≤ base | residue |
| K/k09 | not equal | not equal, surplus 0 → 2 | residue of the base's empty-block rule (below) |
| right → wrong | | | none left after the fixes |

Breaks found and fixed (each a right-to-wrong or above-golden cell on the first
merged binary):

| cell | what was above golden | fix | pair |
|---|---|---|---|
| C/c06 `parameter D = 17'(MAP)` | 7 keys: the clone group | § unitReadCastAbstains799v (`R11V799_READCAST_OFF`) | c05_paren / c06_cast |
| F/f19, FR/fr19, C/c14, y01, y03 | operation, ref_obj, constant under the range | § unitExprBoundAbstains799v (`R11V799_EXPRBOUND_OFF`) | F/f20_name_bound / F/f19_expr_bound |
| C/c23 | `ref_obj B` under the range | the same | C/c22 / C/c23 |
| F/f22 `localparam signed P = {..}` | size 8 (golden 32) | § unitCatSignedOnlySize799v (`R11V799_SIGNEDSIZE_OFF`) | F/f22 / F/f10 (`signed [7:0]`) |
| G/g08 `mid #(.D(MAP))` | BIN 17 digits (golden: MAP's 32 digits, `17'b` decompile) | § unitCatOverrideCopies799v (`R11V799_OVUNITCAT_OFF`) | G/g08 / G/g09 (default reader) ; G/g20 (narrower logic formal: leading digits dropped) / G/g18 (wider: verbatim); g21 `int`, g22 `bit [7:0]`: verbatim |

Coverage: of the 92 grid cells, 65 read EQUAL on the verified binary; the 27
residues are below (the 3 E cells are evidence of the empty-block rule).

§ unitCatGenValued798 against § genIfUnitMisevalFalse and
§ elabUnitMisevalNoFold: their grids (passes 532, 552, 671) run whole, byte
for byte with the base. g10_never_valued / g11_mixed_never (a parameter never
valued for another reason) keep the old rule. The else-arm cells (798's
g04 / g10 / g11; mine g05_else_taken, k08) are unchanged from the base or
EQUAL. No generate branch golden does not elaborate is elaborated.

K/k09 (`if (D == 17'd16) begin end` with D = MAP): golden takes the branch and
writes NO gen_scope for the empty block; ours writes `gen_scope_array genblk1`
and its `gen_scope`. The base does the same wherever it takes such a branch:
`cases/E/e1_empty_modparam` (D = 16, a module parameter) and
`E/e2_empty_lit` (a unit `[16:0]` literal) on the base and the verified binary
alike; `E/e3_nonempty_unit` (a wire inside) has the block in golden. The pass
only makes the branch taken; the empty-block rule is older. Named residue.

## Residues (ranked by missing keys, verified binary)

| cell | missing / surplus (base → verified) | first difference |
|---|---|---|
| G/g11_mixed_never | 25/1 → 3/1 | never valued: operation kept by golden at 8:17 |
| C/c23_bound_name_of_exprbound | 18/4 → 18/4 | expression bound: golden folds an untyped constant (abstains) |
| FR/fr19_expr_bound, F/f19 | 13/0, 7/0 unchanged | same |
| F/f23_pkg | 12/0 unchanged | package (pkgPackedConcatFolds496) |
| FR/fr05_params, F/f05, F/f06 | 23/0 → 10/0, 17 → 10, 12 → 5 | a concatenation of parameters: golden's range typespec |
| F/f09, FR/fr09 typedef; f07 shortint, f08 longint, f17 / fr17 byte | unchanged | abstentions of 798 |
| F/f01 x/z digits, F/f02 string | unchanged | abstention (no integer value) |
| C/c14_bound_expr | 7/3 unchanged | expression bound (abstains) |
| G/g10_never_valued | 17/1 → 3/1 | never valued |
| G/g19_override_untyped_src | 7/1 → 5/1 | untyped unit concatenation in an override: golden folds BIN 4'b0001, ours the base's ref_obj |
| G/g03, G/g06, FR/fr21, K/k05 | → 1/1 or 3/1 | untyped reader: golden constant, ours `ref_obj` (798 keeps the operation) |
| G/g14_repl, K/k06 | 29/1, 22/1 → 0/0 | value field: golden BIN `8'b...` for a replication read, ours UINT |
| G/g16_override_two_levels | 16/2 → 0/0 | value field: a second-level override `.E(D)` keeps 17 digits; golden copies MAP's 32 again |
| K/k09 | 17/0 → 0/2 | empty generate block (above) |

## Item 7: neighbours and rows

Probe: 1988 cells (the directories of passes 496, 532, 677, 794, 795, 796 and
their verifiers whole, and every tests/ or tools/probe case with a parameter
declared outside any module, package, interface or class, found by
fileparam.py), both views, base vs patched bytes: 1862 pairs SAME; 41 cells
are slang rc 3 on both sides (no database: 532 TA/TI, d13, b43, q08, b09);
the moved cells read against golden: 0 ABOVE, 0 LOST. Moves toward golden:
`tests/probe/v11u552repro/cases/C/c_paren` STRICT_NOTEQUAL → STRICT_EQUAL
(a gate conversion); evidence cells atk_b09_unit, g1_a18_unit,
c_concat_lpint / lpun / pun CMP_FAIL → STRICT_EQUAL; XU y01 / y02 gain
golden's clone group. Other tests/probe cells of 552, 671 and v552 move bytes
and stay STRICT_EQUAL. These readings were made on the binary before the last
two fixes (SIGNEDSIZE, OVUNITCAT); the verified binary has that binary's bytes
on all 1988 cells (both views).

Rows: rowlist.py lists every row of the Surelog suite, uhdm2rtlil and sv-tests
whose sources (every .sv/.v/.svh/.vh/.inc under the row's directory; sv-tests:
the test file) declare a parameter outside any design element: 122 row-runs
(Surelog 18 default + 17 testflags, sv-tests 67, uhdm2rtlil 10 + 10), base
vs patched (the binary before the last two fixes; the gate below reads the
verified one):

| rows | result |
|---|---|
| 97 | bytes equal |
| 17 (Verilator, YosysTests, IbexGoogle, Google, AmiqEth, Opentitan, Scr1, Ibex, Zachjs) | slang rc 2 / 3 on both sides, no database (SLANG_REJECT or TIMEOUT in the baselines) |
| FileLocalParam (both) | missing / surplus 20/0 → 0/0 (the conversion) |
| Scr1SvTests default | 87/47 → 79/45; 0 keys above golden and the base |
| Scr1SvTests testflags | 88/48 → 80/46; 0 above |
| param_unit_narrow_fold (both) | 2/2 → 0/0; 0 above |
| unit_scope_param_slice (both) | 3/1 → 2/0; 0 above |

The three moved EQUAL rows: every moved key is golden's (0 above golden and
the base, 0 lost).

## Item 8: the master's cells (verified binary, both views alike)

| cell | keys golden / base / verified | above | missing / surplus base → verified |
|---|---|---|---|
| y01 | 196 / 118 / 177 | 0 | 83/5 → 20/1 |
| y02 | 295 / 214 / 234 (parse 297 / 216 / 236) | 1 | 82/1 → 62/1 |
| y03 | 111 / 69 / 98 | 0 | 44/2 → 13/0 |

y02's above key `constant ^param_assign 14:18` (golden 1, base 1, ours 2): golden
shares F's elaborated constant with `assign o3 = F` (parent cont_assign); ours
keeps a separate copy (base too); the added orphan is the clone group's
constant, parented at MAP's param_assign 6:22 as golden's. Not from the pass.

## Surelog bugs

None found.

## Slips

`bytecmp.sh` (my scratch) held an `rm -f` of its own outputs and ran in the
background without a recorded PID; it only touched my scratch. Replaced by
`bytecmp2.sh` without a removal.

## Prediction of the gate (every stage but downstream)

- probe: only-fresh = 124 (59 of the passes + 65 of mine), all EQUAL; one
  conversion: `v11u552repro/cases/C/c_paren`; nothing else moves.
- surelog: FileLocalParam CONVERSION in default and testflags.
- uhdm2rtlil, svtests: no row moves.
- content scan against control/base796: FileLocalParam (both), Scr1SvTests
  (both), param_unit_narrow_fold and unit_scope_param_slice (both), the probe
  cells of 552 / 671 / v552 named above, and the fresh cases.

## Gate and content scan

Before the gate, the surelog and uhdm2rtlil stages on the verified binary:
FileLocalParam CONVERSION in both flag sets, `regressions=0` in both.

The gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`,
verified binary), exit status 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=124 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Conversions: `v11u552repro/cases/C/c_paren` (STRICT_NOTEQUAL differ:file(1) ->
EQUAL), FileLocalParam default and testflags (CMP_NOTEQUAL -> CMP_EQUAL). The
124 fresh cases (r11u798 28, r11u799 31, v11u799 65) read EQUAL. Movers equal
the prediction. Golden cache: 7673 of 7675 runs served.

Content scan against control/base796 (strict comparator `--canon-fullname 2`):
127 rows moved, every one read:

| rows | verdict | reading |
|---|---|---|
| 124 fresh probe cases (r11u798 28, r11u799 31, v11u799 65) | ONLY_SWEEP | new cases, EQUAL |
| `probe/v11u552repro/cases/C/c_paren` | STRICT_NOTEQUAL (file) | the conversion to EQUAL |
| `surelog/default/FileLocalParam`, `surelog/testflags/FileLocalParam` | NOT_EQUAL | the conversion to EQUAL |
| `probe/r11u123canon/arms/t07_nested_struct_dag16` | RAW_STRICT_EQUAL | rerun alone: base and verified binary give identical bytes; no law traces (also seen by pass 798's own scan) |
| `svtests/generated/tnoc/tnoc` | RAW_STRICT_EQUAL | rerun alone: base and verified binary give identical bytes; no 798 / 799 law traces |

The three EQUAL rows whose bytes moved (Scr1SvTests both, param_unit_narrow_fold
both, unit_scope_param_slice both) read STRICT_EQUAL against the control; by
keys against golden every moved object is golden's (item 7). No other row.

## Landing check (master, land-change 1a)

The landing binary is the build of the main tree with passes 798
and 799 and this verification applied on the head (the verifier's
base was older: passes 797 and 800 stand between and touch other
sites). Collection on. Every cell was run in four views: parse and
elaborated, each with and without `--single-unit` (the gate reads
a probe case with `--single-unit`, and a compilation-unit
parameter is where that option changes the result).

- The three passes' 124 cases and the converted baseline case
  (v11u552repro C/c_paren): STRICT_EQUAL in all four views,
  byte-identical to the verified binary's databases.
- The row itself, with the gate's two command lines
  (`dut.sv --single-unit` and `--synth --elabuhdm dut.sv
  --single-unit --nobuiltin`): `uhdm-cmp` and the strict comparator
  read it equal against the cached goldens.
- Three held-out cells written before the verification, kept under
  `landing/`: z01 (typed and untyped unit concatenations and a
  replication read through module parameters and a localparam into
  generate-if, else and for, in a module instantiated with the
  default and with an override), z02 (unit parameters with range
  bounds naming unit parameters, read in two instances and in the
  top) and z03 (the row's shape with two readers, an else arm, an
  overriding instance and a second unit concatenation of two
  parameters). All three fail `uhdm-cmp` before and after and move
  toward golden by objects: golden's objects missing by key go
  from 83 to 20, from 82 to 62 and from 44 to 13 (with
  `--single-unit`, both modes), ours that golden lacks from 5 to 1,
  1 to 1 and 2 to 0, none of golden's objects lost.
- In z02 the count of the key "constant under a param_assign at
  the reader's span" passes golden's (golden 1, head 1, landing
  binary 2). The one the passes add is golden's (under the unit
  parameter's param_assign). The other is the head's: the reader's
  own Rhs constant, which golden shares with the continuous
  assignment that reads the localparam.
- 132 further held-out cells of passes 745 to 800 and seven pair
  cells of pass 750: the head's bytes in both modes (two cells
  have no golden in the elaborated view, as before).

### The landing gate

One full gate on the landing binary: exit 0, no regression in any
stage. Surelog suite: `FileLocalParam` converts in both flag sets,
no other row changes. Probe: one baseline case converts
(v11u552repro C/c_paren), no change, and the three passes' 124
cases are fresh and EQUAL. No row of the uhdm2rtlil, downstream and
sv-tests stages changes status.

Content scan against the head's sweep: the row, the converted case
and the 124 new ones. 58 further databases differ from the head's
in bytes and read strictly equal to them: 52 probe cases with a
compilation-unit parameter (passes 552 and 671) and three suite
tests in both flag sets (Scr1SvTests, param_unit_narrow_fold,
unit_scope_param_slice). Their rows are EQUAL before and after.
What moves is outside what the comparison reaches, and in each of
the 52 cases the count of objects that differ from golden's falls
(to zero in 44), with none of golden's lost and none above golden's
count. No other database changes even in bytes.
