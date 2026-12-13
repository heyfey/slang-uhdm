# v11u712repro: verification of pass 712 (package and own parameter reads in subroutine bodies)

The adversarial verification of r11u712repro. The verified binary is the
implementer's patch plus four verifier fixes, each switched
(`R11V712_<NAME>_OFF`, all at once `R11V712_OFF`).

## Verdicts

| law | verdict |
|---|---|
| § pkgTfQualParamFolds712 | ACCEPT WITH FIX (§ qualFoldTakesConsumer712v) |
| § qualReadStampsClone712 | ACCEPT WITH FIX (§ qualStampSelLhsAbstains712v) |
| § qualReadFoldTakesStoreTs712 | ACCEPT WITH FIX (§ qualFoldSizedByLhs712v) |
| § ownPkgReadFoldIsInt712 | ACCEPT (the row does not need it; it converts 10 cases alone: g09 g12 g13 g18 g29 g30 y06 z03 z06 z09) |
| § ownParamReadIsInt712 | ACCEPT WITH FIX (§ ownParamOverrideAbstains712v) |

uhdm2rtlil `yosys_issue_4318_package_param_cross_ref` reads STRICT_EQUAL in
both modes on the verified binary (232 and 142 objects), with every verifier
switch off too. Each of the implementer's switches off alone: R11U712_OFF,
QUALFOLD, QUALSTAMP, OWNPARAMINT give CMP_FAIL, QUALFOLDTS STRICT_NOTEQUAL
line, OWNREADINT keeps the same bytes.

## Verifier fixes

- **§ qualFoldTakesConsumer712v** (ExprEmit.cpp, `R11V712_QUALPAR_OFF`).
  The qualified-read constant had no parent under a system function call
  (`$clog2(q::P)`) or a case item (`q::P:`); golden parents it there.
  Cases u18, q01 (equal), q03, q06 (nearer, residues).
- **§ qualStampSelLhsAbstains712v** (TaskFuncEmit.cpp, `R11V712_SELLHS_OFF`).
  When a call is the whole right side of a continuous assignment whose left
  side is a select (`a[0]`, `a[i]`, `a[31:0]`), golden shares the stamped body
  constant as the fold (one object, its stamp named after the last scope).
  The stamp made those cells further than the base (g05 46 to 50, s11 12 to
  14); it now abstains. Minimal pair s11 (`assign a[0] = f();`) against s12
  (`assign a = f();`, equal). The implementer's generate-for boundary was not
  golden's: s09 (generate-for, plain left side) is stamped, s11 (no generate,
  select) shares.
- **§ qualFoldSizedByLhs712v** (ModuleEmit.cpp, `R11V712_QUALSIZE_OFF`). The
  typed fold kept the parameter's 32 bits where golden sizes it by an integral
  left side of 1 to 64 bits, truncated and UINT (u31: P = 300 into 8 bits is
  UINT:44 size 8). Pairs u20/u29, u26/u30; u27 u28 u31 equal.
- **§ ownParamOverrideAbstains712v** (ParamEmit.cpp, `R11V712_OVERRIDE_OFF`).
  Golden runs the function on the DEFINITION's value for an overridden
  instance (o01: `#(.R(7))` gives INT:5; o04 defparam the same), against
  IEEE 1800-2017 23.10. The implementer wrote INT:7, a form golden writes
  nowhere. The law abstains (the base's UINT:7) unless the declaration's
  literal equals the instance's value (o02 `#(.R(5))`, equal). Minimal
  source: `module m #(parameter int R=5)(output int a); function int f();
  f = R; endfunction assign a = f(); endmodule` instantiated `m #(.R(7)) u1`.
  g15 moves from the implementer's ofd 2+2 to 3+7 (base 5+13).

## Master's items

1. x01 (value forms): law 1 writes golden's form for int P, hex 8'hA5 (bare
   HEX), and q::P as an operand; law 3's typespec on the untyped fold is
   golden's. Abstentions (golden INT, ours a ref_obj): N = -3, 4'd9, byte,
   longint, signed. ofd d 111+381 to 72+337, e 148+534 to 105+438.
2. x02: 120+121 to 20+9 (d), 136+240 to 20+9 (e). The rest is base's: the
   typespec of f_call's and f_loop's folds, and the y04 return clone.
3. x03: 199+171 to 189+173 (d). Law 2 stamps ifc.fq and m.fq as golden; a
   two-call fold stays UINT where golden writes INT. g15: see the override fix.
4. x04: 438+84 to 433+63 (d). Every law that fires writes golden's fields;
   member reads, elements and whole structs: no law fires, base's bytes.
5. The row needs QUALFOLD, QUALSTAMP, QUALFOLDTS and OWNPARAMINT; not
   OWNREADINT (see Verdicts).
6. Fenced grep of qualified parameter reads in files with functions: Surelog
   7 files, uhdm2rtlil 36, sv-tests 0; only the row has the package-function
   shape. package_task_func (reads in initial blocks and variable
   initializers), pkg_func_case_return_by_name (an enum value), UnsizedFunc
   (module parameter declarations), pkg_struct_param_const_function: same
   bytes, no trace.
7. Generate-for flag: the boundary is the select left side, not the generate
   (fix 2). g04 52 to 47+5, g05 and s01 to s04 the base's bytes.
8. Homes: a $unit function (u10) converts; a program (u12) same bytes,
   equal; an interface (u13 same bytes, u14 19 to 14); a class method (u33,
   u34) residue, nearer; a package class through t::C::f() is rejected by
   Surelog (excluded).
9. B pairs of the implementer's CLAUSES: g27/g22 and y07/y06 had golden INT on
   both sides; g27/g22 became g27/z04 (own against imported parameter),
   y07/y06 was removed (coverage), g27/u02 became p01/u02 (the module twin of
   u02). The other pairs differ in golden.
10. Switch-off identity on 266 cell-modes (the implementer's 62 cells, the
   verifier's 65, the master's 4, five suite rows; both modes): R11U712_OFF
   and all nine switches give the pristine bytes, R11V712_OFF the
   implementer's bytes, 266 of 266.
11. The gate and the content scan: see the final report of this pass.

## Grid

Cases under tests/probe/v11u712repro/cases (equal in both modes, LAW names
the law) and tools/probe/v11u712repro/cases (residues and attacks).
`bin/forms.py <uhdm-dump>` lists every assignment right side with kind,
span, decompile, size, value, typespec and parent. Mode d is Surelog
`-parse -nobuiltin -nocache` against `--single-unit --nobuiltin`, mode e adds
`-elabuhdm`/`--elabuhdm`.

Residues (ofd base to verified, mode d): o01 o04 3+7 (override, LRM),
o03 o05 o06 0+29 to 0+25, o12 o13 same bytes, o16 12+18 to 9+3, q03 12+16 to
4+8, q06 16+17 to 11+12, s01 to s04 s08 s10 s13 base's bytes, s06 s07 s09 u22
10+2 to 4+2, s11 1+11 to 0+8, s14 7+21 to 0+10, u13 same, u14 19+0 to 14+1,
u17 same, u23 6+35 to 4+29, u33 u34 0+31 to 0+18, x01 to x04 above. No cell
is further from golden than the base.

An independent verifier ran (this pass).

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 702 to 711 and
713 (pass 713 was verified at the same time and lands under the
same gate; the sources applied without a conflict), built in the
main tree, against the binary of that head with pass 713. Four
held-out cells (`landing/`) and the eighteen cases of the nine
clause pairs, default and `-elabuhdm`: every run exits 0, every
held-out cell is nearer to golden by order-free distance and
holds more of golden's objects and fewer beyond golden, no new
object is unreached or without a parent. Distance of the dumps to
golden (base to patched; golden's objects missing), default mode,
then the elaborated mode:

| cell | default | `-elabuhdm` | verdict |
|---|---|---|---|
| x01 ten package functions reading a parameter of another type each (`int`, negative, `logic [7:0]` at 8 and 16 bits, `bit [3:0]`, `byte`, `longint`, signed, untyped, a sum), a child instantiated twice | 492 to 409 (25 to 13) | 682 to 543 | CMP_FAIL |
| x02 the read as a return value, in a condition, a loop bound, a call's argument, through a local, own and foreign parameter, a task | 241 to 29 (28 to 4) | 376 to 29 | CMP_FAIL |
| x03 a module's header parameter, an override in one of three instances, a localparam, a function in a generate-for, an interface | 370 to 362 (41 to 39) | 528 to 520 | CMP_FAIL |
| x04 a chain of three packages, a struct parameter's member, an array parameter's element, an enum, a whole struct | 522 to 496 (78 to 74) | 322 to 264 | CMP_FAIL |

One named count: the first case of the select-left-side pair
(s11, `assign a[0] = f()`, a residue case) reads the key
`int_typespec` of the function's return type under a
ref_typespec at 2 where golden has 1 and the base 1 (default
mode; 1, 0, 0 elaborated): golden shares the stamped body
constant as the fold there and we keep a fold of our own with its
own reference (the A clause of § qualStampSelLhsAbstains712v);
the cell goes from 12 to 8. The clause pairs read as the laws
state.

### The landing gate

Full gate on the landing binary (one gate for pass 713 and this
pass): exit 0, regressions=0 on all five stages. Movers of this
pass: uhdm2rtlil yosys_issue_4318_package_param_cross_ref converts
(default and testflags); 76 new probe cases, all EQUAL; Surelog,
the downstream stage and sv-tests: no mover. Content scan against
the sweep of the previous head: the row's two databases, the new
cases and two open probe cases the laws move nearer (s37 of pass
266, vs10 of pass 284's verifier: a module function's `return` of
its own parameter); the other rows it lists are pass 713's.
