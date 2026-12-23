# r11u527repro: the last open v1.88 sv-tests rows (implementer pass 527)

Base c9d570ba6 (v1.88 matrix; passes 494 to 526 landed; first measured on 5da6720e2, rebased). Direction in every
diff: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours. No independent
verifier has run on this pass yet.

## Verdict

sv-tests, the 4 target rows: **2 convert DIFFERENT -> EQUAL**
(generated/fx68k/fx68k, generated/hdlconv_std2017/hdlconvertor_std2017_p489),
2 stay DIFFERENT (generated/scr1/scr1, generated/rggen/rggen; three layers
of scr1 closed, see the rows table).  Predicted by name before measuring: the
same 2.  Against the committed v1.87 baseline `check_svtests.py` still reads
scr1 as the EQUAL -> DIFFERENT "regression" and rggen's SLANG_ONLY ->
DIFFERENT change, both present in the HEAD control.

Boundary, every number against the HEAD control rows of c9d570ba6 (/tmp/int525), patched binary built on c9d570ba6 (the same numbers were first read at 5da6720e2):

| set | size | moved | direction |
|---|---|---|---|
| probe: every 5da6720e2-control NOT_EQUAL case (1050) + 300 random (seed 527) + 262 cases with a CU / UP law shape (scan.py) + the tests/probe r11u514repro, v11u514repro, r11u520repro, v11u520repro cases (212); 1772 distinct | 1772 | 34 | all toward golden: 29 NOT_EQUAL -> EQUAL, 2 NOT_EQUAL -> STRICT_NOTEQUAL (v11u433repro VU vu08, vu15), 3 STRICT_NOTEQUAL -> EQUAL; none away |
| uhdm2rtlil: 60 random CMP_EQUAL names (seed 527), both modes | 120 rows | 0 | — (118 CMP_EQUAL, 2 CMP_NOTEQUAL, as control) |
| sv-tests: 40 random rows (seed 5271) + the 4 targets | 44 | 2 | fx68k, p489 DIFFERENT -> EQUAL; the 40 as control (36 EQUAL, 4 BOTH_REJECT) |

Probe movers (law from `R11U527_TRACE=1`): § ansiContPortPrevUnpacked527 5
(r11u283repro/cases/C/c08_nested, r11u428repro/cases/PP/pp01,
v11u282repro/cases/VP/vp21_unary_child_ovr, vp22_ipsw_child,
v11u428repro/cases/VF/vf03); § unitParamConnClone527 29 (r11u433repro UC
uc01 uc02 uc03 uc05 uc07, UG ug03 ug06 ug09 ug10 ug12; v11u433repro VI vi04
to vi07, VU vu02 to vu08, vu13, vu15, vu19, vu20, vu22 to vu24;
r11u431repro/cases/UB/ub26).  Predicted by name: 32 of the 34 carried a
scanned shape; r11u431repro UB ub26 and r11u433repro UC uc01 were found by
the NOT_EQUAL sweep (their `$unit` parameter is declared after a module).

Grid: 50 cases.  31 EQUAL on the patched binary are moved to
tests/probe/r11u527repro/cases (CU 17, UP 11, UE 3; LAW files);
`check_probe.py --filter '^r11u527repro/'` reads EQUAL 31 of 31 on the patched binary (pristine c9d570ba6: EQUAL 4, NOT_EQUAL 27).  Kept here: the
--top grid TM and the two-root-file grid XF (the gate's probe stage runs one
`dut.sv` with no `--top`; 9 of their 12 cases EQUAL on the patched binary,
by `tgrid.sh` / `xgrid.sh` below), and 8 residues or controls.
`R11U527_OFF=1` gives dumps identical to the pristine binary on CU c01, c05,
UP p01, UE u01.

## Laws

| law | switch | Surelog v1.88 source | rule | abstains |
|---|---|---|---|---|
| § ansiContPortPrevUnpacked527 | R11U527_CONTDIMS_OFF | CompileHelper.cpp:2249-2268 compileAnsiPortDeclaration, the last branch (no direction, no data type): the port is built from `component->getPorts().back()`, its type, packed dimension, typespec id and `last->getUnpackedDimension()` (:2257); the declarator's own dimension is never read | a continuation ANSI port (`b` in `input logic [7:0] a, b [3:0]`, `logic [7:0] in1, in2, in_array [20:0]`) has the unpacked dimensions of the port before it, never its own: a chain carries the head's, located at the head's dimension. Applied to the parse tree before slang elaborates (uhdm_main.cpp): each continuation declarator takes the previous port's dimension list | the owning header names a type (interface, typedef: slang's port reading would change), the previous port is not an implicit ANSI port, and any rewrite after which a trial elaboration reports an error (`b[1][0]` on the now scalar port, an unpacked actual bound to it: CU c08, c12) puts every declarator back |
| § unitParamConnClone527 | R11U527_UNITCONN_OFF | CompileExpression.cpp:3765-3800 (commit 6db44ea204, #4213): a Reduce::Yes plain-name lookup that found nothing ends with every file's param_assigns and returns clone_tree of the Rhs (:3792) located at the read | a `$unit` parameter read in an ELABORATED port actual (an operand, a bit-select index, the whole actual) is the clone of its Rhs constant: the Rhs's size (32 for `K = 6`), a ref_typespec onto the parameter's typespec; retires the value form of § connOpUnitParamFold433 / § connIdxUnitParamFold433 for a constant Rhs and adds the ref_typespec to § genLpPortConnValue11's `$unit` copy | a Rhs that is not a constant (`K = -6`: the value form stays) |
| § unitXFileBoundResolves527 | R11U527_UNITXFILE_OFF | the same lookup, CompileExpression.cpp:3765-3800 | a `$unit` parameter declared in ANOTHER root file now resolves where v1.87 left it dangling: the packed bound of a `$unit` parameter's typespec folds (retires the cross-file test of the `unitParamTs` fold, TypeEmit.cpp), a module net/var bound folds (retires the cross-file arm of `unitXFileVarBound`), and a `$unit` parameter's init that reads one folds (retires the cross-file arm of `readsUnres9`, UhdmExporter.cpp) | a parameter Surelog never valued (`unitParamNoValue`) keeps its arm |
| § unitParamBoundElab527 | R11U527_UNITBOUNDELAB_OFF | the same lookup, compiled for the elaborated instance | the ELABORATED packed bound that is a bare `$unit` parameter name keeps the clone's ref_typespec onto the parameter's typespec, named by the elaborated declaration (post-pass over the elaborated variables and nets: a bound constant with no typespec whose source text is a `$unit` parameter's name and whose value and size are its Rhs) | a name declared twice in `$unit`, shadowed by a parameter of the instance or generate scope, a value or size other than the Rhs; the definition view (golden keeps the ref_obj) |
| § unrefIfacePortedDefListed527 | R11U527_UNREFIFACEDEF_OFF | UhdmWriter.cpp:5181-5245: every parsed module is written into allModules (only unused library cells are skipped); `--top-module` reaches elaboration only | an UNREFERENCED module with an interface port gets its def view (slang reports one unreferenced only under an explicit --top); the default instance is parented at the root so its interface ports read unconnected, and each def-view port low_conn binds the module's own net of the port's name (golden TM t02) | a body that reads through an unconnected interface port (slang binds Invalid: `p.v`, TM t03, rggen's avalon/native adapters) stays unlisted |

`R11U527_OFF=1` drops the pass. Per-pass state: LawState.h section "Pass 527"
(unrefIfaceDefs527).

## Target rows (pristine 5da6720e2 vs pass 527)

| row | pristine | pass 527 | law / last first difference (golden vs ours) |
|---|---|---|---|
| generated/fx68k/fx68k | DIFFERENT | EQUAL | § unitParamConnClone527: fx68kAlu.sv:172 `.bAdd((oper != OP_SBCD))`, golden the Rhs clone UINT:6 size 32 with a ref_typespec onto the `$unit` localparam list's int_typespec 14:1-29:15, ours UINT:6 size 64 untyped |
| generated/hdlconv_std2017/hdlconvertor_std2017_p489 | DIFFERENT | EQUAL | § ansiContPortPrevUnpacked527: `logic[7:0] in1, in2, in_array [20:0]`, golden in_array a logic_net with the header's logic_typespec 12:42-12:52, ours an array_net with array_typespec 12:42-13:25 |
| generated/scr1/scr1 | DIFFERENT | DIFFERENT | closed: scr1_tdu.svh:36 `parameter bit [SCR1_CSR_ADDR_WIDTH-1:0] SCR1_CSR_ADDR_TDU_TSELECT` range (§ unitXFileBoundResolves527), scr1_dm.sv:116 `type_scr1_abs_err_e` members (the same rule as pass 526's § enumCastInitReduced526, which landed meanwhile; this pass's duplicate law and its EC grid were dropped at the rebase), scr1_tdu.svh:18 `SCR1_TDU_MTRIG_NUM = SCR1_TDU_TRIG_NUM` (§ unitXFileBoundResolves527, the init arm). Last first difference: the ELABORATED `logic [`SCR1_XLEN-1:SCR1_CSR_MTVEC_BASE_ZERO_BITS] csr_mtvec_base` (scr1_pipe_csr.sv:162, work@scr1_top_tb_axi.i_top.i_core_top.i_pipe_top.i_pipe_csr), right bound constant 162:13-162:42 UINT:6 size 32: golden carries ref_typespec (…i_pipe_csr.csr_mtvec_base) onto the int_typespec 27:11-27:23 of SCR1_CSR_MTVEC_BASE_ZERO_BITS, ours none.  § unitParamBoundElab527 abstains there: its text check reads the physical line, which the `` `SCR1_XLEN `` macro shifts; it needs the bound's syntax at the emitter site instead |
| generated/rggen/rggen | DIFFERENT | DIFFERENT | allModules: golden 20, ours 17 — rggen_avalon_adapter, rggen_avalon_bridge, rggen_native_adapter, unreferenced under `--top rggen` and interface-ported.  § unrefIfacePortedDefListed527 lists such a definition but abstains here: their bodies read through the unconnected interface ports (`avalon_if.read`), which slang binds Invalid and golden writes as hier_path over unbound ref_objs (TM t03).  Listing them without that writer took the row to SURELOG_ONLY (exit 4, `expression kind: Invalid`) and before the parent fix to SLANG_CRASH (slang's resolvePortConnections asserts a parent scope) |

## Grid (pristine / pass 527; EQUAL = uhdm-cmp and uhdm-strictcmp equal)

| grid | cases | pristine | pass 527 | where |
|---|---|---|---|---|
| CU continuation ports | c01-c07, c09-c11, c13-c15, c17-c20 | NOT_EQUAL (16), EQUAL c20 (`program`, 1) | EQUAL (17) | tests/probe |
| CU | c08 `b[1][0]`, c12 unpacked actual | NOT_EQUAL | NOT_EQUAL, the fallback restores slang's view (pristine bytes); residue: golden still drops the dimension, slang rejects the design without it | here |
| CU | c16 `input wire a [1:0], b` | NOT_EQUAL | STRICT_NOTEQUAL col (toward): the head's array_typespec starts at `wire` (1:16) in golden, at the name (1:21) in ours (not this law) | here |
| UP `$unit` param in a port actual | p01-p04, p06-p11 | NOT_EQUAL | EQUAL | tests/probe |
| UP | p05 module parameter (control) | EQUAL | EQUAL | tests/probe |
| UP | p12 `K = -6` | NOT_EQUAL | STRICT_NOTEQUAL (toward): the `$unit` param_assign Rhs constant spans 1:16-1:17 in golden, 1:16-1:18 in ours (not this law) | here |
| UE elaborated `$unit` bound | u01 `logic [31:Z]` in a child | NOT_EQUAL | EQUAL | tests/probe |
| UE | u02 top-level, u04 `wire [Z-1:0]` (controls) | EQUAL | EQUAL | tests/probe |
| UE | u03 untyped `parameter Z = 6`, `[Z:0]` | NOT_EQUAL | NOT_EQUAL: ours sizes the elaborated bound 64 (the earlier fold law), golden the Rhs clone's 32 with the ref_typespec | here |
| TM `--top top` | t01 plain (control), t05 instantiated (control) | EQUAL | EQUAL | here |
| TM | t02 interface-ported unreferenced modules | NOT_EQUAL | EQUAL | here |
| TM | t03 body reads `p.v` | NOT_EQUAL | NOT_EQUAL (abstains, the rggen residue) | here |
| TM | t04 `b(bi.agent p); a u(.p(p));` | NOT_EQUAL | NOT_EQUAL, closer (b listed, 101 -> 38 dump lines): a's def view, reached through b's default body, lists no port | here |
| XF two root files | x02 `$unit` param bound, x03 module net bound, x06 param init, x07 init + bound | NOT_EQUAL | EQUAL | here |
| XF | x01 cross-file enum cast (pass 526's law) | EQUAL | EQUAL | here |
| XF | x04 module localparam (control) | EQUAL | EQUAL | here |
| XF | x05 `typedef enum logic [W:0] {E0, E1}` | NOT_EQUAL | NOT_EQUAL: golden keeps the base range unreduced (ref_obj W) and sizes the members 1, ours 3 | here |

Runners (scratch, the same as the gate's producers): `grid.sh` = scripts/converge.sh
plus uhdm-strictcmp; `tgrid.sh` = `surelog -parse -nobuiltin -nocache
--top-module top dut.sv` vs `slang-uhdm dut.sv --nobuiltin --top top`;
`xgrid.sh` = `surelog -parse -nobuiltin -nocache -I<case> a.sv b.sv` vs
`slang-uhdm -I<case> a.sv b.sv --single-unit --nobuiltin`.

## Notes for the verifier

- § ansiContPortPrevUnpacked527 rewrites the parse tree (uhdm_main.cpp, right
  before the compilation): the dimension list is shared with the previous
  declarator (its parent pointer is left on that declarator).  Any error in a
  trial elaboration restores every declarator (one extra elaboration when the
  law fired).
- § unrefIfacePortedDefListed527 reaches `--top` designs only (uhdm2rtlil
  and Surelog-suite tests with `-top`, sv-tests rows with `:top_module:`);
  the measured uhdm2rtlil sample did not move.
- § unitParamBoundElab527 is a post-pass keyed on the bound's source text;
  the scr1 residue above is where that key fails.

