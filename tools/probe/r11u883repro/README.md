# Pass 883 (implementer): one field of one object

Direction everywhere: LHS, `<`, golden = Surelog v2.3; RHS, `>` = ours.
Base: the pushed head 755b0f3824; base binary = the build of exactly that
tree; control sweep base878.

## Step 0: the rows on the base (written before any source edit)

Every row was run on the base binary through the harness (`vg.sh --filter`,
both modes, every golden a cache hit).  go / oo = object keys (kind, name,
place, parent kind and name, `idlist23`) only golden / only ours has.

| row | mode | verdict | go | oo | first difference (golden / ours) |
|---|---|---|---|---|---|
| Verilator/t_math_signed2.v | d | CMP_NOTEQUAL | 0 | 0 | logic_typespec of `reg signed[7:0] delay_minmax[31:0]` (16:3): golden vpiSigned:1, ours none |
| YosysTests/.../synth_xilinx_dsp/ug901b.v | d, t | CMP_NOTEQUAL | 0 | 32 | logic_typespec of `reg signed [dsize-1:0] dataz [nbtap-1:0]` (16:1): golden vpiSigned:1, ours none; after it vpiDefLineNo of an attributed module (54 / 56), the typespecs of `reg signed` at 75 |
| Icarus/ivltests/pr748.v | d, t | CMP_NOTEQUAL | 1 | 1 | the constant of `wire signed [2:0] s_neg_two = 3'sb110`: golden INT:6 with an UNSIGNED int_typespec, ours INT:-2 with a signed one |
| YosysTests/regression/issue_01126/top.v | d, t | CMP_NOTEQUAL | 0 | 0 | the def-view parameter `f` (`localparam f = 5`, passed to `a(f)` in a range): golden binds its own int_typespec 11:1-11:17, ours binds the FORMAL's integer_typespec 5:26 |
| ParamBitSelect | d, t | CMP_NOTEQUAL | 4 | 4 | the elaborated param_assign constant `4'b0011`: golden an unlocated logic_typespec [3:0], ours the parameter's int_typespec; after it the generate scopes around `MOD m ()` (a module no file defines) |
| YosysTests/regression/issue_00987/top.v | d, t | CMP_NOTEQUAL | 2 | 4 | `output var a`: golden the port's typespec is an unsupported_typespec `var` at 1:20-1:23 and the elaborated logic_var has no typespec; ours a logic_typespec 1:24 on both |
| ClassExtendParam | d, t | CMP_NOTEQUAL | 5 | 2 | a missing `uvm_report_warning(...)` statement in a task body (slang: member-impl-not-found), the default `uvm_sequence_item` of a type parameter written BEFORE its class (golden class_typespec, ours logic_typespec), vpiDerivedClasses |
| Verilator/t_var_ref.v | d | CMP_NOTEQUAL | 0 | 0 | module port `ref int vr`: golden vpiDirection:3 (vpiInout), ours none |
| Verilator/t_param.v | d | CMP_NOTEQUAL | 0 | 0 | `m1 #(PAR) m1()` over `module m1; localparam PAR1MINUS1 = ...; localparam PAR1DUP = ...; parameter PAR1 = 0;`: golden puts the ORDERED override on the first LOCALPARAM (vpiOverriden:1 on PAR1MINUS1, value 3) and shifts every value |
| Verilator/t_trace_packed_struct.v | d | CMP_NOTEQUAL | 0 | 0 | `localparam t v[2:0] = '{'{'{..3 words..}}, ...}` (t a packed struct of `logic [2:0][31:0] a`): ours reverses and marks vpiReordered the innermost 3-word pattern, golden keeps it in source order (the outer 3-row level is reversed in both) |
| StructVar | d, t | CMP_NOTEQUAL | 2 | 2 (t: 38 / 2) | elaborated struct_net of `wire intf intf1` (a module-local struct typedef): golden vpiNetType:1, ours none |
| Verilator/t_math_pow.v | d | CMP_NOTEQUAL | 0 | 0 | the case_items of a `case` whose items are macro expansions (`checkh`, 277 columns, `__FILE__`): the items stand at other places |
| Zachjs/basic/empty_constructs.sv | d, t | CMP_NOTEQUAL | 1 | 1 | `task fun; endtask function fun; endfunction` in `$unit` (a redefinition): golden lists the function twice, bare (no vpiMethod, no vpiVisibility, no return); ours once with vpiMethod, vpiVisibility, a return logic_var |
| Verilator/t_param_const_part.v | d | CMP_NOTEQUAL | 0 | 3 | `bottom_4bits[3:0] = ...` inside an old-style `function integer`: golden a part_select bound as the ref_obj's actual, ours the return integer_var; the folded constant's size 64 / 32 |

## Step 0: the regrouping by mechanism

Minimal sources are under `cases/` (S, N, R grids) and the grids' verdicts
on the base are below.

| mechanism | rows | nearest row | after it | taken |
|---|---|---|---|---|
| S1 the sign of the element typespec of an UNPACKED ARRAY declaration (`reg/logic/bit signed [..] m [N]`, dynamic, queue, associative; any place: module, port, package, interface, function local and formal, class property, generate): Surelog compiles the element through compileTypespec -> compileBuiltinTypespec (CompileType.cpp:1214-1226), which sets vpiSigned from the written `signed`; ours (TypeEmit.cpp makeTypespec, the logic/bit fallback) read `isSigned()` of the DECLARED type, the unpacked array, which is never signed | t_math_signed2, ug901b | t_math_signed2 (0/0) | t_math_signed2: the elaborated `$signed` typespec binding (strict); ug901b: vpiDefLineNo of an attributed module, more | yes, § unpackedElemSign883 |
| N1 the net type of an elaborated struct_net of an explicit NET declaration (`wire u_t w`, `tri`, `wor`) over a module-local or `$unit` or imported struct typedef: Surelog's elabSignal stamps getVpiNetType of the Signal's net keyword on every net; ours (ModuleEmit.cpp emitInstance's net loop) stamps it only on an explicitly package-qualified flat struct | StructVar | StructVar (2/2) | the parents of two enum_consts (not compared) | yes, § structNetKeywordType883 |
| R1 the reorder of a pattern level BELOW the unpacked dimensions of an unpacked-array parameter: Surelog's reorderAssignmentPattern (CompileExpression.cpp:8233-8312) reverses level k only when k < the number of the parameter's ranges, and an unpacked parameter's ranges are its unpacked ones; ours (ExprEmit.cpp SimpleAssignmentPattern) reversed every packed level by its own type | t_trace_packed_struct | t_trace_packed_struct (0/0) | nothing seen | yes, § uarrParamPackedLevelKept883 |
| a wrong value against IEEE 1800-2017: a module `ref` port's direction | t_var_ref | | | no (table) |
| a Surelog bug: an ordered parameter override assigned to a localparam | t_param | | | no (table) |
| the value, size and typespec of a folded constant (passes 879 / 881) | pr748, ParamBitSelect (first difference; then pass 882's ground) | | | no |
| the typespec a def-view parameter binds when it is an argument of a call in a range | issue_01126 | | | no (table, minimal source) |
| the `var` keyword of a port with an implicit type | issue_00987 | | | no (table, minimal source) |
| a class name used as a default before its declaration, a statement slang drops | ClassExtendParam | | | no |
| the place of the items of a macro expansion (pass 880) | t_math_pow | | | no |
| a redefined subroutine in `$unit` | empty_constructs | | | no |
| an old-style function's return part-select, folded constant sizes | t_param_const_part | | | no |

Base verdicts of the grids (both views the same unless noted):

- S: wrong on the base (golden vpiSigned on the element typespec, ours
  none): s1, s4, s6, s7, s8, s09 to s16, s18 to s21, s28 to s33, s35.
  Equal on the base: s2 (a scalar: its typespec is signed on both), s3
  (`wire signed`: net-keyword anchored, golden and ours unsigned), s5, s17,
  s22, s23, s24, s26, s34.  s25 (`wire logic signed [7:0] m [4]`) and s27
  (an unpacked struct member array) differ in other fields.
- N: wrong on the base (golden vpiNetType on the elaborated struct_net,
  ours none): n01 to n04, n07, n08, n10, n12 to n18.  Equal: n05 (union),
  n06 (no net keyword: golden none), n09 (package-qualified), n11 (array).
- R: wrong on the base: r01, r03, r04, r05, r06 (ours reverses packed
  levels below the outer level); r02 (a scalar struct parameter) equal.

The cells that read equal on the final binary stand under
`tests/probe/r11u883repro/cases/` (with a `LAW` file); the residues, the
abstentions and the minimal sources of the table stay under
`tools/probe/r11u883repro/cases/`.

## The laws (three)

### § unpackedElemSign883 (switch R11U883_UNPELEMSIGN_OFF)

Surelog compiles the element of an unpacked array declaration through
compileTypespec -> compileBuiltinTypespec (CompileType.cpp:1199-1290), and
that step sets vpiSigned from the written `signed` of a reg/logic/bit
(1214-1226, 1266-1274). The declaration's typespec IS the element's. It
serves every declaration with an unpacked dimension of any kind (fixed,
dynamic, queue, associative), at any place. Golden shows it at: module
variable, port (ANSI, non-ANSI, implicit, var port), package, interface,
function or task local, function formal, class property, generate, child
instance, a declaration with two declarators, a range written through a
parameter, a continuous assignment's target. Ours wrote the signing from
`isSigned()` of the DECLARED type, which is the unpacked array and is never
signed. So the element typespec was unsigned at every one of those places.

The rule is written at both exporter functions that mint such a typespec:
- Site 1, TypeEmit.cpp makeTypespec: the logic/bit fallback. It now reads
  the leaf through every unpacked dimension (the existing `fsLeaf0`). This
  extends the arm above it, "net-keyword-anchored typespecs omit the
  signed flag" (the declared-type signing that follows
  § splitPortWrittenSign857 and § implicitPortSignFromDecl841v). That
  arm's comment now names this law.
- Site 2, TaskFuncEmit.cpp: the element typespec of a subroutine local's
  fixed-size array, the vector branch after § tfLocalClassArrElemClassTs452
  and the fixArrNamedAggElemTs480 branch. It minted a typespec and never signed it.

Clauses (CLAUSES):
- The leaf is signed: s1 against s5. This is a B pair.
- The typespec is not anchored at a net keyword: s1 against s3 (`wire
  signed [7:0] m [4]`; golden writes it unsigned). This is a B pair, and
  the clause is the same clause as the arm above.
- The leaf is a written vector, a scalar or packed array type and not an
  enum: s1 against s37 `enum {LO, HI} m [3:0]`. This is a B pair. Our
  fallback typespec for an enum leaf is a stand-in (golden an
  enum_typespec); signing it moved v11u654 ef/anon away from golden.
- The declaration has an unpacked dimension: this is an A line. The clause
  only routes. A declaration without one is signed by the arm above, and
  golden signs both (s2).

### § structNetKeywordType883 (switch R11U883_STRUCTNETKW_OFF)

Surelog's elabSignal stamps getVpiNetType of the Signal's net keyword
(UhdmWriter.cpp:583) on the elaborated net, a struct_net as well as a
logic_net. Ours (ModuleEmit.cpp emitInstance, the elaborated net loop)
stamped it only on a flat struct written with an explicit package
qualifier (the arm fenced by § pkgStructAliasNoWire525). The law is a new
body arm after that one. It reuses pass 525's two predicates,
pkgStructAliasNoWire525 and laterNetDeclarator525v, instead of writing new
ones.

Golden writes it for n01 (a local unpacked struct), n02 (packed), n03 (a
child instance), n04 `tri` 4, n17 `wor` 3, n10 (the first of two
declarators), n12 and n18 (a struct member), n13 (imported), n15 (`$unit`)
and n16.

Clauses:
- The declaration writes a net keyword: n01 against n06. This is a B pair.
- The type is written by a typedef's name: n01 against n07 (anonymous
  struct; golden none). This is a B pair.
- Not a package typedef written over another type name: n09 against n20.
  This is a B pair.
- An alias, a typedef written over another type name, gets the net type
  only when it is declared in the instance's own module: n21 against n23.
  n21 is `typedef u_t v_t;` in the module; n23 is the same alias in a
  package, imported. n25 (`$unit`) also writes none, and n26 (unpacked)
  and n24 write it. This is a B pair.
- A module's own alias that names its target through an interface port
  gets none: n24 `typedef p::u_t v_t;` against v11u633 SH/s40 `typedef
  p.pkt_t pkt_t;`. This is a B pair, with n22 the same as s40.

- A typedef declared in a CLASS (`wire C::sa_t w;`) gets none: n01
  against n27. This is a B pair, and it is § wireScopedTdPkgOnly305v's
  other road. It was found by the construct-wide neighbour run below, on
  v11u305 VW/vw16_class_scope, where the law wrote a net type golden
  lacks.

  The two alias clauses came from the first gate, which I stopped: its probe
  stage read `regressions=3`, on v11u633 SH s17, s40 and s41. Those are
  equal cases of § ifacePortTdSharesIfaceTs633, and on them the law wrote
  a net type golden lacks. That pass was not in my neighbour list: a slip,
  because I chose the neighbours by the functions touched and not by the
  construct. The clauses are written inside the arm, as a predicate on the
  named TypeAlias: its typedef syntax, its name's separator, and its
  containing InstanceBody.
- The first declarator only: n01 against n10. This is a B pair; n10's
  second declarator gets none in golden.
- A port abstains: n19. This is an A line. The port arms above stand
  there; n19 is pn SAME.

### § uarrParamPackedLevelKept883 (switch R11U883_UARRPATLEVEL_OFF)

Surelog's reorderAssignmentPattern (CompileExpression.cpp:8233-8312)
reverses level k of a parameter's pattern only when k < the size of the
parameter's ranges, and those are its UNPACKED ranges when it has any
(`p->Ranges()`). So under an unpacked-array parameter, the levels below
its unpacked dimensions keep source order, whatever their own packed
ranges.

Ours (ExprEmit.cpp emitExpr, SimpleAssignmentPattern) decided each level
by its own type. The law is a flag set at the parameter's outermost
pattern when that pattern's type is a fixed-size unpacked array, kept in
LawState.h as `uarrParamPat883` with a scoped guard. Each nested pattern
whose own type is not unpacked then keeps order. It is a third keep
beside § structLevelOrder721's keep721 and pkgConstHeaded9, and the 721
comment names it.

Clauses:
- The outermost pattern's type is an unpacked array: r01 against r02.
  This is a B pair.
- This pattern's own type is not an unpacked array: r03 against r07. This
  is a B pair. The inner unpacked level of `p [2][2]` is still reversed.
- A parameter with packed ranges only abstains: r04. This is an A line,
  and r04 is pn SAME.

## Grids (final binary, both views; uhdm-cmp then the strict comparator)

- S: s1, s4, s6 to s16, s18 to s21, s28 to s33, s35, s38, s39, s41 to s43
  convert to STRICT_EQUAL in both views. s2, s3, s5, s40 stay
  STRICT_EQUAL, and are in tests/probe as the other side of the pairs.
  s17, s22, s23, s24, s26 and s34 were equal on the base and do not move.
  They stay under tools/probe because they are not the law's evidence.
- S residues (tools/probe):
  - s25 `wire logic signed [7:0] m [4]`: it improves by 2 lines, and the
    rest is other fields.
  - s27, an unpacked struct member array: pn SAME, another writer.
  - s36, the def-view `$signed(...)` typespec binding of t_math_signed2:
    pn SAME, see the residues.
  - s37, enum: pn SAME, the abstention.
- N: n01 to n04, n12, n13, n15, n16, n17, n21, n24 and n26 convert. n06,
  n09, n22 and n25 stay equal.
- N residues (tools/probe):
  - n08, a generate block: our net there is a logic_net where golden has
    a struct_net. This is another writer, pn SAME.
  - n10: gn 1, the second declarator's other field.
  - n14: an initialised net. It improves by 1 line; the rest is the
    initialiser's typespec.
  - n18: it improves; the def-view net type stays wrong.
  - n05, n07, n11, n19, n20 and n23: pn SAME. n23 is STRICT_NOTEQUAL on
    the base by a full name.
- R: r01, r05 and r06 convert. r02 and r07 stay equal.
- R residues (tools/probe):
  - r03, r08, r09 and r10 improve (gn 60 against gp 86 for r03). What is
    left is the element typespec's ranges in the pattern's operands, which
    is another mechanism.
  - r04: pn SAME, the abstention.
- Object keys: the count of cells with an object neither golden nor the
  base has is 0 over every cell of the grid, in both views, and over the
  neighbours that moved. This was measured with idlist23 as a count per key
  (kind, name, place, parent kind and name); scratch newkeys.py.
- Deaths: none. No run of either binary ended by a signal or with exit 5,
  on any cell or on the neighbour directories.

## The rows (vg.sh, both modes)

| row | base | patched | next difference |
|---|---|---|---|
| StructVar d, t | CMP_NOTEQUAL | CMP_EQUAL, strict equal | |
| Verilator/t_trace_packed_struct.v d | CMP_NOTEQUAL | CMP_EQUAL, strict equal | |
| YosysTests/.../synth_xilinx_dsp/ug901b.v d, t | CMP_NOTEQUAL | CMP_EQUAL, strict equal | |
| Verilator/t_math_signed2.v d | CMP_NOTEQUAL | STRICT_NOTEQUAL endcol(2) | the `$signed` typespec binding |
| the other ten | CMP_NOTEQUAL | CMP_NOTEQUAL, first difference unchanged | the table below |

Neither slang v12.3 nor Surelog v2.3 moved these targets. Each is the
exporter's own rule, and the base already reads golden's rule the same way
at the other sites.

## The rows not converted

| row | cause | minimal source | decision |
|---|---|---|---|
| Verilator/t_math_signed2.v | In the def view, golden's `$signed(x)` sys_func_call binds the 3:3-3:20 logic_typespec that the elaborated net uses; ours binds the def net's 3:3-3:14 one. | tools/probe/.../S/s36_signed_call_lhs_ts | residue: another writer, not found in this pass |
| Verilator/t_var_ref.v | golden writes vpiDirection 3 (vpiInout) for a module `ref` port. IEEE 1800-2017 and sv_vpi_user.h:283 give vpiRef 6. Surelog's getVpiDirection (UhdmWriter.cpp:566-581) maps only TfPortDir_Ref to vpiRef and has no PortDir_Ref arm. | T/t03_ref_port_direction | wrong value against the LRM (Surelog bug 1) |
| Verilator/t_param.v | golden applies the ordered override `#(3)` to the first LOCALPARAM: vpiOverriden on `L`, and every value shifts. IEEE 1800-2017 6.20.4 and 23.10 say a localparam cannot be overridden; the ordered list assigns parameters only. | T/t04_ordered_override_localparam | Surelog bug 2 |
| Icarus/ivltests/pr748.v, ParamBitSelect | the value, size and typespec of a folded constant (passes 879 / 881); ParamBitSelect then shows the generate scopes of a module no file defines (pass 882) | | not mine |
| YosysTests/regression/issue_01126/top.v | the def-view parameter `f`, when it is a call argument inside a range, binds the formal's integer_typespec where golden binds its own int_typespec | T/t02_param_call_arg_ts (gn 4) | open, another writer |
| YosysTests/regression/issue_00987/top.v | `output var a`: golden an unsupported_typespec `var`. The minimal `module t(output var a, input b)` (t01) is EQUAL, so the row needs more context. | T/t01_var_port_implicit (equal) | open |
| ClassExtendParam | a statement slang drops (member-impl-not-found), a class default used before its declaration, vpiDerivedClasses | | open, several causes |
| Verilator/t_math_pow.v | the place of the items of a macro expansion | | pass 880 |
| Zachjs/basic/empty_constructs.sv | `task fun; endtask function fun; endfunction` in `$unit`: golden lists the function twice, bare | T/t05_unit_task_function_same_name (gn 12) | open |
| Verilator/t_param_const_part.v | an old-style function's return part-select, folded constant sizes | | open |

### Surelog bugs (records, not filed)

1. A module `ref` port is written vpiInout.
   - Source:
     `module sub(input clk, ref int vr); always @(posedge clk) vr <= 1; endmodule`
     with the instance `module t(input clk); int v; sub u(.clk(clk), .vr(v)); endmodule`.
   - Golden: the port `vr` has `|vpiDirection:3` in both the def and the
     elab port. LRM 23.2.2.3 names `ref` a port direction; VPI's vpiRef is
     6.
2. An ordered parameter value assignment goes to a localparam.
   - Source: `module m1; localparam L = P + 1; parameter P = 0; endmodule
     module t; m1 #(3) u(); endmodule`.
   - Golden: `L` has `vpiOverriden:1` and value 3, and `P` keeps 0. The
     LRM (23.10.1, 6.20.4) assigns the ordered list to the parameters of
     the parameter port list or, without one, to the body's `parameter`s
     in order; a localparam is never overridden. The right reading is
     P = 3, L = 4.

## port_sign_extend / various_port_sign_extend

The S law moves both tests in content, toward golden. Each gains the two
`vpiSigned:1` that golden writes on the element typespec of
`reg signed [..] x [..]`. The dump difference from golden goes from 1013
lines to 1011, in the default mode. The status does not move: both stay
CMP_NOTEQUAL (default) and SLANG_REJECT (testflags), for their own listed
cause.

The uhdm2rtlil stage on the final binary reads `regressions=0
conversions=0 changes=0` (golden cache 5772 of 5772). Its exit status 1
was the law index, stale after a README edit; it was regenerated before
the gate.

## Neighbours (base against final binary, byte for byte, both views)

The run covered 5138 dut.sv under tests/probe and tools/probe, in both the
implementer's and the verifier's directories, and in both views. The
passes were:
- the passes that stand at the functions touched: 525, 838, 721, 841, 857,
  654, 544, 436, 620, 45, 42, 730, 180, 452, 480, 11, 155, 664, 749, 414
  and 759;
- the brief's list for macro places and operation ends: 181, 188, 402,
  449, 738, 751, 842, 843 and 865.

Both binaries ran with the harness's accept options, and the comparison is
byte for byte. 10276 of the cell-views read SAME.

8 cell-views give no database on either binary: slang rejects them (exit
3). They are r11u180 H/h23 and h24, v11u188 Q/q06, and v11u751 T/spec_this.
None of them moves.

6 cells move, all toward golden. Each was read against its golden in both
views.

| cell | base | final | why |
|---|---|---|---|
| v11u721 N/n07 | CMP_FAIL | STRICT_EQUAL | a `wire` struct net: net type (N law) |
| r11u857 S/s07, S/s12 | CMP_FAIL | STRICT_EQUAL | a signed unpacked element (S law) |
| r11u857 R/reord01 | CMP_FAIL, gp 160 | CMP_FAIL, gn 134 (elab 180 to 156) | levels under an unpacked parameter (R law); the rest is element ranges |
| r11u155 PS4/p06, v11u155 PS4/q04 | CMP_FAIL, gp 53 | CMP_FAIL, gn 52 | `wire my_struct s = ...`: vpiNetType 1 as in golden |

After the first gate I added a run chosen by the construct, not by
function: every dut.sv under tests/probe and tools/probe (outside this
pass) that declares a net with a net keyword and a type name. That is 795
cells, in both views, base against the final binary.
- No cell under tests/probe moves. The v11u633 cases are SAME after the
  alias clauses.
- 136 tools/probe cells move on the final binary, every one toward golden:
  their net type now stands as golden's, and the dump difference from
  golden falls by 1 to 3 lines. 58 of them become STRICT_EQUAL:
  - v11u855 G L*_Gcao and L*_Mca,
  - r11u305 WN w02 and w05,
  - v11u581 M s1, s3, T t02, V v19,
  - v11u679 V w00, w01, w02, w05 to w08,
  - v11u678 landing s01,
  - v11u264 VN vn07, r11u264 N n23,
  - v11u652 A a09.
- Two cells need a closer reading:
  - r11u80 grid/z1_arrgrid reads 2965 lines from golden on the base and
    2967 on the final binary. The difference is alignment only: the S law
    signs the four `logic signed [7:0] z_slog [0:1]` element typespecs
    (package pz, line 64), and golden has the same four signed.
  - v11u305 VW/vw16_class_scope moved away from golden on the build
    before the class clause. It is SAME on the final binary.

No moved cell has an object that neither golden nor the base has
(newkeys.py, total 0). The first run of the S law also moved v11u654
ef/anon (an enum leaf) away from golden, which is why the enum clause
exists. On the final binary that cell is SAME.

## Prediction of the gate's movers

- Conversions in the surelog stage: StructVar default and testflags,
  Verilator/t_trace_packed_struct.v default,
  YosysTests/architecture/synth_xilinx_dsp/ug901b.v default and testflags
  (5 row-modes, 3 tests).
- Content moves without a status change: Verilator/t_math_signed2.v
  default (CMP_NOTEQUAL to STRICT_NOTEQUAL), and any open suite row that
  holds a signed unpacked array, an explicit struct net, or an
  unpacked-array parameter with packed levels.
- Probe stage: the 54 new cases under tests/probe/r11u883repro read equal.
  No existing probe case moves (the neighbours, below). The v11u633 SH
  s17, s40 and s41 regressions of the first gate are SAME on the final
  binary.
- uhdm2rtlil and svtests: no status change, so `regressions=0` in every
  stage.

## Gate and content scan (final binary)

The gate ran the stages probe, surelog, uhdm2rtlil and svtests. Its exit
status is 0.

| stage | result |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=54`: the 54 new cases, all EQUAL |
| evidence | deaths=4, the two cells results/known_deaths.txt lists, in both views; no new death |
| surelog | `regressions=0 conversions=5 changes=1`: StructVar default and testflags; Verilator/t_trace_packed_struct.v default; ug901b.v default and testflags; CHANGE t_math_signed2.v default CMP_NOTEQUAL to STRICT_NOTEQUAL |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

The result is what I predicted, row for row. This is the second gate. The
first one was stopped after its probe stage read the three v11u633
regressions described under § structNetKeywordType883.

The content scan compared the gate against control base878. 64 pairs had
content that moved:
- the 54 new probe cases (ONLY_SWEEP);
- the 6 surelog row-modes above;
- the 4 uhdm2rtlil row-modes of port_sign_extend and
  various_port_sign_extend, default and testflags, which move toward
  golden.

Two pairs read RAW_STRICT_EQUAL, which is not moved content. No row
outside these moved.

## Functions touched, merged, dead text

- TypeEmit.cpp makeTypespec: one new arm, and a cross-reference comment on
  the arm above.
- TaskFuncEmit.cpp, the subroutine-local fixed array element: the same law,
  site 2.
- ModuleEmit.cpp emitInstance, the elaborated net loop: one new arm. It
  reuses pkgStructAliasNoWire525 and laterNetDeclarator525v (merged, not
  copied), and the 525 fence comment names it. The alias and class clauses
  are one predicate on the named TypeAlias, inside the arm.
- ExprEmit.cpp emitExpr, SimpleAssignmentPattern: a scoped guard at the
  outermost pattern, and keep883 beside keep721. The 721 comment names it.
- LawState.h: `uarrParamPat883` and `UarrParamPatGuard883`.
- No text became dead. No older arm was removed: each law only adds a
  clause where golden writes what the older arm declined.

No independent verifier ran in this pass; the verifier is the master's
next pass.
