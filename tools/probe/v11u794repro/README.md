# v11u794repro: verifier of pass 794

Base: the pushed head 9427fc5a8d (passes 769, 771 to 792 landed). The
implementer's patch was moved onto it by the master (src/EmitHelpers.h and
src/ModuleEmit.cpp merged without conflict). Base binary: the master's
landing build of the base. Patched: the tree's build of the moved patch
(rebased). Verified: the tree with the two fixes below.

## Verdict per law

| law | verdict | change |
|---|---|---|
| § genScopeConnImplicitNet794 | ACCEPT | none; two gaps named (an interface's generate block in the parse view, l04; the instance array's second copies, x15, the base's) |
| § ifaceChildIfaceInst794 | ACCEPT-WITH-FIX | § ifaceChildConnHolderScope794v (R11V794_CHILDCONN_OFF): a child's port actual named through the holder in a generate block; § ifaceChildAbstain794v (R11V794_IFCHILDABST_OFF): the law abstains where the interface path writes objects golden lacks |
| § implicitNetDefaultNetType794 | ACCEPT | none; a Surelog bug found (`resetall keeps the default_nettype) |

## Item 1: the merge

The 55 cases, the implementer's 5 residue cells and pass 792's cells x10,
x15, x18, x28, x29, z14 to z17, plus the six cells, on the base and on the
rebased build, both views: the 55 cases and x10, z16, z17 read STRICT_EQUAL
on the rebased build (58 of 72 lines per view), every other cell CMP_FAIL on
both binaries, every exit status 0; the implementer's numbers stand on the
new base. Pass 789's generate-scope sites and law 1's site are disjoint
(law 1 adds its listing after the block's net-declaration initializers; pass
789's folds read calls and bound queries).

## Item 2: the six cells with an object neither golden nor the base has

Measured with idlist (kind, name, parent kind) on the rebased build. There
were seven, not six: the implementer's own residue i02 has the z14 keys.

| cell | key above golden and base | golden at that place | base | rebased | verified |
|---|---|---|---|---|---|
| v11u792 Z/z14, Z/z15 | logic_net 'z' ^interface_inst 2, logic_typespec ^logic_net 1 | 1 net, on the instance, no typespec | module_inst, 1 net on the definition | interface_inst, a definition net and an instance net with a typespec (the interface path's writing of an implicit net, i01 on the base) | base bytes (abstention) |
| r11u794 I/i02 | logic_net 'm', 'n' ^interface_inst 2, logic_typespec ^logic_net 4 | as z14 | module_inst | as z14 | base bytes (abstention) |
| v11u685 landing/q02, r11u794 I/i15 | begin '' ^gen_for 1 | named_begin 'f' in the definition | module_inst | the interface path's definition-view `begin` of a generate-for (i14 on the base) | base bytes (abstention) |
| v11u792 X/x28, r11u254 V/v02_iface_body, v11u254 X/vx01_iface_body (and the equal case i13) | import_typespec ^interface_inst 1 | ONE import_typespec, no parent | TWO, parented by module_inst | one, parented by the interface definition | named residue (below) |

The abstention (§ ifaceChildAbstain794v): the law does not admit an
interface whose own items also hold an implicit net or a generate-for; the
interface keeps the base's module path. Golden writes those interfaces as
interface_inst too, so it is an abstention (A), not a boundary: z14, i02,
i15, q02 are its residue cells.

The import_typespec name: the object is golden's (one, as golden has; the
base had two); only its parent differs, and that parent is what the base
writes on EVERY module and interface with a block-level import, equal ones
included: tools/probe/v11u794repro/cases/R/m01_mod_import_proc (module,
STRICT_EQUAL on the base, two copies parented by module_inst) and
m02_iface_import_proc (interface, STRICT_EQUAL on the base, the same key
import_typespec ^interface_inst). The strict comparator does not read an
import_typespec's parent. It cannot be avoided in this pass: abstaining
there would put back the wrong kind (module_inst) and the second copy on
x28, v02, vx01 and undo the equal case i13; removing the parent is a law of
every block import in every module and interface (passes 670 and 783's
ground) and would move the bytes of every equal row holding one.

The neighbour run found two more cells of the same kind, both named on the
same ground (the interface path's existing writing, present on equal cases
of the base):
- v11u450 VG/vg03 (now STRICT_EQUAL in both views): import_typespec 'q'
  ^interface_inst, golden 0, base 1 (the simple interface `inner`), ours 2
  (the holder `outer` too): an item-level package import's import_typespec
  parented by the interface definition, as the base writes it on `inner`.
- r11v4repro v2 (CMP_FAIL, 1856 to 899 dump lines): parameter 'A', 'B', 'E'
  ^interface_inst: the module port view `q0` of a parameterized interface
  carries its own copy of each parameter where golden shares the home's.
  Pair: tests/probe/v11u794repro/cases/J/p1_nest_param_port (the holder
  with a child, STRICT_EQUAL on the verified binary, key 'A' ^interface_inst
  golden 2, base 1, ours 3) against tools/probe/v11u794repro/cases/R/
  p2_nonest_param_port (the same interface without the child: STRICT_EQUAL
  on the BASE with the very same 3): the copy is the port view's for every
  parameterized interface, not the law's.

## Item 3: law 1 on golden, held-out grid (tests/probe/v11u794repro/cases/L)

| cell | axis | base | verified (parse / elab) |
|---|---|---|---|
| l01_not_taken | a block not taken, the else block taken | CMP_FAIL | STRICT_EQUAL / STRICT_EQUAL |
| l02_concat_actual | `{x, y}` actual: no net (golden none) | CMP_FAIL | STRICT_EQUAL both |
| l03_unconnected_inout | `.a()` unconnected, inout and output actuals | CMP_FAIL | STRICT_EQUAL both |
| l05_under_inst_array | the generate-for module under an instance array (each element's scopes) | CMP_FAIL | STRICT_EQUAL both |
| l06_assign_nested | an assignment's left side alone in a nested block (no net), beside a gate | CMP_FAIL | STRICT_EQUAL both |
| l08_same_name_two_iters_gate | gates, one name per iteration scope, three iterations | CMP_FAIL | STRICT_EQUAL both |
| l09_genvar_param_child | a child whose port width is the genvar | CMP_FAIL | STRICT_EQUAL both |
| l10_wide_port_implicit | a 4-bit port, the implicit net scalar | CMP_FAIL | STRICT_EQUAL both |
| k04_gen_tri0 | the block's net under `default_nettype tri0 stays 1 | CMP_FAIL | STRICT_EQUAL both |
| R/l04_iface_genblk | an interface's generate block holding an interface instance with an implicit actual | CMP_FAIL | CMP_FAIL / STRICT_EQUAL: in the parse view the highconn is unbound (golden binds it to work@top.h.g.xc); the net is written; named gap |
| l07_declared_later | the name declared later in the block | slang rejects (used before its declaration): not a cell |

Master's y01: the bare block `begin : nb` in the generate-if. Golden's
ELABORATED tree has the gen_scope work@top.g.nb with the nets post and nn2
(22:26, 22:36): the law's nets are golden's (idlist: no key above). What
remains is the definition view's named_begin (work@top.g holding the
ref_module u2), which neither binary writes, and the nested gen_case,
which the base writes too (p.dump lines 833 and 839): both outside the law.

Program generate blocks: a program cannot hold module, interface or gate
instances (1800-2017 24.3), so law 1 has no program cell.

## Item 4: law 2 on golden (tests/probe/v11u794repro/cases/J, Y)

| cell | axis | base | rebased | verified |
|---|---|---|---|---|
| j02_two_children_param | two children, a parameter override, a member read | CMP_FAIL | STRICT_EQUAL both | STRICT_EQUAL both |
| j03_three_levels_gen | three levels, the holder in a generate-for | CMP_FAIL | STRICT_EQUAL both | STRICT_EQUAL both |
| j04_holder_port_passed | the holder passed through a module's interface port | CMP_FAIL | STRICT_EQUAL both | STRICT_EQUAL both |
| j05_func_and_gen | a function, a generate-if with a further interface instance | CMP_FAIL | STRICT_EQUAL both | STRICT_EQUAL both |
| j06_child_ports_modport | children with ports and a modport; the holder as an array | CMP_FAIL | STRICT_EQUAL both | STRICT_EQUAL both |
| j07_genif_child_var | a generate-if beside the child | CMP_FAIL | STRICT_EQUAL both | STRICT_EQUAL both |
| Y/yg1_child_gen, Y/j08_child_in_gen_two | the holder with ported children in a generate block | CMP_FAIL | STRICT_NOTEQUAL fullname: the child's actual `work@top.g.clk`, golden and the base `work@top.g.gm.clk` | STRICT_EQUAL both |
| Y/yg3_child_top | the same holder at module level (the pair of yg1) | CMP_FAIL | STRICT_EQUAL | STRICT_EQUAL |
| R/j01_child_array | the holder holds an interface ARRAY | CMP_FAIL | CMP_FAIL, same bytes | same: an InstanceArray member never made the body non-simple, so the base already takes the interface path and writes no children; golden lists BUS[0], BUS[1] and an interface_array; named gap |

The y02 fullname (the master's question): the base names the actual
through the holder (p.dump: work@top.g.gm.clk), so it was the law's new
writing, a defect: the child was emitted under the generate scope's
connection prefix of genIfaceConnGenScopeName313, which belongs to the
holder's own connections. Fixed by § ifaceChildConnHolderScope794v; y02
reads STRICT_EQUAL in both views on the verified binary; the logic_net clk
golden lists under that instance is an unreached typespec's parent in the
dump's tail (no reached key differs).

What still takes the module path after the law: an interface whose items
hold a module instance (illegal, slang rejects), and with the abstention an
interface with an implicit net or a generate-for beside its child (golden:
interface_inst; z14, i02, i15, q02).

Equal probe cases holding an interface instance in an interface at item
level (heuristic over 62142 tests/probe cases through the fence): 5, all
with the child in a generate block (r11u313 GQ/q07, v11u313 VG/vg16,
vg46, r11u315 VA/a18, VC/c13), unmoved (gate and content scan). Suite
sources (6272, fenced): 0.

## Item 5: law 3 on golden

| cell | result |
|---|---|
| R/k01_two_modules_two_types | wand and tri0 over three modules of one file, then `resetall: the wand and tri0 modules' nets are golden's on the verified binary; the module after `resetall reads golden 5, ours 1: a Surelog bug (below) |
| R/k02_gate_array_gen_wand | the gate's and the block's nets golden's (the block's stays 1 under wand); the instance array's second copies are x15 (the base's) |
| R/k03_iface_tri1 | an interface's port actual and its implicit net: the type is golden's (6); what remains is the i01 residue |
| L/k04_gen_tri0 | the block's net stays 1 under tri0: STRICT_EQUAL |
| master's y03 | wand, tri0, wire, uwire over four modules: STRICT_EQUAL both views |

The abstention x18: every late-binding wire Surelog mints goes through
UhdmWriter::lateBinding (UhdmWriter.cpp:4079-4092), which stamps the design
element's m_defaultNetType, so golden types every such wire; ours keeps 1 at
the exporter's own late-binding mints (the noteLateBindNet119 callers,
about ten sites). Measured on x18 only; the clause stays an abstention.

Two files of one compilation unit: not varied (the cell runner takes one
source); slang and Surelog both key the type on where the module is written.

## Surelog bug

`resetall does not reset `default_nettype (1800-2017 22.3: `resetall
resets every directive to its default; 22.8: the default is wire).
Minimal source tools/probe/v11u794repro/cases/R/k05_resetall_bug:

    `default_nettype tri0
    `resetall
    module top;
      assign z = 1'b1;
    endmodule

Golden: logic_net work@top.z vpiNetType 5 (tri0); slang and ours 1. Control
k06 (`default_nettype wire): 1 in golden. SV3_1aPpTreeShapeListener::
enterResetall_directive only forwards the directive; CompilationUnit's
default-net-type record is never reset.

## Switch-off identity (verified binary, both views)

102 cells (the 55 cases, 5 residues, the six cells and pass 792's, every
cell of this grid, y01 to y03): R11U794_OFF=1 gives the base's bytes, the
three law switches together give the base's bytes, R11V794_OFF=1 gives the
rebased build's bytes: 202 of 204 databases; the other two are l07, which
slang rejects (no database with any binary).

## Neighbours (base against verified, both views)

13380 probe cases through the fence: every tools/probe case whose source
holds `interface`, `generate`, `genvar` or a line starting `if (` / `case (`
(11663), plus every case of passes 418, 452, 460, 670, 696, 783, 787, 792,
789, 786 and 784 and their verifiers in tests/probe and tools/probe (1938).

| result | parse | elab |
|---|---|---|
| base bytes | 13155 | 13153 |
| no database with either binary (slang rejects, exit 3; one segfault, exit 139, the same on the base: v11u254 F/vf04_hier) | 158 | 160 |
| moved | 67 | 67 |

Exit statuses: equal on the two binaries in every view of every case. The
1600 cases of passes 789, 786, 784 and their verifiers: base bytes (2 give
no database). Every moved cell was CMP_FAIL on the base; on the verified
binary: parse 47 STRICT_EQUAL, 5 STRICT_NOTEQUAL, 15 CMP_FAIL; elab 46, 5,
16; every one nearer golden by dump lines except z16 in the elaborated view
(156 to 161 lines, STRICT_EQUAL: the unreached tail's order). Keys above
golden and base: only the import_typespec and parameter keys of item 2.
No EQUAL case moved.

## Prediction of the gate's movers (written before the gate)

probe: regressions=0 conversions=0 changes=0, only-fresh=74 (the 55 cases
of r11u794repro and the 19 of v11u794repro); surelog, uhdm2rtlil, svtests:
regressions=0 conversions=0 changes=0. The content scan: the 74 fresh
probe rows ONLY_SWEEP, no suite row, no other probe row.

## Gate (verified binary; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

Before the gate, the stages surelog and uhdm2rtlil alone on the verified
binary: regressions=0 conversions=0 changes=0 in both.

| stage | result |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=74 only-committed=0 |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 (EQUAL=1952 of 2346, TIMEOUT=1) |

The movers are the prediction's: the 74 fresh probe rows, nothing else.
The downstream stage was not run (the master's landing gate runs it).

## Content scan (the gate against control/base789, the campaign's strict comparator)

62224 pairs with other bytes: 62148 STRICT_EQUAL; 2 RAW_STRICT_EQUAL (the
probe case t07 and the sv-tests tnoc row, as in every scan); 74
ONLY_SWEEP, all of them the pass's new probe cases (55 of r11u794repro, 19
of v11u794repro). No suite row's content moved; no other probe row's. The
scan's exit status 1 is its "content moved: 74".

## Residues

| cell | first difference | ground |
|---|---|---|
| v11u792 Z/z14, Z/z15, r11u794 I/i02, I/i01, I/i06, k03 | an interface's implicit nets: golden none on the definition, the instance's without a typespec | the interface path's implicit nets (§ ifaceChildAbstain794v keeps z14, z15, i02 off it) |
| r11u794 I/i14, I/i15, v11u685 landing/q02 | an interface definition's generate-for named block: golden named_begin, the interface path begin | the interface path (i15, q02 kept off it) |
| x28, v02, vx01, i13, v11u450 VG/vg03 | import_typespec parent (golden none) | every import in an interface; not read by the strict comparator |
| r11v4repro v2, J/p1_nest_param_port | a module port view's own copy of the interface's parameters (golden shares the home's) | every port view of a parameterized interface (R/p2_nonest_param_port, STRICT_EQUAL on the base) |
| R/j01_child_array | an interface array inside an interface: no children written | law 2's gap |
| R/l04_iface_genblk | parse view: the child's highconn unbound | law 1's gap |
| v11u792 X/x18 | late-binding wire under `default_nettype tri: golden 4, ours 1 | law 3's abstention |
| R/k05_resetall_bug | golden 5 after `resetall | Surelog bug |
| y01 | definition-view named_begin of a bare block; a nested gen_case | outside the laws (the base the same) |

## Landing check (master, land-change 1a)

The landing binary is the build of the main tree with this pass
applied on the head and on pass 795, which landed under the same
gate (the verifier's base was older: passes 793 and 795 stand
between). Both modes, collection on.

- The pass's 74 cases: STRICT_EQUAL in both modes, byte-identical
  to the verified binary's databases.
- Three held-out cells written before the verifier's fixes, kept
  under `landing/`: z01 (implicit nets of instance and gate
  connections in nested generate blocks), z02 (interfaces holding
  interface instances at the top, in a generate block and nested)
  and z03 (implicit nets under `default_nettype wand` in a module
  and in generate blocks). z02 and z03 fail `uhdm-cmp` on the head
  and read STRICT_EQUAL on the landing binary in both modes. z01
  fails before and after and moves toward golden (dump-line
  distance 347 to 147 in the default mode, 1868 to 1483 in the
  elaborated mode), no key above golden's and the head's count,
  none of golden's objects lost. What is left there is the
  definition view of a bare named block and a nested gen_case,
  named in the residues above.
- One older held-out cell moves, a cell of pass 792 (leaf and top
  modules with block imports, generate blocks and interface
  instances): it fails `uhdm-cmp` before and after and moves
  toward golden (82 to 46 and 309 to 128 dump lines), no key
  above, none lost.
- 122 further held-out cells of passes 745 to 795 and seven pair
  cells of pass 750: the head's bytes in both modes (two cells
  have no golden in the elaborated view, as before).

### The landing gate

One full gate on the binary that holds this pass and pass 795
(both landed under it): exit 0, no regression in any stage. Probe:
no conversion or change of this pass. Its 74 cases are fresh and
EQUAL. No row of the Surelog, uhdm2rtlil, downstream and sv-tests
stages changes status.

Content scan against the head's sweep: no database outside the two
passes' new cases and pass 795's 9 movers changes even in bytes.
