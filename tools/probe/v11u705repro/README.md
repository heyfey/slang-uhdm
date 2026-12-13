# Pass 705, verifier (v11u705repro)

Verifier: opus, effort medium. Base 3c5079466 (Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4), worked in place on the implementer's tree.
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Verdict per law

| law | verdict |
|---|---|
| § pkgSubOwnBoundRef705 | ACCEPT (gaps named) |
| § pkgSubVarBoundCopy705 | ACCEPT (gaps named) |
| § pkgRetArrAtType705 | ACCEPT-WITH-FIX (§ retOneWrittenDim705v) |
| § caseBCastNoBail705 | ACCEPT (no golden cell bails on v1.96; gaps named, a widening measured and withdrawn) |

## Fix: § retOneWrittenDim705v (`R11V705_RETONEDIM_OFF`, TypeEmit.cpp at law 705's return test)

The master's cell h01 showed `logic_var '' 35:22 ^function 'deep'`
golden 0 / base 0 / patched 2. Pairs (cases/r, both modes):

- What decides is the number of WRITTEN packed dimensions, not the name
  assignment or the block local. r01 (`s_t [N-1:0] f`, return) and r03
  (same, `f = acc;`) and r08 (local in a for-loop block) all move toward
  golden without a surplus key; r02 (`s_t [1:0][N-1:0] f`), r04 (two dims
  with the name assignment), r05 (two literal dims), r17 (two dims, module
  function over an imported typedef) each wrote `logic_var '' 4:22
  ^function` twice (golden 0, base 0).
- Golden there: a packed_array_var located over the WHOLE written type
  (4:22-4:38) with two ranges and a struct_var element; ours (base) a
  logic_var, and law 152's span truncates at the first dimension
  (4:22-4:31). The law gave the base's wrong-kind variable a location
  with the wrong end. For an enum element (r10) the variable is a
  packed_array_var but the end column was still 4:31 against golden's
  4:38.
- A typedef'd array name with no written dimension (r13, `a_t f`):
  golden binds `p::a_t` itself; the base writes an anonymous copy and
  the law located it at 5:22-5:25: `packed_array_typespec '' 5:22` and
  `range '' 5:22 ^packed_array_var` above golden's and the base's count.

The fix lets the law act only when the return type is a bare name with
exactly one written dimension and the type has one packed dimension.
After it: h01 idnew 0 both modes, distance 752 -> 224 (default) and
1183 -> 331 (elab), golden's objects missing 106 -> 40 / 156 -> 48 (the
implementer's binary: 38 / 46; the two located return keys of `deep`
are the difference, golden's packed_array_var 35:22 being missing in
both). r02 r04 r05 r10 r13 r17: idnew 0, none further than the base.

Note on law 152 itself (not this pass): a package function's LOCAL with
two dimensions (`s_t [1:0][N-1:0] acc;`) is truncated at the first
dimension by ours (5:5-5:14) where golden spans 5:5-5:21 (r02, r10),
the same in the base.

## Item 2: the reference against the fold

Field by field on golden (strict comparator, which reads name, full name,
binding, parent, location): the typespec's bound is `ref_obj N` (no full
name) under the `-` operation, bound to the parameter's param_assign Rhs
constant (2:21-2:22 in r02/h01); the variable's copy is a second tree
whose `ref_obj` has vpiFullName `<var>::N` (`p::deep::N`, `p::f::loc::N`)
and the same binding. 31 of my held-out cells read STRICT_EQUAL in both
modes with the law (all moved from CMP_FAIL): parameter vs localparam,
`int`/`int unsigned`/`logic [3:0]`/untyped, sized/unsized/hex literal
values, `[N-1:0]` `[0:N-1]` `[N:1]` `[N-1:M]` `[N-2:0]` `[1:N-2]`,
struct and enum elements, local/formal/task output/return, static
function, two instances plus a generate-for of three (one reference per
view: STRICT_EQUAL), a generate-if call, an interface function calling
the package function, a module function shadowing N, two packages each
with its own N, two functions of one package, a function never called,
a parameter imported by name from another package.

Gaps (golden writes the reference, the law abstains; A lines):
`N*2-1` (q05), `(N)-1` (q20), `N+1` (q22), a vector typedef element
(q08), a `$clog2` localparam (q16), class method (u19; r11u705's b27 is
rejected by Surelog with `ERR:UH0748`, so it is not a legal cell),
initialized local (u15), two dimensions (q17), unpacked dimension (q18).
Boundaries: own package against `import a::K;` (m01/m02, golden ref vs
none), plain `logic [N-1:0]` (q09, golden folds whole) against `s_t`.

The master's cells, golden objects still missing after the pass:
- h03 (24): `[N*2-1:0]` 12 objects (gap, q05), initialized local 6
  (gap, u15), `ref_obj C` ($clog2) 2 and `ref_obj D` (`N*2`) 2 (the
  operation-valued abstention b26), class method `ref_obj N` 2 (gap,
  u19) ... plus `import_typespec`/`struct_typespec us_t` of the base.
- h02 (53): package-qualified bounds `a::N-1`, `b::K-1` 12 (b16's
  abstention), the module function's qualified `b::K` 3, and 38 per-use
  parameter/typespec copies (int_typespec 2:13 x18, 7:13 x7, parameter
  N/K x4, ref_typespec x7, logic_typespec x2) whose counts are the
  base's (golden 25/14/3/31, base and patched 7/7/1/26): not this law.

Pass 687's cells: every tools/probe cell of r11u687 and
v11u687 run with pristine and verified binaries, both modes (its tests/probe cells are the gate's): 5 cells move
(r11u687 pf/p01 p02 p03 p05, v11u687 ip/i06); p01 p02 p05 become
STRICT_EQUAL in both modes, p03 87 -> 23, i06 155 -> 139; none further.
Also moved and converted, both modes: v11u554 fe/e02 and fe/e11, v11u152
KY/y02 (old residues).

## Item 3: § caseBCastNoBail705

Predicate (code): in law 109's assembler, while the bail member is
sought, a void cast (`Cfg.W'(x)`) whose parameter's value is a
`struct_var` (case B, the cast an operation since law 700) does not count.

Pairs (cases/k, one line apart): golden sizes the later member Z
(vpiSize 16, default listing) with a case-B cast in A (k01) and without
(k02); the base bails on k01 only; the law gives k01 golden's size
(`|vpiSize:16`, the only line it moves). The same holds for a
concatenation-valued parameter (k03 against k04): golden sizes Z on both
sides, the base bails on k03. I measured the widening (every void cast
of a non-pattern operation): it moved k03's default listing to golden
but added a size in k03's elaborated listing, where golden writes no
sized operation, and sized Z in the cast-pattern cell k05, where golden
sizes nothing (k06 shows golden leaves Z unsized without any cast). The
widening was withdrawn; k03 and k05/k06 are A lines. No v1.96 cell of
mine shows golden bail. The law only adds golden's size: idnew 0 in every
cb/k cell and on the f1 cells, h04 byte-identical (it holds no case-B
cast before a sized member in the forms the assembler models).

f1 b01/b02: the order-free line distance reads 158 -> 159 although the
added line is golden's (`|vpiSize:64` on the M_SW operation, g.dump
1268): golden has 50 `|vpiSize:64` lines, the base 52, ours 53. By
object identity (both modes): golden's objects missing 15 -> 15, ours
beyond golden 29 -> 29, idnew 0; the strict comparator after the change
reads only `fullname` (13 objects).

## Item 4: the converted row (uhdm2rtlil func_struct_array_member_cond_write)

On the verified binary: uhdm-cmp equal and STRICT_EQUAL (1562 objects
default, 1472 testflags). Six keys differ, none read by either
comparator: golden only `import_typespec '...pkg' 34:10 ^-` and two
`int_typespec '' 9:13 ^ref_typespec`; ours only `constant '' 0:0 ^-`
and two `import_typespec ... 34:10 ^module_inst` (golden's import
typespec unparented, ours parented). Base: 23 / 19 keys. idnew empty.

## Switch-off identity

546 cells x 2 modes (my grid, the master's four cells, every r11u705
case, r11u109 f1, and every tools/probe cell of passes 109, 152, 554,
642, 687, 700): `R11U705_OFF=1` and the four law switches together give
the pristine binary's bytes in 1092/1092; `R11V705_OFF=1` and
`R11V705_RETONEDIM_OFF=1` give the implementer's binary's bytes in
1092/1092. The verified binary differs from the implementer's in 14
cell-modes, all the fix's (h01, r02, r04, r05, r10, r13, r17).

## Held-out grid axes

Where: package function local/formal/return, task output, static
function, class method, `$unit` function, module function over an import,
interface function calling, generate-if and generate-for of three
callers, two instances, a function never called. Parameter: parameter
and localparam, four value types, literal forms (decimal, sized, unsized,
hex, `$clog2`), own vs imported by name vs other package of the same
name. Bound forms: seven. Element: struct, enum, vector typedef, plain
logic. Return: one and two dimensions, literal and parameter bounds,
typedef'd array name, bare and qualified, `return` and name assignment,
block local. Case-B: function, concatenation and cast-pattern values,
with and without a cast before, cast alone and in an operation.
Common to all cells and not varied: one source file, a single top.

## Prediction of the gate's movers (written before the gate)

- probe: CHANGE r11u109repro/grid/f1 b01_casts b02_shl b03_x32 b04_dec
  (NOT_EQUAL -> STRICT_NOTEQUAL); fresh: the 26 r11u705repro cases and
  my 36 v11u705repro cases, all equal; no regression.
- surelog: CHANGE StructParamFuncBodyFieldCompare default and testflags
  (CMP_NOTEQUAL -> STRICT_NOTEQUAL).
- uhdm2rtlil: CONVERSION func_struct_array_member_cond_write default and
  testflags.
- svtests: no mover. A grep of the sv-tests sources and cores for a
  package function with a typedef-element packed array over a parameter
  found none, so I expect no row's bytes to move there either; the
  case-B cast (a struct parameter from a function) is not used there.

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

- probe: `regressions=0 conversions=0 changes=4 only-fresh=62 only-committed=0`;
  CHANGE r11u109repro/grid/f1 b01_casts b02_shl b03_x32 b04_dec
  NOT_EQUAL -> STRICT_NOTEQUAL; the 62 fresh cases (26 r11u705, 36
  v11u705) all EQUAL.
- surelog: `regressions=0 conversions=0 changes=2`; CHANGE
  StructParamFuncBodyFieldCompare default and testflags CMP_NOTEQUAL ->
  STRICT_NOTEQUAL.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`; CONVERSION
  func_struct_array_member_cond_write default and testflags.
- svtests: `regressions=0 conversions=0 changes=0`.

Every mover was predicted; none unpredicted.

## Content scan (gate against the control sweep of 3c5079466)

57708 pairs differ in bytes: 57433 STRICT_EQUAL, 4 RAW_STRICT_EQUAL, 62
ONLY_SWEEP (the fresh probe cases), 209 content moved:

- 8 the gate's movers: r11u109 f1 b01-b04, StructParamFuncBodyFieldCompare
  and func_struct_array_member_cond_write in both modes.
- 45 suite rows that embed the checkout path (`__FILE__`): the ibex rows
  and prim_lfsr_perm of uhdm2rtlil (36), ApbSlave, MiniAmiq, Scoreboard,
  SeqDriver, SimpleUVM (9). The pristine binary rerun on each row's own
  command line in this worktree reads STRICT_EQUAL
  (`--canon-fullname 2`) to the gate's database in all 45.
- 156 sv-tests rows (the UVM examples, uvm_classes, UVM testbenches, two
  chapter-18 constraint rows): the pristine rerun of every fifth (32)
  reads STRICT_EQUAL to the gate's database in all 32.

No open row's content moved. uhdm2rtlil rows whose bytes moved while
their verdict stayed not equal: none (the moved uhdm2rtlil rows are the
conversion and the 36 path rows).

## Landing check (master, land-change 1a)

The verified patch on the head that holds pass 701, on top of pass
703 (landed under the same gate), built in the main tree, against
the binary of pass 703. Four held-out cells (`landing/`) and the
eight cases of the four clause pairs, default and `-elabuhdm`:
every run exits 0, no cell is further from golden than the base by
order-free distance, none holds fewer of golden's objects or more
objects beyond golden, no key stands above golden's and the base's
count and the object lists flag nothing. Distance of the dumps to
golden (base to patched; golden's objects missing, base to
patched), default mode (the elaborated mode reads alike):

| cell | distance | verdict |
|---|---|---|
| h01 a package's functions and a task: struct, enum and vector-typedef locals, formals and returns with parameter bounds, ascending and offset bounds, a two-dimension return; a child once and in a generate-for of two | 752 to 224 (106 to 40) | CMP_FAIL |
| h02 two packages: bounds naming the other package's parameter by import and by qualified name; an interface function and a module function; two interface instances | 493 to 289 (89 to 53) | CMP_FAIL |
| h03 a `$unit` function, parameters valued by an operation, a vector, `$clog2`; expression bounds, an initialized and a static local, a class method, a module function over a module parameter of the same name | 436 to 152 (66 to 24) | CMP_FAIL |
| h04 casts sized by members of a struct parameter in pattern members, default and overridden by a function call | 1196 to 1196 (the laws abstain: base's bytes) | CMP_FAIL |

The key above golden's count that h01 showed on the implementer's
binary (a located return variable for a two-dimension return type)
is gone with the verifier's fix. The clause pairs read as the laws
state (the cast pair's two cases are residue cells: nearer, not
equal).

### The landing gate

Full gate on the binary that holds pass 703 and this pass (one
gate for the two; each is its own commit): exit 0, regressions=0
on all five stages. Movers of this pass: uhdm2rtlil
func_struct_array_member_cond_write converts (default and
testflags); Surelog StructParamFuncBodyFieldCompare changes from
CMP_NOTEQUAL to STRICT_NOTEQUAL fullname in both modes; four probe
cases change the same way (r11u109repro grid/f1 b01 to b04); 62
new probe cases, all EQUAL; the downstream stage and sv-tests: no
mover of this pass. Content scan against the sweep of the previous
head: these rows and cases; every other database outside the two
passes is identical.
