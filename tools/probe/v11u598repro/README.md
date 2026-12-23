# Pass 598, verifier (v11u598repro)

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.
Base a6aef50d1; the implementer's patch (tools/probe/r11u598repro) applied
unchanged.  The verified binary is the implementer's final binary (same md5;
no source change by the verifier).

## Verdict

| law | switch | verdict |
|---|---|---|
| § methRecvIdxBare598 | `R11U598_METHRECVIDX_OFF` | ACCEPT |
| § incDecBlkLocalInOpaqueBody598 | `R11U598_INCDECBLK_OFF` | ACCEPT (one named gap, inherited from § incDecBindSym21: abstention below) |

No break was found: no held-out cell where the patch removes a binding
golden has or adds one golden lacks.  No verifier fix, no `R11V598_*` switch.

## Reproduction (own build of the patch at a6aef50d1)

- Patched binary md5 equals the implementer's final binary.
- Implementer's 101 cells (95 under tests/probe, 6 residues): patched 95
  STRICT_EQUAL, 6 residues not equal (`c_top_with` STRICT_NOTEQUAL, the other
  five uhdm-cmp different); pristine MI 37 STRICT_EQUAL / 40 not, UVM 2 not.
  ID: pristine 11 STRICT_EQUAL / 11 not (the README says 10 / 12; every ID cell
  is STRICT_EQUAL on the patched binary either way, a counting difference).
- The 6 residues: the receiver index is bare in golden and in the patched
  output (`c_top_with`, `n_idx_call`, `n_this` checked by hand; the reference
  sits under another parent in golden, so the key-based comparator cannot pair
  it).
- refcmp.py checked by hand on MI/c_top_bi (golden `ref_obj j` under
  `hier_path qq[j].size` with no vpiActual; pristine bound to `io_decl j`;
  patched bare).
- BuildUVMPkg (surelog corpus, default mode, by hand with verify_golden.py):
  patched CMP_EQUAL; `R11U598_METHRECVIDX_OFF=1` CMP_NOTEQUAL;
  `R11U598_INCDECBLK_OFF=1` CMP_NOTEQUAL.  The conversion is this pass and
  needs both laws.

## Switch identity

On all 345 cells (the implementer's 101, the verifier's 244 held-out and
context cells run before the slim cases): `R11U598_OFF=1` and both switches
together give the pristine binary's bytes in 345 of 345.  Each switch alone:
65 cells (the ID law's) equal pristine with `R11U598_INCDECBLK_OFF` and the
patched bytes with `R11U598_METHRECVIDX_OFF`; 105 cells (the MI law's) the
reverse; 175 cells do not move.  No cell needs both switches.

## Scan of the committed probe cases

5,994 committed cases under tests/probe (every case holding `]` followed by a
member or method name, or an inc/dec together with a for / foreach / case;
fenced list applied; this pass's own cases excluded) run with the pristine and
the patched binary: 0 databases change.

## Held-out grid (tools/probe/v11u598repro/gen.py, vgrid.sh, ref3.py)

A cell is judged by every reference the patched binary writes differently
from pristine (vpiActual added or removed) against golden's reference at the
same key (header and parent).  "golden-differs" = cells where pristine's
reference disagrees with golden's on that law's construct.

| axis | cells | golden-differs (pristine) | reproduced by the patch | breaks | notes |
|---|---|---|---|---|---|
| MIcall: size exists num sum len substr toupper name next randomize triggered, no-paren `size`, `.min().size()`, member then call (`sq[j].q.size()`, `oh.qa[j].size()`), 2-D receiver, first(k), user method, mailbox, semaphore; statements push_back pop_front insert sort delete | 28 | 16 | 16 | 0 | user method / mailbox / semaphore: golden bare, ours bare before and after (another builder; its vpiParent differs from golden's, pre-existing) |
| MIidx: formal, output, local, block local, property, `this.` property, static, localparam, enum constant, `j + 1`, ternary, literal, for / foreach variable, string key, class-handle key, 2-D both indices; each against its bit-select twin | 21 | 8 | 8 | 0 | property / static / enum / for variables: golden and ours agree before and after |
| MIpos: statement, if, else-if, while, do-while, repeat, case condition, case item, for init / cond / step, `$display` arg, user-call arg, task-call arg, rhs, lhs index, return, var initializer, assert, wait, inside for / foreach / case body, ternary arm, if body, `!`, `&&` | 29 | 12 | 12 | 0 | in-body / rhs / return / for header / lhs index: no change, golden agrees |
| MIcomp: call argument (formal, property), second read outside the brackets, local root, two receivers | 6 | 6 | 6 | 0 | the argument and the second read keep golden's binding |
| MIsub: in-body, static, task, constructor, parameterized class, out-of-body, `$unit` function / task, package function, uninstantiated / instantiated interface, module function, program, `initial`, `always_comb`; if / else-if / call arg / bit-select twin | 58 | 25 | 25 | 0 | package / module / initial / out-of-body bind late: kept bound |
| MIx: class inside module / interface / program / package; inout and ref formals; process element | 14 | 7 | 7 | 0 | |
| IDop: `x++ ++x x-- --x`, `+=`, `= x + 1`, `<<=`, rhs, bit-select, index, inside an index, struct member, object member, local array with formal index, for step | 15 | 5 | 5 | 0 | only the four inc/dec forms and an index bind in golden |
| IDdep: block directly in body; if / while / do / repeat / forever between block and statement; if between body and block; for in for; case in foreach; foreach / case / default item direct; block outside (foreach, case, two levels); nested unnamed blocks; named in unnamed and unnamed in named; while / if / repeat / do bodies; fork | 28 | 20 | 19 | 0 | gap: unnamed block inside a named block (abstention) |
| IDloc: integer byte logic[3:0] real shortint, static, automatic, initializer, two declarators (either order), for init variable, subroutine local, property, formal, two blocks | 15 | 11 | 11 | 0 | |
| IDsub: the 14 subroutine contexts of MIsub x (for, case-with-while, subroutine local) | 42 | 18 | 18 | 0 | module / initial / out-of-body / package: golden and ours agree already |
| IDx: class inside module / interface / program / package; depth-0 named-block twin | 10 | 5 | 4 | 0 | the depth-0 twin is the inherited gap |
| total | 266 | 133 | 131 | 0 | |

(The instantiated-interface cells hold one unrelated difference on both
binaries, a class-typed associative key `obj_c` that golden binds to a net;
not counted.)

Coverage: § methRecvIdxBare598 74 of 74 cells where golden leaves a receiver
index bare and pristine bound it; § incDecBlkLocalInOpaqueBody598 57 of 59
cells where golden binds and pristine was bare (the two misses are the
abstention).

## Clauses (verifier additions in tools/probe/r11u598repro/CLAUSES)

§ methRecvIdxBare598 (golden-bound twin first): constructor (`new_bsel`,
`new_c`), case item expression (`casei_*`), do-while condition
(`dowhile_*`), class inside a module (`modcls_*`), program function
(`prog_*`), ref formal (`ref_*`), both indices of a 2-D step (`d2_*`), a
string method (`str_sel`, `str_len`), an enum method (`ename_sel`,
`ename_c`).  "Built-in" is not a golden boundary of bareness: golden leaves
`oo[j].getv()`'s index bare too, but that receiver is built by another
builder and is bare on both binaries, so the law has nothing to reproduce
there.

§ incDecBlkLocalInOpaqueBody598 (golden-bound cell first): an `if` inside
the block keeps the binding, a `for` does not (`if_in`, `for_in`; `rep_in`
and `do_in` bind too); a block opened outside a case default item
(`case_dflt`, `case_dflt_out`) and outside a foreach body (`fe_in`,
`fe_out`); a fork (`fork_blk`, `fork_out`); the block is unnamed under an
`if` inside the body (`if_between`, `if_between_nmd`); a subroutine local
stays bare in a constructor (`new_for`, `new_forsub`) and a program function
(`prog_for`, `prog_forsub`).  Coverage cases without a pair: `nmd_in_unn`
(a named block inside the unnamed one: golden binds, patched binds),
`real_loc`, `static_loc`.

Abstention (A): a local of an unnamed block nested in a named block
(`for (...) begin : nb begin int cur; cur++; end end`): golden binds
`nb::cur`, ours bare.  The same holds at depth 0 (pristine is bare there
too): § incDecBindSym21 (pass 21) rejects any named ancestor.  Residues
`tools/probe/v11u598repro/cases/ID/unn_in_nmd`, `top_unn_in_nmd`: the first
difference is that reference's vpiActual alone.

## Cases

`tests/probe/v11u598repro/cases/MI` (18) and `cases/ID` (19): each
STRICT_EQUAL on the verified binary.  Residues:
`tools/probe/v11u598repro/cases/ID` (2).

## Prediction (written before the gate)

Gate: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary.

- probe: regressions=0, conversions=0, changes=0; only-fresh = 95 + 37 = 132
  (this pass's cases).  The scan above found no committed case whose bytes move.
- surelog: regressions=0; conversions=2: BuildUVMPkg default and testflags,
  CMP_NOTEQUAL -> CMP_EQUAL.  MiniAmiq, Scoreboard, SeqDriver, SimpleUVM may
  move bytes, verdict unchanged.
- uhdm2rtlil: regressions=0, no mover.  Neither law fires in a module
  function, an `initial`, an `always` block or an instantiated module's
  subroutine (MIsub / IDsub `mod`, `init`, `mod_acomb` cells do not move);
  only classes, `$unit` subroutines, programs and uninstantiated interfaces.
- sv-tests: regressions=0; the implementer's 133 conversions exactly:
  `uvm/uvm_files` and `generated/uvm-examples/apb_protocol_monitor`
  DIFFERENT -> EQUAL; 131 UVM rows (chapter-16 24, chapter-18 63,
  generated 33, testbenches 11, all `-uvm` / uvm-examples) DIFFERENT ->
  STRICT_NOTEQUAL.  No non-UVM row moves.

## Gate (verified binary; exit 0)

    probe       regressions=0 conversions=0   changes=0 only-fresh=132 only-committed=0
    surelog     regressions=0 conversions=2   changes=0   (BuildUVMPkg default, testflags: CMP_NOTEQUAL -> CMP_EQUAL)
    uhdm2rtlil  regressions=0 conversions=0   changes=0
    sv-tests    regressions=0 conversions=133 changes=0

Predicted against observed: equal in every stage.  The 133 sv-tests movers
are the implementer's list exactly (2 to EQUAL, 131 to STRICT_NOTEQUAL); no
non-UVM row moved.  Two TIMEOUT rows (surelog `Google` testflags, sv-tests
`generated/uvm-examples/uvm_tb_build_ss_tb`) are TIMEOUT in the baselines too.

Rows whose database moved with the verdict unchanged:
- uhdm2rtlil: none.  Every row's command rerun with the pristine binary
  (default mode): 1,550 dumps identical, 107 rows without a database (slang
  rejects them).  No downstream verdict can move.
- surelog: none besides BuildUVMPkg (8 dump lines).  MiniAmiq, SeqDriver,
  Scoreboard, SimpleUVM dumps are identical (they compile Surelog's
  uvm-1.2, which these constructs do not reach).
- sv-tests: the 19 UVM rows that stay DIFFERENT (17 uvm-examples rows and
  chapter-16 `16.2--assert-uvm`, `16.2--assume-uvm`) compile the same package
  as `uvm/uvm_files` (EQUAL).  Read on `generated/uvm-examples/uvm_test_init`:
  uhdm-cmp's first difference moves from `io_decl (rhs)` uvm_copier.svh:107
  (pristine, step 3's head) to `method_func_call (max)` in `hier_path (q.max)`
  uvm_printer.svh:1527 (verified): toward golden.

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 596, 597, 583 and 599 (one
conflict, both sides kept: the state appended at the end of
src/law/LawState.h). Judge: the dump lines the landing binary adds or
removes against the base binary (the head), each counted in golden
v1.94 (ids and source directories removed); a line added that golden
lacks, or a line removed that golden has, is a break.

Pairs rerun (lines changed / against golden):

| pair | the law's cell | its twin |
|---|---|---|
| MI/c_top_bi / MI/c_top_bsel (a method call's receiver index against a bit select's) | 2 removed, golden lacks both, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| MI/x_cls_idx / MI/x_mod_idx (a class method against a module function) | 2 removed, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| v MI/d2_c / MI/d2_bsel (both indices of a two-dimension step) | 4 removed, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| ID/i_for_blk / ID/i_for_nmd, ID/i_for_outer (an unnamed block opened in the body against a named one and one opened outside) | 2 added, golden's, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| ID/i_case_blk / ID/i_case_formal (a block local against a formal) | 2 added, golden's, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |

The abstention v ID/unn_in_nmd keeps the base's bytes.

Held-out cells (cases/landing, 24), on where the receiver and the index
are declared, on the preprocessor and on the laws of passes 597 and 599
that landed after the verifier's base, which no grid of the pass
varied. § methRecvIdxBare598 (m01 to m16): the receiver an inherited
property, `super.qq[j]`, a static through the class scope, a formal, a
member of a handle formal, a property of a type-parameter class; the
index an inherited property, a block local inside an `if` body and
inside a `foreach` body, a string key of an associative array; the
statement from a macro with arguments; a constructor without a port
list that leads with the `if`, and one after `super.new`; a nested
class; an implementer of an interface class; two classes of one
package, a bit select in the first and the method call in the second.
§ incDecBlkLocalInOpaqueBody598 (i17 to i24): the `for` leading a
constructor without a port list and after `super.new`; the `++` from a
macro; a task with a `ref` formal; a block local that shadows an
inherited property and one that shadows a formal; two sibling blocks;
a parameterized class used with an override.

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL, every changed line golden's | 16 (m01, m05, m06, m07, m11, m14, m15, m16, i17 to i24) |
| the base's bytes, STRICT_EQUAL before and after (golden binds or leaves the reference as the base does: an inherited index, the class-scope receiver, both constructors, the `foreach` block local) | 5 |
| not equal before and after at an object that is not the law's | 3 |
| a line added that golden lacks, or removed that golden has | 0 |

The three: m13 (the law leaves the string key bare as golden does; the
cell stops at the class property `int aq[string][$]`, whose array_var
golden lists and ours does not), m03 (`super.qq[j].size()`: golden
writes the path `super.qq.size` with three references, ours
`super.qq[j].size`; the base's bytes) and m08 (the statement from a
macro with arguments, `` `CHK(qq, j) ``: ours writes no left operand
under the comparison where golden has the hier_path; the base's bytes).
The last is an older difference of its own and is queued.

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the
verifier's: BuildUVMPkg (default and testflags) CMP_NOTEQUAL to
CMP_EQUAL; 133 sv-tests rows, all of the UVM list: uvm/uvm_files.sv and
generated/uvm-examples/apb_protocol_monitor.sv DIFFERENT to EQUAL, 131
rows DIFFERENT to STRICT_NOTEQUAL (uhdm-cmp reads them equal; the strict
comparator records `differ:depth(1)` for each); 132 new probe cases, all
EQUAL. No probe conversion, no uhdm2rtlil and no downstream verdict
moves.

Bytes against the control sweep: in the Surelog suite only BuildUVMPkg;
no uhdm2rtlil database; in the downstream stage ibex_top_tracing, whose
database alternates between two serializations of one dump from sweep
to sweep (known byte noise, the verdict and the dump unchanged).
