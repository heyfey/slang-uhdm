# Pass 840 (verifier): the size cast's width scope, attacked

Direction in every diff: LHS, `<`, `-`, golden = Surelog; RHS, `>`, `+` = ours.

## Prediction of the gate's movers (written before the gate)

- uhdm2rtlil `slang_issues/issue_1126_request_for_sign_compare_and_useless_v1`,
  both modes: CMP_NOTEQUAL -> CMP_EQUAL (the implementer's conversion, kept).
- No other status moves: no suite row writes a size cast whose width is
  bound from an instance body (a port connection or parameter override in a
  generate) or `$bits` of a module typedef in a generate block's process;
  the content scan may show byte moves only in rows that hold such a cast.
- `regressions=0` in every stage, no SLANG_CRASH row.

## Verdict

- `castWidthSiteScopeBind840` (implementer): KEPT, with a repair. Its
  scope search started from a scope whose syntax does not enclose the cast
  when the cast stands in a port connection or a parameter override (the
  connection is emitted from the child's instance body): the bind failed and
  the `$bits` call without its argument was written, exit 4 in the parse
  view and SIGSEGV in the elaborated view (UhdmAdjuster
  listenSys_func_call -> reduceExpr), the master's y03 and its reduced cell.
- `defGenProcCastWidthExpr840` (implementer): KEPT, with one abstention
  (below).
- `castWidthSiteClimb840v` (verifier, `R11V840_SITECLIMB_OFF`): new. Before
  the descent, a start scope whose syntax does not enclose the cast is
  left upward; an instance body is left to the scope its instance is
  written in. Site: `castSiteInnerScope840` (src/ExprEmit.cpp), the one
  search both of the implementer's laws call.
- `connWidthIterValue840v` (verifier, `R11V840_CONNWIDTHVALUE_OFF`): new. A
  width bound by the climb out of an instance body is the elaborated copy of
  a connection: golden writes an integer_typespec holding the value and no
  vpiExpr (gfor_portn_lpexpr UINT:5, gfor_portn_gvexpr UINT:1..3,
  gfor_portn_size UINT:3); a process of the same iteration keeps the
  operation in golden (gfor_comb_lpexpr).
- `defGenModTypedefAbstain840v` (verifier, `R11V840_DEFGENMODTD_OFF`): new.
  In the definition view of a generate block's process, `$bits` of a typedef
  of the MODULE stays an unfolded call in golden (t01, t06, t07); the
  implementer's law folded it to UINT:5, an object golden does not write.
  The law abstains there and the base's placeholder stays; a typedef of the
  generate block (t02), of a package (t03), a written type (t04) and a
  keyword type (t05) fold in golden and in ours.

## The crash grid (item a)

Generated grid X (bin/gengrid.py of the verifier's scratch): 4 scopes
(module, generate loop of 3, generate if, loop in loop) x 21 places (assign,
always_comb, always_comb block, always_ff, $display, function, task,
localparam, named and positional parameter override, defparam, named and
positional port connection, instance array connection, net declaration,
variable initializer, range, generate condition, case item, assertion,
concatenation) x 9 widths (`$bits(a[I])`, `$bits(a)`, `(P+1)`, `$clog2(P)`,
`(L+1)`, `(I+1)`, `$bits(t_t)`, `L`, `$size(a)`) = 756 cells, plus
Y (y01-y22 other places: package and class, interface, gate terminal,
interface port actual, mid hierarchy, first iteration uninstantiated,
function argument of a connection, let), T (t01-t10 typedef forms), Z
(z01-z08: bind, nested module, class parameter, program, generate in
generate, modport, instance array, parameter override), S (s01-s08
shadowing), L (l1-l4 let), the master's y01-y03 and the reduced cells
red a-j: 821 cells, every one with a golden, both views.

| binary | parse exit 4 | elab deaths (139) | elab exit 4 | STRICT_EQUAL parse | STRICT_EQUAL elab |
|---|---|---|---|---|---|
| base (pristine) | 146 | 79 | 67 | 288 | 320 |
| implementer (rebased) | 80 | 56 | 24 | 358 | 436 |
| verified | 2 | 2 | 0 | 397 | 475 |

The same counts with `--single-unit` (exit statuses only): base 146 / 79 /
67, verified 2 / 2 / 0. Five cells are exit 3 on every binary (slang
rejects the source: four instance-array cells of the template and y04).

The two deaths left are cases/K/l2_let_litcast and cases/K/y07_let_bits:
a cast whose operand is a let formal (`let w(x) = 8'(x);`). They die on the
base the same way; the cast's operand is lost in the let_decl body and in
the expansion, and reduceExpr dies in listenLet_decl. Another mechanism
(the let arm, not the width's scope); a crash that blocks a release:

    module top (input logic [7:0] b, output logic [7:0] y);
      let w(x) = 8'(x);
      assign y = w(b);
    endmodule

Golden writes a let_decl with operation 67 over an integer_typespec and
the operand ref_obj x.

No cell goes from STRICT_EQUAL on the base or on the implementer's binary
to anything else on the verified binary.

## Generality (item b)

- Scopes the search did not know: the instance body of a port connection
  or a parameter override (climb added), at every scope the instance is
  written in. Interface port actuals (y16) and gate terminals (y13) bind
  through the first iteration (golden writes the value): CMP_FAIL residues,
  no death, base died there.
- Each loop iteration: golden binds the width per iteration in the
  elaborated copies (values 1..3 for `(i+1)`); the elaborated process
  emission starts from currentGenBlkScope, the iteration itself; the
  definition view descends into the first instantiated iteration and golden
  shares one definition typespec. A loop whose first iteration is not
  instantiated (y11): STRICT_EQUAL.
- The scope search is the fourth place that looks for a scope (bindSc9,
  castSiteScope57 of pass 57, currentSubSym of pass 401, this one). It is
  written once for the two laws of this pass; with the climb it would serve
  the other three, not measured, not changed.
- The bare-name abstention of castWidthSiteScopeBind840: a boundary
  (golden builds unsupported_typespec K or logic_typespec, not the
  int_typespec the bound name would mint; p05 against p01).

## Objects by place (item c)

tools/probe/v11u828repro/bin/placed.py on every cell of the grid, base
against verified (1553 cells with both dumps) and implementer against
verified (1576): added past golden 0 in every cell. On the 77 cells where the
base wrote no database, verified against golden alone: 14 cells hold
objects golden lacks, all base gaps outside the width:
- instance-array connections (mod/gif/gfor/gnest instarr, 2/2/6/8 per
  cell): the ref_obj of the sliced actual, the same count in the lpbare
  width the laws do not touch;
- y10 (3): the folded `8'(N)` constant of each elaborated copy carries a
  ref_typespec golden lacks; the base writes the same on q1_mid_conn_litcast
  (the cell without the `$bits` cast);
- z01 bind (2): the bound operand's ref_obj and ref_typespec named
  work@top.d where golden names work@top.u.c.x.d (held otherwise; golden's
  own implicit net there).

## Residues (item g)

- g29, m12, m09 of the implementer: golden's module `logic_net
  work@top.k`. Surelog, minimal source (cases/K/r7_loopvar_bits_net):

      module top(output int o);
        always_comb for (int k = 0; k < 1; k++) o = $bits(o[k]);
      endmodule

  Golden: `\_logic_net: (work@top.k), line:2:55, endln:2:56`, vpiNetType 1,
  parented at the module, beside the loop's `int_var work@top.k`. k is
  declared (the for-loop variable, IEEE 1800-2017 12.7.1); 6.10 creates an
  implicit net only for an undeclared identifier in a port expression, a
  terminal list or the left side of a continuous assignment, never for an
  identifier in a procedural expression. A Surelog bug; the
  exporter does not mint the net.
- uhdm2rtlil slang_issues/issue_2029 (exit 4, `complex conditional`): a
  conditional over `matches` with a CONSTANT pattern; condPredShape511
  admits only patterns patternShape403 accepts, a top-level constant pattern
  is not one (cases/K/r7_matches_constpat):

      module top(output logic z);
        int x = 5;
        assign z = x matches 5 ? 0 : 1;
      endmodule

  Another mechanism, not this pass's.
- Other residues of the verified binary (the base was exit 4 or died on
  each): gfor_portn_size and gfor_portn_whole (definition view: a folded
  constant where golden keeps the call); gfor_netdecl_lpexpr (golden
  substitutes L's value in the elaborated copies, ours ref_obj L); clog2
  copies (golden substitutes P); disp and assert parse CMP_FAIL; y03
  interface generate (named_begin against begin); z07; t01, t06, t07 (base
  bytes); s07 (a name the child declares binds in the child, the base's
  binding).

## Switch-off identity and the merge (item e)

Byte identity, both views, `--nobuiltin`:
- pristine against verified with `R11U840_OFF=1,R11V840_OFF=1`: the 52 gate
  cases and 11 other cells of the implementer, the cases of passes 827,
  837 and 838 (1025 cells) and the 821 grid cells: identical in every cell
  where the base writes a database (1008 + 1025 and 737 + 816 + 5 exit 3);
  equal exit status in all, the cells where the base dies (17 and 79) die
  the same way.
- implementer (rebased) against verified with `R11V840_OFF=1`: identical in
  all 2050 merge cells and in every grid cell where the implementer writes a
  database; equal exit status everywhere.
- pristine against rebased with `R11U840_OFF=1` (the merge): identical in
  every merge cell (17 die on both).
- One switch of the verifier off at a time against the implementer:
  `R11V840_SITECLIMB_OFF` leaves only the typedef abstention's cells moved
  (t01, t06, t07, the gen-block tdbits cells); `R11V840_CONNWIDTHVALUE_OFF`
  and `R11V840_DEFGENMODTD_OFF` keep the climb's repairs (no death).

The master's cells: y01 base 139/4, implementer and verified exit 0
(CMP_FAIL, the same bytes); y02 exit 0 on all three, unchanged
(STRICT_NOTEQUAL elab, CMP_FAIL parse); y03 base and implementer 139/4,
verified exit 0 (CMP_FAIL); the reduced cell (cases/C/rb_gen_port_bits_elem)
base and implementer 139/4, verified STRICT_EQUAL both views.

## The suites' elaborated view (item d)

Base and verified, `--elabuhdm`, every both-compile row of the Surelog suite
(default command lines, Earlgrey, Opentitan, black-parrot and UVM rows left
out: 3611 rows run) and of sv-tests (EQUAL, DIFFERENT and STRICT_NOTEQUAL
rows, 1803 run): deaths 0 on both binaries; 9 rows exit 4 and 2 exit 3
(Tnoc, sv-tests generated/tnoc) the same on both; every other database
byte-identical. 970 rows whose command line reads the bundled UVM (the
GoogleSet chapter-18 rows and sv-tests UVM rows the name filter missed)
were skipped once seen; 9 of them had run: 3 exit 3 on both, 6 exit -9 or
timeout under the 8 GB cap on one or both binaries (the machine's memory
under the UVM package, not a death of the exporter).

## The neighbours (item f)

The probe directories of passes 27 57 97 113 124 131 151 154 246 292 294 298
401 405 407 411 415 416 506 536 668 753 827 (3546 cells, both views),
pristine against verified: 3525 identical per view; 20 differ only as exit 3
(slang rejects, no database); one moved: v11u506repro VD/d17_genif_func
(a `Cfg.VLEN'(a)` width in a generate-if process), CMP_FAIL before and after,
d206 -> d163 against golden: the base's unsupported_typespec is golden's
logic_typespec now (defGenProcCastWidthExpr840). Right before and wrong
after: 0.

## The gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary: exit 0, probe regressions=0 (78 new cases EQUAL), Surelog
regressions=0 conversions=0, uhdm2rtlil regressions=0 conversions=2
(issue_1126 both modes, CMP_NOTEQUAL -> CMP_EQUAL), sv-tests regressions=0
conversions=0; no SLANG_CRASH row. As predicted. (A first run read the same
rows and exited 1 only because tests/LAWS.md was stale after residue cases
were added; the index was regenerated and the gate run again.)

Content scan against the control of the base: 82 rows moved, 78 ONLY_SWEEP
(the pass's new cases), 2 RAW_STRICT_EQUAL (bytes only), and 4 NOT_EQUAL:
- issue_1126 both modes: the converted row.
- Earlgrey_f49474bc both modes (CMP_NOTEQUAL before and after): the first
  difference is tlul_sram_byte.sv:725 `top_pkg::TL_SZW'(AccessSize)` in a
  generate-if block's always_comb, the base's unsupported_typespec
  `top_pkg::TL_SZW` against the pass's loc-less int_typespec UINT:2. Golden
  on the minimal source (package-scoped width in a generate-if process,
  verifier scratch E/e3) writes the loc-less fold: e3 base CMP_FAIL,
  implementer and verified STRICT_EQUAL. Toward golden.

## No independent verifier of the verifier's fixes

The three fixes above were written by this verifier; they were checked on
the grid and the gate, not by a second agent.

## Landing check (master, land-change 1a)

The verified patch applied on the head, which holds pass 841 beside the
verifier's base (the merge was clean, and the source and the 201 new
files read as in the verifier's tree). The tree's build is the landing
binary. Base binary: the head's build.

- 223 held-out cells of earlier landings (221 with a golden in the
  elaborated view) keep the base's bytes in both views.
- The master's cells written before the implementer's report was read
  (`landing/z01` to `z03`) and the cell reduced from z03 (`landing/z04`:
  an instance in a generate loop whose parameter override and port
  connection are width casts by `$bits(a[i])`). In the elaborated view
  the base dies on z01, z03 and z04 (signal 11). The landing binary
  writes a database for each. They are not equal yet. In the definition
  view the three move toward golden (598 to 528 and 76 to 68 lines of
  dump difference). z02 keeps the base's bytes.
- The pass's 104 cells in four views (the two views, each also as a
  single compilation unit, which reads as its view in every cell). The
  78 gate cases read STRICT_EQUAL. In the definition view 56 were not
  equal on the base and 22 keep their bytes. In the elaborated view 29
  were not equal, the base died on 27 and 22 keep their bytes. Of the 26
  evidence cells, in the definition view 9 move and 17 keep their bytes.
  In the elaborated view 2 move, 15 keep their bytes, 7 on which the
  base died have a database now, and 2 die on both binaries.
- Runs that die in the elaborated view over these cells: 36 on the base,
  2 on the landing binary. The 2 are `K/l2_let_litcast` and
  `K/y07_let_bits`: a cast whose operand is a formal of a `let`
  declaration. The base dies on them the same way. This is a crash with
  another cause and it stays open.
- By object keys, over the views in which both binaries write a
  database: 89 nearer to golden, 78 the same, 5 further. The 5 are
  `C/gfor_netdecl_lpexpr` (both views), `C/gfor_portn_whole`,
  `C/y13_gate` and `C/y16_ifc_inst_conn` (definition view). On each the
  base stopped with an error (`expression kind: Invalid`) and wrote the
  `$bits` call without its argument. The landing binary ends without an
  error and writes the call with its argument, where golden holds the
  folded width. These are the verifier's named residues (a width in a
  net declaration, a whole array, a gate terminal, an interface
  instance's connection). The same reading holds for the keys above
  golden's and the base's count in `D/d06_bits_param` and
  `C/gfor_portn_size`: the argument of a `$bits` call golden folds.

### The landing gate

Passes 840 and 842 were gated together: one full gate of five stages on
the build of the tree that holds both (exit 0), against the head's
baselines. This pass's part of it:

- probe: `regressions=0 conversions=1 changes=5 only-fresh=253
  only-committed=0`: 78 of the fresh cases are this pass's. The
  conversion, the changes and the other 175 cases are pass 842's.
- surelog: `regressions=0 conversions=2 changes=0`: pass 842's.
- uhdm2rtlil: `regressions=0 conversions=8 changes=0`: slang_issues
  issue_1126 in both modes is this pass's, the other 6 are pass 842's.
- downstream: `regressions=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

The content scan against the sweep of the head lists, beside the
converted rows and the cases, Earlgrey_f49474bc in both modes, which
stays open. By object keys in the default mode it gains 14 keys of
golden (746834 keys only golden has before, 746820 after) and loses
none. 6 typespecs named by a width's text (`MaxKeyLen - 384`,
`top_pkg::TL_SZW`) that golden does not hold are gone. 8 objects stand
in their place that golden does not hold at that place: 6 constants and
2 int typespecs without a parent, the value of a width bound at a
connection. Nothing else moved.
