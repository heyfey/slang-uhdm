# v11u825 — verifier of pass 825 (the elaborated-view crashes of a for-init target and of a query call given a type)

Base: cf401b9353 (passes 820, 823 and 821 included); the implementer's patch moved onto it by the master
(`r11u825.rebased.patch`). Binaries: base = the build of the base's sources; rebased = the moved patch;
verified = this tree (the moved patch with the three fixes below). Every cell is run in both views
(`--elabuhdm` and not), with and without `--single-unit`; golden is Surelog v2.3 `-parse [-elabuhdm]
-nobuiltin -nocache -sv` (the probe stage's arguments). Direction everywhere: golden = Surelog = LHS.

## Verdict

| law | verdict |
|---|---|
| § forInitPathBaseLhs825 | ACCEPT-WITH-FIX: a concatenation or streaming-concatenation target still had no Lhs and still died in the elaborated view (rc 139); fixed by § forInitConcatLhs825v |
| § sysCallTypeArgUnsupported825 | ACCEPT-WITH-FIX: the "any other type form" clause wrote one unsupported_expr over the whole type, an object golden never writes (`$typename(string)`, `$typename(Kc)`: golden writes nothing; an enum: golden's first object is at another column); replaced by § sysCallTypeArgOtherAbstain825v (no object, empty vector). The value text behind a macro or in an included file was not golden's; fixed by § sysCallTypeArgLineText825v |

Cells that still die on the verified binary, either view: **0** (grids 3564 + 314 runs, the suites below, 3621
neighbour cells).

## 1. The merge (item 1)

48 cells (the 19 cases, the four targets, the implementer's 25 residue cells) x 2 views x 2 unit flags:

- base: 80 runs die (rc 139, all elaborated); rebased and verified: 0 die.
- rebased reproduces the implementer's table: f04_class STRICT_NOTEQUAL fullname, vf02_iface and vf04_hier
  STRICT_NOTEQUAL col, b_size_type STRICT_EQUAL, in both views; the 19 cases STRICT_EQUAL in both views.
- `R11U825_OFF=1`: the base's bytes on every run that does not die on the base (112), and rc 139 on the 80
  that die on the base. `R11V825_OFF=1` (my three fixes off): the rebased binary's bytes on all 192 runs.
  The same two checks over my own cells (V, W, P, X: 268 runs) and the master's y01 / y02 (8 runs):
  0 exceptions.

## 2. The dereferences and the two grids (item 2, item (a))

### UHDM's unchecked dereferences against the exporter's writers (read in third_party/Surelog/third_party/UHDM/templates)

| site | field read without a check | can the exporter leave it null? | variant driven | result |
|---|---|---|---|---|
| ElaboratorListener::enterFor_stmt 1141-1153 | for-init assignment `Lhs()` | base: a hierarchical / `this` / `$root` target (the law); rebased: still a CONCATENATION `{a, b} = 0` and a STREAMING concatenation `{>>{a, b}} = 64'd0` (18 grid runs + 10 V runs die) | grid F (278 cells), V v01-v07 | fixed (§ forInitConcatLhs825v), 0 die |
| ExprEval::evalStmt 8789 (assignment), 8833 / 8845 (for_stmt init) | `Lhs()` of a statement of a function evaluated in a constant context | the same for-init assignment inside a function a localparam calls (V v07_concat_func) | V v07 | exit 0 after the fix |
| ExprEval::reduceExpr 6716 (`$bits/$size/$high/$low/$left/$right`) | `*Tf_call_args()` | base: any type argument the earlier arms do not write (keyword vectors, struct, enum, string, class, `type(v)`) | grid S (613 cells), P, W | 0 die (keyword forms: the law's objects; every other form: the empty vector) |
| ExprEval::reduceExpr 6877 (`$clog2`) | `*Tf_call_args()` | no: `$clog2` takes an expression (a type argument is a slang error) | - | - |
| UhdmAdjuster.cpp:264 (cont_assign) | `Lhs()` | no (every grid cell with a continuous assignment exits 0) | grid S sites `ca`, `rng` | 0 die |
| ElaboratorListener 251 / 755, UhdmAdjuster 82 / 141 / 148, clone_tree 2008 | param_assign `Lhs()` | no: written for every parameter | grid S sites `lpu`, `lpt`, `ppd`, `ovr` | 0 die |
| clone_tree 216 / 970 / 985, UhdmAdjuster 270 | hier_path `Path_elems()->back()` | not seen empty | grid F (every hierarchical form) | 0 die |
| clone_tree 989 | a constant actual's `VpiParent()->VpiParent()` | not seen | grid F | 0 die |
| UhdmLint::leaveSys_func_call 1602 | `Tf_call_args()` | checked in the source | - | - |

### Grid F: a for-init target (held out; tools/probe/v11u825repro/bin/genF.py)

Axes: the target (28: `u.x`, `u.arr[1]`, `u.s.a`, `u.v[3:0]`, `u.w.x` two levels, `ua[1].x` an instance
array, `g.x` and `gg[0].x` generate scopes, `ip.cnt` and `ip.arr[0]` an interface port, `mp.cnt` a modport,
`vif.cnt`, `obj.kk`, `obj.s.a`, `C::sk`, `C::ss.a`, `pk::x`, `pk::ps.a`, `$unit::ux`, `$root.top.um.u.x`,
`$root.top.i0.cnt`, `ls.a`, `{a, b}`, `this.kk`, `this.kb` an inherited property, `this.s.a`, `super.k`, `kk`
implicit) x where the loop stands (initial, always_comb, a function, a task, a class method, a generate
block's initial, a nested loop) x the initializer (one, two of which one is the path, a declaration
initialized from the path) x the step (`++`, `+=`, `=`). A clocking signal is not a legal for-init target
(slang: written only by `<=`). 278 cells, 1112 runs a binary.

| sub-grid | cells | base dies | rebased dies | verified dies |
|---|---|---|---|---|
| A target x place | 161 | 196 | 14 (concat, every place) | 0 |
| B target x initializer form | 46 | 0 | 0 | 0 |
| C target x step | 46 | 56 | 4 (concat) | 0 |
| K class targets (this, super, implicit) | 25 | 18 | 0 | 0 |

(The template holds a `virtual ifc vif` module item on which Surelog reports EL0538, so most F cells are
NOT_EQUAL for that alone: the grid is the exit-status measure; the verdicts are read on the minimal cells
V, E and the implementer's.)

### Grid S: a system call given a type (held out; bin/genS.py)

T: 11 calls (`$size $high $low $left $right $increment $dimensions $unpacked_dimensions $bits $typename
$isunbounded`) x 20 type forms (`logic [3:0]`, two ranges, two ranges with a dimension argument, signed,
`bit`, `reg`, bare `logic`, `int`, `byte`, `integer`, `int unsigned`, `string`, a typedef of a vector, of a
struct, of an enum, of an unpacked array, `pk::t`, a type parameter, `type(v)`, a class) at a typed
localparam; U: the 11 calls x 3 types (two ranges with a dimension argument, signed, a struct typedef) x 15
sites (a function called from a constant context, an untyped and a typed localparam, a parameter port's
default, an override actual, a range bound, a continuous assignment, an always block, a function's return
and a plain assignment in it, an assignment to the function's name, a task, a generate condition, an enum
member's value, a default argument, an array dimension). 613 cells, 2452 runs a binary: base dies on 76,
rebased 0, verified 0; slang rejects 460 runs (both binaries alike); Surelog rejects every
`$size(logic [3:0][7:0], 2)` (SNT:PA0207, a syntax error: a type with a dimension argument), 376 runs
without a golden.

Objects (idlist23 keys, `$$name` read as `$name`): in no cell of F, S, V, W, P, X, Y, Q does the verified
database hold a key above both golden's and the base's count where the base runs. Where the base dies, no
key of a kind the laws write (unsupported_expr, ref_var, int_var, logic_var) is above golden's count; the
keys above it there are the elaborated view's own residues (the step's hier_path spans, folded constants)
that the base shows on the sibling cells it survives (X x02_return_int).

On the rebased binary 8 runs (S T_typename_str, T_typename_cls, both views and flags) held an
`unsupported_expr` neither golden nor the base has: the whole-type clause.

## 3. The suites in the elaborated view (item 3, item (b))

The gate runs the elaborated view only on the 558 Surelog testflags rows whose own command line holds
`-elabuhdm`; every other row it runs in the parse view (sv-tests runs Surelog `-parse`, uhdm2rtlil
`-parse`). So every other both-compile row was run here with the control sweep's `slang:` line plus
`--elabuhdm` (rows of UVM, BuildUVMPkg, Earlgrey, ibex, Tnoc, rggen, BlackBePipeInt and black-parrot left
out), base and verified, two at a time:

| corpus | rows | base dies | verified dies | database size moved |
|---|---|---|---|---|
| Surelog suite (default rows, testflags rows without -elabuhdm) | 654 | 0 | 0 | 0 |
| uhdm2rtlil (both modes) | 3173 | 3 | 3 | 0 |
| sv-tests (no UVM) | 1801 | 0 | 0 | 0 |

The three are rp32_r5p_degu_soc_top, rp32_r5p_mouse_soc_top, rp32_soc_vfriendly (testflags, signal 11 on
both binaries): the recorded SLANG_CRASH rows of pass 824, which die in the parse view too.

## 4. The clauses (items (c), (d), (e), (f))

(c) The return clause, golden pairs (cases/C, P grid), verdict verified / base, parse view:

| cell | the call stands | golden objects at the call | verified |
|---|---|---|---|
| C/c07_return_always | `return $size(logic [4:0])`, called from always_comb | none | STRICT_EQUAL (base STRICT_EQUAL) |
| C/c08_assign_always | `r = $size(...)`, same function | 2 unsupported_expr | STRICT_EQUAL (base NOT_EQUAL) |
| C/c10_class_return | class method `return $size(...)` | none | STRICT_EQUAL |
| C/c11_class_assign | class method `r = $size(...)` | 2 | STRICT_EQUAL |
| C/c09_task | task `r = $size(...); return;` | 2 | STRICT_EQUAL |
| C/c01_return, c04_return_operand (`+ 1`), c05_return_const (localparam calls it), c12 (ternary) | inside the return | none | STRICT_NOTEQUAL type, the base's own residue (the function's return typespec) |
| C/c02_fname_assign, c03_local_init, c06_assign_const | assignment to the name, a local's initializer, constant context | 2 | STRICT_NOTEQUAL type (base NOT_EQUAL) |

Golden writes nothing inside the return, whatever stands around the call (an operand, a ternary), wherever
the function is called from; the clause is a boundary of golden.

(d) The value `STRING:<text>`: the text is a whole source line, not a line number. d01 / d02 (the line
moves), d03 (keyword and range on two lines: each object its own line), d04 (the call and the keyword on
different lines: the keyword's), d07 (signed + two ranges: keyword, signing, range, range, in source order,
each parented at the call), d09 (`unsigned` is an object like `signed`), d10 (keyword, signing and range on
three lines): STRICT_EQUAL on the rebased and verified binaries. Behind a macro (d05) and in an included
file (d06) golden reads line <the node's line> of the compiled file (Surelog's readLine(fC->getFileId(),
fC->Line(node))): `STRING:  localparam int P = $size(`TT);` (the expansion site) and `STRING:module
top(output logic [31:0] o);` (line 1 of dut.sv for a type on line 1 of t.svh); rebased wrote `STRING:` and
the include file's line: STRICT_NOTEQUAL value; fixed by § sysCallTypeArgLineText825v (d05, d06 STRICT_EQUAL).

(e) `this` and `$root` over the member's type (cases/E): `this.k` with k int, logic [3:0], byte, real,
string, a class handle, an array element: golden writes the unnamed int_var in every cell (STRICT_EQUAL on
the verified binary; a struct: STRICT_NOTEQUAL endcol, the declaration's struct typespec, not the loop);
`$root.top.k` with the same types and a struct: golden writes the unnamed logic_var over `$root.` in every
cell, all STRICT_EQUAL. The kind does not follow the member's type: the clauses hold. The implementer's
`$root` cells fa2 / fa4 stay NOT_EQUAL by the loop's step (`$root.top.i++`), not by the written object.

(f) Golden written under Surelog's own error lines. The probe harness (scripts/check_probe.py) takes the
golden whenever Surelog wrote a database, whatever its exit status and diagnostics; the suites
(verify_golden.py) likewise judge any database found. Surelog exits 4 with ERR:UH0700 ("Unsupported
expression") on every query call of a keyword type and ERR:UH0705 ("Unsupported data type
Variable_lvalue") on `this.k`, `$root...`, `{a, b}`, and still writes the database: the cases are compared,
not skipped. The laws reproduce what Surelog writes beside its own "unsupported" diagnostic.

## 5. The parse-view movers and the neighbours (item 5, item (g))

3621 cells under tests/probe and tools/probe of passes 22, 131, 224, 254, 258, 308, 401, 405, 519, 548, 604,
623, 640, 673, 717, 742, r11v124 and this pass, base against verified, both views (`--single-unit`):
3596 identical in both views; 19 rejected by slang with the runner's fixed arguments on both binaries;
4 targets rc 139 -> 0; 9 cells whose parse bytes move (5 of them also in the elaborated view), all under
tools/probe, none under another pass's tests/probe. By keys against golden (extra / missing), base -> verified:

| cell | parse | elab |
|---|---|---|
| r11u548 BK/b10 | 1/7 -> 1/5 | 1/7 -> 1/5 |
| v11u548 KV/k04 | 3/2 -> 3/0 (NOT_EQUAL -> STRICT_NOTEQUAL type) | 1/6 -> 1/4 |
| v11u548 KV/k05 | 12/8 -> 12/0 | 12/24 -> 12/16 |
| v11u548 KV/k06 | 3/3 -> 3/0 (NOT_EQUAL -> STRICT_NOTEQUAL type) | 1/8 -> 1/5 |
| v11u604 b_high_type | 4/5 -> 4/3 | 4/6 -> 4/4 |
| r11u254 F/f04_class | 0/2 -> 0/0 | dies -> 0/0 |
| v11u254 F/vf02_iface | 2/4 -> 2/2 | dies -> 4/4 |
| v11u254 F/vf04_hier | 2/3 -> 2/2 | dies -> 4/4 |
| v11u604 b_size_type | 0/4 -> 0/0 | dies -> 0/0 |

Every move is toward golden; no key neither golden nor the base has.

## 6. The master's y01 and y02 (item 6)

| cell | view | base | rebased / verified |
|---|---|---|---|
| y01 | parse | NOT_EQUAL (extra 0, missing 4) | STRICT_EQUAL |
| y01 | elab | dies 139 | STRICT_EQUAL |
| y02 | parse | NOT_EQUAL (extra 6, missing 104) | NOT_EQUAL (extra 6, missing 64) |
| y02 | elab | dies 139 | NOT_EQUAL (extra 6, missing 102) |

What is left on y02 is golden's `$$high` (the Surelog bug of section 7): Surelog's reducer does not know the
name, so golden keeps `localparam c = $high(logic [7:2])` and every expression that reads it (the port's
cast, `W'(a + ... + h())`) unfolded, where ours folds them. Minimal source:
tools/probe/v11u825repro/cases/Y/y02m_high_untyped (`localparam c = $high(logic [7:2]); assign o = c;`,
NOT_EQUAL: golden's param_assign holds `$$high`, ours the folded constant) against
tests/probe/v11u825repro/cases/Y/y02m_size_untyped (the same with `$size`: STRICT_EQUAL).

## 7. Surelog bug (item (h)), confirmed

`$high(logic [3:0])`, `$low`, `$left`, `$right` of a type: golden's call is named `$$high` (`$$low`,
`$$left`, `$$right`); the control `$size(logic [3:0])` is named `$size`, and `$high(v)` of a variable
`$high`. Exact dump line (cases H/h_high, golden): `\_sys_func_call: ($$high), line:2:22, endln:2:27`.
Cause: CompileExpression.cpp:3183-3188 passes `name` with its `$` (`"$high"`) to compileBound, whose
unfolded path names the call `StrCat("$", name)` (line 7223); its own comparisons (`name == "high"`,
7200-7215) never match that spelling. IEEE 1800-2017 20.7 (array query functions) names the functions
`$left`, `$right`, `$low`, `$high`. Not reproduced (the H cells and y02 stay NOT_EQUAL by it).

## 8. My fixes

| law (switch) | site | what | cases |
|---|---|---|---|
| § forInitConcatLhs825v (R11V825_FORINITCONCAT_OFF) | src/StmtEmit.cpp, mkInit258, the `this` arm of § forInitPathBaseLhs825 | a concatenation or streaming-concatenation for-init target gets golden's unnamed int_var of the scope's full name over the whole lvalue, typed by an unbound ref_typespec | V v01_concat, v03_stream, v05_concat_sel, v06_concat_hier (STRICT_EQUAL both views; base and rebased die in elab) against v02_plain, v09_plain_wide; residue V/v07_concat_func |
| § sysCallTypeArgOtherAbstain825v (R11V825_WHOLETYPE_OFF) | src/ExprEmit.cpp, the system-call writer | a type form other than a logic/bit/reg integer type writes no object, the vector kept empty (no crash, the base's dump) | W/w01, w02 (golden writes nothing); S sa1, sa2 (golden splits: residues) |
| § sysCallTypeArgLineText825v (R11V825_LINETEXT_OFF) | src/ExprEmit.cpp, mk825 | the value text is line <the object's line> of the top file of the include chain at the expansion site | D/d05_macro, d06_include against d01_line2 |

## 9. Residues (tools/probe/v11u825repro/cases)

| case | first difference |
|---|---|
| C/c01, c02, c03, c04, c05, c06, c12, c13, c14 | STRICT_NOTEQUAL type (parse: the function's return typespec, on the base too); elab: ours folds the function call golden keeps (the base does the same, X/x02_return_int) |
| D/d11_two_calls | golden keeps the localparam's operation over two calls, ours folds (the base too) |
| E/e1_this_st | the struct property's typespec end column and member full name (declaration) |
| H/h_* | golden's `$$high` / `$$low` / `$$left` / `$$right` (Surelog bug); `$increment`, `$dimensions`: golden keeps the unfolded call |
| V/v07_concat_func | the constant function's fold around the loop (toward golden: 56 -> 45 diff lines) |
| W/w01, w02 | the base's `$typename` span and fold; w03, w04 base bytes |
| X/x01, x02 | the elab fold of a function call (x02: the base itself) |
| Y/y02m_high_untyped | golden's `$$high` keeps the localparam unfolded |

## 10. The gate

Prediction (written before the gate): probe `regressions=0 conversions=0 changes=0`, only-fresh = 59 (the
19 cases of r11u825 and the 40 of v11u825, all EQUAL); surelog, uhdm2rtlil and svtests `regressions=0
conversions=0 changes=0`, the three SLANG_CRASH rows unchanged. No corpus source holds a for-init over a
concatenation (grep), the parse-view movers are tools/probe cells (section 5), and the suites' databases do
not move in size in the elaborated view (section 3).

Result (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the verified binary, exit 0):

| stage | line |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=59 only-committed=0` (all 59 EQUAL) |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` (SLANG_CRASH 3, unchanged) |
| svtests | `regressions=0 conversions=0 changes=0` |

As predicted.

## 11. Content scan

`scripts/content_scan.sh` of this gate against the control sweep of the base (strict comparator, canonical
full names): 72488 pairs differ in bytes; 72427 STRICT_EQUAL, 2 RAW_STRICT_EQUAL, 59 ONLY_SWEEP. The 59
are exactly this pass's new probe cases (19 r11u825repro, 40 v11u825repro), which the control does not have;
the script exits 1 for them alone. Content moved in any row that both sweeps hold: **0**. The two
RAW_STRICT_EQUAL rows (probe r11u123canon t07_nested_struct_dag16, sv-tests tnoc) hold no source a law of
this pass reads (no for-init over a path, `this`, `$root` or a concatenation, no query call given a
keyword type: grep of the tnoc core), and the probe row reads EQUAL in the gate.

## Paths

- Grid generators: tools/probe/v11u825repro/bin (genF.py, genS.py, genP.py; `python3 genF.py <out dir>`
  writes one `<cell>/dut.sv` per cell). The cell runner (golden in both views, each binary in both views
  with and without `--single-unit`, exit statuses of ours, uhdm-dump and both comparators), the key
  reader (idlist23 keys) and the suite runner were scratch scripts of this run; their outputs are the
  tables above.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 822 and 824 landed
(the merged sources hold exactly the verifier's change; every other file
equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 109 single-file cells (59 gate cases and 50 residue
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases, parse view: 48 were not equal on the base
  and read STRICT_EQUAL, 11 were equal and stay so. Elaborated view: the
  base dies on 52 and writes no database, one was not equal, 6 were
  equal; all 59 read STRICT_EQUAL on the landing binary. Residue cells,
  elaborated view: the base dies on 31; the landing binary exits 0 on all
  of them (11 judge-equal with a strict difference, 20 not equal). In the
  parse view 15 residue cells go from not equal to judge-equal with a
  strict difference; no cell leaves an equal status. No run of the
  landing binary dies.
- 188 held-out cells of earlier landings and of this one: 186 keep the
  base's bytes in the parse view and all 184 that have a golden in the
  elaborated view keep them there (on two older cells Surelog v2.3 dies
  of a segmentation fault in that view). `landing/z01` (for-init targets
  through an interface port, a child instance and its members, and query
  calls of keyword types) was not equal in the parse view and the base
  died in the elaborated view; it reads STRICT_EQUAL in both. On
  `landing/z02` (a class with for-init targets under `this`, query calls
  of types in a `return` and in localparams, `$high` and `$size` of
  untyped ranges) the base died in the elaborated view; the landing
  binary exits 0 and the cell moves toward golden in the parse view
  (golden's objects ours lacks: 105 to 67) and stays not equal: what is
  left is golden's `$$high` name and the localparam it keeps unfolded.
- By object keys, on the cells where the base writes a database: 16
  cell-views hold a key above golden's count and the base's, 32 objects in
  all, every one an `unsupported_expr` under a call of `$high`, `$low`,
  `$left` or `$right`. Golden holds each of them at the same line and
  column under the call it names `$$high`, `$$low`, `$$left`, `$$right`
  (the Surelog defect of the residues): the object is golden's, the
  parent's name is not reproduced. No other key is above golden and the
  base, and none golden holds is lost. Where the base dies there is no
  base to compare with: the verifier's grids read those cells against
  golden.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=59 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 59 fresh cases are the pass's own (19 of the implementer, 40 of the
verifier) and read EQUAL. No csv of the sweep holds a SLANG_CRASH row.

The content scan against the sweep of the head before the pass: the 59
fresh cases and nothing else. No row of a suite and no other probe case
moved.
