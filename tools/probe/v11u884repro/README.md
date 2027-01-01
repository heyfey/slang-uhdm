# Pass 884, verifier (v11u884repro): ACCEPT-WITH-FIX, per law

Direction everywhere: golden = Surelog v2.3 (LHS, `<`), ours (RHS, `>`).
Base = the pushed head 7e26ef7dff (every pass up to 880); the implementer's
patch was moved onto it (`git apply -3`, no marker).  Cells: both views
(definition `-parse` / default; elaborated `-elabuhdm` / `--elabuhdm`), the
harness's accept options, judged by the strict comparator and by object keys
(idlist23: type, name, line:col, parent type and name): `new` = keys of the
verified database that neither golden nor the base has.

| law | verdict | what changed |
|---|---|---|
| § emptyGenArmNoScope884 | ACCEPT-WITH-FIX | § emptyArmDirectNest884v: abstains where the arm's conditional is directly nested (7 cells of mine where the implementer's law dropped a scope golden writes) |
| § arrPortLitActual884 | ACCEPT-WITH-FIX | § arrPortLitParen884v: a parenthesized literal (one more cell equal); the written-actual lookup it copied from pass 662 is now one lambda both read |
| § lvPathMidIdxElem884 | ACCEPT-WITH-FIX | § lvPathMidIdxRoot2D884v: abstains on a `$root.` head and on an element with two selects (2 cells with a key neither golden nor the base has) |

## 1. Reproduction

- The merge: passes 879 and 880 changed other hunks of src/ModuleEmit.cpp
  (the real arm of a continuous assignment, the place of a port's array
  typespec and of an implicit net); the pass's hunks stand in
  `emitModuleArray`'s port loop, the `emitBlock` lambda and two arms of
  src/ExprEmit.cpp, none of which 879 or 880 touched.  Every implementer cell
  (45 cases under tests/probe/r11u884repro, 7 residues) reads on the moved
  binary (rebased.bin) exactly as the implementer's README says, both views
  (104 runs): the merge changed nothing.
- Switch-off identity on 177 cells (the implementer's and mine), both views:
  `R11U884_OFF=1` gives the base binary's bytes in 354 of 354 runs;
  `R11V884_OFF=1` gives the implementer's (rebased.bin) bytes in 354 of 354.
- Neighbours: 6314 cells (the implementer's 5760 of passes 9 to 878 plus
  the probe directories of 866, 879, 880, 882), both views, base against
  verified, byte for byte: 12628 runs, no exit status changed, 16 runs (8
  cells) differ, all under tools/probe (evidence, not gated: this is why the
  implementer's gate showed no probe conversion):

| cell (tools/probe/...) | base d | verified d | new keys |
|---|---|---|---|
| r11u877repro/cases/M/m5_emptycase | CMP_FAIL | STRICT_EQUAL | 0 |
| r11u877repro/cases/M/m6_genarr_lhs | STRICT_NOTEQUAL fullname | STRICT_EQUAL | 0 |
| r11u878repro/cases/R/r24_array_attr | CMP_FAIL | STRICT_EQUAL | 0 |
| r11u878repro/cases/R/r31_array_empty_terminal | CMP_FAIL | STRICT_EQUAL | 0 |
| v11u674repro/cases/U/u06_consts | CMP_FAIL | STRICT_EQUAL | 0 |
| v11u878repro/cases/AER/aer_ord_const | CMP_FAIL | STRICT_EQUAL | 0 |
| v11u864repro/cases/A/a11_literal | CMP_FAIL go/oo 4/0 | CMP_FAIL 2/0 | 0 |
| v11u662repro/landing/i05_concat_and_literal_actuals | CMP_FAIL 14/2 | CMP_FAIL 10/2 | 0 |

  (the elaborated view moves the same way.)  The implementer's "about 46
  cells with other bytes but identical dumps" did not reproduce: with both
  binaries writing to fixed output names every other run is byte-identical
  (no cell differs in bytes only).

## 2. The attack grids (held out: written from the axes, not from the targets)

177 cells (the implementer's 52 and 125 of mine), both views.  Breaks found
on the moved binary: 7 cells where § emptyGenArmNoScope884 drops a scope
golden writes (STRICT_NOTEQUAL col -> CMP_FAIL), 2 cells where
§ lvPathMidIdxElem884 writes a constant parented to a bit_select golden does
not have.  On the verified binary: 0 cells right before and wrong after,
`new`=0 in every cell of both views, every exit status 0 (ours, uhdm-dump;
the comparators exit 0, 1 or 255 = not equal, no signal).  Cases that read
STRICT_EQUAL on the verified binary are under tests/probe/v11u884repro
(63), the rest under tools/probe/v11u884repro/cases (41).

### 2a. § emptyGenArmNoScope884: construct x arm x follower

Follower = `if (1) begin logic f; end` after the construct; golden's name for
it is genblk<n> by the position of its construct in every cell (genblk2
after one construct, genblk3 after two), with an empty arm before it as with
an arm with a member (ve31/ve30, ve26/ve26p, ve16/ve16p).  The numbering is
slang's: the block's name is given when slang creates it, before `emitBlock`
decides to write it, so the skip comes after every numbering text
(shiftGenName9, unnamedStmtBlocks9, genResetName9, genBlkShift877,
genBlkSurelogCount877 count constructs and process blocks, not written
scopes): no second text decides what "empty" is.

| cell | construct / arm | golden | base | verified |
|---|---|---|---|---|
| e03, ve31 | if, `begin end` | no scope | scope (CMP_FAIL) | EQUAL |
| ve02 | if, `begin /* c */ end` | no scope | CMP_FAIL | EQUAL |
| ve01 | if, `begin ; end` | scope at the `;` | col | SAME (a member: law does not fire) |
| ve03 | if, only a genvar | scope | col | SAME |
| ve04 | if, only a typedef | scope | EQUAL | SAME |
| ve05 | if, `begin begin end end` | scope | EQUAL | SAME (emptiness is not recursive) |
| ve29 | if, `begin begin ; end end` | scope | EQUAL | SAME |
| ve06 | if, only an untaken if | scope | EQUAL | SAME |
| ve34 | if, only a named empty block | scope | EQUAL | SAME |
| ve08, ve09 | empty arm untaken / taken arm empty-else untaken | taken arm's scope | EQUAL | SAME |
| ve18 | both arms empty | no scope | CMP_FAIL | EQUAL |
| ve10 | inside `generate ... endgenerate` | no scope | CMP_FAIL | EQUAL |
| ve13, ve14, ve33 | case multi-value item, default taken, case inside a for | no scope | CMP_FAIL | STRICT_NOTEQUAL fullname (an untaken arm's member `.q`, the base's too) |
| ve15 | module instantiated twice (P=1 / P=0) | | CMP_FAIL | EQUAL |
| ve20 | inside a for body, with a follower | | CMP_FAIL | EQUAL |
| ve32 | in an instantiated submodule | | CMP_FAIL | EQUAL |
| ve25, ve11 | an interface / a program (only the definition) | | EQUAL | SAME |
| ve12 | an if holding the empty if and a member | no inner scope | CMP_FAIL | EQUAL |
| ve41 | a NAMED arm holding only the empty if | no inner scope | CMP_FAIL | EQUAL |
| ve42 | a for body holding only the empty if | no inner scope | CMP_FAIL | EQUAL |
| ve47 | a named bare block holding only the empty if | | CMP_FAIL | EQUAL |
| ve37 | final else of an else-if chain | no scope | CMP_FAIL | EQUAL |
| ve35, e18 | a middle else-if arm | wrapper at the if (877v) | col | SAME |
| ve40 | an if as an if's direct body | wrapper | col | SAME (877v) |
| **ve07** | an unnamed if arm holding only the empty if | `genblk1` 3:21-3:42 AT THE INNER IF | 3:33-3:42 (col) | moved: CMP_FAIL; verified SAME |
| **ve21** | a case item whose body is the if | `genblk1` 3:16-3:32 at the if | CMP_FAIL | moved: dropped; verified SAME |
| **ve22, ve38, ve39, ve43** | case item `begin if end`; `if (1) case`; `if (1) begin case end`; bare block holding only the if | scope at the nested construct | col | moved: CMP_FAIL; verified SAME |
| ve44, ve45, ve46 | else holding only an if; `else case`; `default : if` | scope at the nested construct | col / fullname | SAME |
| ve48 | bare block holding the if and a member | | CMP_FAIL | CMP_FAIL, nearer (gn 48 -> 37), new=0 |
| e14 | a labeled arm `l: begin end` | | CMP_FAIL | SAME (abstains; residue) |

Golden's rule: an unnamed `begin end` arm with no member of a conditional
generate gets no scope, UNLESS its conditional is directly nested in
another arm (27.5): then golden writes the scope at the nested construct,
whatever the arm holds, and the base writes it at the arm (a span residue
that is pass 877's wrapper, not this law's).  Coverage: of 27 cells where
golden leaves the empty arm out, the verified law reproduces 27 (3 still
differ in an untaken arm's member name, the base's residue).

### 2b. § arrPortLitActual884: the actual's form x the array

| cell | actual / array | golden's port on the array | base | verified |
|---|---|---|---|---|
| a01, va03p | `1'b1`, module array | listed, constant without parent | none | EQUAL |
| va04, va05, va06 | `'x`, `1'bx`, `'z` | listed | none | EQUAL |
| va17, va32 | `[2][2]`, `[0:1]` | listed | none | EQUAL |
| va21, va23 | ordered with a net beside it; an interface array ordered | listed (nameless) | none | EQUAL |
| va31 | two arrays | listed | none | EQUAL |
| va29 | `((1'b1))` parenthesized | listed, the constant 5:18-5:22 inside | none | implementer: none; verified EQUAL (§ arrPortLitParen884v) |
| va20 | `2'b10` on two 1-bit ports (one slice each, no broadcast) | listed | none | listed; CMP_FAIL elsewhere (per-instance HighConn), nearer 4/0 -> 2/0 |
| va07, va08, va09, va12 | `1 + 1`, `-1`, `{1{1'b1}}`, `1.5 * 2.0` | listed | listed (pass 662's operation / pass 420's concatenation) | SAME |
| va14, va15, va16 | a hierarchical name, a parameter, a genvar | listed | listed (a symbol) | SAME |
| va13 | `.x()` | not listed | EQUAL | SAME |
| va10 | `f()` | listed: func_call | none | SAME (residue) |
| va11 | `int'(1)` | listed: operation, ref_typespec `work@top.u.x` | none | SAME (residue) |
| a13 | `2ns` | listed, UINT 2 | none | SAME (residue) |
| va03 | `1'b1` at an array of an undefined module | listed, constant without parent | no port on the stub array | SAME (pass 866/882's writer: residue) |
| va18 | a gate array `and g [1:0] (o, 1'b1, a)` | | EQUAL | SAME |
| va19 | a UDP array | | CMP_FAIL | SAME |
| va24, va26a, va30 | `8'sd5` / `8'hA5` into int, `1` into logic | slang rejects (`cannot connect ... to each port`) | | |

Golden's rule: EVERY written actual of an array's port is listed, compiled
from its syntax (the definition's port holds it without a parent, as a
single instance's and a stub instance's port do: va01, va02, the same
unparented constant from the three writers).  Ours is a list of forms in
four texts of one loop: a symbol (the base), a concatenation (420, module
arrays), an operation (662, module arrays), a literal (884, both).  Not
listed yet: a function call, a cast, a time literal, the stub array.  So the
rule is written as a list with one more entry; the merge pass should make
the port loop list every written actual and hand the HighConn to one
compiler of the written syntax (the forms this pass adds are the ones that
compiler already gives).  The ordered-position lookup that 662 and 884 each
carried is now one lambda (`writtenActualA`, identical bytes with 884 off).

### 2c. § lvPathMidIdxElem884: position x head x index x element

Golden's line on m01 (`assign i_mem.row[0].v = ...`): the head `ref_obj
(i_mem) 8:16-8:19` (on the `row` token), `bit_select
(work@top.i_mem.row[0].v.row) 8:16-8:22` with `|vpiFullName:
work@top.i_mem.row[0].v.row` (the reader's chain name, the base stores
`i_mem.row[0]`), its `constant 8:20-8:21` with `vpiParent: bit_select`.  On
the right side (m02) golden writes `bit_select (i_mem.row[0]) 8:20-8:23`, the
constant without a parent: two forms of one path by side.

| cell | position / head / element | golden | verified |
|---|---|---|---|
| m01, m03, m12, vm08, vm10, vm11, vm23, vm24 | cont, `=`, `<=`, `+=`, `<= #1`, concat left side, in a function, always_ff | the law's form | EQUAL (base STRICT_NOTEQUAL) |
| vm03-vm06 | force, release, procedural assign, deassign | the law's form | EQUAL |
| vm01, vm02, vm09, vm12 | output port actual, task output argument, for initializer, `$readmemh` argument | the right side's form | SAME, EQUAL |
| vm07, vm33, vm34 | `++` / `--` / prefix `++` operand | the law's form | SAME (ours keeps the right form: residue) |
| m08, m15, vm30 | a head indexed by a literal / a genvar | the base's form | SAME |
| vm18, vm18s | an upward head `top.` | the law's form | EQUAL |
| vm17, vm17s | a `$root.` head | another form: `bit_select (0)`, hier_path `$root.top.i_mem.row0.v` | moved: a constant parented to `bit_select row` (new key); verified SAME |
| vm28, vm22, m11 | element in third place; followed by an array select; two indexed elements | the law's form | EQUAL |
| vm19, vm21 | the LAST element (an array variable, a packed array) | the base's form | SAME |
| vm20 | a struct-array element `sa[0].f` | the law's form | SAME (not reached: residue) |
| vm32 | a path ending in a part select | the law's form | SAME (residue) |
| vm27 | `m.u[0][1].v` (two selects) | var_select `u` with both constants | moved: constant parented to a bit_select (new key); verified SAME |
| vm27p | `m.u[1].v` | the law's form | EQUAL |
| vm13-vm16 | index a parameter / localparam / `0 + 1` / genvar | bit_select with the index under it | SAME (base CMP_FAIL: residue) |
| vm29, vm31 | an interface-port head; an interface array then a block | | CMP_FAIL, nearer, new=0 |

Golden's rule: on the left side of an assignment statement (not a port
actual, not a subroutine argument), an element after a plain head with a
single index is the trailing select's form.  The law's four properties each
have their pair (m01/m02 side, m08/m01 head, vm27/vm27p one select,
vm19/m01 not the last); the indexed-head clause (found by a neighbour's
regression) is golden's boundary on its own pair m15/m16.  It stands at two
sites whose predicates are written twice with different names
(`ci > 0 && inLhs && !lvIdxParent154(parent) && head unindexed` in the
element-select builder, `i > 0 && inLhs && selName157 && !baseIndexed9` in
the HierarchicalValue arm): the same text twice.  In pass 877's path table
(tools/probe/v11u877repro/README.md) this law fills the left-side row of
"element with a literal index"; with hierPathHeadIndexExpr877,
hpElemSelName154 and hpLitIdxElemBitSel518 four predicates now decide the
form of one path element in one arm: golden is regular (one form by side,
one by head), so one table-driven element builder (side x head x index form
x position) should replace them in a merge pass.

## 3. Fixes (verifier)

- § emptyArmDirectNest884v (`R11V884_NESTARM_OFF`, src/ModuleEmit.cpp
  `armDirectNest884v`, read in the empty-arm predicate): the law abstains
  when the arm's conditional (if or case) is a case item's or default's
  body, a case written as an if's or else's body, or the one member of an
  unnamed block that is not a loop body.  Pairs ve07/ve12, ve47/ve43,
  ve42/ve43; residues ve21, ve22, ve38, ve39, ve44-ve46.
- § arrPortLitParen884v (`R11V884_ARRLITPAREN_OFF`, emitModuleArray): the
  literal inside parentheses is the literal.  Pair va29/va03p.
- § lvPathMidIdxRoot2D884v (`R11V884_LVMIDROOT2D_OFF`, the three places
  of § lvPathMidIdxElem884): abstains on a `$root.` path and an element with
  two selects.  Pairs vm17/vm18, vm27/vm27p.
- Merge: the written-actual lookup of emitModuleArray (662's and 884's copy)
  is one lambda `writtenActualA`; with R11U884_OFF the bytes are the base's.

## 4. The rows (item b)

| row | first key left on the verified binary | mechanism |
|---|---|---|
| Verilator/t_interface_gen5.v d | golden's second scope `work@top.my_intf` lists the FIRST block's cont_assign | SURELOG BUG (below): not copied |
| Verilator/t_dpi_string.v d | golden `named_begin DSM` (under the gen_region) with `assignment 14:17` to `string_var SOME_STRING`; ours the variable under a gen_scope (go 7, oo 0) | a named block with a string variable directly in a generate region: no law writes a named_begin there |
| Verilator/t_gen_alw.v d | the ref_obj `j` of `for (j = 0; ...)` in a process of a generate-for: golden unbound, ours bound to `integer_var work@t.test.j` (the keys that differ are parents: constants of a part_select 14:25, 14:27, a logic_typespec 24:4) | the gen-scope process binding of ExprEmit's NamedValue arm binds a module variable golden leaves unbound: a target (golden's rule not yet measured on pairs) |
| Icarus/ivltests/const3.v d,t | ref_typespec under the constant operands 23:25, 23:32: full name (strict only) | M7 |
| Verilator/t_cast.v d | constants 45:19 / 47:21 under `$signed` / `$unsigned` (parent), the typedef copy `tocast_t` 9:12 | M7 |
| Verilator/t_inst_signed.v d | ref_typespec of `3'sh7` in the definition `sub`: golden `work@t.sub` (the instance's path), ours `work@sub` (no key differs) | M7 |
| UtdSV/efc_lib.v d,t | golden a module_array `u_lat` of the undefined module `bw_u1_scanlg_2x`, ours none (keys the same as the base's) | the stub array writer (passes 866/882): the same as cell A/va03 |
| Verilator/t_mod_interface_array1.v d | golden an interface_array `tl_intf [N]` with its interface_inst elements, ours none (keys the same as the base's) | not reached by § arrPortLitActual884 |

### Surelog bug confirmed: t_interface_gen5 (G1)

Minimal source (tools/probe/v11u884repro/cases/R/b1_two_bare_same_inst):
two bare generate blocks, each holding `intf my_intf ();` and `assign
my_intf.val = ...`.  Golden names both blocks `work@top.my_intf` and the
second scope (9:12-12:6) lists `cont_assign 7:12-7:30`, the FIRST block's
statement, beside its own (11:12).  With the second instance named `other`
(cases/R/b2_two_bare_diff_inst) each scope lists its own statement and the
cell is EQUAL.  IEEE 1800-2017 27.5 and 27.6: each generate block is a scope
of its own, named genblk<n>, holding its own items; a statement of one block
is not an item of another.  A wrong binding is not reproduced.

## 5. Gate (prediction written before the run)

Prediction: probe stage: 108 fresh cases (45 + 63), no conversion, no
change; surelog stage: the implementer's 5 CONVERSION lines and nothing
else (no row holds a nested empty arm, a `$root` left-side path with an
indexed element, a two-select element on a left side, or a parenthesized
literal on an array port among the open rows that moved); uhdm2rtlil and
sv-tests: no mover.

Gate on the verified binary (md5 55af1c466ca33a1f934bdbdfc18c3327, the
tree's build), `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`,
exit 0:

- census of deaths: runs=149058 deaths=4, all four on results/known_deaths.txt
  (slang v12.3): none the base does not have.
- probe: `regressions=0 conversions=0 changes=0 only-fresh=108
  only-committed=0` (the implementer's 45 and my 63).
- surelog: `regressions=0 conversions=5 changes=0`: t_interface_array_nocolon
  d, t_interface_gen12 d, t_var_xref_gen d, read_verilog_generate/top.v d
  and t: the implementer's five lines, as predicted.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- sv-tests: `regressions=0 conversions=0 changes=0` (the TIMEOUT row
  uvm_tb_build_ss_tb is the baseline's).

Content scan against control/base880 (two jobs, the strict comparator of
the pin): 77565 pairs, content moved 113 = the 108 fresh cases, the 5
conversion lines (their control databases read STRICT_NOTEQUAL / NOT_EQUAL
against the converted ones), and the two pairs every scan shows
(RAW_STRICT_EQUAL probe t07_nested_struct_dag16 and sv-tests tnoc).  No open
row of any stage moved: no uhdm2rtlil database changed bytes, so no
downstream verdict can move.

No independent second verifier; the implementer's numbers were reproduced
cell by cell above.

## Landing check (master, land-change 1a)

The verified patch applied without a conflict on the head that holds
passes 882 and 881 (the verifier's base held neither), and the delta
of src/ModuleEmit.cpp and of src/ExprEmit.cpp in the landing tree is
the verifier's line for line. The base binary of this check is the
landing build of pass 881, both views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`), written before
the verified patch was read:

| Cell | What it holds | Before | After |
|---|---|---|---|
| z01 | members of bare, labeled and named generate blocks | not equal | the same bytes, both views |
| z02 | generate case and if arms with empty bodies, null statements and unnamed blocks | CMP_FAIL, 2 objects only ours has | STRICT_EQUAL, both views |
| z03 | arrays of module and interface instances with a size, a range and a parameter | STRICT_EQUAL | the same bytes, both views |
| z04 | references through indexed generate blocks and instance arrays, casts, a signed child | not equal | the same bytes, both views |

z01 and z04 stay as far from golden as the base (9 and 8 objects only
ours has, the base's own); no cell holds a key neither golden nor the
base has.

Deaths: the patched binary was run on every source of the pass's four
directories (160 sources) in both views: every run exits 0.

Held cells (the landing cells of the earlier passes, 352 and 354 a
view): every one writes the same bytes before and after in each view,
except `v11u868repro/landing/z01`, which moves toward golden in both
views (objects only golden has 18 to 16 and 66 to 64, none only ours
has) and stays not equal (two of the elaborated view,
`v11u771repro/landing/z02` and `v11u793repro/landing/z03`, were
compared by hand: Surelog passed the cell runner's time limit on them
in this run). `v11u844repro/landing/z04` has no database on either
binary.

Own cells (156 a view): the 108 gated cases (45 of the implementer,
63 of the verifier) are STRICT_EQUAL after in both views (42 before).
Of the 48 evidence cells one is equal in the definition view and two
in the elaborated view, before and after; the others are the residues
the two READMEs name. By object keys 146 cell views are nearer to
golden, 166 the same, none further; none holds a key that neither
golden nor the base has, and no cell view holds a reached object
above golden's and the base's count.

### The landing gate

The landing binary, all five stages, exit 0, one gate with pass 881:

    probe       regressions=0 conversions=0 changes=0 only-fresh=199 only-committed=0
    evidence    runs=149876 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's rows are the ones the verifier's gate read: Verilator
t_interface_array_nocolon.v, t_interface_gen12.v and t_var_xref_gen.v
in the default mode, YosysTests frontends/read_verilog_generate/top.v
in both modes, and the 108 fresh probe cases (45 of the implementer,
63 of the verifier), all EQUAL. Content scan against the control
sweep of the head: the 218 moved databases are the 113 the verifier's
scan names and the 105 of pass 881's verifier, and none else.
