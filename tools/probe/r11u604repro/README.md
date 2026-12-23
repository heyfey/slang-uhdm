# Pass 604 (r11u604repro): the strict comparison's location and scalar fields

Implementer pass of the v1.94 convergence campaign.  Ground: twenty suite
tests (forty rows) that uhdm-cmp reads equal and the strict comparator
rejects on one location or scalar field.  Direction everywhere: LHS, `-`,
golden = Surelog v1.94; RHS, `+` = ours.  No independent verifier has run
yet (the campaign's verifier of pass 604 follows).

Grid runner: `grid.sh <outdir> <binary> <dut.sv>...` (converge.sh, then
uhdm-strictcmp golden against ours).  Cases that read strictly EQUAL on the
final binary are under `tests/probe/r11u604repro/cases/{L,B,E}`; the others
are under `residue/`.

## The twenty tests (strict comparator, golden against pristine)

| test | object | field | golden | ours | group |
|---|---|---|---|---|---|
| GenForIfaceLocalparamBound | constant, Rhs of `work@top.sub` param_assign BYT | line (+ ref_typespec fullname) | 16:28-16:35 (`sub.BYT` in the genfor bound) | 10:33-10:38 (the localparam's `DAT/8`) | L: interface-port read (law 1) |
| InterfacePortParamGenerate | constant, Rhs of DLY on bus_a and bus_b | line (+ fullname) | 14:9-14:16 (`sub.DLY` in the generate if) | 6:40-6:41 | L (law 1) |
| iface_scalar_localparam | constant, Rhs of OFF on `s` | line (+ fullname) | 17:14-17:21 (`sub.OFF` in `[ADR-sub.OFF-1:0]`) | 8:33-8:44 | L (law 1) |
| iface_struct_field_partsel | constant, Rhs of OFF on `s` | line (+ fullname) | 18:14-18:21 | 12:33-12:44 | L (law 1) |
| ArrayExprFuncArg | int_typespec under a function-argument / localparam value | line | 25:17-25:29 (the function argument's `int unsigned`) | 34:12-34:24 (the localparam's) | typespec sharing, not taken |
| net_whole_assign_genscope_inst | two int_typespecs | line | 24:44 / 11:13 | 11:13 / 24:44 (swapped) | typespec sharing (parameter `Seed` against function argument `seed`), not taken |
| BitsAnonStruct | `$bits(struct packed {...})` folded constant (3) | col/endcol | 6:26-6:62 (the type) | 6:20-6:63 (the call) | B (law 2) |
| bits_anon_struct | same, two views (6) | col/endcol | 5:20-5:56 | 5:14-5:57 | B (law 2) |
| EscapedIdNewlineEdgePath | net, port, ref_obj of `\c_d` (newline-terminated) | endline | 8:1-8:10 | 8:1-10:1 | E (law 3) |
| yosys_issue_4871_multiline_string | attribute `desc` (string continued with `\` newline) | endline | 6:6-6:38 (the continuation joined on the start line, `\` + newline counted as two columns) | 6:6-7:16 | multi-line token, not taken (named below) |
| packed2d_ips_read | constant 15 (INT:15) under a typedef range `[RAM_BITS-1:0]` | file | no location | dut.sv 15:18-15:26 | not taken |
| PkgParamAsFunctionArg | constant `1'b1`, function argument `pkg::P` | file | dut.sv 14:25-14:26 | no location | not taken |
| ClogParam | walk diverges at depth 3/5: golden `port a`, ours `hier_path Info.x` | depth | port a 1:36 | hier_path 3:31 | structural (an extra hier_path of ours), not taken |
| ClogOfParamOfInstanceInitializedByStructMember | same as ClogParam | depth | port a | hier_path Info.x | not taken |
| lrm_tristate_gates | walk diverges: golden `logic_net en_a` at depth 7, ours `gate p` (pullup) at depth 2 | depth | logic_net en_a 4:30 | gate p 8:10 | gate terminal listing, not taken |
| FuncStruct | logic_typespec name | name | `sha_word_t` | `hmac_pkg::sha_word_t` | package typedef name, not taken |
| lrm_package_export | logic_typespec name | name | `nib_t` | `base_pkg::nib_t` | same family as FuncStruct |
| packed_typedef_elem_select | typedef chain (6 objects) | name | `ele_t` / `p::ele_t` | `p::sh_t` ... | same family, deeper |
| ForeachNettypeNone | typespec of a foreach loop variable | type | logic_typespec 5:3-5:22 | array_typespec (no location) | not taken |
| unpacked_struct_member_default | walk diverges: golden constant `c` (4'h5) 8:20, ours hier_path `p1.lo` | type | constant | hier_path | struct member default, not taken |

Three rules are laws of this pass; the rest are named with golden's value
and ours above.  The census heads are fields, not rules: the `line` head
holds the interface-port rule (four tests) and a typespec-sharing family
(two tests); `col` and `endline` hold two other rules of v1.94.

## Law 1: § ifacePortReadMovesParamValue604 (R11U604_IFPORTREAD_OFF)

Site: `UhdmExporter::ifacePortReadMovesParamValue604` (src/UhdmExporter.cpp,
design-final, run last on every return path inside `sync587`); record of the
home interface instances in `emitInterfaceInstance` (ModuleEmit.cpp); state
`ifaceHomeInst604` in src/law/LawState.h.

Surelog v1.94, commit e2126aefdb ("Evaluate an interface-port parameter in
the connected interface instance"): `CompileHelper::resolveInterfacePortMember`
(CompileExpression.cpp:1514-1610) finds the interface INSTANCE connected to
the port (`NetlistElaboration::getInterfaceInstance`, NetlistElaboration.cpp:905:
the actual's name among the parent's sub-instances) and returns
`getValue(name, ifaceDef, ..., ifaceInst)`: the instance's own value object.
The caller locates it at the read, so the interface instance's param_assign
Rhs (the same object) reads the span of the LAST read Surelog evaluated.

Rule: golden's span of the Rhs constant of an elaborated interface
instance's param_assign is the span of the last elaboration-time read
`<port>.<param>` (port name to parameter name) by a module instance
connected to it, when there is one; under a binary operator the value is
parented at that operation, so its ref_typespec's full name is empty.

Which reads count (grid L, golden v1.94): generate-for init, condition and
step; generate-if and case conditions (else-if conditions when the if before
is false); packed dimensions of ANSI ports, variables and nets; localparam
initializers of the module.  Not: continuous assigns, procedural blocks,
member chains `sub.CFG.W`, reads through a port passed down to a grandchild,
reads in a branch that is not elaborated, readers in a generate block of the
interface's scope.  Order: readers in instantiation order; inside a reader,
per scope: localparam initializers, packed dimensions, then the generate
constructs in source order recursing into the elaborated block; a loop is
init, body, step, then condition.

Implementation: our exporter writes the value at the parameter's own
declaration; the design-final step relocates the constant (file, line,
column, end) to the winning read and, under a binary operator, gives it a
parent `operation` (op type from the operator, spanned at the binary
expression, unreachable like golden's) and blanks its ref_typespec's stored
full name.

Abstains (pristine bytes for the parameter or the interface): the clause
table's A lines (unpacked dimension, typedef, instance parameter override,
generic port, `.*` connection, interface inside a generate block, localparam
inside a generate block), a reader with two ports on one interface, any
read in a construct the grid has no cell for, a winning read under an
assignment or a unary operator.

Coverage on grid L (strict comparator on golden v1.94 against the pristine
binary and the final one): 53 cells where golden's Rhs span differs from
pristine's; the law reproduces it in 51 (47 cells read EQUAL, plus l07,
l19, l33, l34 whose remaining difference is another object, see below), and
abstains in 2 (l26 unpacked dimension, m14 interface in a generate block).
12 cells where golden places the value our way (l00, l06, l09, l36, l38, l41,
l42, m01, m02, m03, m07, m15): the law moves none, all EQUAL.  Six cells are
CMP_NOTEQUAL on both binaries for other reasons (l08, l16, l27, l37, m13,
m16; residues).  Residues after the law: l07, l19, l33, l34 (a bare
localparam initializer `X = sub.L`: golden's X value takes the interface
parameter's typespec, int_typespec 2:14 against ours 6:14; the relocation
itself is right), l16 (pass 600's ground: a port view's value).

## Law 2: § bitsAnonTypeFoldSpansType604 (R11U604_BITSANON_OFF)

Site: src/ExprEmit.cpp, the `$bits` fold (beside § sysCallKwTypeArgNameSpan131).
Surelog v1.94 commit 044dab47ad: `compileBits` (CompileExpression.cpp:6083-6107)
compiles a Data_type argument whose child is a Struct_union and mints the
constant with `populateCoreMembers(Expression, Expression, c)` over the
Data_type node.  Rule: golden's span of the constant `$bits(<anonymous
struct or union type>)` folds to runs from the type's keyword to the end of
the type, packed dimensions included.  Grid B: 9 cells move (b01, b02, b05,
b06, b07, b09, b10, b11, and both views of b06), all reproduced; b03
(typedef), b04 (keyword vector), b08 (variable) untouched and EQUAL.  b12
(the call in a declaration range) is CMP_NOTEQUAL on both binaries for
another reason (residue).

## Law 3: § escIdNewlineEndSameLine604 (R11U604_ESCNL_OFF)

Site: `UhdmExporter::nameSpan` (beside § escIdPpColumnShift146), `setLoc`
and `locKey497` read the record `escNlEnd604` (LawState.h).  Surelog v1.94
commit 326c1d3c67 lexes an escaped identifier that ends at a newline.  Rule:
golden's span of an object named by such an identifier ends on its start
line at start column + name length + 6 (the width every escaped identifier
gets); ours crossed into the next lines.  Grid E: e01, e02, e05, e07
reproduced; e03 (space-terminated) untouched.  Residue e06: a continuous
assign that ends with such an identifier ends, in golden, at the
identifier's moved end (4:21), ours at slang's token end (4:16).

## Older laws taken over

None edited.  Law 1 overrides, under its switch, the Rhs location every
earlier law placed at the parameter's declaration and the ref_typespec full
name those laws stored, for the relocated parameters only.  Law 2 overrides
§ sysCallKwTypeArgNameSpan131's call span for the anonymous-type argument
only.  Law 3 replaces the `loc + name + 6` fallback of nameSpan (after §
escIdPpColumnShift146's space-terminated arm) for a newline-terminated
identifier.

## Switch identity

`R11U604_OFF=1` on the final binary writes the pristine bytes on all 89 grid
cases (cmp of the .uhdm files: 0 differ); each switch alone restores the
pristine bytes of its own grid (l01, b01, e01 spot checks).

## Prediction (written before the stage run)

Conversions (both modes): GenForIfaceLocalparamBound,
InterfacePortParamGenerate, BitsAnonStruct, EscapedIdNewlineEdgePath
(Surelog suite); iface_scalar_localparam, iface_struct_field_partsel,
bits_anon_struct (uhdm2rtlil): 14 rows (all measured on the filter run).
Not converted (other rules): the other thirteen tests.
Bytes may move without a verdict change: GenForIfaceLocalparamNestedGen,
CastStructMemberSize (Surelog suite, CMP_NOTEQUAL), iface_member_packed_elem_select,
iface_param_port_width, rp32 (uhdm2rtlil, CMP_NOTEQUAL; rp32 is the degu/rp32
SoC these reads come from).  Probe: the new r11u604repro cases (75 EQUAL);
no older case predicted to move.  sv-tests: no row predicted to move (no
interface-port parameter read, no `$bits` of an anonymous type and no
newline-terminated escaped identifier found by grep).

## Stage results

Gate `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
final binary (law traces on), exit 0:

| Stage | regressions | conversions | changes |
|---|---|---|---|
| probe | 0 | 45 (+75 new cases, all EQUAL) | 2 |
| surelog | 0 | 8 | 0 |
| uhdm2rtlil | 0 | 6 | 0 |
| svtests | 0 | 0 | 0 |

Suite conversions are the 14 predicted rows, no others.  Probe: 45 older
cases (passes 130, 134, 146, 153, 155, 157, 158, 161, 162, 173, 552: all
interface-port parameter reads whose golden value sits at the read) read
STRICT_NOTEQUAL `line` -> EQUAL; not predicted (they were not in the grid),
all in the law's direction.  Two change and stay not equal:
r11u161gen gp/b05_gencase_cond_iface (line 2 -> 1: the remaining record is
the case-item read, the named abstention) and v11u155repro PV/p03 (line ->
col: the remaining record is the pass-155 left-operand fold column, present
in the pristine output too).

Rows whose bytes moved by this law with an unchanged verdict (traces):
GenForIfaceLocalparamNestedGen (Surelog suite), iface_param_port_width and
jeras_tcb_gpio (uhdm2rtlil), all CMP_NOTEQUAL on an earlier record.  In each
the relocated interface param_assign Rhs reads exactly as golden
(sub.BYT 21:30-21:37; bus.DATA_WIDTH 14:32-14:46; bus.DW 43:14-43:20;
bus.DLY 23:21-23:25 and 42:14-42:21).  CastStructMemberSize,
iface_member_packed_elem_select and rp32 did not move (the law abstained or
found no read).  sv-tests: no row moved.
