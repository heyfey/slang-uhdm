# Pass 599 (r11u599repro): a port-less constructor keeps its leading statement or `super.new`

Implementer of pass 599 (Surelog/UHDM v1.94 matrix). One law,
`§ ctorLeadStmtKept599`, switch `R11U599_CTORLEAD_OFF` (`R11U599_OFF` drops
the pass). The independent verifier of the campaign follows this pass.

Direction in every diff: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## The head and the cause

Census head: golden lists a `method_func_call` under a `function` where ours
has none (16 probe cases, all EQUAL on v1.92: r10buvm32 g32a3, r10uvm114
g114_f_twopkg, r11u264 C/c04 c06 c07 c10, r11u566 EA/ea13_super_new, v11u144
brk/vf/x2, v11u264 VC/vc03 vc05 vc06 vc09 vc10 vc14, v11u277 VC/vc03_nostmt,
v11u449 VC/vc07). In every one of them the listed object is a `super.new`
under a CONSTRUCTOR written `function new();` (no port list), in body or out of
body; the out-of-body / importer shapes of the older passes only decide in
which view (the derived class under the base's `vpiDerivedClasses`, an
importer's clone) the constructor is printed first. ea13 and x2 are the bare
shape: `class D extends B; function new(); super.new(...); endfunction`.

Surelog v1.94 commit bfefcc6116 (sv-tests / ivtest sv_class21),
`CompileHelper::compileClassConstructorDeclaration`
(src/DesignCompile/CompileStmt.cpp:2638-2647, 2697): without a port list the
routine reads the first BODY element as `Tf_port_list`; v1.92 started the
statement walk on it only when it was a `function_statement_or_null`, and the
`begin` walk always from its sibling. v1.94 starts both the count and the walk
ON it when it is a statement OR a `super_dot_new` (`firstStmt`). A leading
`block_item_declaration` is still eaten (the `else` arm, unchanged).

So on v1.94, for a port-less constructor whose first element is a statement or
`super.new`:
- a lone `super.new(...)` is kept, bare under the function (v1.92: no body);
- `super.new(...)` followed by statements: the wrapper `begin` holds the
  `super.new` too (v1.92: it was dropped, only the rest listed);
- two or more statements: the `begin` holds the first one too (v1.92 counted
  it but walked from its sibling).

## The law

`§ ctorLeadStmtKept599` takes over two cells of
`§ constructorBodyElementShift27` (pass 27, written for v1.92), under its own
switch, never editing 27 in place:
- src/StmtEmit.cpp `emitCtorBody27`: when the shift applies (`firstCounted`
  or `walkFrom` nonzero, i.e. no port list) and the leading element is a
  statement (`EK_FSN`) or a `super.new` (`EK_SUPER`), count and walk from
  element 0;
- src/TaskFuncEmit.cpp: the drop of a lone, unwrapped `super.new` body of a
  port-less constructor (27's comment "golden emits NOTHING for it", t37b
  c_np_s_0) is not done.

With `R11U599_CTORLEAD_OFF=1` or `R11U599_OFF=1` the binary writes the base's
bytes (98 runs: the 33 grid cases and the 16 targets under each switch,
`cmp` against the pristine binary: 0 differ).

Older law overridden: `§ constructorBodyElementShift27` (its leading-statement
and leading-`super.new` cells; the leading-declaration cell stays its own).
The pair that shows the old behaviour gone: G/g01_sup_only (v1.92 wrote no
body; v1.94 golden lists the `super.new`) and G/g04_stmt_stmt (v1.92 lost
`x = 1`; v1.94 golden lists both), against G/g29_lead_decl where golden still
eats the leading declaration.

## Clauses (also `CLAUSES`)

| clause | kind | evidence |
|---|---|---|
| the leading element is a statement or `super.new`, not a declaration | B | G/g04_stmt_stmt (golden keeps `x = 1` in the begin) / G/g29_lead_decl (same source with `int x1;` in that line: golden eats it, `y = 2` bare) |
| same, with `super.new` | B | G/g03_sup_stmt (golden: begin {super.new, x = 1}) / G/g06_decl_sup_stmt (`int k;` before it: eaten, begin {super.new, x = 1} as before, unmoved) |

No other clause: the port list is not a clause of the law (with a port list
`firstCounted` and `walkFrom` are already 0, the law cannot change anything;
G/g07_port_sup and G/g13_port_stmt_stmt are the unmoved controls).

## Grid (tests/probe/r11u599repro/cases/G, all STRICT_EQUAL on the pass binary)

Axes: the leading element (lone `super.new` with / without parentheses, with
arguments incl. a call, `super.new` + statements, statement + statement(s),
`begin`, `if`, call, `void'()` call, `this.h = new`, a declaration first), the
port list (none / one port), where the constructor is written (in body, out of
body after `extern`), the class's home (`$unit`, module, package with import,
parameterized class), the body content (nested `begin` with a local, `if`,
`for`).

| cell | shape | pristine | pass |
|---|---|---|---|
| g01_sup_only | `super.new();` | CMP_FAIL | STRICT_EQUAL |
| g02_sup_noparen | `super.new;` | CMP_FAIL | STRICT_EQUAL |
| g03_sup_stmt | `super.new(); x = 1;` | CMP_FAIL | STRICT_EQUAL |
| g04_stmt_stmt | `x = 1; y = 2;` | CMP_FAIL | STRICT_EQUAL |
| g05_stmt_only | `x = 1;` (control) | STRICT_EQUAL | STRICT_EQUAL |
| g06_decl_sup_stmt | `int k; super.new(); x = 1;` (control) | STRICT_EQUAL | STRICT_EQUAL |
| g07_port_sup | `new(int c); super.new();` (control) | STRICT_EQUAL | STRICT_EQUAL |
| g08_sup_args_stmt | `super.new(3); x = 1; y = 2;` | CMP_FAIL | STRICT_EQUAL |
| g09_oob_sup_only | `$unit` out-of-body (golden lists no body there) | STRICT_EQUAL | STRICT_EQUAL |
| g10_oob_stmt_stmt | `$unit` out-of-body | STRICT_EQUAL | STRICT_EQUAL |
| g11_nobase_stmt_stmt | no base class, `x = 1; y = 2;` | CMP_FAIL | STRICT_EQUAL |
| g12_decl_stmt | `int k; x = 1;` (control) | STRICT_EQUAL | STRICT_EQUAL |
| g13_port_stmt_stmt | port list, two statements (control) | STRICT_EQUAL | STRICT_EQUAL |
| g14_pkg_sup_stmt | package class, `super.new(2); x = 1;` | CMP_FAIL | STRICT_EQUAL |
| g15_poob_sup_only | package, out-of-body, `super.new();` | CMP_FAIL | STRICT_EQUAL |
| g16_poob_stmt_stmt | package, out-of-body, two statements | CMP_FAIL | STRICT_EQUAL |
| g17_poob_sup_stmt | package, out-of-body, `super.new(4); x = 1;` | CMP_FAIL | STRICT_EQUAL |
| g18_poob_decl_sup | package, out-of-body, declaration first (control) | STRICT_EQUAL | STRICT_EQUAL |
| g19_task_sup_stmt_nested | module class, `super.new(5); if ...; for ...` | CMP_FAIL | STRICT_EQUAL |
| g20_param_sup | parameterized classes, `super.new(N);` | CMP_FAIL | STRICT_EQUAL |
| g21_stmt3 | three statements | CMP_FAIL | STRICT_EQUAL |
| g22_begin_stmt | `begin x = 1; end y = 2;` | CMP_FAIL | STRICT_EQUAL |
| g23_call_stmt | `x = g(1); y = 2;` | CMP_FAIL | STRICT_EQUAL |
| g24_if_stmt | `if (r > 0) x = 1; y = 2;` | CMP_FAIL | STRICT_EQUAL |
| g25_thisnew_stmt | `this.h = new; y = 2;` | CMP_FAIL | STRICT_EQUAL |
| g26_sup_call_arg | `super.new(g(2));` | CMP_FAIL | STRICT_EQUAL |
| g27_sup_blk_decl | `super.new(1); begin int t; ... end` | CMP_FAIL | STRICT_EQUAL |
| g28_void_call_stmt | `void'(g(3)); y = 2;` | CMP_FAIL | STRICT_EQUAL |
| g29_lead_decl | `int x1; y = 2;` (control, pair of g04) | STRICT_EQUAL | STRICT_EQUAL |
| g30_sup_null | `super.new("top", null); x = 1;` | CMP_FAIL | STRICT_EQUAL |
| g31_port_sup_null | g30 with a port (control) | STRICT_EQUAL | STRICT_EQUAL |
| g32_poob_sup_null | g30 out of body in a package | CMP_FAIL | STRICT_EQUAL |
| g33_poob_port_sup_null | g32 with a port (control) | STRICT_EQUAL | STRICT_EQUAL |

Coverage: golden shows the v1.94 behaviour (a leading statement or `super.new`
kept) in 22 cells (every CMP_FAIL above); the law reproduces it in 22 of 22.
The 11 controls do not move. Every cell's remaining dump difference is the
order of the `weaklyReferenced` tail (unjudged).

## Targets

All 16 cases of `briefs/cases599.txt` read PASS_CMP / STRICT_EQUAL on the pass
binary (pristine: CMP_FAIL each, at the missing `super.new`).

## The 594 / 597 residues: another rule

tools/probe/r11u594repro/cases/X/x_oob_if, x_oob_while and pass 597's
residue/s05_class_oob (not on this base; read from its patch) are `$unit`
classes with an out-of-body METHOD (not a constructor): golden binds the
formals / locals of `c::f` (`io_decl a`, `int_var C::f.r`) where ours leaves
the references bare, and leaves a call's `vpiFunction` unset. That is the
reference binding inside an out-of-body class method (lead: Surelog
6e684b37d9, "Unspecialized class scope is legal in the class's own
out-of-class method"), not the constructor walk: no `super.new`, no
constructor, and their first differing objects (`io_decl` / `int_var` as a
reference's actual) are the same on the pristine and on the pass binary. Not
one rule with this head; left for a pass on out-of-body method binding.

## Predicted movers (written before the stages ran)

- probe: the 16 targets convert (NOT_EQUAL to EQUAL); the 29 new cases of
  this pass are new EQUAL rows; any other open case whose port-less
  constructor leads with a statement or `super.new` in a body of two or more
  elements, or with a lone `super.new`, moves toward golden. No case leaves
  EQUAL.
- svtests: `chapter-8/8.15--super-default-new.sv` (DIFFERENT; lone
  `super.new ()` in `uvm_report_object::new`) moves bytes, toward EQUAL. The
  sv-tests UVM (1800.2) has no port-less constructor that leads with a
  statement or `super.new` (`uvm_root::new` leads with a declaration), so the
  UVM rows do not move. `chapter-8/8.7--constructor.sv` is one statement (no
  move).
- surelog: the rows whose sources hold such constructors are slang-rejected
  (AmiqEth, SplitFile, ProceduralNameChecks, ClassCons, SimpleClass,
  ThisHier, ExtendClassMember) or one statement (SVSwitch); the UVM-1.2 /
  1.1d / OVM / VMM based suite rows (uvm_tree_printer-style `super.new();`
  leads, ovm_printer, vmm examples) move bytes where slang compiles them,
  their verdicts unchanged where another object comes first.
- uhdm2rtlil, downstream: not run (no class constructors in that corpus
  that reach synthesis); predicted no mover.

## Stages run on the pass binary

Stages run: probe, surelog, svtests (one run, `--corpus "probe surelog
svtests"`), then the probe stage again after the four null-argument cells
(G/g30..g33) were added. Not run: uhdm2rtlil, downstream (verifier and
master).

- probe (second run, with g30..g33): `regressions=0 conversions=31
  changes=1 only-fresh=33 only-committed=0`, the 33 new cases EQUAL/equal
  (first run: the same 31 and 1, only-fresh=29). Conversions: the 16 targets and 15 more cases of the same
  rule, none of them in the census head (their first difference was
  another object of the same constructor body): r10svs3repro/a5_ctornest,
  r10svs7repro/p3_ctorstmt, r10uvm103repro/g103_a2, r10uvm27repro/t37a,
  t37b, t37c, t37d (pass 27's own grid: golden v1.94 no longer shifts),
  r10uvm69repro/a3_recv, r10uvm90repro/g90_a2_shapes,
  r10v103repro/v103_c5_slots, r10v116repro/v116_u, r10v150repro/v150_e,
  r11u402repro/cases/CG/cg02_two_cg, v11u240repro/cases/P/p03, p11.
  CHANGE v11u195repro/cases/A/a01 NOT_EQUAL -> STRICT_NOTEQUAL (toward;
  next difference a `ref_typespec` fullName `work@B::s::x` against `x` and
  two `bit_select` end columns, not this law's).
- surelog: `regressions=0 conversions=0 changes=0`. Bytes moved (dump with
  paths removed, pass against pristine) in MiniAmiq (uvm-1.2
  `uvm_table_printer::new` lone `super.new()`, `uvm_tree_printer::new`,
  `uvm_root::new` `super.new("__top__", null)` first, the svaunit copies):
  every added object read against golden is golden's object at the same
  place; the row stays CMP_NOTEQUAL at its earlier first difference.
  One strict-only residue there: the `null` argument constant of
  uvm_root::new's `super.new` has no vpiParent on our side (golden: the
  method_func_call); the same shape in G/g30 and G/g32 is STRICT_EQUAL, so
  it is a context of that body, not this law's object. BuildUVMPkg
  (1800.2): no change. Other UVM-shaped rows (SimpleUVM, SeqDriver,
  Scoreboard) not compared by hand (relative command lines); their
  verdicts did not move.
- svtests: `regressions=0 conversions=7 changes=0`: predicted
  chapter-8/8.15--super-default-new.sv DIFFERENT -> EQUAL; not predicted by
  name (the scan read the generated wrappers, not the hdlconvertor sources
  they name in `:files:`), all port-less constructors leading with a
  statement: generated/hdlconv_std2012/hdlconvertor_std2012_p134, p139,
  p148, generated/hdlconv_std2017/hdlconvertor_std2017_p170, p175, p184_2,
  DIFFERENT -> EQUAL.
