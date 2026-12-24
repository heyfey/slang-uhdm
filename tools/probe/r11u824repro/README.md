# Pass 824: the exporter's crash on a never-instantiated definition whose body reads through an interface port

Implementer: pass 824 (r11u824repro). Base: d1744b020b (passes 803 to 819).
Targets: three rows of the uhdm2rtlil suite in testflags mode,
`rp32_r5p_degu_soc_top`, `rp32_r5p_mouse_soc_top`, `rp32_soc_vfriendly`,
recorded in the base's baseline as `SLANG_CRASH,signal 11`. In default mode
slang rejects all three (top-level module `tcb_lite_lib_multiplexer` has an
unconnected interface port): out of scope, unchanged.

## Step 0: reproduction, backtrace, reduction

### Reproduction (base binary, the row's command from the test's directory)

| row | mode | exit |
|---|---|---|
| rp32_r5p_degu_soc_top | testflags (`--top r5p_degu_soc_top --single-unit --nobuiltin`) | 139 (SIGSEGV) |
| rp32_r5p_mouse_soc_top | testflags (`--top r5p_mouse_soc_top ...`) | 139 |
| rp32_soc_vfriendly | testflags (`--top r5p_degu_soc_top ...`) | 139 |

### Backtrace (gdb on the base binary, rp32_r5p_degu_soc_top)

    #0  slang::ast::InstanceSymbol::resolvePortConnections() const
    #1  slang::ast::InstanceSymbol::getPortConnection(InterfacePortSymbol const&) const
    #2  slang::ast::InterfacePortSymbol::getConnection() const
    #3  slang::ast::(anon)::lookupDownward(...)
    #4  slang::ast::Lookup::qualified(...)
    #5  slang::ast::Lookup::name(...)
    #6  slang::ast::Expression::bindName(...)
    #7  slang::ast::Expression::create(...)
    #8  slang::ast::AssignmentExpression::fromSyntax(...)
    ...
    #11 slang::ast::ContinuousAssignSymbol::getAssignment() const
    #12-15 Symbol::visit<... exportDesign()::...::Bad404&>
    #16 exportDesign()::{lambda(DefinitionSymbol const&, bool)#1}  (addDefOnlyModule)
    #18 slang_uhdm::UhdmExporter::exportDesign()

The definition that the walk dies in is `tcb_lite_lib_arbiter`
(rp32/tcb/lite_lib/tcb_lite_lib_arbiter.sv, in all three rows' file
lists): never instantiated under the flags' top, a parameter with NO
default (`parameter bit unsigned [IFL-1:0] PRI [IFN-1:0]`), an
interface-array modport port `tcb_lite_if.mon mon [IFN-1:0]`, and
continuous assignments that read through it (`assign tcb_vld[i] =
mon[i].vld;` in a generate loop). Golden lists it in allModules with its
body (`module_inst: work@tcb_lite_lib_arbiter`, hier_paths `mon[0].clk` ...).

### Reduced variants (base binary; `--single-unit --nobuiltin`, with and without `--top top`)

All variants are `interface ifc; logic v; modport mon(input v); endinterface`,
`module arb #(<param>) (<port>, output logic o); <body> endmodule`,
`module top; endmodule` (v11 and d11: `top` instantiates `arb` inside
`if (0)`). Scratch sources: the pass's scratch `red/<v>/dut.sv`.

| variant | parameter | port | body | exit no top | exit `--top top` | golden (`-top top`) vs base |
|---|---|---|---|---|---|---|
| v01 | `int P` (no default) | `ifc.mon m` | `assign o = m.v;` | 139 | 139 | no database |
| v02 | `int P = 8` | `ifc.mon m` | `assign o = m.v;` | 3 (slang: top-level iface port) | 0 | STRICT_EQUAL 32 objects |
| v03 | `int P` | `ifc m` (no modport) | `assign o = m.v;` | 139 | 139 | no database |
| d03 | `int P = 8` | `ifc m` | `assign o = m.v;` | | 0 | STRICT_EQUAL 32 |
| v04 | `int P` | `ifc.mon m` | `always_comb o = m.v;` | 139 | 139 | no database |
| d04 | `int P = 8` | `ifc.mon m` | `always_comb o = m.v;` | | 0 | STRICT_EQUAL 33 |
| v05 | `int P` | `ifc.mon m [1:0]` | `assign o = m[0].v;` | 139 | 139 | no database |
| d05 | `int P = 8` | `ifc.mon m [1:0]` | `assign o = m[0].v;` | | 0 | STRICT_EQUAL 38 |
| v06 | `int P` | `ifc.mon m` | `assign o = 1'b0;` (no read) | 0 | 0 | STRICT_EQUAL 27 |
| v07 | `type T` (no default) | `ifc.mon m` | `assign o = m.v;` | 0 | 0 | CMP_FAIL (404 abstains on a type parameter: arb unlisted) |
| v08 | `int P [1:0]` (no default) | `ifc.mon m` | `assign o = m.v;` | 139 | 139 | no database |
| d08 | `int P [1:0] = '{default: 8}` | `ifc.mon m` | `assign o = m.v;` | | 0 | STRICT_EQUAL 42 |
| v09 | `int P` | `ifc.mon m` | `sub u (.p(m), .o(o));` (port passed on) | 0 | 0 | CMP_FAIL (a different cause) |
| v10 | `int P` | `interface m` (generic) | `assign o = m.v;` | 139 | 139 | no database |
| d10 | `int P = 8` | `interface m` | `assign o = m.v;` | | 0 | CMP_FAIL: base leaves arb unlisted (527 abstains on the Invalid read) |
| v11 | `int P` | `ifc.mon m` | `assign o = m.v;`, top: `if (0) arb #(.P(1)) u (...)` | 139 | 139 | no database |
| d11 | `int P = 8` | as v11 | as v11 | 0 | 0 | STRICT_EQUAL 59 (both views, no top too) |
| v12 | `int P` | `ifc.mon m` | `initial $display("%b", m.v);` | 139 | 139 | no database |
| d12 | `int P = 8` | as v12 | as v12 | | 0 | STRICT_EQUAL 33 |

Minimal crashing source (v01, `--top` not needed):

    interface ifc;
      logic v;
      modport mon(input v);
    endinterface

    module arb #(parameter int P) (ifc.mon m, output logic o);
      assign o = m.v;
    endmodule

    module top;
    endmodule

What the crash needs: a definition the design never instantiates
(unreferenced under `--top`, or reached only from a non-taken generate
branch; without `--top` slang does not make a module with an undefaulted
parameter a top), a VALUE parameter with no default (the placeholder road
`ovr404` of § undefaultedDefInvalidInst404), an interface port (modport or
not, single or array, typed or generic), and any read of a name through that
port in the body (continuous assignment, procedural block, system call
argument). Not needed: `--top`, a modport, an array, the continuous
assignment. Not crashing: no read through the port (v06), a type parameter
(v07, 404 abstains before any walk), the port passed on whole to a child
(v09), every parameter defaulted (v02 and the d-twins: the road of
§ unrefIfacePortedDefListed527 / § unrefIfaceDefaultConn532).

Golden on the minimal pair v01 / v02 (`-top top`, the two sources differ in
` = 8` alone): the two databases differ only in the parameter's value and
its param_assign's right side (and the columns the three characters shift).
The body is the same: `cont_assign` with `hier_path (m.v)` of `ref_obj m`
and `ref_obj work@arb.v`, the port's `interface_typespec (mon)`. So golden
writes a never-instantiated definition whose body reads through an
interface port the same whether its parameters have a default or not, and
the base writes the defaulted side golden's bytes already (STRICT_EQUAL on
every d-twin but d10).

Which tool moved it: neither pin. The crash is in our walk
(§ undefaultedDefInvalidInst404's `Bad404` visitor runs on the default
instance before the instance is parented and its interface ports connected,
which § unrefIfacePortedDefListed527 and § unrefIfaceDefaultConn532 do only
afterwards). The release binary of the previous matrix (slang v12.2) dies on
v01 the same way (exit 139). The rows were SLANG_REJECT before the harness
read a death by a signal as SLANG_CRASH; the base's baseline records the
crash.

### Other sites of the same shape (step 0, base binary)

Every `InstanceSymbol::createDefault` in src/ and every read of such an
instance before it has a parent, with a variant (scratch sources, then the
cases below):

| site | variant | base exit | reached by |
|---|---|---|---|
| UhdmExporter.cpp addDefOnlyModule, the Bad404 walk (404 road, undefaulted value parameter) | v01 (B/b01_undef) | 139 | the rows |
| UhdmExporter.cpp addDefOnlyModule, `uinst.body.getPortList()` before the parent (both roads: port types elaborate) | s7 / s7u (B/b10_porttype_def, b10_porttype_undef): `output logic [m.W-1:0] o` | 139 / 139 | rp32 `tcb_lite_lib_error` (`input logic [sub.CFG.BUS.STS-1:0] sts`) |
| UhdmExporter.cpp addDefOnlyModule, retries of passes 440 / 444 (`build440`) | v08 (`int P [1:0]`, no default) | 139 | the same walk |
| ModuleEmit.cpp ifacePortViewFoldScope (`ifaceDefaultInst`, `ifaceRecvSubstInst`) | s1 (P/p01_pvfold_port): `localparam int W = $bits(t.q)` in an interface with an interface port, read at a port view | 139 | pvFold115 |
| ExprEmit.cpp typeOpEqFold564 (`defaults564`) | s3 (P/p02_typeop_par): `if (type(m.v) == type(logic))` in a parameterized module with an interface port | 139 | emitDefGenStmts |
| UhdmExporter.cpp nested-name interface road of pass 105 (`di105`) | s4 (P/p03_nestname): interface `fi` with an interface port beside a nested module `fi` | 139 | emitInterfaceDef, emitContAssigns |
| UhdmExporter.cpp uninstantiated interface road (`di9`, passes 536 / 754) | s2, s2b | 4 (no crash: 536 parents it) | |
| UhdmExporter.cpp nested module road of pass 101 (`ui`) | none built: an interface-ported nested definition is declined right after createDefault (`admit = false`), but the port list is asked there to find out | | unchanged (below) |
| TypeEmit.cpp through-port interface parameter fold (`moduleDefaultInst`) | p01, p04 (`output logic [o.W-1:0] y`, W read through the interface's own port): the site is not reached (the port-view fold scope parents the interface's other default instance first, and the bound folds from the connected instance) | 0 after the law | not changed |

The 101 road asks `ui->body.getPortList()` on an unparented default instance
of a nested module with all parameters defaulted; a port type read through
an interface port of that nested module would reach the same null. I did not
build that variant (nested module definitions with interface ports whose
port types read through the port); the site is unchanged and named here.

## The cause

slang's `InstanceSymbol::createDefault` builds an instance that is in no
scope. The first lookup through one of its interface ports
(`InterfacePortSymbol::getConnection`) resolves the instance's port
connections, and `resolvePortConnections` reads the parent scope, which is
null (its `SLANG_ASSERT(scope)` is compiled out in Release): a segmentation
fault. slang's own elaboration never asks that question of a default
instance; the exporter's walks over its default instances do: the 404 road's
`Bad404` judgement of an undefaulted definition's placeholder body, the port
list asked to find an interface port (its port types elaborate), and three
other readers (port-view fold scope, type-operator fold, the nested-name
interface road). The owner of the fault is the exporter code that creates a
default instance and hands it to a reader without the parent and the
connections slang assumes; the line that dies is inside slang. So the fix is
at each creation, before the first read: never in third_party, and never a
guard at the dereference.

## The laws

### § defaultInstIfaceBound824 (R11U824_DEFIFACEBIND_OFF; src/UhdmExporter.cpp addDefOnlyModule; the syntax test in src/ModuleEmit.cpp `defHasIfacePortSyntax824`)

A never-instantiated module definition whose SYNTAX declares an interface
port (ANSI header as pass 536 reads it; a non-ANSI port declared in the body
by an interface port header or an interface-typed data declaration) has its
default instance, and each placeholder retry of passes 440 and 444, parented
at the root and its interface ports connected to default instances of their
interfaces (pass 532's mechanism, `AllowTopLevelIfacePorts` on only while
they resolve) before anything reads it. The nested-port test of pass 532 is
read from the syntax (`nestedSyn824`), since the port list must not be asked
before the connections exist. The definition is then judged and listed by
the unchanged rules of passes 404, 440, 444, 448, 527 and 532. With pass
527's switch set it is declined before any read (527 off lists no
interface-ported definition); with 532's switch set or a nested interface
port it is parented only (unconnected ports, reads unbound, unlisted).

What golden shows: the never-instantiated definition is listed with its
body, the read through the port a `hier_path`, whether its parameter has a
default or not (b01_undef / b01_def; t01_undef_top / t02_def_top under
`--top top`), and with a port type read through the port (b10).

The pass also hoists § unrefIfaceDefaultConn532's nested-port lambda
(`nestedIf532For`, one instance argument instead of the captured `uinst`)
above the 404 block; the 532 site calls it with `uinst` (no change of
behaviour: the neighbour run below is byte-identical).

### § defaultInstIfaceRootParent824 (R11U824_DEFINSTPARENT_OFF; ModuleEmit.cpp ifacePortViewFoldScope, ExprEmit.cpp typeOpEqFold564's default instance, UhdmExporter.cpp the road of pass 105)

A default instance built for a fold scope or a def view, of a definition
whose syntax declares an interface port, is parented at the root when it has
no parent, the shape passes 536 and 696 give theirs: its interface ports
read unconnected, a read through one is unbound and the reader abstains.

### Clause table (tools/probe/r11u824repro/CLAUSES)

| law | kind | clause | cases |
|---|---|---|---|
| defaultInstIfaceBound824 | B | parented and connected before any read: golden lists the definition the same with or without a default | tests/probe/.../B/b01_undef, B/b01_def |
| defaultInstIfaceBound824 | B | port list not asked before the connections: a port type read through the port binds | B/b10_porttype_def, B/b01_def |
| defaultInstIfaceBound824 | B | array port by index, plain port, procedural read, generate-for read | B/b02_arr_undef, B/b08_genfor_undef (and b03, b04) |
| defaultInstIfaceBound824 | A | nested interface port (532's abstention): unlisted, golden lists | tools/probe/.../B/b07_nested_undef |
| defaultInstIfaceBound824 | A | generic interface port: unlisted, golden lists | B/b06_generic_undef |
| defaultInstIfaceBound824 | A | undefaulted unpacked-array parameter: pass 527's walk rejects the placeholder 8 before pass 440's retry runs; unlisted as the base lists the same definition without the read (b12); golden lists | B/b05_uparr_undef, B/b12_uparr_noread_undef |
| defaultInstIfaceRootParent824 | B | port-view fold scope | P/p01_pvfold_port, P/p01_pvfold_expr |
| defaultInstIfaceRootParent824 | B | type-operator fold | P/p02_typeop_par, P/p02_typeop_nopar |
| defaultInstIfaceRootParent824 | B | nested-name interface road | P/p03_nestname, P/p03_nestname_noread |

The P pairs are not boundaries of golden's behaviour: each pair is the
crashing cell and its nearest variant that does not crash on the base, and
the clause is that the law gives the crashing cell that variant's shape.

## Grid (pass binary against golden, `--nobuiltin`; parse view; the elaborated view reads the same verdicts)

| cell | base | pass | golden objects |
|---|---|---|---|
| B/b01_undef | exit 139 | STRICT_EQUAL | 56 |
| B/b01_def | STRICT_EQUAL | STRICT_EQUAL (bytes unchanged) | 59 |
| B/b02_arr_undef | exit 139 | STRICT_EQUAL | 79 |
| B/b03_proc_undef | exit 139 | STRICT_EQUAL | 57 |
| B/b04_plain_undef | exit 139 | STRICT_EQUAL | 56 |
| B/b08_genfor_undef | exit 139 | STRICT_EQUAL | 112 |
| B/b09_noread_undef, _def | STRICT_EQUAL | STRICT_EQUAL (bytes unchanged) | 54, 57 |
| B/b10_porttype_undef | exit 139 | STRICT_EQUAL | 103 |
| B/b10_porttype_def | exit 139 | STRICT_EQUAL | 106 |
| B/b05_uparr_undef | exit 139 | CMP_FAIL (arb unlisted; = base on b12) | |
| B/b12_uparr_noread_undef | CMP_FAIL (arb unlisted) | same bytes | |
| B/b06_generic_undef | exit 139 | CMP_FAIL (arb unlisted; = base on b06_generic_def) | |
| B/b07_nested_undef | exit 139 | CMP_FAIL (arb unlisted; = base on b07_nested_def) | |
| b11_nonansi_undef (scratch cell: `module arb #(parameter int P) (m, o); ifc.mon m; ...`) | exit 139 | CMP_FAIL, the 27 dump lines of the base on its defaulted twin | |
| P/p01_pvfold_port | exit 139 | CMP_FAIL | |
| P/p02_typeop_par | exit 139 | CMP_FAIL, the keys of p02_typeop_nopar on the base | |
| P/p03_nestname | exit 139 | CMP_FAIL, the keys of p03_nestname_noread on the base | |
| T/t01_undef_top (`--top top`, both views) | exit 139 | STRICT_EQUAL | 29 |
| T/t02_def_top (`--top top`, both views) | STRICT_EQUAL | STRICT_EQUAL (bytes unchanged) | 32 |

The B cases are STRICT_EQUAL in the elaborated view too, with no object key
golden lacks and none missing (b10's dump lines differ only in the
unreached tail).

Object keys (the campaign's object-key listing: type, name, line:col, parent) of
every converted or changed cell against golden and against its nearest
non-crashing variant on the base: no key that neither has, apart from
p01_pvfold_port's port-view `constant 7:22 ^param_assign` and `constant 8:10
^range`, where golden keeps `$bits(t.q)` unfolded (`sys_func_call` and an
`operation`) and ours writes the connected instance's folded value; both
keys are golden's own on the nearest variant p01_pvfold_expr, where the
value folds. Residue, named.

## Liveness

The liveness check of pass 816's verifier (every object's parent and every
reference's actual a live object, after export and before save; its main
linked to this pass's objects, no sanitizer): 0 stale objects in all 296
checks (148 runs: the pass's 83 cells in both views, minus 18 views slang
rejects) and in the three rows. On the base the same cells either crash (no
database) or give byte-identical databases. No address-sanitizer build was
made: the pass erases nothing and keeps no pointer in state, the null
dereference is shown exactly by gdb (frame #0 `resolvePortConnections`),
and a sanitizer build of the seven sources is what the machine's memory
rule restricts.

## Held-out neighbours

The case directories of passes 101, 103, 105, 115, 402, 404, 440, 444, 448,
527, 532, 536, 564, 696, 754 and 757 (r11u and v11u, tests/probe and
tools/probe: 2084 cells), base binary against the pass binary, parse and
elaborated views, `--single-unit --nobuiltin` with each case's `TOP` or
`ARGS` (and `--top top` for the 84 cells whose README measures under it):
2067 byte-identical in both views, 17 rejected by slang on both binaries,
none differs.

## Switch-off identity

On the pass's 83 cells (both views): with R11U824_OFF=1 every cell the base
does not crash on is byte-identical to the base (66 views), and every cell
the base crashes on crashes the same way (82 views, exit 139 on both). With
R11U824_DEFIFACEBIND_OFF alone the P cells and s1, s3, s4 still convert; with
R11U824_DEFINSTPARENT_OFF alone the B cells still convert and the P cells
crash as on the base. (Measured again on the delivered binary for
R11U824_OFF: 66 views byte-identical, 82 views exit 139 on both, 18 views
rejected by slang on both.) On a row: with R11U824_OFF the three rows die
as on the base (exit 139).

## The three rows (testflags mode)

All three exit 0 now and read CMP_NOTEQUAL (uhdm-cmp). First difference,
the same on all three, in package `tcb_lite_pkg`, not in a definition of
this pass: golden writes, inside `TCB_LITE_CFG_DEF`'s assignment pattern,
the VALUE of the package parameter it names (`'{HSK: TCB_LITE_HSK_DEF,
...}`: an `operation` located at the reference, 71:14-71:30), ours a
`ref_obj (tcb_lite_pkg::TCB_LITE_HSK_DEF)`. Minimal source:
tools/probe/r11u824repro/cases/R/r01_pkg_param_in_pattern (CMP_FAIL on the
base and the pass alike, the same first difference at 11:37).

| row | golden objects | ours | keys only golden's | keys only ours | the largest kinds only golden's | the largest kinds only ours |
|---|---|---|---|---|---|---|
| rp32_r5p_degu_soc_top | 84160 | 62043 | 24070 | 1953 | enum_const 5716, ref_typespec 4189, constant 3487, typespec_member 3312 | constant 666, int_typespec 360, ref_obj 325 |
| rp32_r5p_mouse_soc_top | 24484 | 19642 | 5939 | 1097 | ref_typespec 1562, typespec_member 1121, int_typespec 1063 | int_typespec 273, constant 250, ref_obj 209 |
| rp32_soc_vfriendly | 84144 | 61658 | 23863 | 1377 | enum_const 5716, ref_typespec 4268, constant 3593, typespec_member 3467 | constant 529, ref_obj 395, hier_path 70 |

Listed definitions against golden: only `work@tcb_lite_lib_arbiter` is
missing (the residue of the unpacked-array placeholder, B/b05);
`work@tcb_lite_lib_error` (port type `[sub.CFG.BUS.STS-1:0]`) is listed by
the law. The gap is many causes (package typespec copies per use, enum
constants, parameter values in patterns): no single further law closes a
row.

Nearest non-crashing variant of each row: the row's file list without
tcb_lite_lib_arbiter.sv and tcb_lite_lib_error.sv (the base exits 0 on it;
the pass binary gives the same bytes). Keys of ours that neither golden nor
that variant has: 1, 1 and 7: one `import_typespec 'tcb_lite_pkg' 20:12
^module_inst ''` (the listed tcb_lite_lib_error's import, the shape the base
writes for each of the seven other listed tcb_lite_lib modules) and, on
rp32_soc_vfriendly, two copies each of three package struct typespecs under
their parameter, the shape the base writes 13 times there for the other
modules. No object of a kind the base does not write.

## Residues

- B/b05_uparr_undef and the rows' tcb_lite_lib_arbiter: an undefaulted
  unpacked-array parameter on the interface-ported road. Pass 404's
  placeholder 8 is no array value; the Bad404 walk does not read the
  parameter, so pass 440's `'{default: 8}` retry never runs, and pass 527's
  walk then finds the Invalid placeholder and declines the definition. The
  base declines the same definition without the read through the port
  (B/b12_uparr_noread_undef); golden lists both. A third law (pass 440's
  retry judged by pass 527's walk) would list it; the pass stops at two.
- B/b06_generic_undef, B/b07_nested_undef: unlisted, as their defaulted
  twins on the base; golden lists them.
- P/p01_pvfold_port: golden keeps `$bits(t.q)` unfolded at the port view;
  ours folds it from the connected instance (two constants where golden has
  a sys_func_call and an operation).
- P/p03_nestname: Surelog resolves `fi u ();` inside module `outer` to the
  file-level INTERFACE `fi` (golden `interface_inst u`), slang to the nested
  module `fi` (ours `module_inst u`); the same on the variant without the
  read. A nested module declaration is visible in its parent's scope (IEEE
  1800-2017 23.4) and the instance names it there; see "Surelog bugs".
- R/r01_pkg_param_in_pattern: the rows' first difference (above).

## Surelog bugs found

- P/p03_nestname_noread: in `module outer; module fi; endmodule fi u ();
  endmodule` beside a file-level `interface fi (inner t); ... endinterface`,
  Surelog elaborates `o.u` as `interface_inst: work@fi (work@top.o.u)` with
  a port `t` and a variable `d`; IEEE 1800-2017 23.4 makes the nested
  module's name visible in `outer`'s scope, so `fi u ();` instantiates the
  nested module (slang does). Record only; not filed.

## Predicted movers of the gate

- uhdm2rtlil testflags: rp32_r5p_degu_soc_top, rp32_r5p_mouse_soc_top,
  rp32_soc_vfriendly leave SLANG_CRASH for CMP_NOTEQUAL (three CHANGE
  lines, no regression).
- probe: the pass's eight new cases (EQUAL); no other case moves (the
  neighbour run above is byte-identical).
- surelog, svtests: no row moves. regressions=0 in every stage; no
  SLANG_CRASH line anywhere but the three rows' old status.

