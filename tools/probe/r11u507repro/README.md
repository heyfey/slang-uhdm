# r11u507: the Lhs of a TF-item local's initialiser in an importer's copy is its own copy

Base 71b211f37 (v1.88 matrix, passes 494 to 505 landed). Control sweep /tmp/int505 (same exporter
bytes as the base). Golden = Surelog v1.88 (51a0770979). LHS / `-` = golden, RHS / `+` = ours.
No independent verifier has run on this pass yet.

## Census (job 1)

The census is in census.md. census507.py made it, and census_rows.json holds one row per
sv-tests row. It covers all 437 sv-tests rows that are not equal in the control: 419 DIFFERENT
and 18 STRICT_NOTEQUAL. The two top heads are:

- 356 rows (355 generated/basejump, 1 tnoc): golden has a `ref_typespec` under an `operation`,
  and ours has null there.
- 17 rows (generated/uvm-examples): the strict comparator reads `depth`.

This pass fixes the second head. The first head is decoded below under "Where the census
leads next".

## Law

**§ tfItemInitLhsImportCopy507**, switch `R11U507_TFINITLHS_OFF` (`R11U507_OFF` turns off the
whole pass). Site: src/StmtEmit.cpp, `tfItemInitLhsCopy507`. It is called from the
`mkInit502` lambda (all four prepend shapes of § tfItemLocalInitPrepends502) and from the lone
initialised-local face of § 502.

Rule. Surelog v1.88 (b38da4281d, #4212) collects every TF-item declaration assignment that has
an Rhs, static and automatic locals alike
(third_party/Surelog/src/DesignCompile/CompileStmt.cpp:1794). prependTfLocalInits puts these
assignments at the front of the body (CompileStmt.cpp:1849, :1880). The Lhs of such an
assignment is the variable that the subroutine lists in vpiVariables (:1828), so a walk of the
home package meets that variable once.

A package that wildcard-imports the home package lists a `clone_tree` of the subroutine
(src/DesignCompile/CompileHelper.cpp:335, the `inPackage` branch). The generated
`assignment::DeepClone` clones the Lhs again
(build/third_party/UHDM/generated/src/assignment.cpp:82). So in the importer, the assignment's
Lhs is a second copy, parented at the assignment and distinct from the vpiVariables copy, and
golden's walk meets the variable twice. § 502 built the importer's assignment with the shared
variable.

The law records the pair in `cloneLocalLhs175`. That list is the design-final copy queue of
§ importCloneBodyLocalCopies175, which builds the copy with Surelog's ElaboratorContext. The
law fires only when `pkgImportCloneEmit` is set.

It does not fire in these cases:
- the home listing;
- a module that imports the package (no clone; s16);
- an explicit `import p::c` (s15);
- an in-class method (it is not in the package's task_funcs; s02, s12);
- a task with no body port (it takes the block-item path, which § 175 already copies; s09, s18).

The sv-tests head this fixes is uvm_component.svh:3062, `static bit first = 1;` in
`uvm_component::m_set_cl_verb`. It is a paren-less out-of-class method, and the user's
package's import of uvm_pkg copies it:

    A: 5  bit_var first     apb_agent_pkg::uvm_component::m_set_cl_verb::first  3062:14   (golden: the Lhs copy)
    B: 4  assignment                                                            3064:25   (ours: next statement)

The switch is byte-identical. With `R11U507_OFF=1` or `R11U507_TFINITLHS_OFF=1`, all 40 cells
(20 grid cases x 2 switches) produce uhdm-dump output identical to the pristine binary's.

## Grid (cases/SL; pristine -> this pass; golden = Surelog v1.88 -parse -nobuiltin)

| case | shape | pristine | r11u507 |
|---|---|---|---|
| s01 | out-of-class paren-less, static + automatic init, one package | EQUAL | EQUAL |
| s02 | in-class paren-less | EQUAL | EQUAL |
| s03 | package function paren-less | EQUAL | EQUAL |
| s04 | out-of-class `f()` (port list) | EQUAL | EQUAL |
| s05 | out-of-class, automatic init only, one package | EQUAL | EQUAL |
| s06 | s01 + package q imports p::* and extends c | STRICT depth | **EQUAL** |
| s07 | s01 + package q imports p::* | STRICT depth | **EQUAL** |
| s08 | package function paren-less + importer | STRICT depth | **EQUAL** |
| s09 | out-of-class task, no body port, importer | EQUAL | EQUAL |
| s10 | lone initialised local (§ 502 lone face), importer | STRICT depth | **EQUAL** |
| s11 | one statement after the local (§ 502 wrap face), importer | STRICT depth | **EQUAL** |
| s12 | in-class paren-less, importer | EQUAL | EQUAL |
| s14 | body is one written begin (§ 502 prepend-into-begin face), importer | STRICT depth | **EQUAL** |
| s15 | explicit `import p::c` | EQUAL | EQUAL |
| s16 | module `import p::*` | EQUAL | EQUAL |
| s17 | two importers, one importing both | STRICT depth | **EQUAL** |
| s18 | package task with no body port, importer | EQUAL | EQUAL |
| s19 | package task with body `input`, importer | STRICT depth | **EQUAL** |
| s20 | `function automatic` with body `input`, static and automatic inits, importer | STRICT depth | **EQUAL** |
| s23 | fixed-array local init, no importer | EQUAL | EQUAL |
| s13, s21, s22 | array or queue local with an initialiser, importer | NOT_EQUAL | NOT_EQUAL (residue) |

The 20 EQUAL cases moved to tests/probe/r11u507repro/cases/SL with LAW files. s13, s21 and s22
stay here (see Residues).

## Movers: predicted (before measuring) and measured

| stage | rows | predicted | measured |
|---|---|---|---|
| sv-tests, the 18 STRICT rows (+3 neighbours the filter matched) | 21 | 17 uvm-examples depth(1) -> EQUAL; 5.7.2 stays value(2) | 17 -> EQUAL; 5.7.2 value(2); 2 BOTH_REJECT and 5.7.2-real-token unchanged |
| sv-tests, 60 random rows (47 EQUAL, 13 DIFFERENT in the control) | 60 | none | 0 moved (47 EQUAL, 13 DIFFERENT, as in the control) |
| probe: 300 random + 89 cases matching the shape (a package that wildcard-imports, and a paren-less function or a task with body ports) | 389 | 5 STRICT depth -> EQUAL | 4 -> EQUAL (t02_oob_parenless_init, vt04, vt16, vt17, each back at its v1.87 EQUAL); 385 unchanged; 0 away. r11u236repro U/u01 was mispredicted: it is a different head (func_call depth, a call fold) and is unchanged |
| probe, this pass's 20 cases | 20 | | 20 EQUAL |
| Surelog suite, 13 UVM / TF-item rows + 14 random, both modes | 54 | no status change (the UVM importer rows are CMP_NOTEQUAL; BuildUVMPkg has no importer) | 0 moved (16 CMP_EQUAL, 7 CMP_NOTEQUAL, 29 SLANG_REJECT, 2 SURELOG_FAIL). The uhdm-cmp head of each of MiniAmiq d/t, SeqDriver d/t, SimpleUVM d/t and Scoreboard d reads the same as in the control (ref_typespec head) |
| uhdm2rtlil, 30 tests x 2 modes (15 with func/task/pkg in the name + 15 random) | 60 | none | 0 moved |
| grid cases/PT and the SL residues | 28 | none | 0 moved (verdict per cell identical on both binaries) |

Against the v1.87 baselines (results/): the 17 uvm-examples rows and the 4 probe movers are back
at their v1.87 status (EQUAL).

## Residues

- SL s13, s21, s22: an array or queue local with an initialiser (`int a[2] = '{1, 2};`,
  `string qq[$] = {"x"};`) in an importer's copy. Both binaries read NOT_EQUAL. uhdm-cmp's head
  is the home package p's listing (golden `vpiClassDefn` where ours has `vpiTaskFunc`, the
  topPackages view). s23, the same function with no importer, is EQUAL. The probe has the same
  face, NOT_EQUAL in the control and unchanged here: r11u252repro L*, r11u253repro LV and F05,
  v11u252repro VL, v11u253repro va06 and vf03. This is the next head of the importer-clone
  family.

## Where the census leads next (the 356-row head, not landed here)

Golden v1.88 has a `ref_typespec` (the parameter's declared type) on the unfolded RHS
`operation` of a typed parameter, in the definition view. This happens when the parameter is
read by an enum's base-type range. In basejump the parameter is bsg_dramsim3_pkg.sv:5,
`localparam int lg_max_cfgs = `BSG_SAFE_CLOG2(max_cfgs);`, read by
`typedef enum bit [lg_max_cfgs-1:0]`. Every basejump row compiles that package, so all 355
rows share the head.

Source: Surelog 4764cf8ffb ("resolve >64-bit struct/array parameter values end to end").
`CompileHelper::getObject` (src/DesignCompile/CompileExpression.cpp:347-377) gives the operation
it returns the declaring parameter's typespec. It does this in place, on the param_assign's own
Rhs, not on a clone. ExprEval reaches getObject when it reduces the enum base range.

Grid cases/PT, on the pristine binary:
- NOT_EQUAL with this head: p07 (package), p15, p16 (`a + 1` is enough), p18 (module), p21,
  p24 and p25.
- EQUAL (no enum reader): p01-p03, p05, p06, p08-p13 (typedef logic, struct, localparam,
  module and import readers), p17 (struct member range).
- NOT_EQUAL with other heads: p19 (`p::b` in a module enum), p20 (imported reader), p22 (enum
  variable), p23 (enum member value), p04/p14 (untyped).

This is a family of several faces. It needs its own pass.

## Sweep

No full sweep was run (per the brief). The measurements are listed above.
