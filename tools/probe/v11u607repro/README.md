# Pass 607, verifier (v11u607repro)

Verdict, per law:

- § sizeQueryMemberTs607: **ACCEPT-WITH-FIX** (two fixes, two switches).
- § omittedDefaultTs607: **ACCEPT-WITH-FIX** (four fixes, four switches).

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours. A cell
is judged by the constant and its ref_typespec child (present or not, the
typespec it points to, the ref_typespec's name and full name) in every
listing where the constant is written, golden against the pristine binary
(base 786180a91) against the patched binary, by a multiset of
(constant location, decompile, parent kind, ref_typespec name, full name,
actual typespec kind and location) signatures per database.

## 1. Reproduction

- The worktree is the implementer's patch (`git apply -R --check` passes),
  the build has nothing to do, `build/slang-uhdm` has the md5 of the
  implementer's frozen binary.
- The implementer's 49 cases on golden / pristine / implementer: every
  verdict of its README reproduces (25 cases STRICT_EQUAL under
  tests/probe/r11u607repro; d03 d10 d15 d16 d20 d24 e2 m13 m15 m23 m24 as
  residues). One wording difference: m20 and m22 read NOT_EQUAL (uhdm-cmp)
  on both binaries, not STRICT_NOTEQUAL; the law's object is right there.
- Every committed probe case whose source has a default argument or a size
  query (994 of 41567, a text filter) on pristine / implementer / verified:
  29 move, 18 of them the pass's own cases, 11 committed cases: the
  implementer's three conversions (r11u204verify/cases/DF/e04,
  v11u239repro/cases/MA/m12, v11u544repro/cases/C/c07_default_arg) and 8
  that stay NOT_EQUAL and move only toward golden (r11u196repro/cases/DF/d03,
  r11u204verify/cases/DF/e07, r11u204verify/cases/X/x1,
  r11u208verify/cases/X/x10, v11u155repro/cases/IA/b09,
  v11u196repro/cases/DF/x03, v11u196repro/cases/DF/x06,
  v11u497repro/cases/k39_default_formal). The verified binary's bytes equal
  the implementer's on all 29.

## 2. Held-out grid (tests/probe/v11u607repro, tools/probe/v11u607repro)

Built from the master's axes: 157 sources (cases/dflt o* p* c* s*,
cases/mem z*), each through golden, pristine and the patched binary; slang
rejects two (o16n `wire int`, z30 `$bits(t[0])`, not kept), c25 was added
after the coverage count below as the minimal partner of c06.

Axes of § omittedDefaultTs607: the context (continuous assignment, net
declaration assignment, variable initializer, always_comb, always_ff,
initial, `void'()`, a parameter of another module, a package localparam, a
package's own localparam, an interface, a port connection, a range bound, a
generate-if condition, a generate-for bound, a generate-for body, a generate
branch not elaborated (if / case), a function body's localparam, a formal's
default, a call from a function body, a recursive call, two instances, a
per-instance generate branch); the call's spelling (before the declaration,
imported explicitly / by wildcard, package-qualified, a class static method,
`$unit`, nested as another call's actual, under `$clog2`); the actuals
(none, `g()`, one of three, an empty slot, named, mixed); the default's form
(`3`, `8'd3`, `'1`, `'0`, `-3`, `(3)`, `int'(3)`, `32'hA`, `3'b101`,
`1'b1`, `1.5`, a parameter, an enum constant); the formal's type (int,
integer, bit, real, an enum, a typedef, `input int p, q = 3`), a task; the
operation around the call (24 cells c01-c25: unary, `~`, concatenation,
`?:` with a constant or a net condition, a parameter / enum / net / bit
select / part select / member / cast / concatenation operand, nested
operations, a call under a call); selfRef (outer formal's name, second
position, two levels, an operation actual, `~flip(inp)`).

Axes of § sizeQueryMemberTs607: each query (`$bits $size $high $low $left
$right`) and the excluded ones (`$increment`, `$unpacked_dimensions`,
`$clog2($bits(t))` nested), the argument (a typedef, a variable, a net, an
expression, a type parameter, `v.f`, a cast, a data type, three typedefs
deep, a packed struct whose member reads `K.b`, an unpacked array typedef, a
package typedef, `$size(x, 1)`), the dimension the member stands in (first
or second packed, packed and unpacked), the context (localparam, parameter,
generate scope, range bound, variable initializer, function body), how K gets
its value (package constant, positional pattern, `default:` key, function
result, override by pattern literal, by a module localparam, by a `$unit`
localparam, `$unit` localparam as default, two instances), the member
(nested `K.a.b`, read twice, two members, one member never read).

Invariants of the two templates and the cell that flips each (added after
the coverage count; every one: the law right, golden typed): the function's
`automatic` qualifier (o48 none, o51 `static`), the assignment's whole-net
left side (o50 a part select), the struct's `int unsigned` members (z36
`logic [7:0]`: the member's logic_typespec), a packed struct (z37 unpacked),
K a header parameter (z38 a body localparam), the `[K.b-1:0]` range form
(z39 `[K.b:1]`, z41 ascending `[0:K.b-1]` under `$left`), a typed
localparam (z40 untyped). Not flipped: one source file, a single
compilation unit (the probe harness's `--single-unit`).

Coverage (cells where golden types the law's object beyond the pristine
binary; the patched binary reproducing it with the same typespec, name and
full name):

| law | cells | golden types | reproduced | missing (named abstentions) | typed where golden is bare |
|---|---|---|---|---|---|
| omittedDefaultTs607 | 107 | 66 | 55 | o11 o13 o14 o15 o18p o32 o34 o38 o41 o42 p12 | 0 |
| sizeQueryMemberTs607 | 47 | 29 | 24 | z09 z10 z29 z31 z34 | 0 |

`'1` / `'0` defaults (o22_2, o22_3): typespec right, golden also widens the
value to 32 bits (pass 601's ground); counted reproduced.

## 3. Breaks found (implementer's binary) and fixes

31 cells where the pristine binary matched golden at the object and the
implementer's binary does not (a typespec added where golden has none):
c06 c07 c08 c09 c11 c12 c15 c24 o06 o16 o16g o16p o18 o18d o31 o47 p01 p02
p04 p05 p06 p07 p08 p10 p11 z26 z26a z32 z32c z32g z32i. On the verified
binary: 0.

§ omittedDefaultTs607 (all in `OmitDefaultScan607`, src/TaskFuncEmit.cpp):

1. `R11V607_UNINST_OFF`: a generate block that is not elaborated is not
   scanned (o06 `if (0)`, o47 a case-generate branch: bare; o06b `if (1)`:
   typed).
2. `R11V607_VARINIT_OFF`: a variable's initializer is not scanned (o16,
   o16g in a generate block, o16p in a package, p10 `logic [31:0] w = g(i)`:
   bare; p09 `wire [31:0] w = g(i)`: typed). The other VariableSymbol kinds
   keep their traversal (formal, class property, field, clock var, ...).
3. `R11V607_SUBBODY_OFF`: a subroutine's members are not scanned (o18 and
   p11 a function-body localparam, o18d a formal's default `z = g(1)`: bare;
   o18m the same localparam in the module: typed). o18p (a package
   function's localparam under a CONSTANT call) is typed in golden: with d10
   it is the "evaluated body" abstention.
4. `R11V607_OPERANDS_OFF`: every operation enclosing the call must have
   reducible direct operands only (the constantOperands test at UHDM
   templates/ExprEval.cpp:4425-4448 is the lead; the cells are the proof):
   a name must be a parameter or an enum constant; a literal, an operation,
   a call, a bit select, a member access, a hierarchical name, a cast pass;
   a part select or anything else stops it. Bare in golden: `g(i) + i` p05,
   `g(1) + i` p06, `g() + i` p01 / o31, `i + g()` p04, `g(i) + i` with
   three defaults p02, `g(1) + i` p07, `int w = g(i)` p08, `(g(i) + 1) + i`
   c06, `(g(i) + i) + 1` c07, `h(g(i)) + i` c08, `h(g(i) + 1) + i` c09,
   `g(i) + v[1:0]` c11, `i ? g(i) : 0` c12, `wire w = g(i) + i` c15,
   `g(i) << i` c24. Typed: `~g(i)` c01, `{g(i)}` c02, `-g(i)` c04,
   `g(i) + P` c05, `g(i) + v[0]` c10, `1 ? g(i) : 0` c13 (typespec right,
   first difference elsewhere), `g(i) + s.f` c14, `g(i) + EB` c16,
   `g(i) * 2 + 1` c17, `g(i) == 4` c18, `!g(i)` c19, `g(i) + int'(i)` c20,
   `g(i) + g(i, 1)` c21, `g(i) + {i}` c22, `g(i) + v[P-5]` c23,
   `(g(i) + 1) + P` c25, `g() + 1` p03, `g()` o31c, `localparam L = g()`
   o31b.

§ sizeQueryMemberTs607 (the 607 block of `stampInPlace498`,
src/ModuleEmit.cpp):

5. `R11V607_BOUNDFIRST_OFF`: `$high $low $left $right` walk the first packed
   dimension only (through typedef names; a typedef with an unpacked
   dimension, a struct or a selected type name abstains); `$bits` and
   `$size` keep every dimension. Bare: z32 `[1:0][K.b-1:0]` `$high`, z32i
   `$low`, z32g a typedef `$left`, z32c `logic [1:0] x [K.b]` (golden types
   the unpacked range's own operand, work@top.x: the m15 abstention). Typed:
   z32b `[K.b-1:0][1:0]`, z32u `logic [K.b-1:0] x [2]`, z32h `t x [2]`,
   z32e `$size`, z32d `$bits`, m22, z_low z_left z_right.
6. `R11V607_UNITOVERRIDE_OFF`: a struct parameter overridden by the name of
   a compilation-unit parameter is not stamped through a size query (z26a,
   z26 two instances: bare; z26m the same localparam in the parent module,
   z26b two instances: typed; z26e the `$unit` localparam as the DEFAULT:
   typed, unchanged).

Older laws: no older law is edited; the fixes sit in the pass's own scan
and block. With `R11V607_OFF` set the verified binary writes the
implementer's bytes.

## 4. Clauses

`tools/probe/r11u607repro/CLAUSES` (the implementer's file with these
changes): the listing clause rebuilt as d01 / d05 (one function, one short
call: in a module every listing typed; in a package the TopPackages listing
typed, the AllPackages listing bare, inside d05 itself; the pair varies the
function's scope, which is the property) and o10 / d05 (a class static
method: bare); `$unit` (o38) an abstention. selfRef: golden's boundary is
the nested call's actual named like the NESTED callee's formal (b12 / e1,
s05 / s06 in the second position, s03 / s04 two levels); a name like the
OUTER call's formal (s01 `x`, s02 `y`) types it, an operation actual
`flip(inp + a)` (s07) is bare, `~flip(inp)` (s08) typed (not a call
actual): the law reproduces all. New lines for the six fixes and the
abstentions (o13 o14 o15 range bound / generate condition / generate-for
bound; o41 o11 o18p evaluated bodies; z09 z10 z29 z31 z34 arguments that
are not a bare name).

Not written (other passes' ground): the vpiSize of a `logic [7:0]` default
(d03, pass 601) and the widened value of a `'1` / `'0` default (o22_2,
o22_3).

## 5. Switch-off identity

205 sources (the implementer's 49 cases and 156 of this grid's sources): with
`R11U607_OFF=1`, and with both `R11U607_SIZEQUERYMEMBERTS_OFF=1
R11U607_OMITDEFAULTTS_OFF=1`, the verified binary's dumps equal the pristine
binary's in 205 of 205; with `R11V607_OFF=1`, and with the six `R11V607_*`
switches set, they equal the implementer's binary's in 205 of 205.

## 6. Prediction (written before the gate)

- probe: regressions=0; conversions=3 (r11u204verify/cases/DF/e04,
  v11u239repro/cases/MA/m12, v11u544repro/cases/C/c07_default_arg);
  only-fresh=122 (the implementer's 25 and this pass's 97 cases, all
  EQUAL); bytes moved with the verdict unchanged: the 8 committed cases of
  section 1.
- surelog: no mover.
- uhdm2rtlil: conversions=2, bits_cfg_struct (default, testflags);
  func_default_args moves bytes, stays not equal (the implementer's reading:
  golden folds `g(4)` to 7). The verified binary's bytes equal the
  implementer's on both.
- svtests: no mover. Rows whose own source declares a subroutine with a
  default argument (134, a text filter) ran under `R11U607_TRACE` through the
  harness: the law fired on none (all of them UVM or class methods: the law
  abstains on class scope); rows with a size query in a parameter of a
  non-class scope: none.

## 7. Gate (verified binary, stages probe surelog uhdm2rtlil svtests; exit 0)

- probe: regressions=0 conversions=3 changes=0 only-fresh=122: CONVERSION
  r11u204verify/cases/DF/e04, v11u239repro/cases/MA/m12,
  v11u544repro/cases/C/c07_default_arg (NOT_EQUAL -> EQUAL). As predicted.
- surelog: regressions=0 conversions=0 changes=0. As predicted.
- uhdm2rtlil: regressions=0 conversions=2: bits_cfg_struct default and
  testflags (CMP_NOTEQUAL -> CMP_EQUAL). As predicted.
- svtests: regressions=0 conversions=0 changes=0. As predicted.
- Bytes: the base binary through the same harness (surelog and uhdm2rtlil
  stages, a work directory of the same depth): of 4300 suite databases, 4
  differ: bits_cfg_struct and func_default_args, default and testflags.
  func_default_args stays not equal (the uhdm2rtlil row whose downstream
  verdict can move); its io_decl default now carries golden's typespec.
- Downstream: not run (the master's landing gate).

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 605, 604, 601 and 606 and on
the comparator that also reads the object a reference is bound to (the
state header merged; the other files without conflict). Judge: the
strict comparator of the head, the line comparison of the three dumps
(golden v1.94, the head's binary, the landing binary), and the typed
constant read in golden's and our dump where the line counts differ.

Pairs rerun: the 36 cells of the B lines of
`tools/probe/r11u607repro/CLAUSES`: 13 go to STRICT_EQUAL, 12 were
STRICT_EQUAL and keep the head's bytes (the bare sides), 4 are nearer,
7 keep the head's bytes and stay not equal. None is farther.

Held-out cells (cases/landing, 24), from another template than the
grids: § omittedDefaultTs607 on a sized vector default, two defaults
with one and with none given, a call in a localparam, as a port
actual, in an interface, a package function with two callers, a
default that is a parameter, a call in a concatenation, in a
conditional with a net condition, an enum default, a call in
always_ff, callers in always_comb and in a continuous assignment, a
negative default; § sizeQueryMemberTs607 on a positional and a named
default pattern, `$bits` of a memory that reads two members, `$size`
of it, `$left` of a vector, a typed vector localparam, a default and
an overridden instance, a nested member, two typedefs over two
members, an interface.

| result | cells |
|---|---|
| head not equal, landing binary STRICT_EQUAL | 11 |
| STRICT_EQUAL before and after (golden bare, the law writes nothing: w10 w11 w12 w14) | 4 |
| the typespec is golden's, another object still differs (w04 w05 w06 w17 w18 w19 w24) | 7 |
| the head's bytes, not equal before and after (w08 a parameter default; w22 a nested member `C.dims.w`) | 2 |
| a typespec the landing binary adds where golden has none | 0 |

Two cells (w05, w19) count one `vpiTypespec` line more than golden in
the line comparison: read in the dumps, the constant the law types
(the io_decl default 5:46; the param_assign operand 2:37) carries the
same ref_typespec as golden's; the count differs on another object
the head already differs on.

### The landing gate

Exit 0, `regressions=0` in the five stages. uhdm2rtlil:
bits_cfg_struct to EQUAL in both modes. Probe: three older cases
convert (`r11u204verify/cases/DF/e04`, `v11u239repro/cases/MA/m12`,
`v11u544repro/cases/C/c07_default_arg`), 122 new cases, all EQUAL. No
verdict moves in the Surelog suite, sv-tests or the downstream stage.

Bytes against the control sweep with the verdict unchanged:
func_default_args (uhdm2rtlil, both modes, and its downstream copy;
the io_decl default carries golden's typespec, the row stays open on
another object). The downstream copy of ibex_top_tracing differs from
the control's while its uhdm2rtlil-stage database is byte-identical:
the run-to-run byte difference pass 608 is looking into.
