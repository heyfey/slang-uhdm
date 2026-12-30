# Pass 864 (implementer): a port and what it is connected to, and the rest of the nested uhdm2rtlil rows

Direction in every diff: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.
Base: the master's scratch commit 0d7536c517 (pushed head 830417dbdc plus
passes 861, 862 and 858 as verified); base binary `pristine.bin`, the build of
exactly that tree.  Every run of ours takes the gate's accept options
(`SLANG_ACCEPT` of scripts/verify_golden.py).

## Step 0 (written before any source edit)

### The rows on the base binary, both modes

Each row run with the `slang:` line of its `cmds.txt` (control sweep
base857) from the test's directory, our binary `pristine.bin`; golden the
cache directory the same file names.  `default` = `--single-unit`,
`testflags` = `--single-unit --nobuiltin`.  Exit status of ours (uhdm-dump
exits 0 on every row), the chain's verdict (uhdm-cmp, then the strict
comparator), object keys (`idlist23` without the id: kind, name, line:col,
parent kind and name, as a multiset) only golden has / only ours has.
Both modes read the same unless two numbers are given (default / testflags).

| row | exit | verdict | keys g-only / ours-only | first difference |
|---|---|---|---|---|
| slang_issues issue_565 | 0 | CMP_FAIL | 15 / 32 | instance array `M m [N-1:0] (.a, .b)` (IMPLICIT named connections): definition view, golden's module_array port `a` has NO HighConn, ours a ref_obj; elaborated view, each element's HighConn golden `ref_obj work@top.a` (the whole actual), ours `bit_select work@top.m[i].a` with an index constant |
| slang_issues issue_1152 | 0 | CMP_FAIL | 20 / 16, 16 / 12 | an interface-array PORT `bus iface [3:2]`: golden an `interface_array iface` under the definition with its range and an `array_typespec 11:18 ^port`; elaborated, ONE interface_inst `iface` under an interface_array with no location; ours two elements `iface[2]`, `iface[3]` |
| sv_elab_issues issue_67 | 0 | CMP_FAIL | 36 / 0 | explicit ANSI ports `output .p1(r[3:0])`: golden a port `p1` with a logic_net `p1` (7:10) typed by an empty-span logic_typespec 7:9 and an `initial` holding `p1 = r[3:0]` (assignment 7:10); ours writes no port and nothing of it |
| slang_issues issue_868 | 0 | CMP_FAIL | 9 / 55, 4 / 50 | `a #66 new_adder(...)` (a bare parameter value, `--allow-bare-value-param-assigment`): slang parses it as a primitive instantiation, keeps `a` out of its instantiated names and makes it a SECOND TOP; ours lists `work@a` among the top modules and names the design `work@a`; golden the one top `b` (`work@b`) |
| sv_elab_issues issue_395 | 0 | CMP_FAIL | 0 / 2 | `wire q, q;`: ours types the second `q` (logic_typespec 9:3, ref_typespec ^logic_net q); golden none, written while Surelog reports `[ERR:CP0346] Multiply defined net or variable` |
| slang_issues issue_2029 | 4 | CMP_FAIL | 19 / 6 | `x matches 5 ? 0 : 2`: ours `unsupported constructs: complex conditional` (exit 4, not a death) and writes no operation; golden the conditional operation with its pattern operands |
| yosys_issues issue_6365 | 0 | CMP_FAIL | 13 / 10 | `ref_typespec ^io_decl 'inv'` of a function input (golden only), then typespec parents (`logic_typespec ^logic_net` golden, ours `^ref_typespec`) and constants golden leaves unparented |
| yosys_issues issue_3618 | 0 | CMP_FAIL | 1 / 8 | a `ref_typespec ^func_call 'narrow'` golden only; ours folds `to_int(narrow(X))` into an elaborated cont_assign constant 4294967295 golden does not write (a folded call: pass 865's ground) |
| slang_issues issue_1759 | 0 | CMP_FAIL | 1 / 5 | `.data('{default:'0})` on an unpacked-array port: elaborated HighConn golden a constant `32'd0` (size 32), ours the pattern operation (a fold of an operation: pass 865's ground) |
| yosys_issues issue_50_bram | 0 | CMP_FAIL | 45 / 91 | a param_assign constant `9` golden where ours an operation (a fold: pass 865's ground) |
| sv_tests unpacked-structures-members-default-value | 0 | STRICT_NOTEQUAL type | 4 / 2 | `assign lo_o = p1.lo;` with a member default `= c`: golden's elaborated cont_assign Rhs the member's default constant `4'h5`; the struct member ref_typespecs' names `work@top.p1.lo` against ours `lo` |
| slang_issues issue_1782 | 0 | CMP_FAIL | 36 / 18 | a param_assign `operation 49:27` (an assignment pattern default of an `int` parameter, `'{4,4}`) golden only |
| slang_issues issue_329 | 0 | STRICT_NOTEQUAL col | 6 / 6 | the pasted name `x_width` of a macro: golden 12:33, ours 12:35 |
| instance_array_port_slice | 0 | CMP_FAIL | 7 / 18 | ordered connections of an instance array `mux2 #(1) LRUMuxes[NUMWAYS-3:0](CurrLRU[NUMWAYS-3:0], ...)`: every element's HighConn is the written part_select in both; inside its bound golden's `NUMWAYS` is an unbound `ref_obj` (and golden mints a `logic_net NUMWAYS` in the definition `work@mux2`: Surelog binds the actual in the child's scope), ours the folded constant 4 |
| port_sign_extend, various_port_sign_extend | 0 | CMP_FAIL | 1 / 1 | the sign of a logic_typespec (`reg signed [2:0] tmp8 [0:0]`), an `int_typespec` parent, a constant `1` against ours `-1`: constants and their signs (passes 859/863/865's ground) |
| param_override_no_parens_ports | 0 | CMP_FAIL | 9 / 55, 4 / 50 | the issue_868 source (`adder #66 new_adder(...)`): the second top |
| port_default_pattern_unpacked_array | 0 | CMP_FAIL | 4 / 20 | as issue_1759: `.data_i('{default: '0})` folded to a constant in golden (pass 865's ground) |
| unpacked_struct_member_default | 0 | STRICT_NOTEQUAL type | 8 / 4 | as the sv-tests struct default row |

No row was moved by a pin (none is in
results/moved_by_slang-v12.3-surelog-v2.3.txt); all are rows the nested
tests or the accept options opened.  No run of ours on a row died (one
exit 4, issue_2029, an unsupported construct written to stderr).

### Minimal sources and the grid of the first mechanism

tools/probe/r11u864repro/cases/K (both views, base): `M m [1:0]` of a
module with `input logic a, output logic b`, and its twins.

| cell | connection | base parse / elab | golden at the first difference |
|---|---|---|---|
| k01 | `M m [1:0] (.a, .b)` | CMP_FAIL / CMP_FAIL | def module_array ports with NO HighConn; elaborated elements `ref_obj work@top.a` |
| k02 | `(.a(a), .b(b))` | STRICT_EQUAL both | (twin of k01: explicit) |
| k03 | `(a, b)` | STRICT_EQUAL both | |
| k04 | `(.*)` | CMP_FAIL both | def: ONE nameless port at `.*`, HighConn a constant `.*` (STRING:.*), no port per formal; elab: `ref_obj work@top.a` at the `.*`, one column wide |
| k05 | scalar `M m (.a, .b)` | STRICT_EQUAL both | (the scalar ref_module already lists `.a` without a HighConn) |
| k06 | `.a` broadcast (1-bit `a`), `.b` | CMP_FAIL both | def as k01; elab `a` already whole (slang does not slice a broadcast) |
| k07 | `(.a, .b(b))` | CMP_FAIL both | `.a` as k01, `.b(b)` as k02 |
| k08 | scalar `(.a(a), .b(b))` | STRICT_EQUAL both | |
| k09 | interface array `intf ia [1:0] (.a)` | CMP_FAIL both | def: golden lists the port `a` with no HighConn, ours no port; elab: `ref_obj work@top.a` 5:19, ours a located-nowhere bit_select |
| k10 | interface array `(.*)` | CMP_FAIL both | def: the nameless `.*` port; elab `ref_obj work@top.a` one column at the `.*` |
| k11 | `(.*)` with a broadcast `a` (pass 862's x03) | CMP_FAIL both | as k04 |
| k12 | k01 in a generate-for of three | CMP_FAIL both | as k01 per iteration (`work@top.G[i].a`) |
| k13 | ascending `M m [0:1] (.a, .b)` | CMP_FAIL both | as k01 |
| k14 | `(.a(a), .*)` | CMP_FAIL both | `.a(a)` written, `b` by `.*` |
| k15 | `M #(2) m [1:0] (.a, .b)` (2-bit ports, part selects) | CMP_FAIL both | as k01: whole `ref_obj` where ours a part_select |
| k16 | scalar `M m (.*)` | STRICT_EQUAL both | |

### Regrouping by mechanism

| mechanism | Surelog step (lead) | exporter function | rows | nearest | after it |
|---|---|---|---|---|---|
| A. the WRITTEN FORM of an instance array's connection: an implicit `.a` and a `.*` are compiled from the syntax (CompileHelper::compileHighConn: `.a` a named port with no expression, `.*` one paDOTSTAR port with a `.*` constant), and NetlistElaboration's port-connection loop gives each element the WHOLE actual (no bit-blast since v1.88), a `.*`-implied one at the `.*` token | compileHighConn (CompileHelper.cpp), NetlistElaboration.cpp the connection loop | the definition's module_array listing (ModuleEmit.cpp, the broadcast port loop), emitInstance's element HighConn (the bare-identifier undo, § arrayElemUdpFormConnWhole526's site), emitInterfaceInstance's HighConn | issue_565 (x2); cells K, pass 862's x02 / x03 | issue_565 (15/32) | the `int_typespec 13:5 ^ref_typespec` of `localparam N` (golden only) |
| B. a module named only by a PRIMITIVE-FORM instantiation (`a #66 u(...)`): slang's top detection (Compilation.cpp globalInstantiations, HierarchyInstantiation syntax only) leaves it a top; Surelog's top list excludes every module an instantiation names | Surelog's top-module detection | the design's top list (slang's `topInstances`), read by about thirty sites | issue_868 (x2), param_override_no_parens_ports (x2) | issue_868 testflags (4/50) | unknown |
| C. an interface-array PORT (`bus iface [3:2]`) | | emitPorts, the elaborated interface port | issue_1152 (x2) | (16/12) | |
| D. explicit ANSI ports `.p1(expr)` | | emitPorts | issue_67 (x2) | (36/0) | |
| E. an ordered array actual's names bound in the child's scope (an unbound `NUMWAYS`, a minted net in the child's definition) | | the element HighConn | instance_array_port_slice (x2) | (7/18) | |
| F. folds of constants, calls and patterns, signs and sizes | | | issue_1759, port_default_pattern_unpacked_array, issue_50_bram, issue_3618, port_sign_extend, various_port_sign_extend, issue_1782 | | passes 859, 863, 865's ground: not taken |
| G. `matches` conditional | | ExprEmit's conditional (unsupported) | issue_2029 | | |
| H. a struct member's default as the read value | | | unpacked-structures-members-default-value, unpacked_struct_member_default | | |
| I. `wire q, q;` | | | issue_395 | | Surelog ERR:CP0346: no evidence cell |
| J. a macro column | | | issue_329 | | last |
| K. typespec parents, a function input's io_decl typespec | | | issue_6365 | | |

Order taken: A (the brief's first mechanism, one grid, the nearest row),
then B (four rows, one place), then C or D by nearness.

## Laws

### § arrayConnWrittenForm864 (switch R11U864_ARRCONNFORM_OFF)

Surelog compiles a port connection from its SYNTAX (CompileHelper::
compileHighConn): an implicit named connection `.a` is a named port with no
expression; a `.*` is ONE nameless port (paDOTSTAR) whose HighConn is a
constant `.*` (STRING:.*), the formals it implies having no port of their
own.  NetlistElaboration's connection loop then gives every element of an
instance array the WHOLE actual (no bit-blast since v1.88: § arrayElemUdpFormConnWhole526),
the one `.a(a)` gets; a `.*`-implied one sits at the `.*` token, one column
wide.  slang materialises `.a` and `.*` as ordinary connections and slices
the actual per element.

The rule is read ONCE, by `connWrittenForm864` (EmitHelpers.h: Written,
Bare = the actual written as a bare identifier, named or ordered, Implicit,
Wildcard) and `arrayElemImpliedActual864` (the whole actual under slang's
per-element select, for Bare, Implicit and Wildcard), and asked by the three
instance-array sites:

| site | what it writes |
|---|---|
| the definition's module_array listing (ModuleEmit.cpp, the broadcast port loop) | `.a`: the port at `.a`, no HighConn; `.*`: the one `.*` port, sorted at its written place; an interface array's plain port with a Bare actual: its broadcast port (ours listed none) |
| emitInstance's element HighConn (before the base's bare-identifier undo, which it subsumes for named and ordered bare actuals: same call, same bytes) | the whole actual; a `.*`-implied ref is then one column wide by § wildcardConnRefSpan130 |
| emitInterfaceInstance's element HighConn | the whole actual; `.*` one column by § ifaceWildcardConnRefSpan862 |

The span laws 130 and 862 keep their rule: this law only hands both sites
the whole reference they narrow.  Their two copies are merged below.

The scalar instance already read the written forms (K/k05, k08, k16 equal on
the base): the law does not touch it.

Abstention: an interface array's actual written as a select (`.a(a[1:0])`,
tools/probe/r11u864repro/cases/K2/k20) is `Written`: the base's bytes (golden
writes the select on every element there too, as the module array's
§ arrayElemWrittenConnWhole662 does; not measured further here).

### § primFormInstNotTop864 (switch R11U864_PRIMTOP_OFF)

Surelog's top list is every module no instantiation names.  `a #66 u(...)`
(a bare parameter value, accepted under `--allow-bare-value-param-assigment`)
is parsed by slang as a PRIMITIVE instantiation; slang's top detection
(Compilation.cpp `globalInstantiations`, HierarchyInstantiation syntax only)
does not count it, so slang elaborates `a` under its parent AND as a second
top, and the design took its name from the first top (`work@a`).  The rule is
made once, where the design's top list is made (uhdm_main.cpp, before the
compilation): when the operator gave no `--top` and a primitive-form
instantiation names a declared module that no hierarchical instantiation
names, a trial compilation reads slang's top list and that list without the
named modules becomes the `--top` list.  Every one of the thirty-odd sites
that read `topInstances` then sees golden's tops.

### § wildcardConnRefSpanOne864 (switch R11U864_WILDSPANONE_OFF)

A merge of a duplicated rule, with no new bytes.  § wildcardConnRefSpan130
(emitInstance) and § ifaceWildcardConnRefSpan862 (emitInterfaceInstance)
held two copies of the same rule: NetlistElaboration's wildcard arm mints
the ref a `.*` implies at the `.*` token, one column wide, for module and
interface instances alike.  It is now written once, by
`wildcardConnRefOneColumn864` (EmitHelpers.h), and both sites call it (the
array elements of § arrayConnWrittenForm864 included).  Each old switch still
turns its site's rule off, and the new switch puts back the two copies.  With
the switch set, every cell of this pass and every cell the pass moves gives
the same bytes as with it unset (measured below).

## Grids (both views; golden Surelog v2.3; base pristine.bin, final.bin)

| grid | cells | right on base | right after | right before, wrong after |
|---|---|---|---|---|
| K (instance-array connection forms; tests/probe/r11u864repro/cases/K) | 21 (k01-k19, k22, k23; k09, k10, k18, k19, k22 interface arrays) | 5 (k02, k03, k05, k08, k16) | 21 | 0 |
| K2 (abstention) | 1 (k20) | 0 | 0 (base bytes) | 0 |
| T (tops; tests/probe/r11u864repro/cases/T and tools/probe/r11u864repro/cases/T) | 8 (t01-t08) | 2 (t02, t08) | 6 (t06, t07: residue below) | 0 |
| E (explicit ports, issue_67; residue) | 6 (e01-e06) | 1 (e02, the initializer twin) | 1 | 0 |

Cells with an object neither golden nor the base has (idlist23 keys, both
views): 0 of 36 cells.  Switch-off identity: with `R11U864_OFF` set the
final binary writes the base's bytes on every cell of the pass and on every
other cell the law moves (tools/probe below), both views.

Neighbouring laws' cases, byte for byte against the base, both views:
tests/probe r11u130, r11u313, r11u404, r11u420, r11u422, r11u526, r11u531,
r11u662, r11u674, r11u862 and their verifiers' directories (993 cases):
identical.  Every other case under tests/probe and tools/probe whose source
holds an instance array, a `.*` or a `#<value>` instantiation (2402 cases):
identical but for 13 tools/probe cells, each read against its golden
(the other 12 listed by the byte comparison write no database on either
binary: slang rejects their sources):

| cell | base | final |
|---|---|---|
| tools/probe/r11u854repro/cases/S0/k565 | CMP_FAIL | STRICT_EQUAL |
| tools/probe/r11u862repro/cases/S0/e868 | CMP_FAIL | STRICT_EQUAL |
| tools/probe/r11u309repro/cases/TA/a23_implicit_named | CMP_FAIL | STRICT_EQUAL |
| tools/probe/r11u309repro/cases/TA/a24_wildcard | CMP_FAIL (dump 117/90 lines) | CMP_FAIL (86/63), toward golden, no new key |
| tools/probe/v11u674repro/cases/W/w01_modarr_wild | CMP_FAIL (122/114) | CMP_FAIL (109/101), toward golden, no new key |
| tools/probe/v11u674repro/cases/W/w03_ifarr_wild_net, w04_modarr_wild_net, w06_ifarr_implicit_named_after | CMP_FAIL | STRICT_EQUAL |
| tools/probe/v11u862repro/cases/W/x02, x03 | CMP_FAIL | STRICT_EQUAL |
| tools/probe/v11u709repro/cases/M2/a08_inst_array | CMP_FAIL | STRICT_EQUAL |
| tools/probe/v11u450repro/cases/VP/vp14 | CMP_FAIL | STRICT_EQUAL |
| tools/probe/v11u830repro/landing/z02 | CMP_FAIL (2496/2498) | CMP_FAIL (2480/2482), toward golden, no new key |

## Prediction for the gate (written before it ran)

- uhdm2rtlil stage: CONVERSION of slang_issues/issue_565, slang_issues/issue_868
  and param_override_no_parens_ports, each in both modes (6 rows, all read
  STRICT_EQUAL by hand on the final binary); no other mover; `regressions=0`.
- surelog stage: no row leaves its status; a conversion only where a test
  connects an instance array by `.a`/`.*` or instantiates a module in the
  primitive form (none found by hand); `regressions=0`.
- probe stage: the 26 new cases EQUAL; every other case's bytes identical
  but for the tools/probe cells listed above (not gated); `regressions=0`.
- sv-tests stage: no mover; `regressions=0`.

## Stages run before the gate (final binary)

- uhdm2rtlil stage: rc 0, `regressions=0`.  Against the control sweep
  base858: issue_565, issue_868 and param_override_no_parens_ports, both
  modes, CMP_NOTEQUAL to CMP_EQUAL (equal under the strict comparator).  No
  other row moved: the stage's 18 other conversions against the committed
  baseline are already equal in base858.
- surelog stage: rc 0, `regressions=0`.  Against base858, 7 rows moved,
  each moved by this pass (the base binary run by hand on the same row gives
  other bytes), CMP_NOTEQUAL to CMP_EQUAL (strict equal):
  `ParamOverrideNoParensPorts` and `PoundParam`, both modes, and
  `Icarus/ivltests/z2.v`, both modes (`bar #3 bar1()`: § primFormInstNotTop864);
  `Verilator/t_interface_array_nocolon_bad.v` default (interface arrays
  connected `.x(X)`: § arrayConnWrittenForm864, the Bare form).  The
  prediction expected no surelog mover, so it missed these 7; every one is a
  conversion.

## The gate (final binary; `--corpus "probe surelog uhdm2rtlil svtests"`)

Exit 0.  `regressions=` lines: probe `regressions=0 conversions=3`, surelog
`regressions=0 conversions=1305 changes=2`, uhdm2rtlil `regressions=0
conversions=24`, sv-tests `regressions=0 conversions=6`.  These counts are
against the committed baselines, which the base already moves.  Against
the control sweep base858:

- probe: the 26 new cases (all EQUAL) and nothing else.  The 3 conversions
  (r11u251 BP/b08_wildcard, r11u313 GQ/q01_wildcard_conn, v11u476 VI/vi14)
  are already EQUAL in base858.
- surelog: the 7 rows above, the same as the stage run before the gate.
- uhdm2rtlil: the 6 rows above.
- sv-tests: no row moved.
- evidence cells: 4 deaths, all known (r11u853 TU/tu03, v11u511 CQ/cq04 in
  two views each; slang's TaggedPattern), no new one.

Against the prediction: uhdm2rtlil, probe and sv-tests as predicted.
surelog: 7 conversions that were not predicted.  None is a regression.

## Content scan (gate against the control sweep base858)

`scripts/content_scan.sh`: 41 databases moved.  26 are the new probe
cases (only in this sweep).  The other 15 are suite databases: the 13 rows
that convert, plus 2 open rows whose status stays CMP_NOTEQUAL and that
move toward golden.  For each, the idlist23 keys golden-only / ours-only,
on base858 and then on the final binary:

| row | base858 | final | new objects |
|---|---|---|---|
| surelog PoundParam default / testflags | 9/89, 4/107 | 0/0, 0/0 | 0 |
| surelog ParamOverrideNoParensPorts default / testflags | 9/55, 4/58 | 0/0, 0/0 | 0 |
| surelog Icarus/ivltests/z2.v default / testflags | 10/24, 5/19 | 0/0, 0/0 | 0 |
| surelog Verilator/t_interface_array_nocolon_bad.v default | 16/18 | 1/0 | 0 |
| surelog Verilator/t_interface_array_nocolon.v default (open) | 21/18 | 6/0 | 0 |
| surelog Verilator/t_param_no_parentheses.v default (open) | 0/53 | 0/0 | 0 |
| uhdm2rtlil issue_565 default / testflags | 15/32 | 1/0 | 0 |
| uhdm2rtlil issue_868 default / testflags | 9/55, 4/50 | 0/0 | 0 |
| uhdm2rtlil param_override_no_parens_ports default / testflags | 9/55, 4/50 | 0/0 | 0 |

The objects match on t_param_no_parentheses.v, but golden does not apply a
bare-identifier override (`m1 #PAR m1()`): the parameter keeps its default
(-1, 2, 0) and has no vpiOverriden.  That is another mechanism, left open
here.

## Residues

| residue | cells | what golden writes | why not taken |
|---|---|---|---|
| a primitive-form instantiation inside a generate block | tools/probe/r11u864repro/cases/T/t06 (if (1)), t07 (if (0)); twin t08 (`#(4)` in the same generate: equal on the base) | the tops are right after § primFormInstNotTop864; the definition view's generate listing lacks the block's `ref_module work@a (u)`, which slang's PrimitiveInstantiation syntax does not give the generate block's member walk | another site (the definition's generate member listing); no suite row has the form inside a generate |
| explicit ANSI ports `.p(expr)` (mechanism D, issue_67) | tools/probe/r11u864repro/cases/E/e01-e06 | parse view (no ERR): a port `p`, an implicit `logic_net p` typed by a zero-width `logic_typespec` at the column before the name, and for an output an `initial` holding `p = expr` with an unbound Lhs, for an input a net-declaration cont_assign; golden's elaborated view of an output logs `ERR:UH0718 Illegal lhs of type wire` (not evidence). The plain-port initializer twins (`input p = r[3:0]`, `output p = r[3:0]`) are rejected by slang, so no pair proves the explicit form's own rule apart from the initializer port | a large quirk-heavy emission for one row (two modes), half of whose cells carry Surelog errors; left for a pass that takes ports |
| an interface-array port (mechanism C, issue_1152) | (none written) | one `interface_inst` under an unlocated `interface_array` | not reached in this pass |
| an interface array's actual written as a select | tools/probe/r11u864repro/cases/K2/k20 | the select on every element | the abstention of § arrayConnWrittenForm864: the base's bytes |
| issue_565 after the law | the row | an `int_typespec 13:5 ^ref_typespec` of `localparam N` (golden's parent, which no comparator reads): the row is STRICT_EQUAL | none needed |

Mechanisms E-K (step 0) are not taken: F belongs to passes 859, 863 and 865;
I has no cell free of Surelog errors (ERR:CP0346); J is last by the brief.

## Surelog bugs seen

- `output .p(expr)` in the elaborated view: `ERR:UH0718 Illegal lhs of type
  wire` on legal SystemVerilog (IEEE 1800-2017 23.2.2.2, an explicit port
  expression of an output port may be any net or variable lvalue).  Recorded
  only; not filed.

## Functions touched

- src/EmitHelpers.h: new `connWrittenForm864`, `arrayElemImpliedActual864`,
  `wildcardConnRefOneColumn864`.
- src/ModuleEmit.cpp: the definition's module_array listing (the broadcast
  port loop and its keyed sort); emitInstance's element HighConn and its `.*`
  span; emitInterfaceInstance's element HighConn and its `.*` span.
- uhdm_main.cpp: the syntax walk (declared modules, the types of primitive
  instantiations) and the top list before the compilation.

No independent verifier ran in this pass (the master briefs one).
