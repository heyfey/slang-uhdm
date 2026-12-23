# Pass 664 (r11u664repro): the nearest open rows on ports and subroutine ports

Base 57c6cb88c (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Retargeted mid-pass by the master: the brief's six typedef and parameter
targets stood 33 to 762 object keys from golden. This pass takes the open
suite rows nearest to golden that stand on ports and subroutine ports.
No independent verifier has run on this pass yet.

## Table by cause (targets, both modes, on the base)

| Row | Keys from golden | Cause | Law | After |
|---|---|---|---|---|
| Surelog AnsiPortNoDirection | 0 | a direction-less ANSI net port (`wire y`) lost its port vpiTypedef, net typespec and vpiNetType: § ansiNoDirNetPortTyped664 retires the Surelog v1.88 law 420 | § ansiNoDirNetPortTyped664 | EQUAL, both modes |
| Surelog PortInitVal, PortInitVal2 | 1 | the top port's vpiHighConn from its initializer (`output reg b = 0;`) | § topPortInitNoHighConn664 | EQUAL, both modes |
| uhdm2rtlil func_port_implied_dir | 6 | the same: five top-port HighConn constants, one with a return-typespec ref | § topPortInitNoHighConn664 | EQUAL, both modes |
| Surelog TfPortSignedImplicit | 2 | `input signed b;` in a function the evaluator does not reach: golden types the formal at `signed` | § tfSigningOnlyFormalTyped664 | EQUAL, both modes |
| Surelog PortRepeatedEmpty | 9 | two causes, not taken: (1) an empty non-ANSI port (`gap(d1, , in, d2)`) is a nameless port at the slot's next token, direction of the previous port (inout when first), in every view; (2) a repeated port (`id(a, a)`) has one net at the first name, the second port has no LowConn and no typedef in the definition and a LowConn to the first net in the top. Both need every port writer (definition, top, child instance, --elabuhdm). Grid R measured | none | unchanged |
| uhdm2rtlil genvar_shadows_child_port | 5 | pass 623's ground, not taken: the indexed part-select width `(3 - i)` (golden INT 64-bit at `3`'s span, ours UINT 32 over the expression) and the cast `(N)'(...)` typed by an integer_typespec at the cast's `N` where ours binds the parameter's int_typespec | none | unchanged |

The brief's first six targets (set aside on the master's measurement, one
line each): local_param_shadows_import / LocalParamShadowsImport, an array
parameter's element typed by a type parameter, then about 350 objects of
pattern and parameter content; pattern_index_key_struct_array, the
definition-view element of an array parameter typed by a body-local typedef,
then the operation typespecs of pass 663's ground; ClassAliasScopeType,
four causes around a class-typedef scope (pass 616: golden does not resolve
it); stamped_gen_param and struct_param_indexed_member_read, a typedef of a
typedef adding packed dimensions (passes 633, 644, 647 found no clean pair).
That work is kept outside the tree, not in this patch.

## Laws

All four are rules of Surelog v1.96's output that the grid proves on
pairs (CLAUSES). Each is switched (`R11U664_<NAME>_OFF`, or all of them with
`R11U664_OFF`).

- § topPortInitNoHighConn664 (src/ModuleEmit.cpp, emitTopPorts,
  R11U664_TOPINITHC_OFF). A top module's port with an initializer has no
  vpiHighConn, ANSI or not, literal or call; the definition's port keeps
  its HighConn, a child instance's port its connection.
- § portInitAssignRhsLiteral664 (src/ModuleEmit.cpp, emitInstance's
  synthesized port-initializer `initial`, R11U664_INITRHSLIT_OFF). The
  assignment's right side is the literal as Surelog compiles it anywhere
  (unparented): `4'h5` HEX:5 size 4, `4'd5` DEC:5, `4'b1010` BIN, `8'sd3`
  with its signed int_typespec. An unsized literal reads as before.
- § tfSigningOnlyFormalTyped664 (src/TaskFuncEmit.cpp,
  R11U664_TFSIGNING_OFF). A subroutine formal written with only a signing
  keyword, which the evaluator does not reach, carries an unparented
  logic_typespec at the keyword (vpiSigned for `signed`), one per
  declaration (`input signed b, c;` shares it). A bare formal stays
  untyped; a reached formal keeps the base's road.
- § ansiNoDirNetPortTyped664 (src/UhdmExporter.cpp, R11U664_ANSINODIRTYPED_OFF).
  Retires law 420 (ansiNoDirNetPortUntyped420) for v1.96: a direction-less
  ANSI net port keeps its type in every view.

## Grid (cases under tests/probe/r11u664repro/cases, residues under cases/ here)

Axes: ANSI and non-ANSI headers; direction inherited, omitted, first in
the list; net kinds `wire`, `tri`, `var`, logic, reg, integer; signed;
initialized ports (unsized, sized hex, decimal, binary, signed, a call);
empty and repeated ports; task and function formals (header and body,
signing only, bare, ranges, two declarators); a module instantiated twice,
in a generate-for of three and in a generate-if; both modes.

| Grid | Cells | Base not equal | Equal now (both modes) | Residue |
|---|---|---|---|---|
| P (port initializers) | 20 | 16 | 19 | p06 |
| F (subroutine formals) | 12 | 9 | 12 | none |
| A (direction-less ANSI ports) | 14 | 12 | 13 | a10 |
| R (empty and repeated ports, not taken) | 9 | 9 | 0 | all |

Object identity (idnew, unreach), every cell, both modes. Every binary
exited 0. Totals over the grid: golden 5353, base 5937, patched 5963
objects. Unreached objects: base 846, patched 596; new unreached objects: 0
in every cell. idnew prints keys only in grid A under --elabuhdm (13 cells,
`ref_typespec ^port '<name>'`, 1 or 2 per cell). These are not new
objects. The base already leaves, under --elabuhdm, an unreached copy of
each top port; that copy holds a ref_typespec. The law now attaches the
reached port's ref_typespec, as golden does, so the key count goes one
above golden's. In every such cell, patched minus golden equals the
unreached count, and the directed controls a13 and a14 show the same
leftover on the base.

## Residues

- P/p06: a top `output integer w = 7` read by `assign v = w`: golden
  folds the read to the constant 7 (UINT 32-bit) in the continuous
  assignment. The HighConn half is equal.
- A/a10: `module dut(wire logic [3:0] y)`: golden elaborates the
  direction-less `wire logic` port as a logic_var. With the law, 16 dump
  lines from golden (99 on the base).
- R/r01 to r09: PortRepeatedEmpty's two causes (table above).

## Predicted movers (gate: probe, surelog, uhdm2rtlil)

Written before the gate. Conversions (10 rows): Surelog
AnsiPortNoDirection, PortInitVal, PortInitVal2 and TfPortSignedImplicit,
and uhdm2rtlil func_port_implied_dir, each in both modes. Other rows with a
top port initializer, a direction-less ANSI net port or a signing-only
formal may move in content without converting; uhdm2rtlil sat_asserts_seq
is one candidate. The new probe cases are EQUAL. No EQUAL row is predicted
to leave EQUAL.

## Switch-off identity

With `R11U664_OFF=1` on the final binary:

- Probe stage sweep: the verdict on every old case is unchanged.
- Content scan against the control: all 48844 old probe databases read
  STRICT_EQUAL (one RAW_STRICT_EQUAL). The 44 new cases are not in the
  control.
- Direct byte comparison with the pristine binary, in this worktree:
  - every grid cell, new and residue, in both modes (110 runs): byte-identical;
  - the 14 target databases: byte-identical.

## Gate (final binary, `--corpus "probe surelog uhdm2rtlil"`): exit 0

- Probe: 0 regressions and 17 conversions. The old cases that convert are
  those of the laws this pass retires or narrows: r11u146repro pi
  p1_nonansi, p2_ansi and p3_two; r11u420repro AP ap01, ap02 and ap05;
  r11u514repro GA g02_after_wire; r11u550repro F f01_port_init_call;
  v11u420repro VP vp02, vp03, vp06, vp11, vp12, vp13 and vp15; v11u550repro
  F fa01_int_ret and fa15_input_unused_var. The 44 new cases are all EQUAL.
- Surelog: 0 regressions and 8 conversions: AnsiPortNoDirection,
  PortInitVal, PortInitVal2 and TfPortSignedImplicit, each in both modes.
- uhdm2rtlil: 0 regressions and 4 conversions: func_port_implied_dir, and
  sat_asserts_seq (named above as a candidate), each in both modes.

## Content scan against control/57c6cb88c

The scan read 53313 pairs with different bytes. It lists 75 pairs as
content moved (73 NOT_EQUAL, 2 STRICT_NOTEQUAL) and 44 as ONLY_SWEEP (the
new cases).

| Rows | Count | Read |
|---|---|---|
| the conversions above (suite 12, probe 17) | 29 | EQUAL to golden |
| ibex_* and prim_lfsr_perm (uhdm2rtlil, both modes) | 36 | path noise: the pristine binary rerun in this worktree reads STRICT_EQUAL (`--canon-fullname 2`) to the gate's database, all 36 |
| SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave (Surelog) | 9 | path noise, the same check, all 9 STRICT_EQUAL |
| v11u420repro VP vp04 (`module top(wire logic [3:0] b)`, open) | 1 | moved toward golden: 99 dump lines from golden become 16, and the base's 15 unreached objects become 0. What remains is a10's residue (golden elaborates a logic_var) |

No open row moved away from golden.
