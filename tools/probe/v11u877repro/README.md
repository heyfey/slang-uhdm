# Pass 877 (verifier): names in the hierarchy

Direction: golden = Surelog v2.3; base = the pushed head 4c64e98305 (its
build); implementer = the implementer's delivered patch rebuilt on that base;
verified = the implementer's patch with the fixes below. Cells run in both
views (definition, `--elabuhdm`) with the harness's accept options. Keys:
type, name, line:col, parent type and name; `go` keys only golden has, `oo`
keys only ours has, NEW a key ours has more often than both golden and the
base.

## Verdicts

| law | verdict | site |
|---|---|---|
| § unknownInstPathRead877 | ACCEPT-WITH-FIX | ExprEmit.cpp `unknownInstPath877`, the Invalid arm's goto into the HierarchicalValue arm. Written once: on the base nobody writes a read through an unknown module's instance. |
| § hierPathTokenText877 | ACCEPT-WITH-FIX | ExprEmit.cpp, the HierarchicalValue arm's token-text loop. The rule is written twice: the older text is pass 848's post-pass `escPathNames848` (uhdm_main.cpp, § escapedPathNames848), which renames paths and elements in the finished database. Measured on 24 cells (848's B cases, ht1, ht2, x14, the H1 cases): with R11U848_ESCPATHNAME_OFF=1 the base moves 10 (definition) and 9 (elaborated) of them; the verified binary moves none. So with 877 on, 848's post-pass is a no-op there. A merge pass can remove it after a full byte check. |
| § hierPathHeadIndexExpr877 | ACCEPT | ExprEmit.cpp, the HierarchicalValue arm's head-index code. Written once. |
| § genBlkSurelogCount877 | ACCEPT-WITH-FIX | ModuleEmit.cpp `genBlkShift877`, `genExtName877`. The rule was written twice: the older text is `shiftGenName9` / `unnamedStmtBlocks9` (wave 55) and `genResetName9`'s v1.87 reset (dead under § genBlkPerParent543). With the law on, both are dead text; the law with the fixes is a superset on every measured cell. |

## Fixes (each under its own switch; R11V877_OFF=1 turns them all off)

| law | switch | site | what golden shows |
|---|---|---|---|
| § genBlkLabelCounts877v | R11V877_LABEL_OFF | genBlkShift877 `blocks` | a labeled unnamed block `nb: begin` counts like an unnamed one; only a block name `begin : nb` stops the count (gv01: golden genblk2, implementer genblk1, base genblk2) |
| § genBlkUserName877v | R11V877_USERNAME_OFF | genExtName877 | a block the source names `genblk1` keeps that name (gv02); the implementer renamed it. `isUnnamed`, not `name.empty()` (slang's --allow-genblk-reference fills `name`) |
| § genBlkBareUnnamed877v | R11V877_BAREBLK_OFF | genBlkShift877 | a bare unnamed generate block takes counter+1 and does not step the counter (gv03, gv04, gv05) |
| § genBlkBareSpan877v | R11V877_BARESPAN_OFF | emitBlock | such a block spans begin..end, not its first member (gv03; pair gv11 where an unnamed if block spans its member) |
| § genBlkBareInstName877v | R11V877_BAREINST_OFF | genExtName877, `bareInstName877v` | a bare unnamed generate block that holds an instance is named by the first instance inside it (gv10 `u`; t_interface_gen5 `my_intf`) |
| § genElseIfArmWrap877v | R11V877_ARMWRAP_OFF | module-scope wrap code, `armWrapIf877v`, genBlkShift877 | once the number is shifted, golden wraps the taken begin arm of an else-if, and the arm of an if written directly as another if's body (then arm, else arm, bare statement), in a scope `genblkN` over `genblk1`; unshifted (genblk1 over genblk1) the wrapper is spliced out (gv08). The else arm of an else-if is not wrapped (gv15). A wrapped begin arm keeps its left side bound except the then arm of a directly nested if (gv13 against x12). Inside a generate block the fix abstains and keeps slang's number (gv09, residue) |
| § unknownInstPathLeafSel877v | R11V877_LEAFSEL_OFF | unknownInstPath877 | a select on the leaf (`u.v[1]`, `u.v[3:0]`) abstains: the implementer wrote a bit_select with an unparented constant and ref_obj `v[3:0]` (ui2, uv01) |
| § unknownInstPathTaskEnable877v | R11V877_TASKEN_OFF | unknownInstPath877 | `u.t;` as a statement is a task enable (golden method_func_call); the implementer wrote a hier_path (ui3, uv02) |
| § hierPathRootHead877v | R11V877_ROOT_OFF | the token-text loop | a `$root` head is its keyword and the escaped element after it its value (x16, hv01; pair hv02 plain) |

## Item (a): one rule or two; rule against shape

Tables: golden / base / implementer / verified, both views.

1. Counted blocks before an unnamed if (ga1, gv07: twenty modules over every
   statement, construct and scope axis): golden genblk2..genblkN per parent;
   base genblk1 (18 go, 18 oo keys); implementer 2 modules wrong (the labeled
   block m16, m50, m51 and the bare block m42, m56, m57, the user name m24,
   m41); verified 0/0. Golden's rule: Surelog's per-parent counter counts
   every unnamed or labeled begin/fork block reached before the construct,
   procedural ones included, and a bare unnamed block reads counter+1
   without stepping it.
2. Escaped path elements (ht1, ht2): golden writes an element's value
   (`\a ` as `a`) and spans name+6; base 37/46 keys off in ht1, implementer
   and verified 8/6 (left: `\u.v .f(1)` is another writer's func_call, the
   leaf select `u.\v [1]` is x14); ht2 equal in all three (848's rename
   already gives it). Golden's rule: an element is named by its identifier's
   value in every position.
3. Head index (hi1, hi2, hv03): golden writes an operation index of the
   first element as an operation under the bit_select; base folds it (28/7
   in hi2), implementer and verified 0/0. Golden's rule: the index
   expression of the head element is written as the source writes it. hi1's
   NEW keys are golden's decompile quirk (`g[[0]]`, `g[]`) in the hier_path
   name, not a structure ours lacks.
4. Paths through an unknown module's instance (ui1..ui6, uv03): golden writes
   the hier_path with ref_obj elements; base drops it (12 go in ui1);
   implementer 0/0 in scopes, but wrong on leaf selects and task enables;
   verified abstains there. Golden's rule: a read through an instance of an
   undefined module is a hier_path of plain ref_obj elements.

The number is one rule (Surelog's per-parent counter). `shiftGenName9` /
`unnamedStmtBlocks9` (whose comment "Inside a generate scope Surelog does NOT
count them" golden contradicts: g11-g13, m26-m28) and `genResetName9`'s
reset stand only with the law off. A merge pass should remove them. The
else-if wrap is the same counter: the wrapper takes the shifted number and the
arm genblk1, and Surelog splices them when the names are equal (543's hoist).

## Item (b): the three 611 cells

tools/probe/v11u611repro/cases/VC/v13, landing/c05_nested_gen,
landing/y_c05_nested_gen: base CMP_FAIL in both views; verified definition
view STRICT_NOTEQUAL on one field, elaborated view STRICT_EQUAL. The one field
is the full name of ref_obj `N` in `h[N - 1]` (8:24): golden
`work@dut.g[N - 1].h[N - 1].r.h.N`, ours `...r.N`. The base has no such
object (the index is folded). Keys, definition view: v13 base 13/7 to 5/5,
c05 13/7 to 5/5, y_c05 22/13 to 10/10, new=0. Moved by
§ hierPathHeadIndexExpr877 alone (only R11U877_HEADIDX_OFF gives the base's
bytes). The elaborated view's NEW key (an operation at 8:17 under the
hier_path) is a key-reader artifact: strict reads the view equal.

## Rows left

| row | first difference | mechanism |
|---|---|---|
| Verilator/t_interface_gen5.v | golden lists the bare block's cont_assign `my_intf.val` (34:17) in its gen_scope; names now golden's (8/10 to 4/6 keys) | bare block members (gv03's A clause) |
| YosysTests/frontends/read_verilog_generate/top.v | ours writes gen_scope_array genblk2 for an empty case item (125:12) | M5, empty case item |
| Verilator/t_var_xref_gen.v | strict full name and end of a bit_select element in the elaborated clone (golden `work@t.i_mem.cxrow_inst[0].cmem_xrow[0].cxrow_inst` 21:17-21:30, ours `i_mem.cxrow_inst[0]` 21:27) | M6 |
| Verilator/t_interface_gen12.v | the same on `bar.foo.my_gen_block[0]` | M6 |
| Icarus/ivltests/const3.v | full name of a ref_typespec under a constant | M7 |
| Verilator/t_cast.v | full name of a cast's ref_typespec | M7 |
| Verilator/t_inst_signed.v | ref_typespec full name `work@t.sub` against ours `work@sub` | M7 |

FIFO36E1 and FIFO18E1 move toward golden (174/63 to 170/59, new=0).

## Residues (tools/probe/v11u877repro/cases)

- GV/gv02_username: the user-named block keeps its name (right); the cell is
  not equal by other objects.
- GV/gv03..gv05: numbers and spans golden's; golden does not list a bare
  block's continuous assignments in its gen_scope.
- GV/gv09_elseifnested: an else-if arm inside a named generate block; golden
  wraps it, the fix abstains (base bytes).
- GV/gv11_ifnotbare: equal; the pair of the span clause.
- GV/gv12_directnone: a bare-statement arm of a directly nested if with
  nothing counted; definition view not equal by the LHS binding
  (golden unbound, ours bound), elaborated equal.
- HV/hv04_midop: `top.g[0 + 1].h[1].y` from another module; golden writes
  bit_select g with the operation, base and verified a ref_obj.
- UV/uv01_leafsel, uv02_taskenable: abstentions of the fixes (base bytes).
- UV/uv04_genhead (`gb.u.s`), uv05_knownhead (`k.u.s`): the law abstains.
- The implementer's residues: x03, x14, x18 stand; x09, x12, x16 are equal
  with the fixes.

## Surelog bug (not filed)

A macro that expands to an escaped identifier after a dot (`` u.`EL `` with
`` `define EL \v ``) is a syntax error in Surelog; slang accepts it (IEEE
1800-2017 22.5.1: the macro text is substituted before the tokens are read,
and 5.6.1 allows an escaped identifier as a hierarchical element). The cell
was reduced to drop those lines.

## Checks before the gate

- Implementer grid (75 cells): the 66 equal cells stay equal in both views.
- Verifier cells: 14 gate cases under tests/probe/v11u877repro, all
  STRICT_EQUAL in both views on the verified binary.
- Neighbours (5700 cells, both views, verified against the base): the same
  movers as the implementer's binary plus the 877 directories; nothing moved
  from right to wrong. No death (every exit 0 or 4, the known 3 and 5).
- Switch-off identity (165 cells: every case of both pass directories, the
  attack grid, the neighbour movers): R11U877_OFF=1 gives the base's bytes;
  every switch off by name gives the base's bytes; R11V877_OFF=1 gives the
  implementer's bytes.
- vg.sh on the 23 rows (golden cache hits only): the 19 conversion lines
  reproduced; no other status moved.

## Predicted movers of the gate (written before it)

- probe: new rows only (the cases of r11u877repro and v11u877repro, all
  EQUAL); regressions=0, conversions=0.
- surelog: the implementer's 19 conversion lines (dotinid, mangle_1, BUFR,
  fsm_tb, simple_interface_tb, struct_tb in both modes; Yosys/sva/basic05.sv
  and YosysTestSuite/sva/basic05.sv in both modes; t_gen_index,
  t_gen_intdot2, t_tri_ifbegin in default mode); nothing else.
- uhdm2rtlil, svtests: regressions=0, conversions=0.
- Content scan: the conversions, the new cases, FIFO36E1/FIFO18E1 and
  Ariane2024 (the implementer's), t_interface_gen5 (names now golden's).

## The gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the verified
binary, exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=80 (66 cases of
  r11u877repro, 14 of v11u877repro, all EQUAL).
- evidence: runs=147332 deaths=4, all four known (slang v12.3 std::get,
  r11u853 / v11u511 cq04); none the base lacks.
- surelog: regressions=0 conversions=19, exactly the predicted lines.
- uhdm2rtlil: regressions=0 conversions=0.
- svtests: regressions=0 conversions=0 changes=0.

Content scan against the control sweep of the base (base871): 109 rows moved.
80 are ONLY_SWEEP (the new cases). 29 are NOT_EQUAL: the 19 conversions, plus
these rows, read against golden (keys go/oo, base then verified):

- FIFO36E1 and FIFO18E1, both modes: 174/63 to 170/59, new=0.
- Ariane2024 default: go 101397 to 101328, oo 9375 unchanged, new=0.
- Verilator t_interface_gen5: 8/10 to 4/6, new=0.
- t_interface_gen7: 28/42 to 14/28, new=0.
- t_interface_gen11: 18/23 to 16/21, new=0.
- t_gen_for: 27/23 to 24/22, new=0.
- t_interface_gen6: 22/4 to 19/1, new=1. The base already folds golden's two
  nested bare blocks (39:7 and 40:3) into one scope at 40:3 under the module,
  named genblk3. Verified names it `my_intf`, golden's name for that block, so
  the one NEW key is that object with the base's wrong parent. This is no name
  golden lacks.

Two rows are RAW_STRICT_EQUAL: the probe case r11u123canon t07 and the sv-tests
row tnoc. On both, R11U877_OFF=1 gives the verified binary's bytes, so the pass
does not move them. tnoc differs from the control only by the path of its work
directory.

## Landing check (master, land-change 1a)

The verified patch moved onto the head that holds pass 876 (the
verifier's base was one landing older) without a conflict; the base
binary is that head's, both views, the collection on. The two sources
hold exactly the verifier's delta.

Held-out cells of the master (`landing/z01` to `z04`): hierarchical
names as system-task arguments and through a generate loop (z01);
escaped identifiers as instance, net and block names, read through the
hierarchy (z02); unnamed generate blocks of several kinds (z03);
typedef names (z04). z01, z03 and z04 are STRICT_EQUAL on both binaries
in both views. z02 is not equal for uhdm-cmp on the base and
STRICT_NOTEQUAL on the patched binary in both views, nearer golden (59
differing dump lines before, 8 after; 134 and 16 in the elaborated
view; no key only one side has is left): what is left is one end
column, the named block `begin : \blk+0`, which golden ends at 10:30
and ours at 10:24. That is the place of an escaped block label, not a
path element: a lead for the passes on places.

Deaths: the patched binary was run on every source of the pass's four
directories (105 sources) in both views: exit 0 on every one.

Held cells (the landing cells of the earlier passes, 328 a view): every
one holds the same objects before and after in each view. One of them,
`v11u848repro/landing/z02` (escaped path elements), is written in
another byte order and reads the same in every dumped line, every
object key and every strict field: its path elements are now written
by § hierPathTokenText877 where pass 848's step wrote them after the
export. `v11u844repro/landing/z04` has no database on either binary,
and Surelog dies on two cells in the elaborated view (`v11u771repro/
landing/z02`, `v11u793repro/landing/z03`), as on the base.

Own cells (101 a view): the 80 gated cases are STRICT_EQUAL after in
both views. Of the 21 evidence cells, three that were not equal for
uhdm-cmp are STRICT_EQUAL after. By object keys 112 cell views are
nearer golden, 90 the same, none further; no cell view holds a reached
object above golden's and the base's count.

### The landing gate

One gate for this pass and pass 878, which landed in the next commit:
the landing binary holds both, all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=331 only-committed=0
    evidence    runs=148364 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=35 changes=1 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part, by the rows its verifier's gate read the same way:
the 19 lines of the Surelog stage named above and the 80 fresh probe
cases (66 of the implementer, 14 of the verifier), all EQUAL. The
other 16 lines, the changed row and 251 cases are pass 878's. Content
scan against the control sweep of the head: the 377 moved databases are
the 109 this pass's verifier names and the 268 pass 878's verifier
names, and none else.

Thirty-four more databases change bytes and read equal to the control's
in every field the two comparators read: thirty cases of pass 848
(escaped path elements) and Icarus escape1.v and escape3.v in both
modes. Their path elements are now written by § hierPathTokenText877
at the write, where pass 848's step wrote them after the export: the
objects are the same and are created in another order.
