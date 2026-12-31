# Pass 873 (implementer): ports and the nets behind them

Direction everywhere: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.
Base: the scratch commit of slot C (pushed head 33ae40287d plus passes 869
and 868 as verified); base binary = the build of exactly those sources.

## Step 0: the rows on the base, both modes (written before any source edit)

Run through the harness with the main checkout's corpus roots (every golden
a cache hit), base binary; key distance = object keys (kind, name,
line:col, parent kind and name, multiset) only golden has / only ours has.
`t` = testflags mode; `-` = the test writes no database in that mode
(NO_DATABASE, `-noelab`).

| row | d | t | keys d (g/o) | first difference (default) |
|---|---|---|---|---|
| u:sv_elab_issues/issue_67 | CMP_NOTEQUAL | CMP_NOTEQUAL | 36 / 0 | module_inst work@mymod: the ports `p1`, `p2` and their nets, the initial `p = r[3:0]` missing |
| s:Icarus/pr377.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0 / 12 | work@dummy: ours writes the body net `A` (2:15, typed) beside the explicit port's bare net `A` (1:16); golden writes the bare net only |
| s:Icarus/contrib8.2.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 5 / 4 | work@c `module c(.a({b, c}), );`: a port golden has (51:22, the empty second port), a net's parent and a typespec's line |
| u:slang_issues/issue_1152 | CMP_NOTEQUAL | CMP_NOTEQUAL | 16 / 12 | the port `bus iface [3:2]`'s array_typespec; ours writes the elements `iface[2]`, `iface[3]` where golden writes one `iface` interface_inst |
| s:Verilator/t_interface_array.v | CMP_NOTEQUAL | - | 8 / 10 | (P2 neighbour) an interface array port |
| s:Verilator/t_interface_array_nocolon.v | CMP_NOTEQUAL | - | 6 / 0 | (P2 neighbour) module_array `foo_intf` 26:13 |
| s:Verilator/t_mod_interface_array1.v | CMP_NOTEQUAL | - | 25 / 24 | (P2 neighbour) |
| s:Icarus/sp2.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0 / 1 | definition view of main: ours-only logic_net `Clk` 44:38 (a positional connection of a parameterized instance) |
| s:Verilator/t_gate_implicit.v | CMP_NOTEQUAL | - | 1 / 2 | definition view of Test: ours-only logic_net `n3` 71:21 (a terminal of `bufif1`, a gate the definition view drops, and a connection of `Mxor I3`) |
| s:Icarus/test_mos_strength_reduction.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 1 / 3 | definition view: ours-only `n0` 80:13, `p0` 82:18 (switch terminals only); `o` at 163:7 (a procedural read) in golden, 147:14 (a switch terminal) in ours |
| s:Icarus/vcd-dup.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 6 / 8 | definition view: submod's `c1`, `c2` at 60:21, 61:21 (instance connections) in golden, at 63:15, 63:20 (the reads in `assign c = c1 ^ c2`) in ours; test's ours-only `c1` 22:18 (`$dumpvars(3, m2.c1, ...)`) |
| s:Verilator/t_lint_implicit.v | CMP_NOTEQUAL | - | 1 / 1 | ELABORATED `b` at 12:22 (a gate terminal) in golden, 10:11 (the Lhs of an earlier `assign`) in ours; the definition view agrees (10:11) |
| s:Verilator/t_lint_implicit_port.v | CMP_NOTEQUAL | - | 1 / 1 | ELABORATED `implicit_write` at 15:31 (`.enable(implicit_write)`) in golden, 14:52 (inside `.data((... ) && implicit_write)`) in ours; the definition view agrees (14:52) |
| s:Icarus/drive_strength1.v | STRICT_NOTEQUAL line | same | 1 / 1 | DEFINITION view `value` (a strength-declared net, § strNetRefMintsNet422's mint) at 33:33 (a terminal of the NAMED gate `buf (highz0, strong1) drive0`) in golden, 47:14 (procedural read) in ours |
| s:YosysTests/.../jtag_tap_spartan6.v | STRICT_NOTEQUAL line | same | 1 / 1 | ELABORATED `sel` at 43:26 (read in an assign) in golden, 53:7 (`.SEL(sel)` of `BSCAN_SPARTAN6`, a module NO file defines) in ours |
| s:Verilator/t_struct_array.v | STRICT_NOTEQUAL line | - | 1 / 1 | ELABORATED packed_array_net `a_out` at 26:12 (header) in golden, 28:42 (body declaration) in ours |
| s:Zachjs/basic/struct_array.sv | STRICT_NOTEQUAL line | same | 1 / 1 | ELABORATED packed_array_var `in` at 7:17 (header) in golden, 9:32 in ours |
| s:Verilator/t_struct_portsel.v | STRICT_NOTEQUAL line | - | 5 / 5 | ELABORATED packed_array_var `i`, `o` at 96:4, 94:4 (header) in golden, 99:38, 100:38 in ours; beside it a constant's and a typespec's parent |
| s:Icarus/port-test4a.v | STRICT_NOTEQUAL line | same | 3 / 3 | `input a; input a;`: the port's typespec at the second declaration (14:7) in golden, the first (13:7) in ours |
| s:Icarus/port-test4b.v | STRICT_NOTEQUAL line | same | 3 / 3 | the same (16:8 against 15:8) |
| s:Verilator/t_mem_multi_io2.v | STRICT_NOTEQUAL col | - | 4 / 4 | `output wire [15:0] o34 [3:0];`: the array_typespec at column 11 (the `wire`) in golden, 16 (the packed range) in ours |
| s:Verilator/t_select_bad_range3.v | STRICT_NOTEQUAL col | - | 1 / 10 | the same column; ours-only bit selects of `outwires` |

Every golden of these rows was served by the cache; no Surelog run on a
suite row.  Versus the master's reading of the head: the same distances
(the base's passes 868 and 869 moved none of these rows).

### The regrouping by mechanism

Which function of ours decides today:

- (a) that a port is written and what stands at its low connection:
  `emitPorts` (definition view) and `emitTopPorts` / the instance's port
  writer (elaborated), both `if (!internal) continue;` for a port slang
  gives no internal symbol (an ANSI explicit port `.p(expr)`); the
  non-ANSI explicit port goes through `isExplicitNonAnsiPort` /
  `explicitPortRef558` in the same writers.
- (b) that a net exists for a name: the definition view's net listing
  (ModuleEmit.cpp, the `collectNetOrder93` loop of the module definition:
  an implicit net is written only when `collectDefBoundNames` says a
  definition-view object binds the name); the elaborated view's net loop
  of `emitInstance` (every net slang declares).
- (c) the place of that net: definition view `setLoc(nameSpan(sym.location))`
  (slang's location of the implicit net: its first occurrence in slang's
  order) or `defImplicitNetLocs`; elaborated view the same slang location;
  for a non-ANSI port's signal, EACH builder of the elaborated net loop
  decides on its own (`if (it.port && !it.bodyDecl) setLocNamed(...)` at
  seven sites; `emitPackedStructArrayNet` / `emitPackedStructArrayVar`
  callers at others do not).

| mechanism | Surelog step (lead) | ours | rows | nearest | after it |
|---|---|---|---|---|---|
| M1 definition-view implicit net: whether it exists and where | `UhdmWriter::lateBinding` (UhdmWriter.cpp ~4060-4100) mints the net at the FIRST unresolved ref_obj of the definition view in compile order; a position that makes no ref_obj (a dropped gate's terminal, an instance connection, a hierarchical name) mints nothing | `collectDefBoundNames` + the definition net listing's `setLoc` + law 404's and law 422's readers of a materializing reference | sp2, t_gate_implicit, test_mos_strength_reduction, vcd-dup, drive_strength1 | sp2 0/1 | test_mos: parent of typespecs; vcd-dup: typespec parent keys (not judged) |
| M2 elaborated implicit net: where | `NetlistElaboration::bind_net` (NetlistElaboration.cpp ~3487-3520): minted at the first lookup in ELABORATION order (connections of gates and instances before continuous assignments and processes); a connection that is an expression does not mint (t_lint_implicit_port `implicit_also`) | slang's location | t_lint_implicit, t_lint_implicit_port | t_lint_implicit 1/1 | none known |
| M3 the elaborated signal of a non-ANSI port with a packed-array kind: where | the port-backed Signal of the port list (NetlistElaboration) | each builder of the `emitInstance` net loop | t_struct_array, struct_array.sv, t_struct_portsel | t_struct_array 1/1 | t_struct_portsel: a constant's and a typespec's parent (not judged) |
| M4 an ANSI explicit port `.p(expr)` | CompileHelper.cpp:2366-2420, NetlistElaboration.cpp:2980-3026 (pass 869's verifier) | `emitPorts` / `emitTopPorts` skip it | issue_67 (nested) | 36/0 | unknown |
| M5 a non-ANSI explicit port whose name is the internal symbol's | the port net and the body net share one name: one net | `collectNetOrder` portExprNet + the member loop | pr377, contrib8.2 | contrib8.2 5/4 | contrib8.2: an empty port `, )` |
| M6 a port that is an array of interfaces | the interface_array of the port | the port writer + § 864's connection reader | issue_1152 (nested), t_interface_array, t_interface_array_nocolon, t_mod_interface_array1 | t_interface_array_nocolon 6/0 | |
| M7 P5: a port declared twice; the array_typespec of an unpacked port with a net type | | | port-test4a, port-test4b, t_mem_multi_io2, t_select_bad_range3 | | |
| not mine | jtag_tap_spartan6's `sel`: an undeclared name in the connection list of an instance of a module no file defines (passes 858, 866) | | jtag_tap_spartan6 | | |

Order taken: M4 (the nested test first, as briefed), then M3, M2, M1 (up to
four laws); M5 to M7 measured and described.

## The laws

Four laws, each at the one function its sites go through; the clauses and
their minimal pairs stand in `CLAUSES`.  The strictly equal cases are under
`tests/probe/r11u873repro/cases/{E,P,N}` (57, each with its `LAW` file,
strictly equal in both modes on the final binary); the residues and the
abstentions stay under `cases/` here.

| law | switch | site | rows |
|---|---|---|---|
| § ansiExplicitPort873 (M4) | R11U873_ANSIEXPL_OFF | `ansiExplicitPort873` / `ansiExplicitPortObj873` (ModuleEmit.cpp, beside `collectNetOrder93`): the one port writer of the three port listings (`emitPorts`, `emitTopPorts`, the instance's port writer), the net in `collectNetOrder93`, the net declaration assignment in `emitContAssigns`, the initial in the port-initializer loop | issue_67 (both modes) |
| § nonAnsiPortSignalAtHeader873 (M3) | R11U873_NAPORTHDR_OFF | one pass after the elaborated net loop of `emitInstance` (every builder of that loop wrote its object first) | t_struct_array, t_struct_portsel, struct_array.sv |
| § elabImplicitNetAnchor873 (M2) | R11U873_ELABIMPANCHOR_OFF | `elabImplicitNetAnchor873` (ModuleEmit.cpp, beside `implicitNetKeptInElab`, whose keeper set it reads), applied once in the elaborated net loop, then the implicit nets' order | t_lint_implicit |
| § defImplicitNetBinders873 (M1) | R11U873_DEFBIND_OFF | `collectDefBoundNames` (existence), law 404's `creates404` (UhdmExporter.cpp) and law 422's `strNetRefs422` (place); `elabOnlyPrimitive873` / `defGateTermBinds873` / `defBind873On` in EmitHelpers.h are the shared predicate (one list since the verifier, v11u873) | sp2, t_gate_implicit, test_mos_strength_reduction, vcd-dup, drive_strength1 |

### § ansiExplicitPort873 (grid E)

Golden (Surelog CompileHelper.cpp:2366-2420 compiles `.p(expr)` of an ANSI
header as a port whose low connection is a bare net `p`, and
NetlistElaboration.cpp:2980-3026 drives it): the definition view writes a
bare logic_net `p` at the port name, listed among the ANSI ports in source
order; the port's low connection is a ref_obj `work@m.p.p` bound to it with
a ref_typespec (`work@m.p`) to a zero-width logic_typespec at the dot,
unparented.  The elaborated view writes the net typed by its own zero-width
typespec (parented at the net); the port's low connection is `work@m.p`, at
the port name at the top and at the connection's formal name in a child
(at the actual for an ordered connection, e12); the high connection is the
actual.  An input port is driven by a vpiNetDeclAssign
cont_assign at the port name, first among the continuous assignments
(e20), whose left side is the net, or a fresh net clone with its own
zero-width typespec when the expression holds an operation (e17); an
output port by a loc-less unparented `initial` whose assignment (at the
port name) writes the expression, with no full names and bound to the
definition's nets, to a bare ref_obj `p`, first among the processes (e21).
An empty `.q()` writes the net and the port only (e15).  The non-ANSI
explicit port (e18, e19) keeps its own shape (equal on the base).
Abstains: an interface's ANSI explicit port (e16, golden writes yet
another shape).  -elabuhdm: Surelog's own output for the output form is an
error (UH0718) in the elaborated tree; the module cells are strictly equal
in both modes.  The part select's range constants are parented in ours as
the base's net declaration assignment does (e22, e23 on the base: the
same 4 lines of parent difference; parents are not judged).

### § nonAnsiPortSignalAtHeader873 (grid P)

The elaborated signal of a non-ANSI port with no body re-declaration
stands at the port-list name in golden.  The base placed most kinds there
(p01-p04, p07, p08, p13, p14), but the packed-struct-array builders
(`emitPackedStructArrayVar` / `...Net`) set the declaration's place
(p05, p06, p09, p12: golden 2:12, ours 3:19).  The law moves the object of
such a port that stands at the internal symbol's declaration to the
port-list name, once, after the loop.  A port re-declared in the body
(p15) stays at the body declaration (hasBodyDecl).  Residue: p10, an
inout `wire s_t [1:0]`, moves too but keeps a vpiNetType golden does not
write (another law's object; 1 line left, was 9).

### § elabImplicitNetAnchor873 (grid N)

The elaborated implicit net stands at the first reference that keeps it
in the elaborated view (implicitNetKeptInElab's keepers: a gate terminal,
a bare or assignable name of an instance connection), in source order:
n01, n03, n18, n19, n23, n04 moved; n02, n10, n20 already there.  The
implicit nets are then listed in the order of their places (n33,
t_lint_implicit: nt0 12:14 before b 12:22).  Abstains (keeps the base
place) when the body instantiates a module no file defines (a01: golden
puts it at the stub's connection, law 858's territory), when a keeper is a
macro location or two keepers lie in different buffers.

### § defImplicitNetBinders873 (grid N)

Three positions bind no name in the definition view, so an implicit net
named only there has no definition-view net (golden): a terminal of a
primitive only the elaborated view writes (n12 rnmos, n13 bufif1, n27
pullup, n28 tran; n29 the `and` beside a bufif1 binds), the UDP form under
a delay2 override (n09 `#(1)`; n25 a named override and n26 three values
bind), the member name of a hierarchical reference (n15; n30 binds by its
named connection).  The same predicate decides where laws 404 and 422 put
the net: an elaborated-only primitive's terminal materializes nothing
(n31, n14: at the later procedural read), an ordered connection of a
module instantiation that is NOT the UDP form materializes (n32; Icarus
vcd-dup's `subsub mm1 (a&b, c1)`; n10, the UDP form, stays at the
assign), and law 422's definition-view mint of a strength-dropped net
takes a terminal of a gate the definition view writes as law 404 reads
it (n35 named gate: at the terminal; n36 unnamed output terminal: at the
procedural read; 422's sd01 / sd09 were nmos).

## Results on the final binary (hand runs, every golden a cache hit)

| row | d before | d after | t before | t after |
|---|---|---|---|---|
| u:sv_elab_issues/issue_67 | CMP_NOTEQUAL | CMP_EQUAL | CMP_NOTEQUAL | CMP_EQUAL |
| s:Icarus/sp2.v | CMP_NOTEQUAL | CMP_EQUAL | CMP_NOTEQUAL | CMP_EQUAL |
| s:Icarus/test_mos_strength_reduction.v | CMP_NOTEQUAL | CMP_EQUAL | CMP_NOTEQUAL | CMP_EQUAL |
| s:Icarus/vcd-dup.v | CMP_NOTEQUAL | CMP_EQUAL | CMP_NOTEQUAL | CMP_EQUAL |
| s:Icarus/drive_strength1.v | STRICT_NOTEQUAL | CMP_EQUAL | STRICT_NOTEQUAL | CMP_EQUAL |
| s:Verilator/t_gate_implicit.v | CMP_NOTEQUAL | CMP_EQUAL | - | - |
| s:Verilator/t_lint_implicit.v | CMP_NOTEQUAL | CMP_EQUAL | - | - |
| s:Verilator/t_struct_array.v | STRICT_NOTEQUAL | CMP_EQUAL | - | - |
| s:Verilator/t_struct_portsel.v | STRICT_NOTEQUAL | CMP_EQUAL | - | - |
| s:Zachjs/basic/struct_array.sv | STRICT_NOTEQUAL | CMP_EQUAL | STRICT_NOTEQUAL | CMP_EQUAL |

16 rows.  Unmoved: pr377, contrib8.2 (M5), issue_1152 and the Verilator
interface-array rows (M6), port-test4a/b, t_mem_multi_io2,
t_select_bad_range3 (M7), jtag_tap_spartan6 (not mine),
t_lint_implicit_port (keys equal now; what is left: `oe` a logic_var in
golden against our logic_net, the elaborated reference of the
non-kept `implicit_also` bound to the definition net in golden, the order
of two typespecs: the same as cell N n22, a residue of another
mechanism).

## Residues (cases here, measured on the final binary)

- `cases/R/r01_nonansi_same_name` (M5, pr377): `module m (.A(A[2:1]));
  input [2:1] A;` golden writes one bare net `A`; ours writes the body's
  typed net beside it (0 / 12 keys).
- `cases/R/r02_empty_port` (M5, contrib8.2): the empty second port `, )`:
  golden writes a port at 1:23, ours none (2 / 0).
- `cases/R/r03_iface_array_port` (M6, issue_1152): golden writes the port
  `iface [3:2]` as an interface_array with an array_typespec, ours its
  elements (16 / 11).
- `cases/N/n22`, `n05`: an implicit net named only in an assignment and in
  an expression connection: golden binds the elaborated reference to the
  definition net (n22); n05 Surelog reports an error.
- `cases/E/e16`, `cases/P/p10`, `cases/P/p15`, `cases/A/a01`: the
  abstentions and the boundaries named above.

## Predicted movers (written before the gate)

- § ansiExplicitPort873: the corpora hold `.p(expr)` in an ANSI header only
  in issue_67 (grep of the three corpora: two other hits are modport
  expressions, not ports).  Predicted: issue_67 both modes, nothing else.
- § nonAnsiPortSignalAtHeader873: non-ANSI ports declared with a packed
  array of a struct (or a packed array typedef): t_struct_array,
  t_struct_portsel, struct_array.sv; possibly a few other Verilator / Zachjs
  / sv-tests rows with the same declaration (moving only toward golden).
- § elabImplicitNetAnchor873: rows with an implicit net first named on an
  assignment left side or in an operation and later at a gate terminal or
  instance connection: t_lint_implicit; a few gate tests (Icarus,
  Verilator, sv-tests generated).
- § defImplicitNetBinders873: rows with an undeclared name at a terminal
  of an enable gate, a switch, a MOS switch or a pull gate (80 files of
  the corpora hold such a primitive: XilinxUnisimLibrary 24, Icarus 21,
  Verilator 16, oh 5, Sky130Cell 4, a few others), at a delay2 UDP-form
  instance, or as the member of a hierarchical name: sp2, t_gate_implicit,
  test_mos_strength_reduction, vcd-dup, drive_strength1, and possibly
  XilinxUnisimLibrary cells (their definition views).
- regressions: none expected.

No independent verifier has run on this pass yet (the verifier is a
separate seat).
