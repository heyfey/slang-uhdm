# v11u557repro — verifier of pass 557

Verdict: **ACCEPT-WITH-FIX**.

Base b7f6e66cc (slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71). The implementer's patch
(tools/probe/r11u557repro) applied cleanly; my build of it is byte-identical to the implementer's
frozen binary. Direction everywhere: LHS / golden = Surelog v1.92, RHS = ours.
Grid driver: tools/probe/r11u557repro/grid.sh (Surelog `-parse -nobuiltin -nocache`, ours
`--nobuiltin`, uhdm-cmp and uhdm-strictcmp). Cells: tests/probe/v11u557repro/cases (EQUAL or
STRICT_NOTEQUAL on the verified binary, with `LAW`), tools/probe/v11u557repro/cases (residues and
controls).

## What broke: § requireConstantEval557 folds a static local that is read before it is assigned

slang's RequireConstant evaluation gives an uninitialised static local its type's default (0 for
`int`, x for `integer`) and runs on. Surelog does not: `ExprEval::evalFunc`
(third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8377) gives the function's locals a
type only (`vars`, from `func->Variables()`); a value comes only from an assignment
(`evalStmt` -> `setValueInInstance`). A local read before any assignment stays a `ref_obj`, the
reduction does not fold, the call stays a `func_call`. Pristine (slang v12.2 without the flag)
fails on every static local, so it kept the call and was right; the implementer's binary folded.

| cell | shape | pristine | implementer | verified |
|---|---|---|---|---|
| S/a02 | `int c; c = c + n; return c;`, two calls | EQUAL | STRICT_NE (folds 1, 2) | EQUAL |
| S/a16 | the same, one call | EQUAL | STRICT_NE (INT:1) | EQUAL |
| S/a17 | `integer c; c = c + n;` | EQUAL | STRICT_NE (INT:0) | EQUAL |
| S/a19 | `int acc; for (...) acc = acc + 2;` | EQUAL | STRICT_NE (INT:6) | EQUAL |

Fix (same law, own switch `R11V557_UNINITREAD_OFF`, src/EmitHelpers.h `uninitStaticRead557`,
memo `uninitStaticRead557Memo` in src/law/LawState.h): the flag is withheld (the evaluation is
slang v12.2's own, i.e. pristine) when the evaluated expression reaches, through any user call, a
subroutine with a static, uninitialised local that may be read before a definite assignment.
Definite assignment is a conservative forward walk of the body: a plain `v = rhs` or a select
target `v[i] = rhs` (indices are reads) assigns v; an if / case assigns what every arm assigns; a
loop body's assignments do not outlive the loop (do-while's do); any other mention is a read.
`tryEval557` checks the expression; every EvalContext site passes what it evaluates (`rc557(expr)`,
or `rc557(sub, &call)` where a frame of `sub` is pushed). Automatic locals are not tracked (the
flag does not change their evaluation).

The walk is conservative: abstaining is the pristine output, so it can only lose a fold the
implementer's binary made, never add a difference against pristine. Cost measured: S/a25 (static
local assigned in a loop that runs, read after it: golden folds) was right on the implementer's
binary and is a func_call again on the verified binary (pristine's output). No target row is lost.

## Switch-off identity (cmp of the .uhdm, 103 cases: the 40 target probe cases, the implementer's
12, this grid's 51)

- `R11U557_OFF=1` and the three law switches together: verified == pristine, 103/103.
- `R11V557_UNINITREAD_OFF=1` and `R11V557_OFF=1`: verified == implementer's binary, 103/103.

## Reproduced numbers

- The 40 target probe cases and the implementer's 12 cases on the verified binary: 46 EQUAL,
  6 STRICT_NOTEQUAL (w02, a22, e07, e08, g01, g06: the pre-move details).
- The implementer's three "not proven" points:
  1. RequireConstant has exactly one reader in slang v12.2 (`VariableDeclStatement::evalImpl`,
     MiscStatements.cpp:75; the flag does not exist in v12.1, `git grep` at v12.1 is empty), so the
     flag is v12.1's evaluation. That makes it v12.1's *mistakes* too: the break above is one.
     One EvalContext was not converted (EmitHelpers.h `pkgCatDigits496`); cell S/a13 shows it
     equal on both binaries.
  2. § subBodyListUnwrap557: `bindItems` is called only from `SubroutineSymbol::getBody`; cell B/q06
     (a generic-class function with a local and one bad statement: two items) is NE on pristine
     and EQUAL here, the law's first own proof. B/q03, q04, q09 controls equal on both.
  3. § repStructPatRebuild557: no break. It converts p09 (mixed member types), p10 (variable
     operand), p11 (count 1), p12 (class property), p15 (two declarators + procedural), p17 (hex
     count); p13 (inside an automatic function) goes NE -> STRICT_NOTEQUAL.

## Attack grid (pristine / implementer / verified)

| cell | shape | P | I | V |
|---|---|---|---|---|
| S/a01 | static `int k = 2;` initializer | NE | NE | NE (residue: slang skips the initializer, Surelog applies it) |
| S/a03 | static function in a localparam and a cont_assign | NE | EQ | EQ |
| S/a04 | static function in `initial` | EQ | EQ | EQ |
| S/a05 | `function static int` | NE | NE | NE (folds now; INT vs golden UINT, same as automatic twin x01) |
| S/a06 | non-constant argument | EQ | EQ | EQ |
| S/a07 | package function, parameter argument | NE | NE | NE |
| S/a08 | generate-if condition | NE | NE | NE (same bytes as pristine) |
| S/a09 | automatic calls static | NE | EQ | EQ |
| S/a10 | static class method | STRICT_NE | STRICT_NE | STRICT_NE |
| S/a11 | logic vector local | NE | NE | NE (BIN:10101010 vs UINT:170) |
| S/a12 | net declaration initializer | NE | NE | NE (same bytes as pristine) |
| S/a13 | package concat parameter | EQ | EQ | EQ |
| S/a14 | nested call, `int unsigned` local | NE | NE | NE (INT vs UINT) |
| S/a15 | automatic, read before write | STRICT_NE | STRICT_NE | STRICT_NE (automatic: outside the flag) |
| S/a16, a17, a19, a02 | static, read before write | EQ | STRICT_NE | EQ (the fix) |
| S/a18 | unused uninitialised static | NE | NE | NE (folds; INT vs UINT) |
| S/a20 | `d[1] = a; return d;` | EQ | EQ | EQ |
| S/a21 | index from an unset static | STRICT_NE | STRICT_NE | STRICT_NE |
| S/a22, a24 | assigned on every arm | NE | NE | NE (INT vs UINT) |
| S/a23 | assigned on one arm (taken) | NE | NE | NE |
| S/a25 | assigned in a loop that runs | NE | EQ | NE (the fix's cost, see above) |
| R/p01 | nested struct members | NE | NE | NE (struct_net span, count size 64 vs 32) |
| R/p02 | replication inside an outer pattern | NE | NE | NE |
| R/p03 | count `(1+1)` (abstains) | NE | NE | NE |
| R/p04 | count `2'd3` | NE | NE | NE (count vpiSize 2 vs 96; ref_typespec names) |
| R/p05 | typed `S'{2{1, 2}}` | NE | NE | NE |
| R/p06 | array of structs | NE | NE | NE |
| R/p07 | packed struct variable | NE | NE | NE (same bytes as pristine) |
| R/p08 | struct parameter | NE | NE | NE |
| R/p09-p12, p15, p17 | see above | NE | EQ | EQ |
| R/p13 | in an automatic function | NE | STRICT_NE | STRICT_NE |
| R/p14 | package localparam | NE | NE | NE |
| R/p16 | generate scope, genvar operand | NE | NE | NE (same bytes as pristine) |
| B/q03, q04, q09 | controls | EQ | EQ | EQ |
| B/q05 | bad item in a named loop block | NE | NE | NE (same bytes: `named_begin lp` written as `begin`) |
| B/q06 | local + one bad statement | NE | EQ | EQ |
| B/q07 | module-scope generic class | NE | NE | NE (same bytes: hier_path written as ref_obj) |
| B/q08 | class in an interface | NE | NE | NE (same bytes: class not written) |

No cell is pristine-right and verified-wrong.

## Full gate on the verified binary (one `tests/sweep.sh` run, rc=1)

    probe       regressions=0 conversions=100 changes=6 only-fresh=30 only-committed=0
    surelog     regressions=2 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=24 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=1 (IDENTICAL=1386 EQUIVALENT=54 DIVERGENT=16; not excused=1)
    svtests     regressions=0 conversions=130 changes=1

- Probe: the implementer's 100 conversions and 6 CHANGE rows exactly; 30 only-fresh (the
  implementer's 12 and these 18, all EQUAL but p13 STRICT_NOTEQUAL).
- Surelog: CONVERSION BuildUVMPkg, FuncLocalArrayElemFold, MiniAmiq, TfItemUnpackedLocal, both
  modes. uhdm2rtlil: CONVERSION func_local_array_elem_fold, both modes.
- sv-tests: 130 CONVERSION DIFFERENT -> EQUAL: chapter-5/5.10-structure-replication and 129 UVM
  rows (chapter-16/18 `-uvm`, generated/uvm*, testbenches/uvm*, uvm/uvm_files). They come from
  § subBodyListUnwrap557: on a sample of four, pristine and the verified binary with
  `R11U557_BODYLIST_OFF=1` both read DIFFERENT, and with `R11U557_OFF=1` the database is
  uhdm-cmp equal and STRICT_EQUAL to pristine's (UVM databases are not byte-stable even
  pristine against pristine, so bytes do not decide there). The implementer's gate could not
  see them (its symlinked slot put the main checkout's path in UVM's `__FILE__` strings).
- sv-tests CHANGE generated/rsd/rsd.sv SURELOG_CRASH -> TIMEOUT: Surelog crashes; our run hit the
  120 s cap under the machine's load. Alone, pristine takes 145 s and the verified binary 104 s,
  and the two databases are byte-identical. A timing verdict, not a database difference.
- Every regression of this run is the slot, not the pass: the surelog rows (ApbSlave, both modes),
  the 24 uhdm2rtlil rows (every ibex module, both modes) and the downstream row (mul_unsigned
  IDENTICAL -> EQUIVALENT) read the same on the pristine binary in this slot, and the databases
  are byte-identical between pristine and verified (50 of 50 for the first two groups, the
  downstream database too). ibex's first difference is `__FILE__` in an `$error` string: golden
  holds the main checkout's path, ours the slot's (the golden cache key is relative, the content
  is not). The main tree's gate decides them.

## Not proven

- The definite-assignment walk is a conservative model of Surelog's dynamic evaluation (a read is
  a read only if the run reaches it). It never adds a difference against pristine; it gives up
  folds such as S/a25 and S/a23.
- The INT / UINT constant type of a fold through a function with an `int` local (a05, a14, a18,
  a22, a24, x01) is a residue independent of this pass (the automatic twin x01 is NE on pristine).
