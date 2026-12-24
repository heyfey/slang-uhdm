# r11u825 — pass 825: four crashes of the elaborated view (a for-init assignment without its left side, a query call without its argument)

Base d1744b020b (passes 803 to 819). Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## 0. Step 0 (written before any source edit; base binary = the build of d1744b020b)

### The four targets on the base binary

| cell | parse | parse `--single-unit` | `--elabuhdm` | `--elabuhdm --single-unit` | Surelog |
|---|---|---|---|---|---|
| tools/probe/r11u254repro/cases/F/f04_class | 0, NOT_EQUAL stage1 | 0 | **139** | **139** | rc 4, `ERR:UH0705` on `this.k` |
| tools/probe/v11u254repro/cases/F/vf02_iface | 0, NOT_EQUAL stage1 | 0 | **139** | **139** | rc 0, clean |
| tools/probe/v11u254repro/cases/F/vf04_hier | 0, NOT_EQUAL stage1 | 0 | **139** | **139** | rc 0, clean |
| tools/probe/v11u604repro/residue/B/b_size_type | 0, NOT_EQUAL stage1 | 0 | **139** | **139** | rc 4, two `ERR:UH0700` (the type's keyword and its range) |

Backtraces (gdb on the release binary, `--elabuhdm`):

- f04_class: `#0 UHDM::ElaboratorListener::enterFor_stmt` `#1 UHDM::for_stmt::DeepCopy` `#2 for_stmt::DeepClone`
  `#3 begin::DeepCopy` ... `#5 function::DeepClone` `#6 ElaboratorListener::elabClass_defn` `#7 enterClass_defn`.
- vf02_iface and vf04_hier: `#0 UHDM::ElaboratorListener::enterFor_stmt` `#1 VpiListener::listenFor_stmt`
  `#2 listenAny` `#3 listenBegin_` ... `#7 listenInitial` ... `#9 listenModule_inst_`.
- b_size_type: `#0 UHDM::ExprEval::reduceExpr` `#1 UHDM::UhdmAdjuster::updateParentWithReducedExpression`
  `#2 VpiListener::listenSys_func_call` `#3 listenAny` `#4 listenParam_assign_` ... `#9 listenModule_inst_`.

What the dereference reads (third_party/Surelog/third_party/UHDM/templates, read only):

- `ElaboratorListener::enterFor_stmt` (ElaboratorListener.cpp:1141-1153): for every `vpiForInitStmt` that is an
  `assignment` it reads `astmt->Lhs()->UhdmType()` with no null check. Our for-init assignment of
  `for (ip.cnt = 0; ...)`, `for (u.x[0] = 0; ...)` and `for (this.k = 0; ...)` has no Lhs (both views).
- `ExprEval::reduceExpr`, the `sys_func_call` arm (ExprEval.cpp:6712-6716): for `$bits`, `$size`, `$high`, `$low`,
  `$left`, `$right` it runs `for (auto arg : *scall->Tf_call_args())` with no null check (and `$clog2` at 6877). Our
  `$size(logic [5:0])` is a `sys_func_call` with no `Tf_call_args` at all (both views).

The malformed object is in BOTH views; the parse view survives only because nothing walks it there. The release of
the previous matrix (slang v12.2, UHDM v1.96) writes the same objects (its parse-view dump of vf02 holds the same
Lhs-less assignment, of b_size_type the same argument-less call) and exits 0 in the elaborated view: the crash is
what the UHDM v2.3 listeners run in-process now do with an object that was malformed before. slang v12.3 did not
move it.

### Minimal sources

- for-init, interface-port member (vf02's first loop):
  `interface ifc; int cnt; endinterface module top(ifc ip, output int o); initial begin o = 0; for (ip.cnt = 0; ip.cnt < 3; ip.cnt++) o++; end endmodule` (+ a wrapper instance)
- for-init, hierarchical name into a child (vf04): `module sub; int x; endmodule module top(output int o); sub u(); initial begin o = 0; for (u.x = 0; u.x < 2; u.x++) o++; end endmodule`
- for-init, `this` base (f04): `class c; int k; function int run(); int n = 0; for (this.k = 0; this.k < 3; this.k++) n++; return n; endfunction endclass`
- query call: `module top (output logic [31:0] o); localparam p = $size(logic [5:0]); assign o = p; endmodule`

### Variant tables (base binary, both views; exit statuses; Surelog's exit)

Grid F (scratch exploration, the evidence cells are under cases/F): the for-init target.

| target | parse | elab | golden Lhs (parse = elab) |
|---|---|---|---|
| plain variable `i` | 0 | 0 | ref_var i |
| declaration `int i = 0` | 0 | 0 | int_var i |
| range select `v[1:0]` | 0 | 0 | ref_var v at `v` (§ forInitSelectLhsBase254) |
| element `a[0]` | 0 | 0 | ref_var a |
| struct member `s.a` | 0 | 0 | ref_var s |
| interface-port member `ip.cnt` | 0 | **139** | ref_var ip at `ip` |
| interface-port select `ip.v[1:0]` | 0 | **139** | ref_var ip |
| virtual-interface member `vi.cnt` | 0 | 0 | ref_var vi |
| hierarchical `u.x` | 0 | **139** | ref_var u at `u` |
| hierarchical element `u.x[0]` | 0 | **139** | ref_var u |
| class property `k` (implicit this) | 0 | 0 | ref_var k |
| `this.k` | 0 | **139** | int_var, no name, full name of the function, span `this.k` (Surelog rc 4, UH0705) |
| class handle member `h.k` | 0 | 0 | ref_var h |
| class struct member `st.a` | 0 | 0 | ref_var st |
| two initializers `i = 0, j = 0` | 0 | 0 | ref_var i, ref_var j |
| two initializers `ip.cnt = 0, i = 0` | 0 | 0 | ref_var ip, ref_var i (ours: the generic assignment form, no crash) |
| package variable `pv::gs` | 0 | 0 | int_var pv over `pv::gs` (ours: ref_var gs) |
| package member `pv::gs.a` | 0 | 0 | int_var pv over `pv::gs.a` (ours: ref_var gs) |
| upward name `top.i` | 0 | **139** | ref_var top at `top` |
| generate-block element `y[g]` | 0 | 0 | ref_var y |
| interface-port member in a function | 0 | **139** | ref_var ip (`work@top.run.ip`) |
| local interface instance member `ip.cnt` | 0 | **139** | ref_var ip |
| generate-scope path `gb[0].y` | 0 | **139** | ref_var gb at `gb` |
| named-block path `nb.y` | 0 | **139** | ref_var nb (`work@top.nb.nb`) |

Every dying for-init variant is a dotted name slang binds as a HIERARCHICAL value (interface port, child instance,
upward name, generate scope, named block) or the `this` base; golden's Lhs is a ref_var named for the path's FIRST
identifier, located at that identifier, in both views (accepted Surelog runs, no error).

Grid S (scratch, 9 query functions x 10 argument forms in a localparam, x {localparam, parameter-port default,
continuous assignment, range bound, generate condition, procedural assignment} for `logic [5:0]` and `logic`;
grid T: 11 more type forms in a procedural assignment). Every dying variant is the elaborated view of a call whose
TYPE argument the exporter writes as nothing (an argument-less `sys_func_call`): `$size` of `logic [5:0]` or
`bit [3:0]` (localparam, parameter port, procedural), `$high`/`$low`/`$left`/`$right` of `logic [5:0]`
(procedural), and in a procedural assignment `$size`/`$high` of `logic signed [5:0]`, `logic [3:0][1:0]`,
`reg [2:0]`, `logic [W-1:0]`, an anonymous packed struct, an enum, `bit [3:0]`, `bit unsigned [3:0]`,
`logic  [ 5 : 0 ]`: 18 dying cells in S, 18 in T. A typedef name (ref_obj) and an integer atom keyword (`int`,
`byte`: an `*_var`) do not die. In every context the exporter writes the argument-less call in both views; whether
UHDM's adjuster reduces it (and dies) depends on the context. `$bits` of a keyword vector type never dies: it
folds, and the syntax-view writer (TypeEmit § sysCallKwVecTypeArg548) writes Surelog's argument objects.

Golden at that place, both views: the call with one `unsupported_expr` per node Surelog's compileTfCallArguments
cannot compile (CompileHelper.cpp:5090-5145 over CompileExpression.cpp:4817-4832): the keyword token, the signing
token, each packed range between its brackets, each carrying `STRING:<the source line>`; for a struct the
`struct` / `packed` keywords and each member's type; for an enum the base keyword and a ref_obj per enumerator.
Surelog reports `ERR:UH0700` for each, and exits 4, but writes the database; the gate compares such a database
(the landed cases tests/probe/r11u548repro/cases/BK, `$bits(logic [15:0])` in a port range, read EQUAL against a
golden with the same two `ERR:UH0700`).

## 1. The cause

Two writers leave a field UHDM v2.3's in-process listeners read unchecked:

- StmtEmit, the single-initializer for-init (`mkInit258`): its two branches write a Lhs only for a select-rooted
  target and for a NamedValue; a HierarchicalValue base (a dotted path) and a `this` base fall through both, and
  the assignment is written without its left side.
- ExprEmit, the system-call writer's type-argument branch: it writes a ref_obj for a typedef name and a variable
  for an integer atom keyword, and nothing for any other written type; the call is written with no Tf_call_args.

Both are fixed where the object is written, by the object golden writes there. Nothing is guarded at the dereference.

## 2. The laws

### § forInitPathBaseLhs825 (StmtEmit.cpp, `mkInit258`; switch R11U825_FORINITPATH_OFF)

Only where the base writes no Lhs. The base of the target is found through member, element and range selects.

- (a) a HierarchicalValue base: a ref_var named for the path's FIRST identifier, full name prefix + that name,
  located at that identifier (interface-port member, interface-instance member, child instance, upward name,
  generate scope, named block; through selects). Cases tests/probe/r11u825repro/cases/F/f13_hier_init_only,
  f14_ifport_init_only, f15_hier_sel_init_only (STRICT_EQUAL both views; base: rc 139 in the elaborated view).
- (b) a `this` base: an unnamed int_var with VpiFullName = the scope's full name, spanning the whole lvalue, with
  an unnamed ref_typespec of that full name and no actual, whatever the property's type. Cases F/f05_this,
  f16_this_logic (STRICT_EQUAL both views) against F/f06_implicit (the implicit-this property, a NamedValue,
  ref_var k on both binaries). Surelog reports UH0705 on `this.k` and writes this object (golden with an error;
  the same int_var form is what golden writes, without an error, for the package-scoped twin `pv::gs`).
- (c) a `$root` path: an unnamed logic_var over `$root.` (the keyword and the dot) with an unbound ref_typespec
  (golden, UH0705; tools/probe/r11u825repro/cases/F/fa2_root, fa4_root_logic: exits 0 now, still NOT_EQUAL by
  golden's other objects of the loop, a logic_net `top` and a ref_obj where we write the hier_path).

Abstentions: the package-scoped base `pv::x` (the base writes ref_var x; golden an int_var named `pv`: fa1_pkg,
bytes unchanged); `super.k` never reaches the law (slang binds the property itself: F/f11_super, bytes
unchanged); a loop that also steps or tests the path keeps the base's spans of the step's hier_path
(F/f01_ifport, f02_ifport_sel, f03_hier, f04_hier_elem, f07_upward, f09_named_block, f10_func_ifport, f12_ifinst,
fa3_hier_pkgpair, and the targets vf02, vf04: STRICT_NOTEQUAL col, all of it the step's hier_path); a `this` path
through a struct member keeps the base's member ref_typespec full name (fa6_this_member, f04_class:
STRICT_NOTEQUAL fullname); f08_genscope's NOT_EQUAL is the generate scope's own objects.

### § sysCallTypeArgUnsupported825 (ExprEmit.cpp, the system-call writer; switch R11U825_TYPEARGUNSUP_OFF)

Where the arms above write nothing for a type argument of a kept call (`$size`, `$high`, `$low`, `$left`,
`$right`, `$increment`, `$dimensions`, `$unpacked_dimensions`):

- an integer type of keyword logic, bit or reg: one unsupported_expr per node Surelog cannot compile, parented at
  the call, located at the node, valued `STRING:<the node's source line>`: the keyword, the signing token when
  written, each packed dimension's range between its brackets. Cases S/s01, s03, s04, s05, s10, s12, s13, s16, s18
  (STRICT_EQUAL both views; base: rc 139 or NOT_EQUAL) against S/s02_size_int_lp (`int`, the atom arm, equal on
  both binaries).
- inside a return statement's expression, none: Surelog compiles a return's expression muted
  (CompileStmt.cpp:860-867) and a muted compileExpression mints nothing (CompileExpression.cpp:4814); the call
  keeps an empty argument vector, which the database stores as no argument (golden's bytes) and UHDM's reducer
  walks without a fault. Cases S/s14_size_return, s15_size_return_operand, s17_size_return_pkg (STRICT_EQUAL both
  views; the base: equal in the parse view, rc 139 in the elaborated view) against s16_size_func_assign.
- any other type form (struct, union, enum, ...): ONE unsupported_expr over the whole type (golden splits it per
  node: a named residue, S/sa1_struct, sa2_enum; exits 0 now).

Abstentions: `$bits` is not the law's (compileBits folds it to a constant where it can size the type:
tools/probe/v11u604repro/cases/landing/z15_bits_in_package keeps the base's bytes); a type operator of a variable
`$size(type(v))` writes no object (golden: an operation vpiTypeOp bound to v's typespec, § typeOpOperation673
abstains on a variable); the vector is kept empty so the call reads as the base's in the dump and the reducer
walks no null (S/sa4_typeref: exits 0 now; its database differs from the base's only in the serializer's encoding
of the empty list, the dumps are identical); an integer atom with a signing token keeps the base's single
variable (sa3_int_unsigned); `$high`/`$low`/`$left`/`$right` keep golden's `$$high` name apart (S/s06-s09: a
Surelog bug, below).

## 3. Item 4 of the brief: the dereferences and whether the exporter leaves the field null

| UHDM site (templates/, read only) | field | null from the exporter? | variant |
|---|---|---|---|
| ElaboratorListener::enterFor_stmt 1141-1153 | for-init assignment Lhs | yes on the base (hierarchical, `this`, `$root` targets); no after the law | grid F, var5 v08/v09 |
| ElaboratorListener::enterForeach_stmt | loop-variable vector elements' VpiName | no: the vectors are never null | V v04 (skipped dimension), v05 (interface-port array): rc 0 |
| ExprEval::reduceExpr 6712-6716 ($bits/$size/$high/$low/$left/$right) | Tf_call_args | yes on the base (a written type argument); no after the law except where it abstains with an empty vector | grids S, T, M, V v10-v15 |
| ExprEval::reduceExpr 6877 ($clog2) | Tf_call_args | no: `$clog2` takes an expression, always written | - |
| UhdmAdjuster::leaveSys_func_call | as above, through updateParentWithReducedExpression | as above | as above |
| UhdmAdjuster.cpp:265 | cont_assign Lhs | no | V v02 (interface-port lvalue), v03 (hierarchical lvalue): rc 0, STRICT_EQUAL |
| ElaboratorListener 40, 79, 251, 755; UhdmAdjuster 82, 141, 148 | param_assign Lhs | no: the parameter is always written | parameter / localparam cells of grid S |

## 4. Other sites of the same shape

- The multi-initializer for-init (§ 258's generic assignment path) writes the Lhs through the ordinary lvalue
  writer: `for (ip.cnt = 0, i = 0; ...)` exits 0 (grid F). Not driven.
- TypeEmit's syntax-view type writer falls back to a raw-text ref_obj where it knows no form: never null. Not driven.
- ExprEmit's streaming `$bits` writer (~line 76279) already keeps an empty vector: an earlier pass's site, left as
  is.

## 5. Surelog bug found

`compileBound` (CompileExpression.cpp:7143-7233), when it finds no range, names the call `StrCat("$", name)` where
`name` already holds the `$`: golden's `$high(logic [5:0])` is a sys_func_call named `$$high` (likewise `$$low`,
`$$left`, `$$right`). IEEE 1800-2017 20.7 names the function `$high`. Not reproduced (cases S/s06-s09 stay
NOT_EQUAL by that name alone).

### The residue cases (tools/probe/r11u825repro/cases, final binary, both views; base in brackets)

| case | law | verdict |
|---|---|---|
| F/f01_ifport | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col, the step's hier_path [elab 139] |
| F/f02_ifport_sel | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col [elab 139] |
| F/f03_hier | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col [elab 139] |
| F/f04_hier_elem | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col [elab 139] |
| F/f07_upward | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col [elab 139] |
| F/f08_genscope | § forInitPathBaseLhs825 | NOT_EQUAL, the generate scope's objects [elab 139] |
| F/f09_named_block | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col [elab 139] |
| F/f10_func_ifport | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col [elab 139] |
| F/f11_super | § forInitPathBaseLhs825 | NOT_EQUAL, bytes unchanged (slang binds `k`) [same] |
| F/f12_ifinst | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col [elab 139] |
| F/fa1_pkg | § forInitPathBaseLhs825 | NOT_EQUAL, bytes unchanged (abstention) [same] |
| F/fa2_root | § forInitPathBaseLhs825 | NOT_EQUAL, the loop's other objects [elab 139] |
| F/fa3_hier_pkgpair | § forInitPathBaseLhs825 | STRICT_NOTEQUAL col [elab 139] |
| F/fa4_root_logic | § forInitPathBaseLhs825 | NOT_EQUAL, the loop's other objects [elab 139] |
| F/fa6_this_member | § forInitPathBaseLhs825 | STRICT_NOTEQUAL fullname [elab 139] |
| S/s06_high_vec_pr | § sysCallTypeArgUnsupported825 | NOT_EQUAL, golden's `$$high` [elab 139] |
| S/s07_left_bit_pr | § sysCallTypeArgUnsupported825 | NOT_EQUAL, golden's `$$left` [elab 139] |
| S/s08_low_reg_pr | § sysCallTypeArgUnsupported825 | NOT_EQUAL, golden's `$$low` [elab 139] |
| S/s09_right_param_pr | § sysCallTypeArgUnsupported825 | NOT_EQUAL, golden's `$$right` [elab 139] |
| S/s11_size_vec_ca | § sysCallTypeArgUnsupported825 | parse STRICT_NOTEQUAL type [NOT_EQUAL]; elab NOT_EQUAL, golden folds [same] |
| S/sa1_struct | § sysCallTypeArgUnsupported825 | NOT_EQUAL, golden splits the struct [elab 139] |
| S/sa2_enum | § sysCallTypeArgUnsupported825 | NOT_EQUAL, golden splits the enum [elab 139] |
| S/sa3_int_unsigned | § sysCallTypeArgUnsupported825 | NOT_EQUAL, bytes unchanged [same] |
| S/sa4_typeref | § sysCallTypeArgUnsupported825 | NOT_EQUAL, golden's type operator [elab 139] |
| S/sa5_size_typedef | § sysCallTypeArgUnsupported825 | STRICT_EQUAL, bytes unchanged (the typedef arm) [same] |

## 6. Measures before the gate (release binary of this tree, both views)

- The switch: with `R11U825_OFF=1` the binary writes the base's bytes on all 111 cells (own cases, the four
  targets, the exploration grids, the 548 / 604 neighbours the law moved) that do not die on the base, and dies
  (rc 139) on the 63 that die on the base.
- Objects neither golden nor the base has (idlist23 keys: type, name, parent type; where the base dies in the
  elaborated view its parse-view database stands for it): 0 over the same cells.
- Every dying variant of the grids exits 0 in both views.
- Neighbours (tests/probe and tools/probe of passes 131, 224, 254, 258, 308, 401, 405, 519, 548, 604, 623, 640,
  673, 742, v124 and their verifiers, 2308 cells x 2 views): see section 7.

### Prediction of the gate (written before it)

No suite source (Surelog tests, uhdm2rtlil tests, sv-tests) holds a query call on a written type or a for-init
over a dotted path, a `this` or a `$root` (grep of the three corpora), and no tests/probe case of another pass
changes bytes (section 7). So: probe stage `regressions=0 conversions=0 changes=0`, the 19 cases of this pass
as ONLY-FRESH EQUAL; surelog stage `regressions=0 conversions=0 changes=0`; uhdm2rtlil stage `regressions=0
conversions=0 changes=0`, the three SLANG_CRASH rows unchanged; svtests stage `regressions=0 conversions=0
changes=0`.

## 7. Neighbours, crash scan

- Neighbours, base against this binary, both views, 2308 cells: 4568 SAME; 24 cells that slang rejects with the
  runner's fixed arguments on both binaries; the four targets (rc 139 -> 0); and 14 cells that differ, all under
  tools/probe and all toward golden by the object keys, none with an object neither golden nor the base has:
  r11u254repro/cases/F/f04_class, v11u254repro/cases/F/vf02_iface, vf04_hier (parse views), r11u548repro/cases/BK/b10,
  v11u548repro/cases/KV/k04, k05, k06 (k04 and k06 parse: NOT_EQUAL -> STRICT_NOTEQUAL type),
  v11u604repro/residue/B/b_high_type, b_size_type. No tests/probe case of another pass changes bytes.
- Crash scan (pass 821's runner, every dut.sv under tests/probe and tools/probe, both views, 205070 runs): no
  signal (203874 rc 0, 954 rc 3 and 242 rc 4: slang's own rejections).

## 8. The gate (stages probe, surelog, uhdm2rtlil, svtests; exit 0)

- probe: `regressions=0 conversions=0 changes=0 only-fresh=19 only-committed=0`, the 19 cases of this pass
  ONLY-FRESH EQUAL.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`, SLANG_CRASH 3 (unchanged).
- svtests: `regressions=0 conversions=0 changes=0`.

As predicted. No independent verifier has run on this pass yet.

## 9. Content scan against the control sweep of base 819

72226 pairs with different bytes: 72205 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (the raw walk of two large pairs:
r11u123canon arms t07_nested_struct_dag16, which holds neither shape of this pass, and the sv-tests tnoc row),
19 ONLY_SWEEP (the 19 cases of this pass). No row outside this pass's own cases moved content.
