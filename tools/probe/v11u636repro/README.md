# Pass 636 verifier (v11u636repro)

Verifier of pass 636 (r11u636repro). Base 0392a493e (the implementer's base
was fd1bf3d35; passes 616, 632 and 634 landed between and are in this base).
The implementer's patch applied with `git apply -3`, built; the frozen binary of
that tree and the pristine binary of the base are the two binaries of every
number below. Direction in every diff: LHS / `<` / golden = Surelog v1.95;
RHS / `>` = ours.

Verdict: **ACCEPT** (all seven laws), no code change. The clause table was
rewritten where a pair varied more than one property (CLAUSES of
r11u636repro: the implementer's lines kept where the pair is minimal, the
verifier's minimal pairs added, the non-minimal pairs taken out).

## 1. The eight claimed rows (reproduced on this base)

| row | baseline | pristine | patched |
|---|---|---|---|
| PortActualFuncCall (surelog) default / testflags | CMP_NOTEQUAL | CMP_NOTEQUAL | CMP_EQUAL, strict equal |
| bits_of_local_typedef (uhdm2rtlil) d / t | CMP_NOTEQUAL | CMP_NOTEQUAL | CMP_EQUAL, strict equal |
| param_unit_narrow_fold (uhdm2rtlil) d / t | CMP_NOTEQUAL | CMP_NOTEQUAL | CMP_EQUAL, strict equal |
| inst_port_func_call_actual (uhdm2rtlil) d / t | CMP_NOTEQUAL | CMP_NOTEQUAL | CMP_EQUAL, strict equal |

Each law's switch set alone on the eight rows (which rows fall back):

| law (switch) | rows that fall back with the switch set |
|---|---|
| qualPkgFoldTernSpan636 (R11U636_TERNSPAN_OFF) | bits_of_local_typedef d/t (STRICT_NOTEQUAL endcol) |
| qualPkgFoldCallArgBare636 (R11U636_CALLARGBARE_OFF) | bits_of_local_typedef d/t (CMP_NOTEQUAL) |
| unitParamCaRhsNoLocTs636 (R11U636_UNITCARHS_OFF) | param_unit_narrow_fold d/t |
| defConnCallArgBare636 (R11U636_DEFCONNCALLARG_OFF) | PortActualFuncCall d/t, inst_port_func_call_actual d/t |
| connCallArgDefNet636 (R11U636_CONNCALLARGDEF_OFF) | PortActualFuncCall d, inst_port_func_call_actual d/t |
| connCallOpArgByPort636 (R11U636_CONNCALLOPARG_OFF) | PortActualFuncCall d/t, inst_port_func_call_actual d/t (STRICT_NOTEQUAL fullname) |
| connCallImplicitNet636 (R11U636_CONNCALLNET_OFF) | PortActualFuncCall d/t, inst_port_func_call_actual d/t |

Every law carries a suite row; none is removable without losing one.

## 2. Switch-off identity

`R11U636_OFF=1` gives the pristine binary's bytes on 205 cells (the
verifier's first 119 grid cells, the implementer's 61 tests and 25 tools
cases), both modes (`--single-unit`, and `--single-unit --elabuhdm`): 410 of
410 byte-identical. The seven switches set together give the same on those
205 and on the 9 later pair cells: 428 of 428. Each switch alone moves only
its own family's cells (C: CALLARGBARE; T: TERNSPAN, which also reaches the
implementer's P cells under a conditional; U: UNITCARHS; F: the four
port-actual switches).

## 3. The held-out grid

Written before the implementer's cases were read
(`tools/probe/v11u636repro/gen.py`, `gen2.py`; the clause pairs t30-t34, c20,
c21, f45, f46 added after). 128 legal cells (one illegal cell, a module
instantiated in an interface, dropped), both modes, run like the probe stage
runs a case (`--single-unit`; Surelog `-parse -nobuiltin -nocache -sv -mt 0
-mp 0`, `-elabuhdm` for the second mode). Every cell read with idnew.py
(golden / base / patched): **nothing printed on 254 runs**. No cell goes from
equal to not equal (no pristine-right, patched-wrong cell).

Default mode, cells the patch moves (pn DIFF) and where they land:

| family | moved | strictly equal after | still not equal (the law's change toward golden, another cause remains) |
|---|---|---|---|
| C (`pk::` read inside a call's argument, parameter initializer) | 15 | 11 | c06 c09 c16 c18 (the function's elaborated fold, `$countones` / `$bits` folds) |
| F (a function call as a port actual) | 38 | 25 | f05 f07 f09 f12 f13 f19 f21 f28 f33 f36 f37 f38 f39 |
| T (`pk::` read in a conditional, parameter initializer) | 13 | 7 | t03 t09 t17 t18 (golden's dangling false-arm copy and typed true arm) t25 t26 (interface, child twice: the spans now golden's) |
| U (`$unit` parameter, continuous assignment) | 14 | 11 | u09 u23 u24 (value encoding: HEX / BIN / INT in golden) |

Elaborated mode: the same cells move, the same ones convert (CF -> EQ in
47 cells over both families of the default mode, plus 7 STRICT_NOTEQUAL -> EQ).
Every changed object of a not-equal cell was read against golden at the same
place: the removed typespecs (defConnCallArgBare636, qualPkgFoldCallArgBare636),
the spans (qualPkgFoldTernSpan636), the minted `logic_net <parent>.<fn>`
(golden and ours count the same function-named nets in every F cell),
the renamed references and their bindings (the definition's net, as golden).

### Axes varied, and what every cell had in common

- Port-actual call: named / positional / `.*` connection; argument a net, a
  wire, a variable named like the formal, a port named like the formal, a
  part select, a concatenation of selects, a unary / binary operation, two
  arguments (operation + reference), a literal, a localparam, a struct, a
  member concatenation, a hierarchical reference, a named argument
  (`inc(.v(a))`); function local / imported by `*` / imported by name /
  package-qualified / `$unit` / class static / system (`$unsigned`); return
  type logic vector / int / via struct-shaped body; the call as the whole
  actual / in a concatenation / in a conditional; one instance / two / two
  ports of one instance / an instance array; place: module, a child `mid`
  instantiated twice (with and without an overridden parameter), two
  different parents, a generate if, a generate for (once, twice), beside
  pass 632's kept part-select bound in a module and in a generate block.
- `pk::` in a conditional: condition / true arm / false arm alone, with an
  operation, nested conditionals both arms, parenthesized, unary, all three
  positions, the conditional under an operation, localparam / parameter /
  untyped / ranged declaration, a package localparam, enum cast, package
  function, an imported name, a generate block, a parameter port default
  with an override, an interface, a child instantiated twice with an
  override, a package parameter, a type parameter's range, against the same
  conditional in a continuous assignment.
- `pk::` in a call argument: direct, under one / two operations, under a
  cast, nested calls, `$unsigned`, `$countones`, `$bits` of an expression,
  user function second argument, package function, the call under an
  operation with a qualified operand beside it, parameter / localparam,
  used in a range, a package parameter, the import beside a qualified read.
- `$unit` parameter in an assign: alone, under an operation, in a
  concatenation, part-select bound, index, cast, unary, parenthesized;
  parameter / localparam / untyped / `logic [3:0]` / `byte` / `real`; decimal,
  hex, binary, negative and expression initializers, chained `$unit`
  parameters, `$unit::` qualified, shadowed by a module localparam; the
  assign in a generate block, an always block, a net declaration assignment,
  an interface, a child twice, a child in a generate for, a child with an
  overridden parameter of its own.
- Common to every cell: one file, `--single-unit`, `-nobuiltin`; child
  ports are `input` / `output logic` (an `inout` and an interface port are not
  varied: a call cannot drive them).

### The one rule behind the four port-actual laws

Golden treats a call written as a port actual like any other port actual
expression of the instantiating definition: every reference inside it is
named by the port (`<parent>.<instance>.<formal>.<name>`, which the base
already did for a reference outside a call), bound to the definition's
object in a module body and left unbound in a generate block, carries no
typespec in the definition listing, and the call's bare NAME is read as an
identifier of the connection, which mints an implicit net in the parent
(only for the whole actual, only an unqualified name: golden pairs f01 /
f12, f08 / f07). The four laws are the four places of our emitter where this
rule was not followed; each has its golden pair and each carries a suite row.
What is left of the rule is named in CLAUSES as abstentions: a call under an
operation / concatenation / conditional actual, a member or hierarchical
reference in the argument (f05, f12, f13, f36, f39: the references keep the
parent's path).

ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor (uhdm2rtlil
d/t, open, 2 lines) does not fall out: its one difference is the
definition view's `vpiFunction` of the call in a generate block, which golden
writes for an IMPORTED function (f45) and not for a module-local one (f15,
equal on the base); none of the four laws writes `vpiFunction`.

### qualPkgFoldTernSpan636: the asymmetry is golden's

The three-cell set with the same operand `pk::A + 1` in each position (t30,
t31, t32): condition 9:22-9:26 (`pk::`), true arm 9:26-9:31 (the whole
name), false arm 9:30-9:34 (`pk::`). Nested conditionals (t08, t09), an
interface (t25), a child instantiated twice under an override (t26) read the
same. The same conditional as a continuous assignment's right side spans the
whole name (t33 against t34). Pass 218's cases: the probe stage holds them
(section 5).

### qualPkgFoldCallArgBare636: positions

Golden leaves the qualified read untyped at every position inside a call's
argument list: direct (c01, the base's site already), under one operation
(c02, c10, c13), two (c03), a cast (c04, c17), a nested call (c07), the
second argument of a user function (c06), a package function's argument
(c09), `$countones` (c16), `$bits` of an expression (c18); outside the call
typed (c05, c11's `+ pk::B`).

### unitParamCaRhsNoLocTs636 meets passes 629 and 631

A `$unit` real parameter under a conditional (u10, pass 631's real
operand) and a cast of a `$unit` parameter (u11, pass 629) are byte-identical
to the base: the law takes only the whole-right-side read. Its abstentions:
an assign in a generate block, a net declaration assignment (u12, u20: the
base does not fold the read at all).

## 4. Residues (ranked by suite reach)

1. ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor d/t:
   generate-block definition view `vpiFunction` of an imported function's call
   (f45). Not this pass's laws.
2. A port-actual call nested under an operation / concatenation / conditional,
   a member or hierarchical argument reference: the port naming (f05, f12, f13,
   f36, f39; fullname, 2 to 10 lines each).
3. `$unit` parameter value encoding (u09, u23, u24; u03 u05 of the
   implementer).
4. A generate-block or a net-declaration `$unit` read (u12, u20).
5. The elaborated folds of calls in parameter initializers (c06 c09 c16 c18).

## 5. Gate (prediction written before the run)

Predicted movers: surelog PortActualFuncCall d/t and uhdm2rtlil
bits_of_local_typedef, param_unit_narrow_fold, inst_port_func_call_actual d/t
(8 conversions); probe: r11u501repro SC/sc36_port_actual conversion, the 61
cases of tests/probe/r11u636repro and the 61 of tests/probe/v11u636repro
fresh, no regression; svtests: no mover expected (no sv-tests source was
grepped; the content scan reads what moves). Content scan: unit_scope_param_slice
d/t (open) moves toward golden.

Gate on the frozen verified binary (the implementer's tree on this base, no
verifier code change), `tests/sweep.sh --corpus "probe surelog uhdm2rtlil
svtests"`: exit 0.

- probe: regressions=0 conversions=1 changes=0 only-fresh=122
  (CONVERSION r11u501repro/cases/SC/sc36_port_actual STRICT_NOTEQUAL
  differ:actual(2) -> EQUAL, as predicted; the 122 fresh rows are the 61
  cases of each pass directory, all EQUAL).
- surelog: regressions=0 conversions=2 changes=0 (PortActualFuncCall d/t).
  Earlgrey_0_1 testflags reads CMP_NOTEQUAL as the baseline says (no timeout).
- uhdm2rtlil: regressions=0 conversions=6 changes=0 (bits_of_local_typedef,
  inst_port_func_call_actual, param_unit_narrow_fold, d/t).
- svtests: regressions=0 conversions=0 changes=0.

Before the gate, the 139 suite rows whose sources write a call as a port
actual, a package-qualified read in a parameter initializer with a call or
a conditional, or a file-level parameter (grep over the fenced file list)
were run on both binaries, both modes: verdicts move on the eight claimed
rows only; database bytes move on those and on unit_scope_param_slice d/t
(open), whose two constants at 14:36 and 15:36 lose location and typespec
as in golden (head diff 362 -> 342 lines default, 312 -> 292 testflags).

Content scan against the control sweep of 0392a493e: 216 pairs listed
(after the fence), besides the 122 fresh probe rows. Read:

| pairs | rows | reading |
|---|---|---|
| 8 | PortActualFuncCall, bits_of_local_typedef, inst_port_func_call_actual, param_unit_narrow_fold (d/t) | the gate's conversions |
| 1 | probe r11u501repro SC/sc36_port_actual | the gate's conversion |
| 2 | unit_scope_param_slice d/t (open) | toward golden: the constants at 14:36 and 15:36 now have no location and no typespec, as golden's (head diff 362 -> 342, 312 -> 292 lines) |
| 1 | probe r11u123canon arms/t07_nested_struct_dag16 | RAW_STRICT_EQUAL (bytes only) |
| 65 of 67 reran | the ibex_* and prim_lfsr_perm rows (uhdm2rtlil, d/t), ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM (surelog), and every eighth sv-tests pair (UVM classes, UVM examples, UVM testbenches, constraint_mode) | the pristine binary on the row's own command line writes a database STRICT_EQUAL to the gate's under `--canon-fullname 2`: path noise, not this pass |
| 2 | Tnoc d/t (surelog), and the sv-tests tnoc pair | RAW_STRICT_EQUAL; the pristine rerun of Tnoc default is byte-identical to the gate's database |

No open row moves away from golden; the only open row that moves is
unit_scope_param_slice, toward it. Downstream: the uhdm2rtlil rows whose
bytes moved while their verdict stayed not equal are unit_scope_param_slice
d/t only (the ibex and prim rows are path noise).

## Landing check (master, land-change 1a)

The pass was written and verified on Surelog v1.95; it lands on the
pin set of Surelog and UHDM v1.96 with uhdm2rtlil v0.71.4, the first
landing after the pin move. The verified patch applied on the
pin-move head without a conflict. Everything below is measured on
the landing binary against goldens of Surelog v1.96.

26 cells under `landing/`, default and elaborated mode, read by
verdict, by `idnew.py golden base patched` and by the list of all
objects. The held-out cells combine what the verifier's grid varied
one at a time, and add forms it did not hold:

- the port-actual call (fa01 to fa14): a function without
  arguments, a call nested in the call's argument, two functions on
  two ports, the function declared after the instance, the instance
  an interface, a two-argument call in a for-generate, a
  parameterized child with an override, a part select with a
  parameter bound as the argument, a static function with an
  implicit return, an import in the module header, a default
  argument, a gate primitive's terminal, the same call on two
  instances, an unrelated output port beside the call;
- the conditional (ta01 to ta04): two packages, a comparison as the
  condition, the conditional as an override's actual and inside a
  range;
- the call argument (ca01 to ca04): two qualified reads in one
  argument, a module function, a generate-if condition, a port's
  range;
- the `$unit` parameter (ua01 to ua04): two parameters in one
  expression, a child in a generate block, a part select on the left
  side, an arm of a conditional.

Result, both modes alike: 12 cells convert to STRICT_EQUAL from
CMP_FAIL (ten port-actual cells, ca01, ua02); fa02 (the nested call)
moves from CMP_FAIL to STRICT_NOTEQUAL (fullname: the verifier's
abstention on the port naming of a nested call); fa01, fa05, ta01
and ta02 stay not equal with bytes moved and no count rising (fa01:
golden's objects missing 7 to 6; fa05: objects beyond golden 1 to 0);
ca02, ca04, fa12, ta04 and ua03 stay at the base's bytes; five are
equal before and after. No cell is right before and wrong after;
idnew prints nothing in any cell of either mode.

Clause pairs rerun on the landing binary, sources diffed: t30 / t31
(the operation in the condition or in the true arm), p02 / p04 (the
qualified read inside `$clog2(...)` or outside a call), u01 / u10 (a
`$unit` parameter or a localparam of the module), f01 / f11 and f02
/ f14 (the call written as the actual, or assigned to a net that is
the actual): each reads as its clause says.

### The landing gate

Full gate on the landing binary, on the pin set of Surelog and UHDM
v1.96 with uhdm2rtlil v0.71.4: exit 0, regressions=0 on five
stages. Surelog suite: PortActualFuncCall converts in both modes;
uhdm2rtlil: bits_of_local_typedef, inst_port_func_call_actual and
param_unit_narrow_fold convert in both modes; probe: 1 conversion
(r11u501repro SC/sc36_port_actual) and 122 new cases; sv-tests: no
mover. Downstream: inst_port_func_call_actual EQUIVALENT to
IDENTICAL. The movers are the ones the verifier's gate read on
Surelog v1.95.

Bytes against the control sweep of the pin-move head: besides the
converted rows, unit_scope_param_slice moved in both modes (and its
downstream database) and stays open. Read against golden by the
list of all objects: objects beyond golden 15 to 9, golden's objects
missing 7 to 5, in both modes; idnew prints nothing. Content scan:
11 pairs moved: the eight converted rows, the probe conversion and
that row in both modes.
