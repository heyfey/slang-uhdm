# v11u650repro: verification of pass 650 (r11u650repro)

Verifier of pass 650 on the matrix slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4, base 1faf39aff (the implementer worked on 55bd3d0be;
the patch was applied to 1faf39aff with `git apply -3`, and the merged
sections of `uhdm_main.cpp` and `src/law/LawState.h` keep both sides).
Direction everywhere: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

## Verdict per law

| law | verdict |
|---|---|
| § memberEnumCloneEnumHome650 | ACCEPT-WITH-FIX (§ memberEnumCloneLastImporter650v) |
| § paramTsCloneTakesStretchedEnd650 | ACCEPT |
| § portDimEnumConstBind650 | ACCEPT-WITH-FIX (§ portDimEnumConstOnlyPortsAndNonClassArgs650v) |
| § dimSizeEnumConstFoldIsEnumValue650 | ACCEPT, extended (§ dimSizeEnumConstFoldTakesLiteralForm650v) |

## 1. Reproduction on 1faf39aff

- `build/slang-uhdm` of the applied tree had the same md5 as the frozen
  `rebased.bin`.
- uhdm2rtlil, filtered on the two targets, with `--mode both`:
  `regressions=0 conversions=4 changes=0`. The four conversions are
  `paramod_struct_default_array_fill` and `varsel_flat_alias_elem_write`,
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL.
- Probe `r11u650repro`: 35 of 35 cases EQUAL, strict equal 35.
- The implementer's grid, 46 cells in both modes: every verdict in its
  README reproduced, and idnew printed nothing. The README's counts are
  per grid; the EI grid here has 13 cells: ei01 to ei13 without ei12,
  plus ei14_typeparam.
- Switch-off: with `R11U650_OFF=1`, and with the four law switches set
  together, the implementer's binary wrote the pristine binary's bytes
  in 92 of 92 cells.

## 2. Breaks found and fixed

All three breaks are cells where the pristine binary is right and the
implementer's binary is wrong. In each one, § portDimEnumConstBind650
bound the size ref of an array to an `enum_const` where golden leaves it
dangling:

| cell | pristine | implementer | golden |
|---|---|---|---|
| PB/b10, PB/b29, PV/m_func_class: a class method's argument `logic [7:0] a [ST]` (class in a package, class in a module) | STRICT_EQUAL | CMP_FAIL (`vpiActual enum_const ST` added) | unbound |
| DV/d18, PB/b26, PV/m_param: a PARAMETER's array_typespec `parameter logic [7:0] T [ST]` (definition view) | not equal | `vpiActual` added, dump diff 30 -> 32 lines | unbound |
| PV/p_task_unit_enum, PV/i_func_top, PV/p_task, PV/p_port, PB/b30: a TOP (uninstantiated) program's or interface's port or subroutine argument | STRICT_EQUAL (p_task_unit_enum, i_func_top) | CMP_FAIL | unbound; the same program or interface INSTANTIATED binds (PV/p_task_inst, PV/p_port_inst, PV/i_func_inst), and a top MODULE binds (PV/m_task, PV/m_task_unit_enum) |

The fix is § portDimEnumConstOnlyPortsAndNonClassArgs650v in
`src/TypeEmit.cpp`, inside the law's guard, with three switches:

- `R11V650_PDPARAM_OFF`: the law abstains when the symbol is a
  parameter.
- `R11V650_PDCLASS_OFF`: the law abstains in a class scope.
- `R11V650_PDTOPNONMOD_OFF`: the law abstains when the instance body's
  definition is not a module and its instance hangs directly under the
  root.

§ dimSizeEnumConstFoldTakesLiteralForm650v (`R11V650_DIMENUMFOLDFORM_OFF`)
is a gap closed, not a break. The fold law's own text says golden's fold
is the enum_const's own value object. Golden does the same for a based
hex or binary literal value:

- `LD = 4'h6` folds to `HEX:6`, decompile `4'h6`, vpiHexConst, size 4
  (DV/d10, DV/d35 at a port).
- `4'b0110` folds to `BIN:0110` (DV/d31).

The law only had the `INT` and `UINT` arms. The extension copies the
value, the decompile and the const type when the enum_const's decompile
is a plain based literal of that base. It abstains in two cases:

- an octal value (DV/d32): ours writes the enum_const as `OCT:` where
  golden writes `UINT`, and golden's fold is UINT, as ours already is;
- a value written as an expression (DV/d09: `LD = NOP + 2`): ours writes
  the enum_const as `BIN:010` where golden writes `UINT:2`. A first build
  without this guard moved d09 away from golden (dump diff 19 -> 25
  lines); the guard was added and d09 returned to the base's bytes.

A fourth wrong write was found after the first gate, in the content scan.
The uhdm2rtlil row ibex_top_tracing has three `ibex_pkg` enum copies
under the parameters `MSTATUS_RST_VAL`, `DCSR_RESET_VAL` and
`MSTACK_RESET_VAL`. Golden instances them at `ibex_tracer_pkg`, a later
package that runs `import ibex_pkg::*`. The base wrote no instance on
them; § memberEnumCloneEnumHome650 wrote `ibex_pkg`, so the instance
pointed somewhere other than golden's.

The grid HI/HJ decodes golden's rule. The PARAMETER's own struct copy
instances its member enum at the LAST package, in source order, that
holds the enum: its home, or a package that imports it with
`import colors::*` or `import colors::hue_t`. Cells and golden's choice:

| cell | what varies | golden |
|---|---|---|
| i01 | no importer | home |
| i02 | one later importer | the importer |
| i04 | explicit import | the importer |
| j03 | two importers | the second |
| j06 | a package importing ANOTHER package | home |
| j09 | j06 with the import switched to colors | the importer |
| j05 | the struct's own package imports | that package |

Two copies keep the enum's home in every cell: the copy under the pattern
operation (`paramOpCloneCtx`) and the copy in the struct's listing. In
i02 the two kinds sit side by side: `work@dut.pix_t.h` at colors,
`work@dut.PX.pix_t.h` at tracer.

The fix is § memberEnumCloneLastImporter650v
(`R11V650_MEMBERENUMLASTIMPORT_OFF`, `lastEnumImporter650v` in
`src/TypeEmit.cpp`). Outside the pattern-operation context it picks the
last importing package by source location. It moves 8 cells, all to
golden's bytes (STRICT_EQUAL), and no other cell of the grid.

A third copy keeps the home as well: a parameter's struct copy
SUBSTITUTED into an override's concatenation (`leaf #(.RV({PX}))`,
built in ParamEmit beside § paramConcat). ibex_cs_registers passes
`.ResetValue({MSTATUS_RST_VAL})` this way. A first build of the fix
gave that copy the importer too, and the gate2 read of ibex_top_tracing
showed it: `dbg_cause_e` at ibex_pkg 1 / tracer 2, where golden has 2 / 1.
HJ/j13 (with an importer) and j14 (without one) are the minimal pair.
The flag `concatSubstClone650v()` (`src/law/LawState.h`, under the same
fix switch) keeps the home there. After this, the enum copies the law
writes in ibex_top_tracing equal golden's per instance: dbg_cause_e and
x_debug_ver_e at ibex_pkg 2 and tracer 1, and priv_lvl_e at ibex_pkg 6
and tracer 3. j13 and j14 stay CMP_FAIL on older differences (tools
residues); their enum instances equal golden's.

The other enum copies in ibex_top_tracing are not this law's.
`rv32b_e`, `rv32m_e`, `rv32zc_e` and `regfile_e` (golden tracer, ours
ibex_pkg) point at the same place in the base and in the patch. The
`pmp_cfg_mode_e` and `csr_num_e` copies are ones ours does not write.
These are residues. j05 stays
a named abstention: ours writes no parameter copy of a package struct
there.

## 3. The master's questions

1. **memberEnumCloneEnumHome650 in Tnoc and the law's boundary.** The
   law writes the enum's home package wherever ours lists a copy of a
   package enum under a struct or union copy.
   - Where golden lists the same copy, golden carries the same instance:
     - ei01 to ei11;
     - h07, two enums from two packages;
     - h10, a variable and a parameter;
     - h16, a wildcard import in the module;
     - h20, the struct in package `shapes` (which imports `colors`) and
       the parameter in the module: golden's copy
       `work@dut.shapes::pix_t.h` is at `colors`, the base wrote
       `shapes`, the law writes `colors`. Golden's parameter copy
       `work@dut.PX.shapes::pix_t.h` is at `shapes`, by the last-importer
       rule of section 2; ours does not write that copy;
     - h14, a type parameter whose default is the struct, not
       overridden: golden's copy `work@dut.u.DEF.pix_t.h` is instanced
       at `colors`, and the law writes the same on ours (ours names the
       copy `T`, an older difference).
   - Tnoc and ei14 / h13 are the type parameter OVERRIDDEN by the
     struct. Golden lists no struct copy there, so the law writes into
     an object golden lacks. It adds no object: idnew prints nothing on
     h13, h14 or ei14, and Tnoc is counted in section 6. A condition that
     abstained at "a parameter typed by a type parameter" would take
     h14's right write away too. The narrower condition, "overridden",
     is not a property of the copy the law writes. So the law stays as
     it is, and ei14 stays the named abstention of the implementer's
     clause table.
   - Gaps where golden instances a copy that ours does not write at all
     (older missing objects, not this law's):
     - h04, an enum array member;
     - h05, a union inside the struct;
     - h08, an enum through a module typedef alias;
     - h09, a generate block;
     - h11, an unpacked struct;
     - h17, a parameter of a packed array of the struct.
   - One gap of the law: h03, a package struct nested in the module
     struct. Golden instances the inner enum copy at `colors`; ours keeps
     `shapes`, the inner struct's container, through the older arm. The
     law's arm is the outer member. This is now a CLAUSES abstention.
2. **paramTsCloneTakesStretchedEnd650.** The drain reads the end that
   § defNetTypedefEndWrite134 moved on the listing, so the two
   predicates are the same set of declarators by construction. The law
   copies only a moved end, and only onto a parameter's typespec copy of
   that listing in the same definition.
   - My grid (SS, 30 cells), all toward golden or unchanged:
     - two declarators (s01);
     - a 2-d array (s02);
     - a queue, an associative array, a dynamic array (s03 to s05);
     - the declarator before the parameter (s06);
     - `parameter` (s07);
     - the parameter overridden by an instance (s08);
     - a net (s09);
     - a port connection (s10);
     - two typedefs (s15);
     - the same typedef in another module (s19);
     - the parameter's value as a cast, `'0`, a concatenation or a
       reference (s20 to s23);
     - a module parameter port as the value (s25).
   - Cells where golden stretches nothing and the law does nothing:
     - a packed-array or unpacked-array parameter of the struct (s11,
       s12);
     - a typedef'd array (s13);
     - an unpacked struct (s14);
     - a subroutine-local declarator (s16);
     - a procedural-block-local declarator (s17);
     - a type parameter (s24);
     - an alias typedef (s27).
   - The implementer's abstentions, read against golden:

     | case | golden | ours |
     |---|---|---|
     | st05 (union) | stretches | the law acts toward golden (8 dump lines left, from 16); the first difference is the variable kind |
     | st10 (two instances) | stretches | the law acts toward golden (26 lines, from 42) |
     | st07 (initialized array) | 17 of 17 copies stretched | 4 copies keep the declared end (base bytes): a gap |
     | st12 (interface) | stretches | none, base bytes: a gap of the older stretch law |
     | st13 (generate block) | does not stretch | does not stretch |
     | st15 (formal moved the start) | — | base bytes |

     st05 and st10 are not abstentions, and the CLAUSES line no longer
     names them.
   - The pass-624 probe cases (r11u624repro, v11u624repro; 142 cases):
     the law moves 44 of them in each mode, all STRICT_EQUAL before and
     after.
     - In all 44, in both modes, the multiset of struct, union and enum
       typespecs (kind, name, start, end, instance) of the patched
       database equals golden's exactly. The base had one parameter copy
       at the declared end where golden has the stretched end.
     - The strict comparator excuses this field for copies, and golden
       and ours now agree on it.
     - In three of them (A/a20, D/d19, E/e13), the dump diff grows (278
       -> 282 lines) only because the copies are listed in a different
       order. The multisets are equal.
3. **portDimEnumConstBind650.** The breaks and the fix are in section 2.
   - Cells where it binds as golden does:
     - `[C]` at an ANSI port and at a non-ANSI port (b06, b24 with a
       module enum);
     - input, output, inout (b07 binds; the cell stays open at an
       array_typespec start column);
     - a module task and function (b08, b28, m_task);
     - a DPI import (b09);
     - a package function (b15);
     - an instantiated interface's function (b25, i_func_inst);
     - a `$unit` import (b19);
     - an explicit import item (b23);
     - two ports with one size (b11);
     - one enum and one parameter size (b12);
     - a child module's port (b14).
   - Gaps where golden binds and the law does not (CLAUSES abstentions):
     - `[C:0]` (b01), `[0:C-1]` (b02), `[C+1]` (b03): golden binds the
       ref inside the range or the operation, while the law reads the
       size form only;
     - an anonymous enum of a variable (b05);
     - an interface port (b21, the implementer's PD/i);
     - `pk::C` (PD/q).
   - A VARIABLE's size is not this law's site: DV/d01 to d25 bind and
     fold through the existing paths. A parameter named in the size stays
     dangling (PD/p).
4. **dimSizeEnumConstFoldIsEnumValue650.** Right in both modes for:
   - enum base none, int, logic [3:0], bit [63:0], byte, shortint,
     longint, logic signed [3:0], bit [2:0] (d01 to d05, d11 to d13);
   - an explicit value, the first constant, the last (d06 to d08);
   - an unsized or 32-bit sized value with no base (d27, d28);
   - a module enum with an int base, an anonymous enum (d22, d23);
   - a net, a 2-d array, a generate block (d24, d25, d21);
   - an interface port in the elaborated view (b06, b24, PV/m_port).

   Gaps (CLAUSES abstentions):
   - `[C+1]` (d14): golden folds INT, ours UINT;
   - `[C:0]` and `[0:C]` (d15, d16): golden size 3;
   - a typedef, a struct member, a subroutine local, a parameter's
     array (d17, d19, d20, d18): golden keeps a ref_obj where ours folds.
     The law writes the enum value into ours' constant. No object is
     added, and the constant was already there in the base.

   The `int unsigned` base (DF/e3) stays the implementer's abstention.
   A package parameter of the same name (d30) is untouched.
5. **Content movers in open rows**: section 6.

## 4. Attack grid (held out, `tools/probe/v11u650repro/cases`, `tests/probe/v11u650repro/cases`)

Axes varied:

- where the construct stands: module, package, interface, program,
  class in a package, class in a module, generate block, function, task,
  DPI import, procedural block, `$unit`;
- the struct's home against the enum's: module or package, three
  packages, `$unit` enum, imported, wildcard-imported in the module, a
  module alias typedef;
- the kind of copy: parameter, `parameter` overridden by an instance,
  type parameter default and overridden, a packed array of the struct,
  nested struct, union inside a struct, enum array member, unpacked
  struct;
- the declarator: count, dimensions, queue, associative array, dynamic
  array, net, port, before or after the parameter;
- the parameter value's form: literal, pattern, cast, `'0`,
  concatenation, reference, a module parameter;
- the size's form: `[C]`, `[C:0]`, `[0:C-1]`, `[C+1]`, `pk::C`;
- the enum's base and its value forms: none, int, unsigned, signed,
  byte, shortint, longint, logic and bit vectors; implicit, explicit,
  hex, binary, octal, decimal sized, expression;
- port direction and style: ANSI, non-ANSI, input, output, inout;
- one or two instances; top or instantiated program and interface;
- both views.

Names differ from the implementer's (`colors::hue_t`, `pix_t`, `opc::op_t`,
`NOP/LD/ST/JMP`, `pair_t`).

What every cell has in common, and the cell that flips it:

| shared by every cell | flipped by |
|---|---|
| one file | none (every cell is single-file) |
| one package of enums | HE/h07, two packages |
| `logic [7:0]` element width | none; the laws read the size, not the element |

| grid | cells | golden differs from base | wrong -> right | moved | right -> wrong (final) |
|---|---|---|---|---|---|
| HE (memberEnumHome) | 20 | 13 | 5 | 9 | 0 |
| HI, HJ (importer rule) | 22 | 19 | 16 | 22 | 0 |
| SS (stretch) | 30 | 27 | 13 | 19 / 18 (def / elab) | 0 |
| PB (port bind) | 30 | 27 | 16 | 20 | 0 |
| PV (verifier pairs) | 12 | 9 | 4 | 7 | 0 |
| DV (fold) | 35 | 33 | 23 | 26 | 0 |
| implementer EI, ST, PD, DF | 46 | 31 | 20 | 26 | 0 |

The counts are the same in both modes unless noted. There are 197 cells
in each mode; h06 appears once.

Objects:

- `idnew.py golden base patched` printed nothing in any of the 384 cell
  runs.
- In no cell did the number of objects beyond golden (per key: kind,
  name, line, parent kind) rise.
- With the dump diff as the measure, no cell moved away from golden.

Switch-off identity on all 197 cells, both modes, 394 runs each:

| switch set | output equals | result |
|---|---|---|
| `R11U650_OFF=1` | the pristine binary's | 394 / 394 |
| the four law switches | the pristine binary's | 394 / 394 |
| `R11V650_OFF=1` | the implementer's binary's | 394 / 394 |
| the five fix switches | the implementer's binary's | 394 / 394 |

## 5. Gate (prediction written before the run)

Predicted movers:

- uhdm2rtlil `paramod_struct_default_array_fill` and
  `varsel_flat_alias_elem_write`, default and testflags, CMP_NOTEQUAL ->
  CMP_EQUAL (4 rows).
- probe: only the new cases of `r11u650repro` (35) and `v11u650repro`
  (86), with no other change.
- surelog and svtests: no verdict mover.
- Content, no verdict: Tnoc (surelog and sv-tests), uhdm2rtlil
  ibex_cs_registers, ibex_top, ibex_top_tracing, union_array_elem_member_write,
  elem_copy_field_write_alias, and the equal rows
  array_default_struct_enum_member, array_elem_field_write_whole_default,
  array2d_enum_struct_row_default. ibex_top_tracing's three parameter
  copies now take ibex_tracer_pkg (section 2).

A first gate ran on the binary before the last-importer fix (md5
e248a480...). Its results: probe, surelog, uhdm2rtlil and svtests
`regressions=0`; the four predicted conversions; exit 0. The
content scan of that gate found the ibex_top_tracing break. A second
gate ran on the first build of the last-importer fix (md5 ac457631...)
and gave the same lines. Reading ibex_top_tracing in that gate found the
concatenation copy (section 2), so its scan was stopped. The gate below
is the third run, on the binary shipped.

Gate on the shipped binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`, exit 0):

| stage | result |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=121 (35 + 86) |
| surelog | regressions=0 conversions=0 changes=0 |
| uhdm2rtlil | regressions=0 conversions=4 changes=0: paramod_struct_default_array_fill and varsel_flat_alias_elem_write, default and testflags, CMP_NOTEQUAL -> CMP_EQUAL |
| svtests | regressions=0 conversions=0 changes=0 (BOTH_REJECT=330 DIFFERENT=172 EQUAL=1787 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1) |

Every verdict mover is the one predicted. The off-run before it (probe,
`R11U650_OFF=1 R11V650_OFF=1`) moved only the pass's own fresh cases:
79 of the 121 go not-equal with the laws off, and changes=0 on committed
rows.

## 6. Content scan against the control sweep 1faf39aff

`scripts/content_scan.sh` against control 1faf39aff: 383 moved. That
is 121 fresh cases (ONLY_SWEEP), 208 NOT_EQUAL, 54 STRICT_NOTEQUAL and 1
RAW_STRICT_EQUAL. The set of moved rows and their statuses is the same
as in the scan of the first gate's binary (263 rows, compared row by
row).

- Probe: the 44 pass-624 cases (both modes) are the § memberEnumHome
  and § paramTsStretch writes. The struct, union and enum typespec copies
  now carry golden's instance and span. strictcmp excuses that field on
  copies, hence NOT_EQUAL against the control while EQUAL against
  golden. r11u123canon t07: RAW_STRICT_EQUAL.
- Path noise: the other ibex_* rows, prim_lfsr_perm, and the surelog UVM
  rows and sv-tests chapter-18 and UVM rows. Each gave BYTES_SAME
  against the pristine binary rerun in this worktree, or (a sample of
  21 sv-tests rows) STRICT_EQUAL against it. The cause is the
  `__FILE__` strings and `$error` constant columns that carry the
  checkout path.
- Open rows that moved, read against golden (rowid: objects, beyond
  golden, lost, idnew):

| row (default and testflags alike) | beyond base = patched | idnew | content |
|---|---|---|---|
| ibex_cs_registers | 698 = 698 | 0 | enum copy instances toward golden (|golden - x| 64 -> 34) |
| ibex_top | 6206 = 6206 | 0 | 397 -> 385 |
| ibex_top_tracing | 7640 = 7640 | 0 | 491 -> 483; the law's copies equal golden's per instance (section 2) |
| union_array_elem_member_write | 6 = 6 | 0 | dump diff 306 -> 302 |
| elem_copy_field_write_alias | 1 = 1 | 0 | dump diff 301 -> 285 |
| Tnoc (surelog), tnoc (sv-tests) | 427397 = 427397 | 0 | contents only, key multiset of the base |

- Equal rows that moved and stay equal (spans and instances toward
  golden): array_default_struct_enum_member,
  array_elem_field_write_whole_default, array2d_enum_struct_row_default.

No open row moved away from golden by object identity: beyond golden and
lost are those of the base on every row, and idnew is 0.

## 7. Residues

| case | first difference |
|---|---|
| HE/h03 | nested struct member's enum copy instanced at the container package |
| DV/d14, PB/b03 | `[C+1]` |
| DV/d15, DV/d16, PB/b01, PB/b02 | range forms |
| DV/d17, d18, d19, d20 | golden keeps the size a ref_obj |
| DV/d09 | an expression enum value, encoded BIN by ours |
| PV/m_param | a parameter's def-view size |
| PV/p_task, p_port, p_task_inst, p_port_inst | top-program import listing; the instantiated programs differ in other places |
| PB/b05 | anonymous enum function argument, unbound |
| SS/s09 | net |
| SS/s18 | generate-block parameter |
| SS/s20 | concatenation value |
| SS/s22 | reference value |
| SS/s25 | module parameter value |
| SS/s28 | union variable kind |
| HJ/j02 | (tools) a package struct (shapes::pix_t) as the parameter type, with an importer: CMP_FAIL on older differences of the package-struct parameter (dump diff 176 -> 174, toward golden) |
| HJ/j05 | the struct's own package imports the enum: ours writes no parameter copy of a package struct |
| HJ/j13, j14 | (tools) the child's parameter value: older differences; enum instances equal golden |
| ibex_top_tracing rv32b_e, rv32m_e, rv32zc_e, regfile_e | parameter enum copies at ibex_pkg where golden has ibex_tracer_pkg, the same in the base (not a struct member copy, outside this law) |

## Slips

- An instance check was first run from the wrong directory with relative
  paths and printed 46 false DIFFs. The rerun with absolute paths gave
  SAME on all 46.
- h06 and d28 were generated twice under two grid names. The duplicate
  was dropped from the counts.
- A README edit after `law_index.py` made the off-run report a stale law
  index. The index was regenerated before the gate.
- Gate one (fix2) and gate two (the first last-importer build) went stale
  as the binary changed. Each break they exposed was turned into a
  minimal pair before the next build; the final gate is the one on the
  shipped binary.

## 8. Independent verification

This pass is the independent verifier of r11u650repro.

## Second round (sent back at the landing check)

The landing check found a parentless constant in the elaborated view that
neither golden nor the base holds. It appears per sized dimension and
per instance, where an array is sized by an enum constant whose value is
an UNSIZED based literal (`LD = 'h6`, `'b110`, `'d6`, `'H6`). Cells:
lc650 sendback f03 to u12.

### Cause

The fold copies the enum_const's value and SIZE, which is golden's
definition view: `'h6`, vpiSize -1, under the `- 1`. Under `--elabuhdm`,
UHDM's `UhdmAdjuster::leaveConstant` (UhdmAdjuster.cpp) takes a size -1
constant whose parent is an operation and replaces it in the operation's
operands with a `clone_tree` copy (size 64, no parent). The replaced
constant is then referenced by nothing.

- Surelog saves with its garbage collection on (CommandLineParser
  `m_gc(true)`), so golden's file holds the clone only.
- This exporter saves without it, so the replaced constant stayed: one
  object beyond the base.
- A sized value (`4'h6`, `8'b110`), a plain decimal (UINT at size 64) and
  an implicit successor (INT at the enum's size) are not -1, so the
  adjuster leaves them in place.

The first round's § dimSizeEnumConstFoldTakesLiteralForm650v opened the
unsized hex and binary forms to the fold. The implementer's INT arm
already folded `'d6` (INT:6, size -1) the same way (u02).

### Fixes

| law | switch | what |
|---|---|---|
| § dimFoldAdjusterLeftoverErased650v | `R11V650_DIMFOLDGC_OFF` | every constant the fold writes, in every value form, is recorded (`dimFoldMade650v()`, LawState.h). After the adjuster (`dimFoldLeftovers650v`, called in uhdm_main.cpp beside § modTdSubstOrphanErased619v), a recorded constant that the UhdmListener walk from the design misses, that is no longer an operand of its operation, and that holds no typespec is erased: the object Surelog's GC drops. A fold the adjuster left in place is reached and stays. Default view: no call. |
| § dimFoldDecompileIsSurelogs650v | `R11V650_DIMFOLDDECOMP_OFF` | golden's fold decompile is Surelog's `StValue::decompiledValue()` (Value.cpp): the size when it is neither 0 nor -1, then `'h` or `'b` in lower case, then the value's digits. `'H6` gives `'h6` (u03), `4'sh6` gives `4'h6` (u08), `'B110` gives `'b110`, `'sb110` gives `'b110`. The first round copied the enum's source text. |
| § dimFoldNotAtParameter650v | `R11V650_DIMFOLDPARAM_OFF` | a PARAMETER's dimension (`localparam logic [7:0] PA [LD] = ...`) is not folded by golden: it keeps `ref_obj LD`. The base writes its own constant there. With the fold, the unsized forms moved the elaborated view away (dump diff 153 -> 159, X/h__param and nine other forms). The law abstains: the base's bytes. |
| § dimFoldTickB1SizeOne650v | `R11V650_DIMFOLDTICKB1_OFF` | `LD = 'b1` is Surelog's one-token literal (CompileExpression `paNumber_Tickb1`): golden folds it at size 1, decompile `1'b1`. Ours writes that enum_const at size -1 (older, u01), and the copied -1 sent the fold through the adjuster's clone, so objects beyond golden rose (Y/b1_value elaborated). The fold takes size 1. |

### Measure

Object identity was taken per key over all objects, undivided:

- beyond golden;
- idnew;
- with `tool/unreach` (scratch): the objects the UhdmListener walk from the
  design misses, per key.
  - `urnew`: unreached objects of the patched file beyond the base's.
  - `rnew`: reached keys above golden's and the base's reached count.

Golden has no unreached object (its GC). The first-round binary shows
`urnew` exactly on the reported cells (`constant 5:18 ^operation`, the
replaced constant). The fixed binary shows urnew 0 and rnew 0 in every
cell.

A key-level idnew stays in 91 elaborated cells, all `constant '' L:C ^- ''`
(112 keys). In each, the reached fold constant is now the adjuster's
clone, parentless as golden's. That makes its key golden's `^-` where the
base's reached one was `^operation`. The base's own unreached constant
(a mint of the elaborator, the same in the base and here) shares that key.
The unreached sets of the base and the patched file are identical per
key, and beyond golden equals the base's in every cell.

### The landing check's table on the shipped binary

The counts are all objects (idlist). The elaborated beyond-golden column
compares the base with the shipped binary; urnew counts unreached
objects beyond the base's.

| cell | default g/p/n | elaborated g/p/n | elab. beyond golden p -> n | urnew | verdict, elab. |
|---|---|---|---|---|---|
| f03_binary_value | 72/74/74 | 75/81/81 | 7 -> 7 | 0 | STRICT_EQUAL |
| f04_unsized_hex_value | 72/74/74 | 75/81/81 | 7 -> 7 | 0 | STRICT_EQUAL |
| f05_no_base_decimal_value | 62/64/64 | 65/71/71 | 7 -> 7 | 0 | STRICT_EQUAL |
| u01_unsized_binary | 72/74/74 | 75/81/81 | 7 -> 7 | 0 | CMP_FAIL (enum_const `NOP = 'b1` size, older) |
| u02_unsized_decimal | 72/74/74 | 75/81/81 | 7 -> 7 | 0 | STRICT_EQUAL |
| u03_unsized_hex_upper | 72/74/74 | 75/81/81 | 7 -> 7 | 0 | STRICT_EQUAL (was CMP_FAIL) |
| u04_unsized_hex_no_base_type | 62/64/64 | 65/71/71 | 7 -> 7 | 0 | STRICT_EQUAL |
| u05_unsized_hex_int_base | 66/68/68 | 69/75/75 | 7 -> 7 | 0 | STRICT_EQUAL |
| u06_unsized_hex_successor_as_size | 72/74/74 | 75/81/81 | 7 -> 7 | 0 | STRICT_EQUAL |
| u08_sized_hex_signed | 72/74/74 | 75/81/81 | 7 -> 7 | 0 | STRICT_EQUAL (was CMP_FAIL) |
| u09_unsized_hex_two_variables | 102/104/104 | 107/114/114 | 8 -> 8 | 0 | STRICT_EQUAL |
| u10_unsized_hex_port_size | 86/95/95 | 89/105/105 | 17 -> 17 | 0 | STRICT_EQUAL |
| u11_unsized_hex_enum_in_module | 58/58/58 | 61/65/65 | 4 -> 4 | 0 | STRICT_EQUAL |
| u12_unsized_hex_instantiated_child | 152/156/156 | 158/178/178 | 21 -> 21 | 0 | STRICT_EQUAL |
| h03_importer_imports_a_constant_by_name | 126/109/109 | 129/115/115 | 4 -> 4 | 0 | CMP_FAIL (residue) |
| h04_importer_imports_another_type | 124/125/125 | 127/131/131 | 5 -> 5 | 0 | CMP_FAIL (residue) |

### Form cross (`scratch gen4.py`, `gen5.py`)

The value forms crossed are:

- `'h`, `'H`, `'b`, `'B`, `'d`, `'D`, `'o`, `'O`;
- sized `8'h`, `8'H`, `8'b`, `8'd`, `8'o`;
- `8'sh`, `'sb`, with underscores `'h0_6` and `8'b0000_0110`;
- plain `6`, a package parameter `P`, a cast `8'('h6)`, `$rtoi(6.0)`;
- 40 bits `40'h6`, unsized at a 40-bit base;
- an `x` member beside the value;
- the one-digit `'b1`, `'B1`, `'sb1`, `'b01`, and `1'b1` (rejected by
  slang).

The places crossed are a variable, two variables, a port, a function
argument, a typedef, a struct member, a parameter, two dimensions,
`[LD:0]`, `[0:LD-1]`, a module enum, a `$unit` enum, and two instances.
The implicit successor of every form was crossed at a variable, a port, a
module enum and two instances.

That is 408 + 52 cells, plus the 16 sendback cells, the 26 held-out lc650
cells and the 197 first-round cells: 699 cells in both modes.

| measure | default | elaborated |
|---|---|---|
| right -> wrong | 0 | 0 |
| wrong -> right (fix7 grid) | 370 | 370 |
| dump diff away from golden | 0 | 0 |
| beyond golden rose / urnew / rnew | 0 / 0 / 0 | 0 / 0 / 0 |

Switch-off identity on all 699 cells, both modes:

- `R11U650_OFF=1` and the four law switches give the pristine bytes.
- `R11V650_OFF=1` and the nine fix switches give the implementer's bytes.
- That holds in 1378 of 1378 runs that write a database. The other 20 runs
  are the `1'b1` cells, which slang rejects for both binaries.

The fix7 and fix8 binaries differ in bytes only on the `'b1`/`'B1` cells.

### Abstentions and residues (second round)

- Octal values (`'o6`, `'O6`, `8'o6`): golden folds UINT; ours writes the
  enum_const differently. The law abstains: X/o__var, X/O__var.
- `$rtoi(6.0)`: golden folds `INT:0`, Surelog's own evaluation. Base
  bytes: X/real__var.
- A package parameter as the value: line shift only; the cell keeps the
  base's verdict (X/param__var).
- A parameter's dimension: § dimFoldNotAtParameter650v, the base's bytes
  (X/h__param, b__param, hs__param).
- u01 and Y/tb1__var, tB1__var, b1_value: the enum_const `'b1` itself at
  size 1 in golden, -1 in ours (older, outside the fold); the fold equals
  golden.
- sendback h03 and h04: the base's own surplus, an enum copy instanced at
  an importer golden does not write. Beyond golden is equal before and
  after, and urnew is 0. Not this pass's law.

### Second-round prediction (written before the gate)

- probe: only-fresh = 35 + 132 = 167; nothing else.
- uhdm2rtlil: the same 4 conversions.
- surelog and svtests: no verdict mover.
- Content against the first gate: the rows where an unsized based enum
  value sizes a dimension lose the leftover constant in the elaborated
  view. Rows with a parameter's dimension of that kind keep the base's
  bytes.

### Second gate (verified2.bin, md5 8031471e473d9cdb7bb6643f7680c51b)

The off-run before it (probe, `R11U650_OFF=1 R11V650_OFF=1`): regressions=121,
all the pass's own fresh cases (121 of 167 equal only with the laws);
changes=0 on committed rows.

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

| stage | result |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=167 (35 + 132) |
| surelog | regressions=0 conversions=0 changes=0 |
| uhdm2rtlil | regressions=0 conversions=4 changes=0: paramod_struct_default_array_fill and varsel_flat_alias_elem_write, default and testflags, CMP_NOTEQUAL -> CMP_EQUAL |
| svtests | regressions=0 conversions=0 changes=0 (BOTH_REJECT=330 DIFFERENT=172 EQUAL=1787 SLANG_ONLY=1 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1) |

As predicted; the same lines as the first gate except only-fresh.

### Second content scan against control 1faf39aff

383 -> 429 moved: 167 fresh (ONLY_SWEEP), 208 NOT_EQUAL, 54
STRICT_NOTEQUAL and 1 RAW_STRICT_EQUAL. The set of moved rows and their
statuses is the first round's, row for row (263 rows), so the first
round's reading of every open mover stands (section 6).

Against the first round's gate, byte for byte over the suite rows (4599
databases): 173 differ, all sv-tests rows that carry the
work directory's name (`.../gate3/...` in the `builtin.sv` file name).
For 171 of them, the dumps are identical once that name is normalized. For
the other two (tnoc, uvm_test_init), whose dumps are too large to read in
time, the object-key multisets are identical. The second round changes no
suite database's content; it moves only probe cases.

## Third round (sent back at the landing check again)

The second-round binary left new unreached constants when the sized
declaration stands in a GENERATE scope (lc650 sendback3 g01: three
iterations; g03: a module instantiated under a generate-if), for an
unsized value only.

### Cause

UHDM's `constant::DeepClone` (clone_tree.cpp) copies a constant only when
`uniquifyTypespec()` is on or its vpiSize is -1; any other constant is
shared. So the elaborator shares a sized fold, or the base's constant,
between generate-scope copies. It gives every copy its own copy of an
unsized fold, parented at that copy's operation.

The adjuster then replaces each copy, as it replaced the original, and
the copy is referenced by nothing: g01 has three `constant ^operation`
unreached, one per iteration; g03 has one. § dimFoldAdjusterLeftoverErased650v
erased only the constants the fold itself wrote, so it never saw these
copies.

### Fixes

| law | switch | what |
|---|---|---|
| § dimFoldAdjusterLeftoverClonesErased650v | `R11V650_DIMFOLDGCCLONE_OFF` | in the same collector, after the adjuster: a constant that is a copy of a fold constant (same file, span, value and decompile, vpiSize -1), unreached by the design walk, with no typespec and no longer an operand of the operation that is its parent, is erased. The adjuster's replacements are reached and stay. |
| § dimFoldNotInProceduralScope650v | `R11V650_DIMFOLDPROC_OFF` | a PROCEDURAL local (a task's or a function's, automatic or static, a named block's in an `initial`) keeps golden's `ref_obj LD` in every value form (V/<sub>__<form>, sendback3 g06). The law abstains and the base's bytes stay. Before this, the unsized fold moved the elaborated view away (22 -> 24 dump lines). A subroutine's formal argument is not a local; golden folds it (X/h__farg). |

### Measure

Every cell, both modes, is measured over all objects per key:

- objects beyond golden;
- the total count, of golden, the base and the patched file;
- unreached objects (`tool/unreach`) beyond the base's (`urnew`);
- reached keys above golden's and the base's (`rnew`);
- objects beyond golden among the REACHED objects only (`rbeyond`).

### The landing check's table on the shipped binary

The default view's counts are unchanged.

| cell | elaborated g/p/n | beyond golden p -> n | urnew | reached beyond golden p -> n | verdict, elab. |
|---|---|---|---|---|---|
| g01_generate_for_three | 172/181/184 | 10 -> 13 | 0 | 2 -> 1 | STRICT_EQUAL |
| g01 _sized / _plain / _implicit | 169/181/181 | 13 -> 13 | 0 | 1 -> 1 | STRICT_EQUAL |
| g03_child_in_generate_if | 121/140/141 | 20 -> 21 | 0 | 3 -> 3 | STRICT_EQUAL |
| g03 _sized / _plain / _implicit | 120/140/140 | 21 -> 21 | 0 | 3 -> 3 | STRICT_EQUAL |
| g08_same_constant_two_dims | 81/88/88 | 8 -> 8 | 0 | 3 -> 1 | STRICT_EQUAL |
| g06_task_local | 98/104/104 | 8 -> 8 | 0 | 2 -> 2 | CMP_FAIL (base's bytes) |
| g02_interface_variable | 90/94/94 | 5 -> 5 | 0 | 2 -> 1 | CMP_FAIL |

In g01 and g03 the total is above the base's by 3 and 1, and beyond golden
rises by the same. These are REACHED objects, the adjuster's per-scope
replacements, and golden holds the same ones.

- The unreached sets equal the base's per key (urnew 0).
- No reached key is above golden's and the base's (rnew 0).
- Reached beyond golden does not rise (g01 2 -> 1).
- The base shares one sized constant between the scopes; golden, like the
  patched file, holds one per scope.
- Golden holds exactly as many more objects for the unsized form than for
  the sized one (g01: 172 against 169; g03: 121 against 120) as the
  patched file does (184 against 181; 141 against 140).
- Beyond golden rises only because the base's own unreached `constant ^-`
  leftovers (4 in g01) share golden's key.

g02's two remaining lines: golden binds `vpiActual enum_const LD` on a
reference in the interface's definition-view dimension; ours leaves it
unbound in the base and the patch alike (an older difference, residue).

### Where-cross (`scratch gen6.py`, 190 cells; `gen5`-style V grid, 15 cells)

**Places:**

- generate-for with 1, 2 and 3 iterations; nested generate loops;
- generate-if; generate-case; an unnamed generate block;
- a module instantiated in a generate-if and in loops of 2 and 3;
- an instance array of 2;
- an interface instance, and an interface inside a generate block;
- a program; a module two levels deep; a bind.

**Declarations:** a variable, a net, a port dimension, a typedef, a struct
member, two dimensions.

**Enum homes:** a package, `$unit`, the module, the generate block.

**Forms:** `'h`, `'b`, `'d` unsized, with `4'h3` and `3` as controls.

**Procedural locals:** automatic and static tasks and functions, a block
in an initial, for `'h`, `4'h3` and `3`.

The whole grid, with the 699 earlier cells and the 11 sendback3 cells, is
915 cells in both modes:

| measure | default | elaborated |
|---|---|---|
| right -> wrong | 0 | 0 |
| dump diff away from golden | 0 | 0 |
| wrong -> right | 520 | 520 |
| urnew / rnew / reached beyond golden rose | 0 / 0 / 0 | 0 / 0 / 0 |
| total above the base | 0 | 75 cells: generate scopes with an unsized value, all reached and golden's (above) |

In every one of the 96 unsized/control pairs of the where-cross (var,
package enum), ours(unsized) - ours(control) equals golden(unsized) -
golden(control).

Switch-off identity on all 915 cells, both modes:

- `R11U650_OFF=1` and the four law switches give the pristine binary's
  bytes.
- `R11V650_OFF=1` and the eleven fix switches give the implementer's bytes.
- That holds in 1810 of 1810 runs that write a database. The other 20 are
  the `1'b1` cells slang rejects.

### Residues (third round)

- Procedural locals: § dimFoldNotInProceduralScope650v, the base's bytes;
  the cells stay CMP_FAIL (golden's `ref_obj LD`, older).
- g02: the interface listing's unbound `LD` reference (older).
- The base's own unreached constants at the dimension (the elaborator's
  mints): the same per key in the base and the patch; golden has none.

### Third-round prediction (written before the gate)

- probe: only-fresh = 35 + 176 = 211; nothing else.
- uhdm2rtlil: the same 4 conversions.
- surelog and svtests: no verdict mover.

### Third gate (verified3.bin, md5 d7c3b8d55b2e3a03d51c0436f7e8c65e)

The off-run (probe, `R11U650_OFF=1 R11V650_OFF=1`) gave regressions=165,
all the pass's own fresh cases; changes=0 on committed rows.

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

| stage | result |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=211 (35 + 176) |
| surelog | regressions=0 conversions=0 changes=0 |
| uhdm2rtlil | regressions=0 conversions=4 changes=0 (the two targets, default and testflags) |
| svtests | regressions=0 conversions=0 changes=0 (EQUAL=1787 DIFFERENT=172 BOTH_REJECT=330 SURELOG_ONLY=48 SURELOG_CRASH=7 SLANG_ONLY=1 TIMEOUT=1) |

As predicted.

### Third content scan against control 1faf39aff

473 moved: 211 fresh, 208 NOT_EQUAL, 54 STRICT_NOTEQUAL and 1
RAW_STRICT_EQUAL. Row for row, the moved set is the first and second
rounds' (263 rows).

Against the second gate, 173 suite databases differ in bytes. They are
the same 173 sv-tests rows that carry the work directory's name, and all
173 have identical object-key multisets. The third round changes no
suite database's content.

## Landing check (master, land-change 1a)

Run on the head after passes 653 and 654, the landing binary against
the binary of that head, both modes. The first two landing checks sent
the pass back (the second and third rounds above); this is the third.

54 held-out cells under `landing/`: 26 on the number and combination of
what each law acts on (`f*`, `h*` and the others of the first check),
12 on the form of the constant (`u*`: unsized binary, decimal and hex,
sized wider than the base, no base type, an `int` base, two variables,
a port, an enum in the module, an instantiated child), 8 on where the
declaration stands (`g01` to `g08`: a generate-for with three
iterations, an interface, a child in a generate-if, a typedef with two
variables in two instances, packed and unpacked together, a task
local, a struct member in two variables, one constant in two
dimensions), 6 forms of g01 and g03 (`_plain`, `_sized`, `_implicit`)
and a twin pair for the procedural clause (`twin_task_body`,
`twin_task_local`: one declaration, in the module body and in the
task).

| | default | elaborated |
|---|---|---|
| cells with a golden | 53 | 53 |
| STRICT_EQUAL on the base | 1 | 1 |
| STRICT_EQUAL on the landing binary | 44 | 44 |
| nearer golden, not equal (u01, g02, g05, h03, h04) | 5 | 5 |
| the base's bytes (g04, g06, g07, twin_task_local) | 4 | 4 |
| further from golden than the base | 0 | 0 |

`u07` (a sized value wider than the enum's base) gives no golden.

Objects, all of them, by the object lister and split by the listener
walk into reached and unreached: in every cell of both modes the
unreached objects of the landing binary are the base's, key for key
(no difference in 154 cell runs); the reached objects beyond golden do
not rise in any cell and fall in most (2 to 1 where the fold acts);
golden's reached objects that ours lack fall or stay. The total stands
above the base's in two elaborated cells and their unsized forms only:
`g01` 172 / 181 / 184 (golden / base / landing) and `g03`
121 / 140 / 141. The three and the one are reached constants golden
holds as well, one per generate-scope copy where the base shared one;
golden's own count rises by the same number from the sized form to the
unsized one (169 to 172, 120 to 121). The key-level count (objects
beyond golden 10 to 13 and 20 to 21) reads them as surplus because the
base's own unreached constants stand under the same key; the split
shows they are not.

The first clause pair of every law of both tables rerun (29 cells with
the third round's pairs): every pair reads as its line says. The pair
of § dimFoldNotInProceduralScope650v varies the enum beside the place,
so the twin above stands for it: the module-body declaration converts
(STRICT_EQUAL in both modes), the task local keeps the base's bytes.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. uhdm2rtlil: paramod_struct_default_array_fill and
varsel_flat_alias_elem_write from CMP_NOTEQUAL to CMP_EQUAL in both
modes (1458 of 1591); no other suite row and no sv-tests row changed
its status; downstream unchanged; probe: the 211 new cases, no
existing case moved.

Content scan against the control sweep of the head (278 pairs moved:
the 211 new cases, the four converted rows and 63 more), each of the
63 read against golden before and after:

| rows | what moved | against golden |
|---|---|---|
| 44 cases of pass 624 (equal) | the end of a parameter's struct copy | with `--canon-fullname 2` (no excuse for a typespec copy) the control reads STRICT_NOTEQUAL endline against golden, the sweep STRICT_EQUAL (a02, a06 read) |
| array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default (equal, d/t) | the same end | the same reading: STRICT_NOTEQUAL endline before, STRICT_EQUAL after |
| elem_copy_field_write_alias (open, d/t) | the same end | the first difference and every object key unchanged |
| union_array_elem_member_write (open, d/t) | the folded size | the first difference (the size constant, `UINT:3` against golden's `INT:3`) is gone; the row now first differs at `union_var work@dut.evt`; object keys unchanged |
| ibex_cs_registers, ibex_top, ibex_top_tracing (open, d/t) | the instance of the enum copies under struct members | first difference and object keys unchanged (698, 5950, 7364 beyond golden before and after); the copies read in section 6 |
| Tnoc (Surelog suite d/t, sv-tests; open) | the same | first difference and object keys unchanged |
