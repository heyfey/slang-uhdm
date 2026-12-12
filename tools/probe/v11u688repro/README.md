# Pass 688, verifier (v11u688repro)

Base 90d55eef4 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4),
the implementer's patch as it left the worktree. LHS / golden = Surelog
v1.96; RHS = ours. Judged by object identity: every object of golden, the
base and ours, with its parent chain, the typespec a reference or an
argument is bound to, and the object the listener walk reached it from
(two small readers built against the pinned UHDM for this pass; key counts
alone fold many objects into one key, see item 1).

## Verdict per law

| law | verdict |
|---|---|
| § pkgParamArgRebindTop688 | **ACCEPT-WITH-FIX**: wider than golden for a function declared outside the parameter's package; fixed by § pkgParamArgSameScopeFunc688v |
| § exportCloneCallArgOwnFormal688 | **ACCEPT** |
| § impPatFirstReadRefKeeps688 | **ACCEPT** |

The three converted suite rows still convert on the verified binary, both
modes: func_unpacked_table_arg_bit_accum, lrm_package_export (uhdm2rtlil),
AssignmentPatternInAssignmentPattern (Surelog). func_const_table_packed_elem_select
moves 22 to 14 keys as on the implementer's binary.

## The fix: § pkgParamArgSameScopeFunc688v (src/ExprEmit.cpp, switch R11V688_SAMEPKG_OFF)

The master's cell k04 (the parameter in `pp`, the functions in `fp` and in
the module) showed the break: golden leaves the elaborated `pp::T` typed by
its own `array_typespec` 2:14; the implementer's binary rebinds it to the
module function `loc`'s formal (`logic_typespec` 16:53), a binding golden
does not write. Minimal pairs (cases/A):

| cell | where `f` is declared | golden `pp::T` (elaborated) | base | implementer | verified |
|---|---|---|---|---|---|
| a05 | the parameter's package `pp` (a second package imported beside) | formal 3:51 | own 2:14 | formal | formal (STRICT_EQUAL d/t) |
| a01 | another package `fp` | own 2:14 | own (STRICT_EQUAL) | formal: **CMP_FAIL** (a regression) | own (STRICT_EQUAL d/t) |
| a07 | another package, explicit imports in the body | own | own (STRICT_EQUAL) | formal: **CMP_FAIL** | own (STRICT_EQUAL d/t) |
| a02 | the module (`loc`) | own | own | formal (CMP_FAIL before and after) | own (byte-identical to the base) |
| a09 | `fp`, which itself imports `pp::*` | `pp::T` own; fp's import copy of `T`: formal 6:51 | own / own | own / own | own / own (abstention, named) |

The law now records only when the callee's parent scope is the parameter's
package. With R11V688_SAMEPKG_OFF (or R11V688_OFF) the verified binary
writes the implementer's bytes (13 of 13 cells of grid A).

## The master's items, golden / base / patched (patched = verified binary)

1. **§ pkgParamArgRebindTop688 and the parameter's declared typespec (k03).**
   Not a loss of golden's objects; the master's key counts fold two
   different objects into one key. By identity (k03, both modes): golden
   holds ONE package-level `array_typespec` 3:14 for `T`: the one of the
   NON-elaborated package (`uhdmallPackages`, `vpiTop:0`), parented by that
   package's `T`, reached from it (the dump lists it under `\_weaklyReferenced`
   because the tree prints it nowhere in full). Golden's ELABORATED package
   (`vpiTop:1`) has no array typespec for `T` at all: its `T` points to the
   formal's `logic_typespec` 8:51 and no pre-rebind typespec survives. Ours
   keeps the same non-elaborated one (`array_typespec` 3:14 ^ T of the
   `top=0` package, elem `logic_typespec` 3:14). What the law drops is the
   base's OWN array of the elaborated `T` (with its elem `logic_typespec`,
   range 3:20 and constants 3:21, 3:23): golden has no counterpart. The key
   counts `constant 3:21 ^range` (golden 7 / base 7 / patched 6) and the
   `range`/`logic_typespec` keys drop below golden because of an older
   residue elsewhere: golden's definition module `work@dut` holds two
   separate copies of `T`'s typespec (`array_typespec` ^ref_typespec, each
   with its own elem `logic_typespec`, at the parameter and at the
   param_assign's operand); ours holds two `array_typespec` ^parameter 'T'
   SHARING one elem `logic_typespec` (ids in p01: 178 and 311 both elem 174).
   The base's surplus elaborated copy hid that shortfall in the key count.
   Writing the elaborated copy back would write an object golden does not
   have, so no fix; the residue is the older definition-module copy law's
   (not this pass's ground). The order-free line distance rises for the same
   reason (the dropped copy's full print matched golden's prints of the
   definition-module copies line for line). The same in every P cell
   (+3 golden-only keys, -3 ours-only keys) and in the converted row
   func_unpacked_table_arg_bit_accum (default): golden-only base -> patched
   gains `constant 2:21 ^range`, `constant 2:23 ^range`, `range 2:20
   ^logic_typespec` (the shared elem); ours-only loses `array_typespec 2:14
   ^parameter 'A2X'`, `logic_typespec 2:14 ^-`, `ref_typespec 0:0
   ^array_typespec` (the elaborated package's own copy, which golden lacks).
   go 5 -> 8, oo 33 -> 30, both modes; the row is STRICT_EQUAL.
   Reach per call (elaborated package parameter's typespec, golden / base /
   patched): k03 `T` 8:51 / own 3:14 / 8:51; `PT` 8:51 / own 7:13 / 8:51;
   `V` 4:14 own in all three (a constant, substituted); `S` 14:51 in all
   three (older law); `N` 6:14 in all three. k04 `pp::T` own 2:14 / own /
   own on the verified binary (the implementer's wrote 16:53, the break
   above), `pp::U` own in all three (qualified). "Not a constant" (p10/p18),
   "bare" (p01/p08), "whole right side" (p01/p06) reproduced on golden.
2. **§ impPatFirstReadRefKeeps688 (k05).** Golden DOES parent the two
   references. By identity the base -> patched change in k05 is exactly two
   references: the outer `ref_typespec` of `B`'s import copy (the parameter
   read as the override `leaf #(.P(B)) u1`) in `x0` and `x1`, from `^-`
   unnamed to `^operation 6:24`, named `work@top.x0` / `work@top.x1`,
   actual `pkg::attr_t`. Golden has both, with that parent, name and actual
   (both modes). The `^operation` key above golden (20 / 22 / 24 default,
   24 / 26 / 28 elaborated) comes from four references the base already
   writes and golden does not: the inner `cfg_t` references at operation
   5:45 under `x0.u0`, `x1.u0` (A as a port actual) and `x0`, `x1` (the
   localparam LA = A); the law does not touch them. The `^-` key (28 / 14 / 12)
   loses the same two. No over-keeping; im05, im06, a_port_named_same and
   AssignmentPatternInAssignmentPattern keep.
3. **§ exportCloneCallArgOwnFormal688 (k01, k02).** Per call site, the
   argument's bound typespec (alias name, span, package): every binding the
   law moves goes to golden's (the export clone's formal copy, alias `nib_t`);
   none moves away. k01: 7 call keys default, 16 elaborated; k02: `inc(a)`
   bare after the wildcard import and `top_pkg::inc(a)` (2 default, 4
   elaborated). Left as on the base, golden different: `dec` re-exported
   after an explicit `import other_pkg::dec` (bare and `top_pkg::dec`), the
   explicit-import module `m_expl` (`inc(t)`, `inc(a)`: the implementer's x16
   abstention), `flip`/`nxt` (struct/enum formals: the instance package of
   the typespec, another cause), and the definition module's `inc(a ^ 4'h3)`
   (golden binds no typespec on the operation; base and patched one each, a
   different alias: neither nearer). The objects' parent (golden's formal
   copies have a `ref_typespec` parent, ours none) is the same on base and
   patched. `base_pkg::inc(a)` in m_qual stays golden's (the rc04 abstention
   holds).
4. **Rows by identity** (tot g/base/patched, oo base->patched, go base->patched,
   idnew), both modes:
   func_unpacked_table_arg_bit_accum d 514/542/536 33->30 5->8 0, t 430/458/452 33->30 5->8 0 (item 1);
   func_const_table_packed_elem_select d 492/498/490 14->6 8->8 0, t 408/414/406 14->6 8->8 0;
   lrm_package_export d 599/563/563 30/30 66/66 0, t 515/479/479 same;
   AssignmentPatternInAssignmentPattern d 679/561/561 18/18 136/136 0, t 602/480/480 14/14 136/136 0.
   func_const_table_packed_elem_select, keys left (default): golden-only
   `import_typespec 'fct_pkg' 23:51 ^-` (ours ^module_inst x2: import_typespec
   parent), `int_typespec 9:13 ^ref_typespec` x4 (golden's copies of
   `RandWidth`'s int type), `logic_typespec 'fct_pkg::rand_perm_t' 10:11
   ^module_inst ''` and `'rand_perm_t' ^ref_typespec` x2 (ours ^module_inst
   'work@...' and ^parameter x2: the package 2-D typedef copies, pass 680's
   ground), ours-only `constant 0:0 ^-`.
5. **unit_typedef_bits_port_width.** The repro (a.sv, dut.sv, `surelog -parse
   -sverilog`) on the pinned Surelog v1.96 writes `ref_obj (work@b.op_e)`
   bound to a `logic_net (work@b.op_e)` 1:69 while listing `enum_typespec
   (op_e)` a.sv:1: what the record says. Nothing else done.
6. **Abstentions, residues, switch-off identity.** See the tables below.
   q01 and q04 (`idnew=1`): the swapped keys are `ref_typespec '' 0:0 ^- ''`
   (golden 6 / base 5 / patched 4 in q01; 3 / 3 / 2 in q04) and `ref_typespec
   '' 0:0 ^operation ''` (3 / 4 / 5; 1 / 1 / 2): one reference, the outer
   reference of `A`'s import copy (from param_assign 5:20), moves from no
   parent to `operation 5:24` named `work@top`, which golden has (count 1
   in golden's identity list); both cells STRICT_EQUAL.
7. **The gate**: below.

## Attack grid (held out; both modes; verified binary)

Axes the implementer's grids did not vary: where the function is declared
(the parameter's package, another package, the module, a package that
imports the parameter's package), explicit imports split across two
packages, where the instance stands (plain, generate-for of three,
generate-if, an interface), a qualified call with a bare parameter, the
parameter as the first argument, a static function, two functions taking
the parameter; for the X law an interface, `export *::*`, a nested call in
a generate-if; for the Q law a read in always_comb, in a module function,
in an interface, a member-only read, a package localparam, two reads.

| cell | base | verified | note |
|---|---|---|---|
| A a01, a07 | STRICT_EQUAL | STRICT_EQUAL | the break (implementer: CMP_FAIL), fixed |
| A a02, a09 | CMP_FAIL | CMP_FAIL | byte-identical to the base; a09 a named abstention |
| A a03, a04, a05, a06, a08, a13, a14, a17 | CMP_FAIL | STRICT_EQUAL d/t | the law reproduces golden |
| A a10 (interface) | CMP_FAIL | CMP_FAIL d, STRICT_EQUAL e | rebound as golden's |
| B b03 | STRICT name | STRICT_EQUAL d/t | |
| B b01, b02 | CMP_FAIL | CMP_FAIL | argument re-pointed as golden's |
| C c01, c02, c03 | STRICT_EQUAL | STRICT_EQUAL | byte-identical, law silent |
| C c05 | STRICT fullname | STRICT_EQUAL d/t | |
| C c04 / c06 | CMP_FAIL | CMP_FAIL | c04 identical, c06 the one reference toward golden |

Coverage of the P law (cells where golden rebinds the elaborated package
parameter: implementer's P cells, the A cells, k03, the row): reproduced in
all but a09 (the function's package's import copy). No cell holds an object,
parent, name or binding that neither golden nor the base has (lcobjects:
the only flags are the item-1 key pattern in P/A cells and k03, and the
item-2/6 key swap in k05, q01, q04, each read by identity above).

Common to every cell, and the cell that flips it: one source file (U u01
two files is the implementer's residue); `automatic` functions (a17
static); the parameter an unpacked array or a packed concatenation (the
scalar/constant forms p03, p18, p19); the call in a module or interface
(the package-function call x22-x24 for X).

## Switch-off identity (byte comparison with the base binary)

| switch | cells | identical |
|---|---|---|
| R11U688_OFF=1 | 96 cases (implementer's 75 + my 22 = 97; U u01, two files, has no database), both modes | 96/96 d, 96/96 e |
| R11U688_OFF=1 | master's k01-k05, both modes | 5/5, 5/5 |
| R11U688_OFF=1 | the four target rows, both modes | 8/8 |
| R11U688_PKGPARAMREBIND_OFF=1 | grids P + A | 36/36 d, 36/36 e |
| R11U688_CLONECALLARG_OFF=1 | grids X + B | 34/34 d, 34/34 e |
| R11U688_READREFKEEPS_OFF=1 | grids Q + C | 25/25 d, 25/25 e |
| R11V688_SAMEPKG_OFF=1 / R11V688_OFF=1 | grid A against the implementer's binary | 13/13 |

## Residues (first differing object)

- Older definition-module copy residue behind item 1: `work@dut`'s two
  `array_typespec` of `T` share one elem `logic_typespec` and are parented
  ^parameter; golden two ^ref_typespec copies with their own elems.
- a09: golden rebinds the function package's import copy of the parameter
  (`fp::T` -> formal 6:51); the law abstains.
- k02: `dec` re-exported after an explicit import, `m_expl` (explicit import
  of the function): the argument keeps the home alias, golden the clone's.
- k01 definition module `inc(a ^ 4'h3)`: golden binds no typespec on the
  operation argument.
- k05: the inner `cfg_t` references at operation 5:45 parented in ours, not
  in golden (base and patched alike).

## Gate (verified binary)

Prediction, written before the run: probe conversions = the implementer's
three (r11u530repro IM im05, im06; v11u530repro IM a_port_named_same),
only-fresh = 73 (58 + 15); surelog conversions = AssignmentPatternInAssignmentPattern
d/t; uhdm2rtlil conversions = func_unpacked_table_arg_bit_accum d/t,
lrm_package_export d/t; svtests no mover; regressions = 0 in every stage.

Result (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0),
exactly the prediction:

    probe:      regressions=0 conversions=3 changes=0 only-fresh=73 only-committed=0
                (r11u530repro IM im05_whole_param_read, im06_nested_pattern_port,
                 v11u530repro IM a_port_named_same: STRICT fullname -> EQUAL)
    surelog:    regressions=0 conversions=2 (AssignmentPatternInAssignmentPattern d/t)
    uhdm2rtlil: regressions=0 conversions=4 (func_unpacked_table_arg_bit_accum d/t,
                 lrm_package_export d/t)
    svtests:    regressions=0 conversions=0 changes=0

## Content scan against the base's control sweep

285 pairs moved in content (201 NOT_EQUAL, 11 STRICT_NOTEQUAL, 73
ONLY_SWEEP = the new probe cases; 4 RAW_STRICT_EQUAL). By row:

| rows | read |
|---|---|
| the three probe conversions, AssignmentPatternInAssignmentPattern d/t, lrm_package_export d/t, func_unpacked_table_arg_bit_accum d/t | the gate's conversions |
| func_const_table_packed_elem_select d/t (open, uhdm2rtlil) | the named mover: 22 -> 14 keys, toward golden (item 4); the only uhdm2rtlil row whose bytes moved while its verdict stayed not equal |
| 18 ibex rows and prim_lfsr_perm d/t, SimpleUVM, MiniAmiq, SeqDriver d/t, Scoreboard d, ApbSlave d/t (col) | checkout path (control swept in the main checkout): the base binary run in this worktree on each (57 databases, filtered harness runs) reads STRICT_EQUAL against the gate's under `--canon-fullname 2` |
| 156 sv-tests rows (UVM and constraint rows) | path: a spread sample of 16 (every tenth) STRICT_EQUAL base against gate |
| Tnoc d/t, sv-tests tnoc, r11u123canon t07 (RAW_STRICT_EQUAL) | bytes only; no law of the pass fires on Tnoc (`R11U688_TRACE=1` prints nothing; on p01 it prints the P law) |

No open row moved away from golden.

## Landing check (master, land-change 1a)

The verified patch on head bffa3861f with pass 687 applied below it
(one conflict, in src/law/LawState.h, resolved to the pass's 15 added
lines), the landing binary against pass 687's landing binary, both
modes, on the five held-out cells of the master (`landing/`, k01 to
k05) and the eight cells of the clause pairs. Every run exits 0.
Four pair cells convert to STRICT_EQUAL in both modes (one per law
and the verifier's fix); the other four are equal on both binaries.
k04 keeps the base's bytes (the verifier's fix: the function is not
in the parameter's package). k01 and k02 change in bindings only.

Three readings need their names, all three item 1 and item 2 of the
verification above:

- § pkgParamArgRebindTop688, k03 and the two pair cells that
  convert: the order-free distance of the dumps rises (k03 310 to
  340, the pair cells 20 to 31) and three or four keys of golden's
  count one less (`constant ^range` and `range ^logic_typespec` at
  the parameter's declared type: golden 7, base 7, landing 6 in
  k03; 5, 5, 4 in the pair cells) while ours beyond golden fall by
  the same number. The objects the law removes are the elaborated
  parameter's own array typespec, which golden does not hold; the
  keys were equal by coincidence with a copy golden's definition
  module holds and ours does not (two copies with an element
  typespec each in golden, two sharing one in ours). That shortfall
  is older than the pass and is the residue named above; both
  comparators read the pair cells equal.
- § impPatFirstReadRefKeeps688, k05: `ref_typespec ^-` reads golden
  28, base 14, landing 12 and `ref_typespec ^operation` golden 20,
  base 22, landing 24 (24, 26, 28 elaborated): the two references
  the law moves get the parent, name and actual typespec golden's
  have; the surplus under `^operation` is four inner references the
  base writes and the law does not touch. The same move is the one
  key of the law's converting pair cell (2, 2, 1).

### The landing gate

One full gate ran on the landing binary of pass 687 with this pass
applied on top (two verified passes under one gate, one commit
each). It exits 0 with `regressions=0` on all five stages. Movers of
this pass: uhdm2rtlil lrm_package_export (STRICT_NOTEQUAL to EQUAL)
and func_unpacked_table_arg_bit_accum (CMP_NOTEQUAL to EQUAL),
Surelog suite AssignmentPatternInAssignmentPattern (STRICT_NOTEQUAL
to EQUAL), each in default mode and with the test's flags; probe
r11u530repro im05_whole_param_read and im06_nested_pattern_port and
v11u530repro a_port_named_same, STRICT_NOTEQUAL to EQUAL; 73 new
probe cases, all EQUAL. No downstream or sv-tests row of this pass
moves. The content scan against the control sweep of the head
names, for this pass, the converted rows and the open row
func_const_table_packed_elem_select (nearer: 22 to 14 keys), each
in its two modes.
