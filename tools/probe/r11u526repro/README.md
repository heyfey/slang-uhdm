# r11u526 — downstream rows the plugin reads wrong: enum casts, interface paths, instance-array actuals, wildcard casts, wide calls

Implementer pass (no independent verifier has run yet). Target: the 42
downstream rows DIVERGENT or STATUS_DIFF at 05e128883 (census.md, one row
each, with the responsible object). Six laws, all switched; with every switch
set the database is the base's.

Direction in every diff and note: golden = Surelog v1.88 (`-`), ours =
slang-uhdm (`+`).

## Laws

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § enumCastInitReduced526 | R11U526_ENUMCASTRED_OFF | src/TypeEmit.cpp (enum_const builder) | CompileHelper.cpp:903-930, CompileType.cpp:1390-1412 (reduce the compiled cast when evalExpr gives up), UHDM templates/ExprEval.cpp:5615-5850 (vpiCastOp arm) | an enum member initialised by a cast is the reduced cast's constant: a size cast UINT:<value mod 2^N> at N (INT at N when the operand is a bare signed parameter), `int'(x)` UINT at 64, `unsigned'(x)` UINT at 64 with decompile `$unsigned(x)`, `signed'(x)` INT at its width with decompile `$signed(x)`, `bit'(x)` BIN at 1, a logic or typedef cast UINT at its width; otherwise no decompile. Retires § enumCastInitNotEvaluated (the v1.87 INT:0 at 64) for those forms; x/z values and values wider than 64 bits keep it. |
| § ifacePathMultiSelVarSel526 | R11U526_IFPATHVARSEL_OFF | src/ExprEmit.cpp (dotted interface-member element select) | CompileExpression.cpp:7203-7215 (hier-path loop, paBit_select arm) and :1601-1611 (compileSelectExpression: more than one select is a var_select) | `p.d[w][k]`, the last member carrying more than one select, ends in ONE var_select named by the member, its exprs the indices in written order, spanning the member name through the last bracket; index objects named by the var_select's chain (§ hpMemVarSelIdxNamesByChain280, § hpMemVarSelNamesFinal280). Ours wrote `bit_select d[w]` with the last index only. A gen-scope process and a macro-expanded path abstain. |
| § ifaceArrSliceConnPartSel526 | R11U526_IFSLICEPS_OFF | src/ModuleEmit.cpp (interface-array element actual, both views) | CompileExpression.cpp:7217-7230 (paPart_select_range arm, compilePartSelectRange) | an interface-array slice actual `.rx(b[0:1])` is a part_select named by the array, vpiDefName the array, vpiConstantSelect 1, spanning `b[0:1]`, its bounds unparented UINT constants of size 64 at the digit tokens, no written full name (ComputeFullName runs through the port: `work@top.u_mux.rx.b`). Ours wrote a bit_select whose index read `UINT:0` / `0:1` (plugin READ_FAIL). Literal bounds only. |
| § arrayElemUdpFormConnWhole526 | R11U526_ARRUDPWHOLE_OFF | src/ModuleEmit.cpp (module-array element high_conn) | v1.88 NetlistElaboration has no bit-blast of an array element's connection (no `bitBlast` in src/DesignCompile) | an instance-array element connected by an ORDERED list (UDP-shaped `sub s [7:0] (a, b, y)` or with parameters) keeps the whole actual `ref_obj` like the named form already did; ours kept slang's per-element part_select / bit_select. Bare identifiers only (a written select keeps its shape). |
| § unkBinCastWildcardImage526 | R11U526_UNKCASTIMG_OFF | src/ParamEmit.cpp (package parameter value and elaborated package Rhs of a size cast over a wildcard literal) | UHDM templates/ExprEval.cpp:5617-5620, :5800-5822, wildcardBinaryImage :4217-4245; NumUtils.cpp:39 (hexToBin) | `(W)'('b??1?_????)` is BIN:<image> at W, vpiBinaryConst, no decompile: the digits (X -> x, Z -> z; hex four bits a digit, leading zeros stripped), fitted to a sized literal's width, then padded with the most significant digit when it is x / z / ? (else 0) or trimmed to W. Retires the v1.87 strtoull value for binary and hex literals; octal and decimal abstain. |
| § pkgElabCallFoldWide526 | R11U526_PKGCALLWIDE_OFF | src/ParamEmit.cpp (elaborated package const-function fold) | the size-32 int fold is ExprEval's 64-bit evaluation | a call whose declared type is wider than 64 bits is the value's BIN image at that width, vpiBinaryConst, decompile the bare bits for a struct type, none for a vector; a builder that writes part of its own result (`build = c; build.F = ...`) abstains (golden keeps the func_call). Ours wrote the decimal of the whole value as the decompile of a UINT size-32 constant; the plugin's stoull on it threw (three CRASH rows). |

No per-pass state: every law is local to its site (LawState.h unchanged).

## Grid (tools/probe/r11u526repro/cases, measured with scripts/converge.sh)

Pristine = 5da6720e2, new = this pass at that base. DD<n> = dump diff lines; CMP = uhdm-cmp; STRICT = uhdm-strictcmp.

| case | pristine 5da6720e2 | this pass | home |
|---|---|---|---|
| EC/ec01 | DD14 CMP! STRICT_NE | DM CMP= STRICT_EQ | tests/probe/r11u526repro/cases/EC/ec01 |
| EC/ec02 | DD22 CMP! STRICT_NE | DD3 CMP! STRICT_NE | tools/probe/r11u526repro/cases/EC/ec02 |
| EC/ec03 | DD19 CMP! STRICT_NE | DD5 CMP! STRICT_NE | tools/probe/r11u526repro/cases/EC/ec03 |
| EC/ec04 | DD92 CMP! STRICT_NE | DD60 CMP! STRICT_NE | tools/probe/r11u526repro/cases/EC/ec04 |
| EC/ec05 | DD23 CMP! STRICT_NE | DD7 CMP= STRICT_NE | tools/probe/r11u526repro/cases/EC/ec05 |
| EC/ec06 | DD51 CMP! STRICT_NE | DD32 CMP! STRICT_NE | tools/probe/r11u526repro/cases/EC/ec06 |
| EC/ec07 | DD23 CMP! STRICT_NE | DD5 CMP! STRICT_NE | tools/probe/r11u526repro/cases/EC/ec07 |
| EC/ec08 | DD22 CMP! STRICT_NE | DD3 CMP! STRICT_NE | tools/probe/r11u526repro/cases/EC/ec08 |
| EC/ec09 | DD18 CMP! STRICT_NE | DD3 CMP! STRICT_NE | tools/probe/r11u526repro/cases/EC/ec09 |
| EC/ec10 | DD18 CMP! STRICT_NE | DD3 CMP! STRICT_NE | tools/probe/r11u526repro/cases/EC/ec10 |
| IA/ia01 | DD114 CMP! STRICT_NE | DD6 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IA/ia01 |
| IA/ia02 | DD78 CMP! STRICT_NE | DD6 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IA/ia02 |
| IA/ia03 | DD114 CMP! STRICT_NE | DD6 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IA/ia03 |
| IA/ia04 | DD122 CMP! STRICT_NE | DD86 CMP! STRICT_NE | tools/probe/r11u526repro/cases/IA/ia04 |
| IA/ia05 | DD6 CMP= STRICT_EQ | DD6 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IA/ia05 |
| IA/ia06 | DM CMP= STRICT_EQ | DM CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IA/ia06 |
| IA/ia07 | DD189 CMP! STRICT_NE | DD81 CMP! STRICT_NE | tools/probe/r11u526repro/cases/IA/ia07 |
| IF/if01 | DD116 CMP! STRICT_NE | DD16 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IF/if01 |
| IF/if02 | DD128 CMP! STRICT_NE | DD16 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IF/if02 |
| IF/if03 | DD88 CMP! STRICT_NE | DD52 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IF/if03 |
| IF/if04 | DD298 CMP! STRICT_NE | DD98 CMP! STRICT_NE | tools/probe/r11u526repro/cases/IF/if04 |
| IF/if05 | DD32 CMP! STRICT_NE | DD16 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IF/if05 |
| IF/if06 | DD132 CMP! STRICT_NE | DD16 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IF/if06 |
| IS/is01 | DD158 CMP! STRICT_NE | DD118 CMP= STRICT_EQ | tests/probe/r11u526repro/cases/IS/is01 |
| IS/is02 | DD272 CMP! STRICT_NE | DD212 CMP! STRICT_NE | tools/probe/r11u526repro/cases/IS/is02 |
| IS/is03 | DD200 CMP! STRICT_NE | DD160 CMP! STRICT_NE | tools/probe/r11u526repro/cases/IS/is03 |
| UL/ul01 | DD20 CMP! STRICT_NE | DD20 CMP! STRICT_NE | tools/probe/r11u526repro/cases/UL/ul01 |
| UL/ul02 | DD6 CMP! STRICT_NE | DD6 CMP! STRICT_NE | tools/probe/r11u526repro/cases/UL/ul02 |
| UL/ul03 | DD6 CMP! STRICT_NE | DD6 CMP! STRICT_NE | tools/probe/r11u526repro/cases/UL/ul03 |
| WC/wc01 | DD228 CMP! STRICT_NE | DD212 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WC/wc01 |
| WC/wc02 | DD541 CMP! STRICT_NE | DD493 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WC/wc02 |
| WC/wc03 | DD354 CMP! STRICT_NE | DD322 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WC/wc03 |
| WC/wc04 | DD179 CMP! STRICT_NE | DD163 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WC/wc04 |
| WS/ws01 | DD454 CMP! STRICT_NE | DD444 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WS/ws01 |
| WS/ws02 | DD328 CMP! STRICT_NE | DD328 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WS/ws02 |
| WS/ws03 | DD761 CMP! STRICT_NE | DD748 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WS/ws03 |
| WS/ws04 | DD124 CMP! STRICT_NE | DD115 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WS/ws04 |
| WS/ws05 | DD583 CMP! STRICT_NE | DD583 CMP! STRICT_NE | tools/probe/r11u526repro/cases/WS/ws05 |

Every case moved toward golden or stayed; none moved away. The twelve cases
that read strict-equal on this pass's binary moved to tests/probe (LAW file
each; ia05 named connections and ia06 a gate array are the boundary cases of
§ arrayElemUdpFormConnWhole526 and read equal on both binaries). UL is the
evidence grid of the yosys_issue_6346 residue (no law). The EC residues after
the enum constants match are the module cont_assign folds of an enum member
(decompile and size, a different site); WC and WS keep module-copy and
module-view residues the six laws do not touch (README, Residues).

## Measurements

Binary: this pass at base 5da6720e2 (passes 494-524 and 521 landed); control: the master's sweep at that
base. Predicted movers (by name, from a scan of the corpus trees and the
probe set before building): enum_sized_cast_member, pavona_periph4_equiv,
Scr1SvTests (enum casts); gen_scope_iface_member_clk_actual,
iface_2d_member_elem_select (multi-select interface members, the only two
corpus hits); iface_array_slice_actual (interface-array slices);
instance_array_port_split, arraycells, instance_array_port_slice and the
ordered-list module arrays of the probe set (31 hits); inside_wildcard_pattern_member,
BlackBePipeInt (wildcard casts); the three CRASH rows (wide calls).

| measurement | rows | moved | detail |
|---|---|---|---|
| downstream, the 42 targets | 42 | 10 | STATUS_DIFF 17 -> 10, DIVERGENT 25 -> 25, IDENTICAL 0 -> 5, EQUIVALENT 0 -> 2 |
| downstream, 60 random CMP_EQUAL uhdm2rtlil rows + arraycells, instance_array_port_slice, pavona_periph4_equiv | 62 | 1 | arraycells EQUIVALENT -> IDENTICAL; no IDENTICAL / EQUIVALENT row left |
| uhdm2rtlil judge, the same rows, both modes | 208 | 12 | arraycells, enum_sized_cast_member, gen_scope_iface_member_clk_actual, iface_2d_member_elem_select, iface_array_slice_actual, instance_array_port_split: CMP_NOTEQUAL -> CMP_EQUAL strict-equal |
| probe, 300 random cases + the 76 predicted | 376 | 5 | NOT_EQUAL -> EQUAL: r11u154repro/gs/g2, r11u307repro/cases/GA/a03_positional, r11u307repro/cases/NG/g13_array, r11v147repro/brk/pos/w10_modarr, v11u305repro/cases/VM/vm07_instarr (all ordered-list module arrays) |
| sv-tests, 40 random rows | 40 | 0 | |
| surelog suite: SVSwitch, Tnoc, Scr1SvTests, BlackBePipeInt, both modes | 8 | 0 | Scr1SvTests and BlackBePipeInt stay CMP_NOTEQUAL on other objects |

Switch identity: with R11U526_OFF=1 this binary writes the pristine
binary's bytes on all 38 grid cases and the 43 downstream databases (the 42
targets and arraycells): 81 of 81 identical.

Downstream verdicts per target are in census.md. The three CRASH rows no
longer crash: pkg_struct_param_const_function EQUIVALENT,
pkg_struct_param_default_const_function and struct_param_member_bit_select
DIVERGENT (the module views of the struct parameter keep their residues).
inside_wildcard_pattern_member reads EQUIVALENT (the module import copy of
the parameter keeps its residue).

## Residues

| row / case | first differing object (golden / ours) |
|---|---|
| EC ec02 to ec10 | module cont_assign fold of an enum member: golden decompile the value and the base width, ours no decompile / the member's size (ec04, ec06: the package and $unit listings of the typedef) |
| IA ia04, ia07 | ia04 a written range select over a wider net (`range select base`, unsupported); ia07 the module_array of a parameterized ordered list |
| IF if04 | a gen-scope continuous assignment `i.d[g][0][0]`: golden var_select, ours bit_select (the gen-scope builder, not this law's site) |
| IS is02, is03 | the definition view of an interface-array port: golden interface_array + array_typespec, ours interface_typespec |
| WC wc01 to wc04 | the module's import copy of the package parameter (definition view: golden carries the value, ours none) |
| WS ws02 | a struct of 64 bits or fewer built by a function: golden BIN at the struct width, ours the UINT size-32 fold |
| WS ws05 | a module localparam of a package function's struct value (module view) |
| struct_param_member_bit_select, pkg_struct_param_default_const_function | the module views of the struct parameter (golden folded BIN in the child's param_assign, ours func_call) |
| UL ul01 to ul03, yosys_issue_6346_unsized_literal_bit31 | unsized hex literals with bit 31 set in a continuous assignment (golden HEX at the Lhs width, ours size -1 / INT:-2147483648) and the `'shFFFFFFFF == -1` fold (golden 0, ours 1); not taken |

The other 33 targets are residues with their object in census.md; none
moved.
