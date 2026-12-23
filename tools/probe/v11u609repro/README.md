# Pass 609, verifier (v11u609repro)

Verifier of `tools/probe/r11u609repro`. Golden is Surelog v1.94; `G=` golden,
`O1=` the base binary (pristine), `O2=` the patched binary.

## Verdict

| law | verdict |
|---|---|
| § lateBinderOnlyRepointsUnbound609 | ACCEPT-WITH-FIX (a plain concatenation and a typed assignment pattern cut the window: 16 right-to-wrong cells; the module-process gap extended) |
| § nonAnsiLocalsAreTheSubroutines609 | ACCEPT-WITH-FIX (a non-ANSI local with an initializer: 6 right-to-wrong cells) |

## Reproduction

The worktree held the implementer's tree: `git apply -R --check` of its patch
passes, `git status` shows only its files, the build had nothing to do, and
`build/slang-uhdm` had the md5 of its final binary. Its 62 cases rerun on the
verified binary: 54 strictly EQUAL (the 54 under tests/probe), 30 references
moved from the base binary's target to golden's, 0 moved away. Every pair of
its CLAUSES file rerun on golden: each side gives the target its README names,
and each pair's `diff` is the one property (a14/a15 adds the port line and the
call's argument; a16/a15 the `parameter` line).

The implementer's scan: 33 probe databases differed between its on and off
runs, 15 moved by the law and 18 others (its README says 20: 33 = 15 + 18).
Those 18 rerun three times with the law on and three times off (verified
binary, R11U609_OFF): the six databases of each case are byte-identical, and
equal the scan's "on" file; the scan's ".off" file is the odd one. In 16 of
them the dumps of the scan's two files are identical (bytes only); in
r11u200dec P/g02 and P/g05 the dumps differ in the full name of shared
`ref_typespec` members (`work@child.C.p::cfg_t.u.p::ucfg_t.a` against
`work@top.u_c.C...`, `work@child.Cfg...` against `work@child.C...`): which
reference names a shared typespec first. Not this law (pass 608's subject):

    r10v182repro/v182_g_names, r11u174repro/cases/as/a07,
    r11u177verify/cases/S/s05_left_bound_positional_default,
    r11u200dec/cases/P/g02, g04, g05, r11u291repro/cases/AN/n08_var_no_assign,
    r11u297repro/cases/NM/m05_outer_in_genfor, r11u298repro/cases/NC/nc09_int_default,
    r11v105repro/grid/v04_A_top_owns_nested, v11u298repro/cases/VN/vn08_ternary_branch,
    v11u307repro/cases/VD/vd05_gencase_depth1, vd18_ternary_refs, vd25_second_body_op,
    v11u307repro/cases/VP/vp04_outer_twice, VR/vr02_inner_twice_first_once_second,
    VR/vr04_two_parents, v11u562repro/cases/VA/a15_nested_module

## The attack grid (held out: built from the construct's axes)

356 cells in six groups (P positions, C concatenations, V variables and
containers, N non-ANSI headers, E patterns / processes / non-ANSI
initializers, G module processes and named blocks). Every whole reference
judged golden / base / patched.

* P: the read's position in a nested `begin` of a function (local), a task,
  and against a formal: `do ... while`, `repeat` count, `foreach`, `for`
  init and step, `?:` in an assignment and in an `if`, `inside` in an `if`
  and in an assignment, `case ... inside`, `unique` / `priority` `if` and
  `case`, `casez` expression, `casex` / `case` item, `$display` alone and in
  an `if` body, `void'(h(e))`, a task enable, a void function call, an
  expression call in an `if`, `if (..) r = e`, an immediate `assert`, an index
  and an indexed part-select bound on the right side and in an `if`, a left
  side index, a concatenation, a compound assignment, `e++`, `!e`, a binary
  operator, a reduction, `while`, an unpacked element index, a nested `if`,
  an `else if`, `$countones` in an `if` and in an assignment, a size cast and
  `$signed` in an `if`, `wait`, an event control, a delay, a nonblocking
  right side, a `fork` block.
* C: a concatenation in an `if`, `case`, `while`, case item, statement call,
  nested under parentheses, an operator, a call, a ternary, an index; a
  replication with one and two operands and with a written concatenation
  inside it; a concatenation beside a window read.
* V: the select (bit, part, indexed part, variable bit, compound, `{..} =`,
  `e[0]++`, after a whole write, a task's output argument); the variable
  (`int`, `bit`, a packed struct by member and member select, an unpacked
  element, a formal of each direction, the function name, a `for` header
  variable); the container (module, package with and without import,
  interface, program, generate block, two instances, static function, a
  class property / `this.` / static property / method local, an `extern`
  method, a constructor, a static method, a class task); the position (read
  before the select, named block, select outside the read's block and inside
  it, sibling branch, loop body, two selects, two reads, a `fork`).
* N / E: non-ANSI functions and tasks: a nested block's local, a read in a
  nested block, a select in a nested block, a typedef'd local, static, an
  initializer, `int`, a formal's select, an `if`, a concatenation; a task with
  a typedef, a local before the port, two locals, an output port only; a
  class void function, task and portless task, an `extern` method, a package
  function and task, an interface and a program function.
* G: module processes (`initial`, `always @`, `always_comb`, `final`, an
  interface's `initial`, a generate block's), the local in an unnamed or a
  named block, the select inside an `if` / `for` / `repeat` body; the read in
  21 positions; a task's named versus unnamed block.

What every cell shares, and the cell that flips it: one module `dut`
(flipped: package, interface, program, two instances, generate); the
variable named `e` with a 3-bit `logic` type (flipped: `int`, `bit`, struct,
unpacked, typedef'd, `q`, `f`, `v`); a select with a constant index
(flipped: `e[v[0]]`); the select before the read (flipped: read before);
one select (flipped: two selects); automatic lifetime (flipped: static
function, task, class method); the default mode only.

### Breaks (pristine right, patched wrong) and the fixes

1. A PLAIN CONCATENATION cuts the window (13 cells, 14 references).
   `if ({e, 1'b0} != 4'b0)`, `if ({e} != 3'b0)`, `case ({e, 1'b0})`, a case
   item `{e, 1'b0}`, `while ({e, 1'b0} != ..)`, under parentheses, under `&`,
   around `h(e)`, in a ternary arm, in an index `v[{1'b0, e}]`, `vf({e})`,
   a task's statement call, beside a window read (only the read under
   the concat moves): golden binds the select, the patched binary the
   variable. Surelog compiles a concatenation's operands before it parents
   the operation (CompileExpression.cpp:4176-4193); a replication is parented
   first (:4210-4218): `{2{e}}` and `{2{e, 1'b0}}` keep the variable, while
   a concatenation written inside the replication cuts again
   (`{2{{e, 1'b0}}}`: the select).
2. A TYPED ASSIGNMENT PATTERN cuts the window (3 cells): `gs(s_t'{e, 0})`
   and `if (sv == s_t'{e, 0})` golden the select; the untyped `gs('{e, 0})`
   keeps the variable. Surelog compiles `T'{..}` as a cast (same order).
   Fix 1 and 2: `lateParentDepth609v()` raised at the head of `emitExpr` for
   a concatenation that is not a replication's own braces (`replConcat609v()`)
   and for a typed assignment pattern; the window predicate abstains below
   it. Switch `R11V609_LATEPARENT_OFF`.
3. A NON-ANSI LOCAL WITH AN INITIALIZER (6 cells): `function f; input ..;
   logic [2:0] e = 3'b0; .. e[0] = ..; r = e;` golden the variable (static
   and automatic, read in the body or a nested block, a task too). Surelog
   prepends the declaration assignment to the body begin
   (CompileStmt.cpp:1957, prependTfLocalInits :2075-2109), its Lhs the
   variable itself, so the late binder's scan of that begin meets it first.
   Fix: `nonAnsiBodyLocal609` returns false for a local with an initializer.
   Switch `R11V609_NONANSIINIT_OFF`.

### The gap extended

4. A MODULE PROCESS's unnamed-block local (28 cells, every process kind and
   an interface): golden binds the variable in an `if` / `case` / `while`
   condition, a case item and a statement call's argument, the select in an
   assignment, `$display`, a concatenation, a cast, a `for` condition; a
   named block's local and a module variable keep the select. The implementer's
   predicate required a subroutine; the StatementBlock arm (§ 57's unnamed,
   same-depth test) is the same rule there. Fix: `proc609v` admits a
   StatementBlock-declared local without a subroutine; a formal or a
   body-level local still needs one. Switch `R11V609_PROCLOCAL_OFF`.

## Clause table (CLAUSES, the implementer's lines plus these)

| law | kind | clause | pair |
|---|---|---|---|
| lateBinder… | B | not under a plain concatenation | P/F_if_cond (logic_var) / C/F_concat1_if (bit_select) |
| lateBinder… | B | a replication's own braces do not count; a concatenation inside them does | E/F_multiconcat_inner_concat_if (logic_var) / E/F_multiconcat_nested_concat_if (bit_select) |
| lateBinder… | B | not under a typed assignment pattern | G/S_unnamed_upat_taskcall (logic_var) / tools G/S_unnamed_tpat_taskcall (bit_select; stage1 elsewhere) |
| lateBinder… | B | a module process's unnamed-block local, no subroutine | G/Y_if (logic_var) / G/Y_modvar_if (bit_select) |
| lateBinder… | A | `e++` after `e[0] = ..` (golden the variable) | tools P/F_postinc_rhs |
| lateBinder… | A | a process inside a generate block | tools G/YG_asg, G/YG_if |
| nonAnsi… | B | a local with an initializer | E/NA_init_asg_automatic (logic_var) / E/NA_noinit_automatic (bit_select) |
| nonAnsi… | A | a typedef'd local (ours an implicit logic_net: another head) | tools N/N_fn_typedef, N/N_task_typedef |

## Coverage (held-out grid, 342 legal cells; 14 cells slang rejects)

| binary | references moved to golden | moved away (breaks) | golden's target missed |
|---|---|---|---|
| implementer's | 113 | 26 | 52 |
| verified | 154 | 0 | 11 |

The 11 left: 2 of this family (F_postinc_rhs, YG_asg), 9 of other heads
(K_struct*: struct_var against golden's logic_var typing; N_*_typedef: an
implicit logic_net; YG_if / YG_case_item / YG_taskcall: unbound in a
generate block). Verdicts on the verified binary: 166 EQUAL on both, 133
not equal to EQUAL, 43 not equal on both, 0 EQUAL to not equal. 152 cells
that read strictly EQUAL and either moved to golden or were a break are
under tests/probe/v11u609repro/cases; 15 under tools/probe/v11u609repro/cases.

## Switch-off identity

404 cells (the implementer's 62 and the 342 legal held-out cells): with
`R11U609_OFF=1`, and with the three `R11U609_*` switches set, the verified
binary writes the pristine binary's bytes in 404 of 404; with `R11V609_OFF=1`,
and with the three `R11V609_*` switches set, the implementer's final binary's
bytes in 404 of 404.

## Predicted movers (written before the gate)

The implementer's list, unchanged: probe 13 conversions (r10uvm122repro
g122_d_pos, r11u151struct ARR/a08_function_body, r11u549repro F/f07,
r11u553repro F/f03 F/f16, v11u553repro A/a38 B/b02 B/b06 B/b07 B/b15 B/b22
B/b25 B/b30), 2 changes (v11u553repro A/a30, B/b19), only-fresh 54 + 152;
surelog BuildUVMPkg both modes; uhdm2rtlil ibex_compressed_decoder,
func_noarg_nested, func_local_packed2d_outer_partselect,
func_local_bitwrite_return both modes; sv-tests 133 conversions, 15 changes.
None of the four UVM reads stands under a concatenation, a typed pattern or
a module process, so the fixes move none of them. The process extension
may move further rows' bytes (an unnamed-block local of a module process
read in a window after a select); no status change outside the list is
predicted.

## Gate (frozen verified binary; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

    probe       regressions=0 conversions=13 changes=2 only-fresh=206 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=133 changes=15

Every mover is the predicted one (the list above); the 206 new probe rows
(54 r11u609repro, 152 v11u609repro) read EQUAL. The downstream stage was not
run (the master's landing gate).

Databases against the implementer's gate (final binary): surelog 1208 of
1208 byte-identical; uhdm2rtlil 3099 of 3100 (lrm_nested_module default:
identical dumps, and three reruns of each binary give one md5: run-to-run
bytes); probe 41892 of 41904 (12 with identical dumps, rerun twice on each
binary: one md5, the implementer's file the odd one); sv-tests: the 39 kept
databases read STRICT_EQUAL against the implementer's but tnoc (too large
for the strict walk; uhdm-cmp equal, and the verified binary with and
without `R11V609_OFF` writes one md5 twice each). So the fixes move no suite row and no
older probe case.

Moved references in the rows that move without a status change, read
against golden's target (the implementer's on/off databases, equal to
ours): uhdm2rtlil ibex_if_stage, ibex_top, ibex_top_tracing 7 each,
func_param_table_wrapper_override 2, both modes, all to golden, 0 away (a
dump walk: the rows stop at stage1); the 15 uvm-examples rows 4 records
each to golden, 0 new records (strict `actual` records). The 133 converted
sv-tests rows read STRICT_EQUAL: every reference at golden's target.

## Residues

1. G/YG_asg (a generate block's process, this family: golden bit_select,
   ours logic_var), P/F_postinc_rhs (`e++`: golden logic_var, ours
   bit_select): this family, outside both laws.
2. Other heads: K_struct* (golden logic_var typing of a packed struct local,
   ours struct_var), N_*_typedef (a typedef'd non-ANSI local: ours an
   implicit logic_net), YG_if / YG_case_item / YG_taskcall (ours unbound),
   S_unnamed_tpat_* and F_spat_typed_if (stage1: the cast pattern's shape),
   F_concat1_voidfn (a type difference after the reference is right).

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 604, 601, 606 and 607 (the
state header merged; the other files without conflict). Judge: the
strict comparator of the head, whose field `actual` reads the object
every reference is bound to; counted per cell for the head's binary
and the landing binary against golden v1.94.

Pairs rerun: the 27 cells of the B lines of
`tools/probe/r11u609repro/CLAUSES`: 12 go to STRICT_EQUAL, 12 were
STRICT_EQUAL and keep the head's bytes, 1 loses its `actual`
differences and stops at a `type` field, 2 keep the head's bytes and
stay not equal. References bound to another object than golden's:
26 on the head, 0 on the landing binary; no cell has more than before.

Held-out cells (cases/landing, 34), from another template than the
grids (one function with a local `e`, one select, one read):

- v01..v24, fuller designs with the select and the read at the body's
  own level: a class task shaped like the UVM one, a package decoder
  with a `unique case`, a result built by slices, an output formal, two
  variables read across, the select after the read, a `while` in a
  `for` body, a read as a memory index, the select in a named block, an
  indexed part select, an interface's function, a static function, the
  two non-ANSI forms, the function's own name, a struct member, an
  array element passed to a call (Surelog dies on it: no golden), a
  case item, a `?:` in a return, two functions with the same local
  name, a module instantiated twice, a module variable in always_comb,
  a function in a generate block, an extern class method.
- x01..x10, the same designs with the select and the read inside a
  nested block (the shape the law fires on): the class task, the
  package decoder, a `for` body, an assignment read, a `while`, the
  non-ANSI form, the output formal, a concatenation in the condition,
  a process local, a task call's argument.

| result | cells |
|---|---|
| head STRICT_NOTEQUAL on `actual`, landing binary STRICT_EQUAL (v03 v04 x01 x02 x05 x06 x07 x09 x10) | 9 |
| STRICT_EQUAL before and after, the head's bytes (golden's binding is the one the head had: among them the three late positions x03 a `for` body, x04 an assignment, x08 a concatenation) | 20 |
| not equal before and after on another head, the head's bytes, no `actual` difference (v11 v16 v23 v24) | 4 |
| no golden (v17) | 1 |
| a reference the landing binary binds to another object than golden's | 0 |

### The landing gate

Exit 0, `regressions=0` in the five stages, every mover as the
verifier predicted. sv-tests: 133 UVM rows to EQUAL; the 15
uvm-examples rows lose four `actual` differences each and stay
STRICT_NOTEQUAL. Surelog suite: BuildUVMPkg to EQUAL (both modes).
uhdm2rtlil: ibex_compressed_decoder, func_noarg_nested,
func_local_packed2d_outer_partselect, func_local_bitwrite_return to
EQUAL (both modes). Probe: 13 older cases to EQUAL, two changes
(`v11u553repro/cases/A/a30`, `B/b19`: the `actual` differences go, a
`type` field stays), 206 new cases, all EQUAL. No downstream verdict
moves.

Bytes against the control sweep with the verdict unchanged, all rows
where the law moves references: MiniAmiq, SeqDriver, SimpleUVM (both
modes), Scoreboard and Earlgrey_0_1 (default) in the Surelog suite;
ibex_if_stage, ibex_top, ibex_top_tracing,
func_param_table_wrapper_override (both modes) in uhdm2rtlil; in the
downstream stage those and ibex_core, ibex_lockstep. Earlgrey_0_1 was
not in the verifier's list: its eight moved references are whole reads
of a local returned after two part selects of it were written
(`theta[3:2] = ...; theta[1:0] = ...; return theta;`), bound to the
first part select before and to the variable now; a cell of that shape
(cases/landing/y01) shows golden binds the variable.
