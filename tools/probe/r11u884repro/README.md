# Pass 884 (implementer): what golden writes for a generate construct and for an array of instances

Direction everywhere: golden = Surelog v2.3 (LHS, `<`), ours (RHS, `>`).
Base = the pushed head 755b0f3824 (its build, pristine.bin).  Cells run in
both views (definition: `-parse`; elaborated: `-elabuhdm` / `--elabuhdm`)
with the harness's accept options.  Keys: type, name, line:col, parent type
and name (idlist23); `go` keys only golden has, `oo` keys only ours has.

## Step 0: the rows on the base, measured again

Every row run through the harness (vg.sh, golden cache hits on every row) on
pristine.bin, both modes; the statuses are the committed baseline's.

| row | mode | status | first difference (golden / ours) | go / oo |
|---|---|---|---|---|
| Verilator/t_interface_gen5.v | d | CMP_NOTEQUAL | gen_scope `my_intf` (43:13-53:7) lists a cont_assign 34:17 `my_intf.val = '1` (hier_path) / none | 4 / 6 (ours: two parameter `PARAM` with int_typespec and ref_typespec under interface_inst `mod_intf`) |
| | t | NO_DATABASE | | |
| YosysTests/frontends/read_verilog_generate/top.v | d, t | CMP_NOTEQUAL | none / gen_scope_array `genblk2` with gen_scope at 125:12 (`0 : begin end`, the selected case item) | 0 / 2 |
| Verilator/t_dpi_string.v | d | CMP_NOTEQUAL | named_begin `DSM` under the gen_region with an assignment 14:17 to string_var `SOME_STRING` / the variable under a gen_scope | 7 / 0 |
| Verilator/t_gen_alw.v | d | CMP_NOTEQUAL | every ref_obj `j` inside `for (genvar i ...) always @(posedge clk) for (j = 0; ...)` unbound / bound to integer_var `work@t.test.j` | 3 / 3, parents only (constants of a part_select, a logic_typespec) |
| Verilator/t_interface_array_nocolon.v | d | CMP_NOTEQUAL | module_array `foo1` (interface) and `sub1` (module) list port `x` whose HighConn is the constant `1'b1` (no parent) / no port (the arrays, their ranges and element typespecs ARE written by ours: the brief's "ours writes none" is not what the base does) | 6 / 0 |
| Verilator/t_var_xref_gen.v | d | STRICT_NOTEQUAL fullname | the middle element bit_select `cxrow_inst` of `assign i_mem.cxrow_inst[0].cmem_xrow[0] = ...`: full name `work@t.i_mem.cxrow_inst[0].cmem_xrow[0].cxrow_inst`, span 21:17-21:30, index constant parented / `i_mem.cxrow_inst[0]`, 21:17-21:27, constant unparented | 2 / 2 |
| Verilator/t_interface_gen12.v | d | STRICT_NOTEQUAL fullname | the same on `bar.foo.my_gen_block[0].baz = 1` (a procedural left side) | 1 / 1 |
| Icarus/ivltests/const3.v | d, t | STRICT_NOTEQUAL fullname | ref_typespec under a constant operand (23:25) no full name / `work@main` | 3 / 3 |
| Verilator/t_cast.v | d | STRICT_NOTEQUAL fullname | a cast's ref_typespec `work@t` / none; the typedef `tocast_t` copy spans 8:12 / 9:12 and a walk divergence after it | 2 / 4 |
| Verilator/t_inst_signed.v | d | STRICT_NOTEQUAL fullname | ref_typespec of the constant `3'sh7` in the definition `sub`'s continuous assignment: `work@t.sub` (the instance's path) / `work@sub` | 0 / 0 |

Rows of pass 882's group O measured on the same base: UtdSV/efc_lib.v (d, t
CMP_NOTEQUAL: golden a module_array `u_lat` of an undefined module
`bw_u1_scanlg_2x`, ours none) and Verilator/t_mod_interface_array1.v (d
CMP_NOTEQUAL: golden an interface_array `tl_intf [N]` with its three
interface_inst elements, ours none).  Neither has a literal actual and
neither is a generate arm: no law of this pass reaches them.

## Step 0: the regrouping by mechanism

| mechanism | rows | Surelog step (a lead; golden judges) | our writer | nearest row | after it |
|---|---|---|---|---|---|
| E: an UNNAMED empty `begin end` as the arm of an if / else / case item / default of a conditional generate writes no scope | read_verilog_generate/top.v (d, t) | DesignElaboration.cpp:1646-1660: the arm's `Generate_begin_end_block` has no child, so the block id is a null node and no scope is elaborated from it | ModuleEmit.cpp `emitBlock` (every conditional arm goes through it: module scope, nested blocks, interfaces) | top.v (0 / 2) | nothing (the row's only keys) |
| A: a module or interface array's broadcast port whose written actual is a LITERAL is listed with the constant as its HighConn | t_interface_array_nocolon.v | CompileHelper.cpp:3263-3322 `compileHighConn`: every written connection is compiled from the syntax (`compileExpression(..., Reduce::No, p)`), a constant without a parent | ModuleEmit.cpp `emitModuleArray` port loop (the `!rsym` skip: a literal names no symbol) | t_interface_array_nocolon (6 / 0) | unknown until the port is written |
| M6: a non-trailing literal-index element of a path on a LEFT side | t_var_xref_gen.v, t_interface_gen12.v | CompileExpression.cpp compileComplexFuncCall's bit_select arm on a net_lvalue | ExprEmit.cpp pass 518's hpLitIdxElemBitSel518 (the element-select builder) | t_interface_gen12 (1 / 1) | nothing |
| G1: the members golden lists under a bare block named by its instance | t_interface_gen5.v | the gen_scope's members are looked up by the block's NAME: the block at 43 is named `my_intf` like the block at 32 and lists the FIRST such block's cont_assign (34:17, a line of the block at 32) | ModuleEmit.cpp emitBlock | | the two extra parameters `PARAM` |
| G3: a named generate block directly under a generate region | t_dpi_string.v | | | | |
| G4: a module variable used as a procedural loop variable inside a generate-for process | t_gen_alw.v | | ExprEmit.cpp NamedValue arm (a gen-scope process binds an integer_var) | | |
| M7: the full name of a ref_typespec under a constant | const3.v (d, t), t_cast.v, t_inst_signed.v | three different owners (a constant operand, a cast, the signed constant of a definition compiled in the instance) | | t_inst_signed (0 / 0) | |

Order by rows the law would convert and by its distance: E (one test, two
modes, nothing else in it), A (one test), then M6 (two tests), then the rest.
G1 is a Surelog name-lookup quirk that lists another block's members under
the block (cells below); G3, G4, M7 are left with their minimal sources.

## Laws

Three laws; each stands at the one function every site of its construct goes
through.  The clauses and their cases are in CLAUSES.  No text was merged: no
earlier law states these rules (pass 877's genBlkShift877 and pass 9's shiftGenName9 number
the blocks that ARE written and are untouched).  No independent verifier has
run yet (the verifier pass follows).

### § emptyGenArmNoScope884 (R11U884_EMPTYARM_OFF), ModuleEmit.cpp emitBlock

An UNNAMED `begin end` with no member that is the arm of a conditional
generate (an if arm, an else arm, a case item, a default) elaborates to no
scope: golden writes neither the gen_scope_array nor its gen_scope, and the
next unnamed block's number does not move (Surelog DesignElaboration.cpp
1646-1660: the arm's block has no child, its id is a null node).  Extends the
base's emitBlock (no earlier law writes an empty arm).

| cell | construct | base | patched |
|---|---|---|---|
| e01 | case item `0: begin end` selected | CMP_FAIL | STRICT_EQUAL |
| e02 | the same item with a member (pair) | equal | SAME bytes |
| e03 | `if (1) begin end` | CMP_FAIL | STRICT_EQUAL |
| e04 | the same arm with a member (pair) | equal | SAME |
| e05 | `if (1) begin : b end` (named: pair) | equal | SAME |
| e06 | `if (1) ;` (a null arm) | equal | SAME |
| e07 | else arm | CMP_FAIL | STRICT_EQUAL |
| e08, e13 | an empty for body, named / unnamed (pair) | equal | SAME |
| e09 | case item, named (pair) | equal | SAME |
| e10, e11, e12, e17, e19 | case then if; default; inside a gen block; inside a named block; in an interface | CMP_FAIL | STRICT_EQUAL |
| e15 | an arm holding only a localparam (not empty: pair) | equal | SAME |
| e16 | a bare `begin end` generate block (no arm: pair) | equal | SAME |
| e14 | `if (1) l: begin end` (a labeled arm) | CMP_FAIL | SAME (abstains; residue under cases/E) |
| e18 | `else if (1) begin end` (golden writes the wrapper at the if, pass 877's armWrapIf877v) | STRICT_NOTEQUAL col | SAME (abstention; residue) |

### § arrPortLitActual884 (R11U884_ARRLITCONN_OFF), ModuleEmit.cpp emitModuleArray

A module or interface array's broadcast port whose WRITTEN actual is a
numeric literal (integer, unbased unsized, real) is listed like every other
written actual: golden has a port whose HighConn is the constant, with no
parent (CompileHelper.cpp:3263-3322 compileHighConn).  The base skipped the
port because the literal names no symbol.  Extends pass 662's listOrdSel662 (the
other written actuals the same loop lists): the literal arm joins its skip,
no third text.

| cell | construct | base | patched |
|---|---|---|---|
| a01 | `sub u [2] (.x(1'b1))` | CMP_FAIL | STRICT_EQUAL |
| a02 | `.x(a)` (a net: pair) | equal | SAME |
| a03 | an interface array | CMP_FAIL | STRICT_EQUAL |
| a04 | ordered `(1'b1)` | CMP_FAIL | STRICT_EQUAL |
| a05, a06, a11, a12 | `'1`, `5` into int, `8'hA5`, `1.5` into real | CMP_FAIL | STRICT_EQUAL |
| a07 | a localparam actual (a symbol: pair) | equal | SAME |
| a08, a09 | a `[1:0]` range; two literal ports | CMP_FAIL | STRICT_EQUAL |
| a10 | the array inside a gen-for | equal | SAME |

A time literal (cases/A/a13_mod_named_time, `.x(2ns)`) abstains: golden
lists the port too, but with a constant of another writer's form (UINT 2,
size 64, no decompile); SAME bytes, CMP_FAIL in both.  slang rejects a
string literal into an array of string ports (`cannot connect 'bit[15:0]'
to each port`).

### § lvPathMidIdxElem884 (R11U884_LVMIDIDX_OFF), ExprEmit.cpp HierarchicalValue arm and pass 518's hpLitIdxElemBitSel518 builder

On a LEFT side (continuous, blocking, nonblocking), an element AFTER a
plain head of a hierarchical path with a literal index (`i_mem.row[0].v`)
is a bit_select with no stored full name (the reader computes
`<scope>.<path>.<base>` from its parent chain), its span runs through its
name only (`row`, not `row[0]`), its index constant is parented to it, and
the head ref_obj spans its own name.  A right side keeps the base's form
(m02, m04, m13); a path whose HEAD is indexed keeps the base's form for
every element (m08, m15 against m16; golden `g[0 + 1].h[1]` in v11u877
HV/hv03_procidx and `o[1].in[0]` in v11u518 vb/nested_iface).  A process
of a generate block is no exception (m14).  Extends hpLitIdxElemBitSel518
(site 2, the element-select builder) and hpElemSelName154 (whose name it
does not set on such an element); the two sites share the one predicate.

| cell | construct | base | patched |
|---|---|---|---|
| m01, m03, m12 | `assign` / `=` / `<=` to `g.r[0].v` | STRICT_NOTEQUAL | STRICT_EQUAL |
| m02, m04, m13 | the same on a right side (pair) | equal | SAME |
| m05, m10 | a path ending in a select | STRICT_NOTEQUAL | STRICT_EQUAL |
| m06, m07, m09, m11 | an instance array; deep; an interface array in the middle; two indexed elements | STRICT_NOTEQUAL | STRICT_EQUAL |
| m08, m15 | an indexed head (pair) | equal | SAME |
| m14 | a left side in a process of a generate block | STRICT_NOTEQUAL | STRICT_EQUAL |
| m16 | a plain head, then the indexed element | STRICT_NOTEQUAL | STRICT_EQUAL |
| 518 iab/loc_lv_bit_ca | an indexed interface-array head (518's residue) | STRICT_NOTEQUAL | SAME |

## Rows

| row | mode | base | patched |
|---|---|---|---|
| Verilator/t_interface_array_nocolon.v | d | CMP_NOTEQUAL | CMP_EQUAL, strict equal (A) |
| YosysTests/frontends/read_verilog_generate/top.v | d, t | CMP_NOTEQUAL | CMP_EQUAL, strict equal (E) |
| Verilator/t_var_xref_gen.v | d | STRICT_NOTEQUAL | CMP_EQUAL, strict equal (M) |
| Verilator/t_interface_gen12.v | d | STRICT_NOTEQUAL | CMP_EQUAL, strict equal (M) |

## Rows not converted (residues)

| row | mechanism | minimal source | what stands |
|---|---|---|---|
| Verilator/t_interface_gen5.v d | G1 | cases/R/g1_bare_same_name | golden lists under a block the members of the FIRST block of the same name (a Surelog lookup by name, another block's line); reproducing it writes an object at a line that is not the block's |
| Verilator/t_dpi_string.v d | G3 | cases/R/g3_named_gen_string | golden writes a named_begin under the gen_region for a named block with a string variable; not reached |
| Verilator/t_gen_alw.v d | G4 | cases/R/g4_loopvar_genproc | golden leaves a module variable used as a loop variable in a gen-for process unbound; ours binds it (NamedValue arm, gen-scope process bindings of several laws) |
| Icarus/ivltests/const3.v d,t; Verilator/t_cast.v d; Verilator/t_inst_signed.v d | M7 | cases/R/m7_signed_const_def | a ref_typespec's full name is the INSTANCE's path (`work@top.s`) when a definition's constant is compiled in the instance; three owners, not reached |
| UtdSV/efc_lib.v, Verilator/t_mod_interface_array1.v | (group O) | | an undefined module's array; an interface_array: no law here reaches them |

## Neighbours (base against patched, byte for byte, both views)

5760 cells of the probe directories of passes 9, 12, 37, 69, 94, 143, 154,
157, 167, 181, 183, 188, 205, 210, 246, 258, 295, 402, 420, 422, 449, 518,
526, 531, 543, 580, 603, 611, 662, 674, 696, 738, 751, 830, 842, 843, 848,
858, 864, 865, 873, 877, 878 (implementer and verifier).  Moved, every one
toward golden, new=0:

| cell | base | patched |
|---|---|---|
| r11u877 cases/M/m5_emptycase (E) | CMP_FAIL | STRICT_EQUAL |
| r11u877 cases/M/m6_genarr_lhs (M) | STRICT_NOTEQUAL | STRICT_EQUAL |
| r11u878 cases/R/r24_array_attr, r31_array_empty_terminal (A) | CMP_FAIL | STRICT_EQUAL |
| v11u674 cases/U/u06_consts (A) | CMP_FAIL | STRICT_EQUAL |
| v11u878 cases/AER/aer_ord_const (A) | CMP_FAIL | STRICT_EQUAL |
| v11u864 cases/A/a11_literal (A) | CMP_FAIL go/oo 4/0 | CMP_FAIL 2/0 |
| v11u662 landing/i05_concat_and_literal_actuals (A) | CMP_FAIL 14/2 | CMP_FAIL 10/2 |

About 46 cells that slang answers with an error (exit 3) give other bytes on
every run; their dumps are identical base against patched.  No cell under
tests/probe moved.

Prediction for the gate: the probe stage adds this pass's cases (new rows,
no regression); the surelog stage converts the six row-modes above and
nothing else; the uhdm2rtlil and sv-tests stages move nothing (no literal
broadcast on an instance array, no empty unnamed arm and no indexed
left-side path element is known there; the stage runs below say what is).
