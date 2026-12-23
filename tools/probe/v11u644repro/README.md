# v11u644: verifier of pass 644 (§ retNameBareImportTdAliasPair644)

Verifier pass on base 553e908d0 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4); the implementer wrote and gated on cbd651f8a, the patch
applied on 553e908d0 without a conflict. Direction everywhere: LHS, `-`,
golden = Surelog; RHS, `+` = ours.

## Verdict

| law | verdict |
|---|---|
| § retNameBareImportTdAliasPair644 (R11U644_RETBAREIMPORT_OFF) | ACCEPT-WITH-FIX |
| § retNameImportSite644v (R11V644_IMPORTSITE_OFF), verifier fix | new clause of the law's predicate |
| § retNameTdFold644v (R11V644_FOLD_OFF), verifier fix | new clause of the law's clone minting |

Two breaks on legal SystemVerilog, both fixed in the law's own arm of
`drainFuncRet` (src/ModuleEmit.cpp), each under its own switch; the law's
predicate is now computed before the first clone is minted (`fire644`).

1. **A package function seeing the typedef through a `$unit` import**
   (va30 `import p::*;` and va38 `import p::t_t;` at file level, `package q;
   function automatic t_t f`): the law wrote the clone pair; golden keeps the
   one qualified clone `p::t_t` with no alias, as the base did (idnew: 2 x
   {logic_typespec t_t, ref_typespec, range, 2 constants} golden lacks).
   The minimal pairs are the implementer's own residues with the import
   moved into the package: rv10 / va30 (wildcard), rv20 / va38 (named).
   Fix § retNameImportSite644v: for a function of a package the law fires
   only when a member import of that package (explicit, or wildcard whose
   package resolves the name, export chains included: va31) resolves the
   return typedef.
2. **A symbolic packed range** (va11 `typedef logic [W-1:0] t_t` with a
   package localparam, va17 `[$clog2(16)-1:0]`, va34 package function, va35
   generate block both modes): golden folds the range of BOTH clones of the
   pair in every view (INT:3, constType 7); the base's clone kept the
   symbolic operation, and the law copied it into the twin (idnew: operation,
   ref_obj W, constant golden lacks). Fix § retNameTdFold644v: the law's
   clones are minted folded (`topPf0 = true` for mkClone0). All four cells now
   STRICT_EQUAL (they were CMP_FAIL with the base and with the implementer's
   binary).

A third finding was tried and taken back: the twin's `vpiInstance`. Golden
Instances the twin at q on va02 / va45 / va46 (a module importing p::t_t
through q's export); a first fix took "the package named by the import", but
va48 (the module imports p::t_t directly, q also imports it) and vb01 / vb02
/ vb03 (other packages importing p, the module importing p) show golden's
rule is "the LAST package of the design that imports p" (vb01: r of q and r;
vb02: q with an unused wildcard import). Neither comparator reads a
typespec's vpiInstance (all those cells read STRICT_EQUAL with the
Instance at p), so the law keeps the implementer's choice (the typedef's
package) and the rule is recorded as an abstention (CLAUSES) for a later
pass.

## 1. Reproduction (own binaries on 553e908d0)

- rebased binary md5 ccbf16fe93fb = build/slang-uhdm before the fix;
  pristine.bin is the base.
- Implementer's grid, 25 cells (23 RV + 2 SM) both modes: every verdict of
  the implementer's table reproduced (default: 14 convert to STRICT_EQUAL,
  rv09 / rv10 / rv20 CMP_FAIL with the local right, rv07 and sm02 residues
  byte-same; -elabuhdm: rv08 / rv23 convert, the rest byte-same).
- Target func_nested_case_no_default (uhdm2rtlil, filter run):
  CONVERSION default and testflags CMP_NOTEQUAL -> CMP_EQUAL, strict
  `equal`, on the implementer's binary and on the verified one.
- Switch-off identity (implementer's binary): R11U644_OFF and
  R11U644_RETBAREIMPORT_OFF give the pristine bytes on 25 cases x 2 modes x
  2 switches = 100 cells, and on the target row.

## 2. Attack grid (held-out, `cases/VA`, both modes)

Axes and cells (template: `package p; typedef logic [3:0] t_t;`, module
`top import p::*`, `function automatic t_t f(input logic a); f = {4{a}};`,
`assign o = f(s)`):

| axis | cells |
|---|---|
| where the import stands | va01 module body, va19 inside the generate block, va25 inside an interface, va32 `$unit` + interface, va30 / va38 `$unit` + package function, va31 package function through an exporting package, va02 / va45 / va46 / va48 module through an exporting package (wildcard header, named body, `$unit`, direct) |
| where the function stands | va13 two modules, va18 nested generate, va28 generate loop, va29 case generate, va39 program, va03 same package (control), va27 parameterised module twice |
| typedef kind | va08 enum, va09 struct, va10 union (no move: not a logic typespec), va12 forward typedef, va22 `[0:3]` |
| range form | va11 package localparam, va17 `$clog2`, va33 / va36 / va37 the same range in the qualified, `$unit`-typedef and same-package arms, va34 / va35 package function / generate block |
| return-name use | va07 `return` only (no local: nothing moves), va15 read on the RHS, va16 bit-select after a constant, va40 passed as an argument, va14 recursive call, va21 function never called, va20 called from always_comb, va26 with a local of the same type |
| lifetime and form | va05 static, va06 packed dimension on the return type, va24 module typedef of the package typedef, va04 task output (no return name) |
| names | va23 (`cfg_pkg::word_t`, `make_word`, `dut_core`), va47 two packages and two functions |
| other importers of p | vb01 two importing packages, vb02 unused wildcard, vb03 used wildcard |

Results on the verified binary (P = pristine, N = verified; default | -elabuhdm):

| cell | default | -elabuhdm |
|---|---|---|
| va01 body_import, va05 static, va13 two_modules, va15 read_ref, va20 always_call, va21 uncalled, va22 rev_range, va23 names, va25 iface_import_inside, va26 local, va27 param_module, va32 iface_unit_import, va40 ref_as_arg, va45, va47, va48, vb01, vb02, vb03 | CMP_FAIL -> STRICT_EQUAL | byte-same (equal) |
| va18 genblk_nested, va28 genfor, va29 case_gen | CMP_FAIL -> STRICT_EQUAL | CMP_FAIL -> STRICT_EQUAL |
| va11 param_range, va17 clog2_range, va34 param_range_pkgfn | CMP_FAIL -> STRICT_EQUAL (fold fix; implementer's binary CMP_FAIL with new objects) | byte-same (equal) |
| va35 param_range_genblk | CMP_FAIL -> STRICT_EQUAL (fold fix) | CMP_FAIL -> STRICT_EQUAL (fold fix) |
| va30 / va38 package function, `$unit` import | CMP_FAIL, byte-same (import-site fix; implementer's binary added the pair) | byte-same |
| va02, va31, va46 (exporting chains), va12 fwd, va14 recursive, va19 genblk import, va39 program | CMP_FAIL -> CMP_FAIL: the local agrees with golden (names, fullnames, alias), first difference earlier and unrelated (module/package/program listing, an operation typespec in va14) | byte-same or CMP_FAIL both |
| va03, va04, va07, va08, va09, va10 | equal, byte-same | equal, byte-same |
| va06 packed_dim, va16 bitsel, va24 module_td_alias, va33, va36, va37 | not equal, byte-same (other sites; residues) | byte-same |

Object identity (`idnew.py golden base verified`, both modes, all 72 cells
of both grids): 0 objects the verified database has more of than golden and
the base. Before the fixes: va30 / va38 (the pair, 10 objects each) and va11
/ va17 / va34 / va35 (the twin's symbolic range, 3 to 4 objects).

Elaborated mode (master's point 4): the law changes bytes only in the
generate-block cells (rv08, rv23, va18, va19, va28, va29, va35). In each the
objects the law adds (logic_typespec t_t, its ref_typespec, the twin, range,
two constants) are golden's objects at the same place (key diff golden vs
verified lists none of them; rv08: golden 105 objects, base 105, verified
110, the 5 extra are the base's own duplicated port objects of the module,
not the law's); the reachable walk is unchanged (94 / 94 / 94). Module,
interface and package functions are byte-same in -elabuhdm.

`--parent 3` on the moved cells: the parent records are the module's listing
parents, the import typespec and the range of the function's own vpiReturn
clone (the rv02 control, equal in the base, holds the same 7 records); none
is parented at an object the law mints.

Grid invariants left fixed, and the cell that flips each: one function per
module (va13, va47, rv21), one instance (rv11, va27), continuous assignment
call (va20, va21), header import (va01, va19, va25, va32, rv03, rv04), the
typedef 4 bits wide (rv14, rv16, rv17, va22, va11, va17), the package named
p (va23), an automatic function (va05), single file (not varied: the gate's
suite rows are multi-file).

Coverage: of the default-mode cells where golden's local differs from the
base's (the implementer's 15 and 33 of this grid), the verified law
reproduces the local in all of them; it abstains where golden keeps the
base's shape (va30, va38, rv02, rv06, rv19) and in rv07 (typedef of a
typedef, the implementer's abstention). va06 and va16 are other sites.

## 3. Master's points

1. Spellings: header, body, `$unit`, named, generate-block, interface,
   program, export chains convert or agree at the local; the same-package
   function (va03) is untouched; task output (va04) and `return` only (va07)
   move nothing; static (va05) converts; `t_t [1:0]` (va06) is another
   shape (residue); signed and implicit return covered by rv16 / va07.
2. Kinds: enum, struct, union, int, bit: byte-same and equal; forward
   typedef (va12) agrees at the local; typedef of typedef (rv07) abstains at
   the base's bytes.
3. Two objects per function: two functions (rv21, va47), two modules (va13),
   module twice (rv11, va27), recursive (va14), name used twice (va15, va40):
   idnew 0, the local equal to golden.
4. Elaborated mode: above.
5. The predicted rp32 move: rp32_r5p_csr (the `cause_f` of the target's
   comment) is SLANG_REJECT in both modes, so the law has nothing to act on
   there; the other rp32 rows are equal already. The content scan below is
   the answer for cva6 / pavona / opentitan.
6. sv-tests: first run in the gate below.

## 4. Switch-off identity (verified binary)

- R11U644_OFF and R11U644_RETBAREIMPORT_OFF: the pristine binary's bytes on
  72 cases x 2 modes x 2 switches = 288 cells.
- R11V644_OFF: the implementer's binary's bytes on 144 cells (72 x 2 modes).
- R11V644_IMPORTSITE_OFF moves exactly va30 / va38 (default);
  R11V644_FOLD_OFF exactly va11, va17, va34, va35 (and va35 -elabuhdm).

## 5. Residues

- vb01 / vb02 / va48 (and va02 / va45 / va46): the twin's vpiInstance is the
  last package of the design that imports p; ours is p (not compared).
- va33 / va36 / va37: the symbolic range of the qualified, `$unit` and
  same-package arms' clones (golden folds); the base's, untouched.
- va06: a packed dimension on the bare return type (packed_array_var local).
- va16: the constant assigned to the return name carries the bare clone in
  golden.
- va30 / va38: the package function's vpiReturn is `p::t_t` in golden, `t_t`
  in ours (emitTaskFuncs, the base's).
- va24: a module typedef of the package typedef (golden ref_var local).
- va02 / va12 / va19 / va31 / va39 / va46 / va14: earlier unrelated first
  differences.

## 6. Gate

Prediction (written before the gate): probe: only-fresh = 46 (the
implementer's 19 and this pass's 27 cases), no other mover; surelog: no
mover; uhdm2rtlil: CONVERSION func_nested_case_no_default default and
testflags, no other mover; svtests: no mover.

Observed (verified binary md5 f863cf2e8ad4, stages probe surelog
uhdm2rtlil svtests in one run, exit 0):

- probe: regressions=0 conversions=0 changes=0 only-fresh=46 (all 46 new
  cases EQUAL, strict equal).
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2 changes=0 (CONVERSION
  func_nested_case_no_default default and testflags, CMP_NOTEQUAL ->
  CMP_EQUAL).
- svtests: regressions=0 conversions=0 changes=0 (first sv-tests run of
  the pass; no mover).

Exactly the prediction.

Content scan against the control sweep of 553e908d0: 50946 pairs differ in
bytes; 50693 STRICT_EQUAL, 4 RAW_STRICT_EQUAL, 46 ONLY_SWEEP (the new probe
cases), 201 NOT_EQUAL and 2 STRICT_NOTEQUAL (col). Of the 203: the target
row in both modes (the conversion), and 201 rows of the known path noise:
SimpleUVM / MiniAmiq / SeqDriver / Scoreboard / ApbSlave (surelog, both
modes), 17 ibex and prim_lfsr_perm rows (uhdm2rtlil, both modes), 156
sv-tests rows (UVM examples and testbenches, chapter-18 randomization and
chapter-16 rows). Every suite row (43) and a spread sample of 40 sv-tests
rows (every fourth) were rerun with the PRISTINE binary on the row's own
command line in this worktree: 83 of 83 read STRICT_EQUAL
(`uhdm-strictcmp --canon-fullname 2`) against the gate's database, so
each is the checkout path, not the law. No open row moved; no uhdm2rtlil
row moved its database while its verdict stayed not equal (a downstream
verdict cannot move).

## Landing check (master, land-change 1a)

The patch was verified on 553e908d0 and lands on the head after passes
641 and 640 (both write src/ModuleEmit.cpp; the patch applied without a
conflict; the landing binary is built on that head).

Held-out grid on what the verifier's grid left unvaried: the body of the
function and what else in the design uses the typedef. 35 cells from the
template of the verifier's grid (`package p; typedef logic [3:0] t_t;`,
`module top import p::*`, `function automatic t_t f`), both modes, on the
landing binary against the base's, read by the list of all objects and
`idnew.py`; the cells are under `landing/`.

- The body (b01 to b04, b14 to b16, b21): the return name written in a
  case without default, an if/else, a for loop, a case nested in an if, a
  compound assignment, part selects, a named block, beside a `return`.
- The typedef and its other users (b05 to b13, b17 to b20, b22 to b34):
  an argument of the same typedef, two functions, two typedefs, a scalar
  typedef, two packed dimensions, a signed typedef, a non-ANSI function, a
  function calling a function, a child instantiated twice, a variable, a
  wire, an array, a port, a parameter or a localparam of the typedef
  beside the function, a variable of it in a generate block and in a child
  module, one function qualified and one bare, a named import, a function
  in the else branch of a generate if. b00 is the plain control, b32 a
  variable of the typedef with no function.

What the grid read:

- Default mode: 32 cells move, 2 keep the base's bytes and are equal
  before and after (b16, b32), and b00 is the control. 27 reach
  STRICT_EQUAL from CMP_FAIL; b03, b04 and b14 reach STRICT_NOTEQUAL
  (name) and b29, b33 stay CMP_FAIL with fewer of golden's objects
  missing (15 to 10, 13 to 9): in all five the first difference left is
  one the base writes in the elaborated mode too, where the law does not
  act. In no cell does golden lose an object.
- Elaborated mode (34 cells, the control not run): 33 keep the base's
  bytes; b24 (the function in a generate block) moves from CMP_FAIL to
  STRICT_EQUAL.
- `idnew.py` prints nothing in 62 of the 69 readings and one key, a
  `ref_typespec` under a `logic_typespec` named `t_t`, in seven
  default-mode cells: b17, b25, b26, b28, b30, b33, b34, every cell with a
  variable or a net declared by the bare typedef name anywhere in the
  design. Read key by key, this is not an object of the law. What the law
  changes from the base to the patched database is in each of the seven
  the same five objects as in the plain control b00 (one clone under its
  `ref_typespec`, its range and two constants, one alias `ref_typespec`),
  and in b00 these are golden's with nothing beyond. The object beyond
  golden is the base's: for a variable of a bare imported typedef the base
  writes one unparented clone with an alias reference that golden does not
  write (b32 shows it alone, with the same bytes before and after). In
  the base the function's missing alias reference and the variable's
  surplus one stood under one key and the counts met; with the law the
  surplus shows. The seven cells are STRICT_EQUAL by both comparators
  (the surplus is not reached by the walk). Residue of the base, named
  here; the law is not held for it.

Clause pairs rerun on the landing binary: the first pair of each of the
three laws (sources diffed, each pair differs in its property alone).
rv01 / rv02 (bare against qualified return type): golden writes the pair
of clones in rv01 and none in rv02; rv01 converts, rv02 keeps the base's
bytes and is equal. rv10 / va30 (the import inside the package against
the same import at file level): golden writes the clones in rv10 and none
in va30; rv10 moves toward golden (the implementer's residue), va30 keeps
the base's bytes. va11 / rv01 (a range by a package localparam against a
literal range): golden writes the same objects with folded constants in
both; both convert.

### The landing gate

Full gate on the landing binary at the head after pass 640: exit 0,
`regressions=0` on all five stages. uhdm2rtlil 2 conversions
(func_nested_case_no_default, default and testflags, to CMP_EQUAL); probe
46 new cases, all EQUAL; Surelog suite, sv-tests and downstream no mover.
Content scan against the control sweep: the two converted rows and the 46
new cases, nothing else; no open row's content moved. Byte comparison:
Surelog suite 0 of 1252, uhdm2rtlil 2 of 3182 and downstream 1 of 1595,
the converted test.
