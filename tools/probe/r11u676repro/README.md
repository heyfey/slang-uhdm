# r11u676repro: pass 676

Implementer pass on ten structurally open suite targets, base f8394d74a.
Four laws (one predicate split in two for its two binding sources):

| Law | Switch | Site |
|---|---|---|
| § genProcWholeRefTakesBlockSel676 | `R11U676_GENPROCSEL_OFF` | src/ExprEmit.cpp, the generate-scope process arm of the ref binder (queues the ref with selWholeRefs) |
| § genProcNetRefTakesBlockSel676 | `R11U676_GENPROCNETSEL_OFF` | src/ExprEmit.cpp (queue) and src/StmtEmit.cpp endSelTrack (bind); state in src/law/LawState.h |
| § genStructAliasScopeSeen676 | `R11U676_GENSTRUCTALIAS_OFF` | src/ModuleEmit.cpp, the struct_net / struct_var choice of a generate-scope struct signal |
| § topParamSelFoldsAsChild676 | `R11U676_TOPPARAMSEL_OFF` | src/ModuleEmit.cpp, the part-select fold of a continuous assignment's whole right-hand side |

`R11U676_OFF=1` switches all four off: every grid cell (87 cases, the 15 PS2 cases and the
seven GA cells of pass 670) is byte-identical to the base binary with it.
Clauses and their cases: `CLAUSES`. Cases strictly equal in both modes:
tests/probe/r11u676repro/cases (GS 30, TS 18, PS 19, PS2 12, with LAW files).
Residues and the studies of open causes: tools/probe/r11u676repro/cases.
`grid.sh` reruns any case set against a pristine and a patched binary.

## Table by cause, the ten targets (both modes)

The direction is golden (Surelog) against ours. "keys" counts the reached
key lines of idnew (ours-only plus golden-only), base then final.

| Target | Mode | Cause | Law | Result |
|---|---|---|---|---|
| genscope_comb_arrays | d, t | in an elaborated generate-scope process a whole-name read of a generate-block variable binds the first direct Lhs select of the name in its block chain (Surelog's late binding of the generate scope); ours bound the variable | § genProcWholeRefTakesBlockSel676 | STRICT_EQUAL d, t (keys 0 -> 0) |
| typeparam_genscope_struct | d, t | a generate-scope struct signal whose member is typed by a type parameter is a struct_net; ours read the parameter's struct as a re-typedef and wrote a struct_var | § genStructAliasScopeSeen676 | STRICT_EQUAL d, t (keys 16 -> 12, all golden-only unreached) |
| PartSelectDeclRange | d, t | a top-module continuous assignment of a parameter's part select folds to the select's value, as a child instance's does | § topParamSelFoldsAsChild676 | STRICT_EQUAL d, t (keys d 23 -> 0, t 34 -> 0) |
| func_param_table_wrapper_override | d, t | golden keeps the element range `W-1` of an unpacked parameter valued by a pattern or by another unpacked parameter unreduced (an operation) in a listing where ours folds it (UP u01, u04-u06, u09, u10 against the packed parameter u02, u08 and the variable u03, u07; a literal `8-1` is kept too) | none: residue (decoded, not written) | open (keys 10 -> 10) |
| yosys_issue_6120_default_assignment_pattern | d, t | pass 670's residues 2 and 3 (an unpacked default pattern; a packed variable's initializer) | none | open (keys 9 -> 9) |
| func_const_eval_packed_param_bit | d, t | golden keeps the calls `g(n)`, `h(n)` (an untyped and an ascending result) and folds `f(P)`; ours folds all three: an evaluator boundary not decoded | none | open (keys 10 -> 10) |
| enum_funcsized_member_replication | d, t | a package enum sized by a function with a header import: not decoded | none | open (keys 25 -> 25) |
| genscope_member_partsel_func_bound | d, t | a long tail already recorded by pass 661 | none | open (keys 19 -> 19) |
| yosys_issue_4318_package_param_cross_ref | d, t | three function-call folds, left by passes 632, 645, 670 | none | open (keys 6 -> 6) |
| ClassAliasScopeType | d, t | a class-scoped typedef and nettype, the ground of pass 672 | none | open (keys 28 -> 28) |

Six rows of three targets are strictly equal on the final binary
(genscope_comb_arrays, typeparam_genscope_struct, PartSelectDeclRange, each
d and t, reread on the row's own command line against the cached golden).

## Laws

### § genProcWholeRefTakesBlockSel676, § genProcNetRefTakesBlockSel676

Surelog late-binds the references of an elaborated generate scope. A whole
name read in a process binds, in its block chain innermost first: a variable
of that block, then a parameter, then the first direct assignment whose Lhs
is a select of the name. The exporter already applies that walk to module
processes (laws 122 and 151), but the generate-scope process arm bound a
generate-block variable directly and left a module name unbound.

- The first law queues a read of a generate-block or statement-block local
  for the existing endSelTrack walk (GS g02 against g22, g06 against g05,
  g02 against g11, g24 against g23).
- The second law queues an unbound read of a module net, a module or outer
  generate-scope variable or an array, and binds it to the first direct
  select Lhs recorded for it in the chain (g03 against g17, g13 against g18,
  g25, g28). Without a select it stays unbound, as golden leaves it.

### § genStructAliasScopeSeen676

Golden's generate-scope struct signal is a struct_var when the struct's
member is typed by a re-typedef declared in a generate block, or when the
signal's own type is a type parameter. A re-typedef declared in the module or
a package, or a member typed by a type parameter, leaves a struct_net (TS t21
against t22, t24 against t20, t04 against t08). A typedef of a type
parameter keeps the base's answer (t25, golden there lists a logic_var:
residue).

### § topParamSelFoldsAsChild676

Surelog's writeCont_assign reduces the elaborated right-hand side. A
parameter's part select or indexed part select is folded to an unlocated
binary constant of the select's width, at the top module as in a child
instance (PS p01 against p19 the process, p03 against p10 the child). It
abstains when a selected bit is x or z (p16), for an operand (p12), in a
generate block (p13, pass 663's ground), and for a packed struct or union
parameter valued by an assignment pattern or a cast: golden keeps that
parameter's value as an operation and the select stays (PS2 q01 against q02,
q09 against q03, q11 against q15, q04 against q06). The last abstention was
found by the first gate: the probe row v11u215repro IP p02_bitselect_read
moved from differ:file to differ:type on the first final binary; on the
corrected binary it is byte-identical to the base. The child-instance arm of
the base folds such a select too (q10, golden keeps it): not this law's
site, left unchanged.

## Predicted movers (written before the gate)

- uhdm2rtlil genscope_comb_arrays d, t: NOT_EQUAL to EQUAL.
- uhdm2rtlil typeparam_genscope_struct d, t: NOT_EQUAL to EQUAL.
- surelog PartSelectDeclRange d, t: NOT_EQUAL to EQUAL.
- Any other row with a whole-name read in a generate-scope process of a
  name it also writes through a select, a generate-scope struct signal with
  a type-parameter or re-typedef member, or a top-module assignment of a
  parameter's part select may move toward golden. No equal row is expected
  to move.

## Invariants of the GS grid and the cells that flip them

Written after the gate started, so kept under tools/probe/r11u676repro/cases/X
(all eight strictly equal in both modes on the final binary; base not equal
in default mode at x02, x06, x07, x08): a struct member Lhs (x01, untouched),
a select of a select (x02), a genvar-indexed module variable (x03, x04,
untouched), a function local in a generate block (x05, untouched), an
interface instead of a module (x06), a case statement reading the name (x07),
a module variable written in one generate block and read in another (x08).

## Gate and content scan

Gate on the final binary, `tests/sweep.sh --corpus "probe surelog
uhdm2rtlil"`, exit 0:

- probe: EQUAL=47550 NOT_EQUAL=633 SLANG_FAIL=1 STRICT_NOTEQUAL=2314;
  regressions=0 conversions=0 changes=0 only-fresh=79 (this pass's cases).
- surelog: regressions=0 conversions=2 (PartSelectDeclRange d, t).
- uhdm2rtlil: regressions=0 conversions=4 (genscope_comb_arrays d, t;
  typeparam_genscope_struct d, t).

A first gate, on the binary before the struct-pattern abstention, read the
same conversions and one probe change (v11u215repro IP p02_bitselect_read,
differ:file to differ:type, away from golden); the abstention removed it.

Content scan against the base's control sweep: 51 rows moved in content
outside the new probe cases. Six are the conversions. The other 45 are the
known checkout-path noise (the ibex rows, prim_lfsr_perm, the UVM rows,
ApbSlave): the base binary run on each row's own command line in this
worktree reads STRICT_EQUAL (`--canon-fullname 2`) against the gate's
database for all 45, so the pass did not touch them. No open row moved.

## Residues

- TS t09 t13 t16 t18 t19 t23 t25 (other causes; t13 t18 t23 now golden's
  net or var), PS p12 p13 p16, PS2 q10 q13 q14, UP u01-u10 (the func_param_table study).

No independent verifier ran in this pass; the verify-pass follows.
