# Pass 618, verifier (v11u618repro)

Verifier of `tools/probe/r11u618repro` (four laws).  Base: the head of
`dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3` with pass 611
landed (the implementer's patch, written on the base before 611, applied with
`git apply -3`).  Direction in every diff: LHS / `-` / golden = Surelog; RHS /
`+` = ours.

## Verdict

| law | verdict |
|---|---|
| § elabParamOpTsAnyType618 | ACCEPT-WITH-FIX (two breaks fixed, one abstention added) |
| § realOperandKeepsText618 | ACCEPT (one gap named) |
| § noSubstOpTsAnyOp618 | ACCEPT-WITH-FIX (the same two fixes, one abstention added) |
| § foreignPkgBoundComputedTs618 | ACCEPT-WITH-FIX (one abstention added: a break) |

Overall: ACCEPT-WITH-FIX.

## 1. Reproduction

The pristine binary is the base (`R11U618_OFF=1` on the implementer's binary
writes its bytes on every cell; the pass's cases read NOT_EQUAL on it and
EQUAL on the patched one).  The implementer's cells, rerun on the
implementer's binary (rebased) and on the verified one, default mode
(`cases/OT`, `cases/PB`, `cases/OK`) and the no-substitution mode
(`cases/NS`, Surelog `-elabuhdm --disable-feature=parametersubstitution`):

| grid | claim | reproduced |
|---|---|---|
| OT | 21 not equal at base, 19 EQUAL | 21 not equal at base, 18 EQUAL: `ot11` is named in the README but has no case directory |
| PB | 14 not equal, 15 EQUAL | 15 EQUAL (pb01 02 04-11 14-17 19); `pb03` is named but has no case directory |
| NS | 12 not equal, 13 EQUAL, open ns12 ns13 ns15 | the same |
| OK | k4 moved closer | the same |

Every default-mode verdict of the implementer's cells is the same on the
verified binary as on the implementer's.

The implementer's "no added object" claim does NOT hold: `ot16` (packed
struct) and `ot17` (packed union) read STRICT_EQUAL but hold a second copy of
the whole struct / union typespec family that neither golden nor the base has
(`idnew.py`: 7 and 13 objects; golden 45 objects, ours 52 in ot16).  The walk
cannot see it (the copy is reachable only through the operation's ref, and is
a structural twin of the parameter's), the object list does.  Fixed below (F1).

## 2. Breaks and fixes

| # | law | break (cell) | golden | ours before the fix | fix (switch) |
|---|---|---|---|---|---|
| F1 | elabParamOpTs, noSubstOpTs | a packed struct / union parameter's kept operation (`parameter s_t p = 10/0`; nosubst `.P(~X)` into `parameter s_t P`): ot16, ot17, AG ag01 ag03 ag04 ag05 ag06, NS ns_t06 | the operation's ref binds the parameter's own struct_typespec (one copy) | `mintParamOpClones` / the drain mint a per-operation struct clone (the clone an assignment pattern's operation takes): 7 to 29 extra objects per cell | the law's ref skips the clone and shares (`R11V618_AGGOPSHARE_OFF`) |
| F2 | elabParamOpTs, noSubstOpTs | a parameter of a qualified package typedef (`parameter pk::v_t P = 10/0`, TP tp03 tp05; nosubst ns_t09 ns_t13) | the operation binds `pk::v_t`, the object the parameter's ref binds | the definition-share drain (`pendingShareDefParamTs`) handed the operation the definition's alias copy `v_t` (STRICT_NOTEQUAL: name) | after that drain the law's ref binds what the parameter's elaborated ref binds (`R11V618_OPPRTSHARE_OFF`) |
| F3 | elabParamOpTs, noSubstOpTs | a parameter typed by a type parameter (TP tq01 tp01 tp02, NS nv01 ns_t11) | golden links T's DEFAULT type (tq01, nv01) or nothing (ns_t11, T overridden) | our parameter's own typespec there is an int_typespec: the link published it at the operation | abstains (`R11V618_TYPEPARAM_OFF`): residue |
| F4 | foreignPkgBound | the source's initializer converts a real explicitly (`localparam W = int'(8.0)`, `$rtoi(8.0)`, `int W = int'(8.0)`: PK pk07 pk12 pk15 pk17) | Surelog keeps that value an operation and the bound a `ref_obj W`: no constant, no typespec | the base substitutes a constant (pre-existing) and the law typed it: a ref_typespec and an int_typespec golden lacks | abstains (`R11V618_PKGBOUNDREALCONV_OFF`); an implicit conversion (`int W = 8.0`, pk16) and `int'(8)` (pk11) are substituted by golden |
| F5 | elabParamOpTs (fix F1/F2 itself) | the integer-atom arm the law extends (`parameter int P = 2/0 + 1`, PL it01 it02) | | a first version of F2 registered the pre-existing integer-atom refs too: the bytes moved with `R11U618_OFF=1` set (caught by the switch-off identity) | registration only for an operation the law's own clause typed (`via618`) |

## 3. Attack grid (held-out; cells under `cases/` here and in tests/probe/v11u618repro)

Axes: the type (packed struct / union, a struct of a package typedef
qualified and imported, a struct whose member range names a parameter, a
type parameter, a qualified and an imported package vector typedef, a vector
whose range names a module parameter, a port parameter, a localparam, a
package parameter, a sibling parameter overridden per instance, from a
genvar, by defparam); the place (module body, port list, interface, package,
generate-for, two and three instances with the same and different
overrides); the form of the value (`/0` of literals, `%`, `**`, unary minus,
sized and signed operands, a chain `Q = P * 2.0` over a kept `P`, a
conditional); the real literal (`1.50`, `1e3`, `1.5E-3`, `1_0.0`, `0.0`,
`2.500000`, `3.14159265358979`, `-1.0`, `(1.5 + 2.25)`, `$ceil(1.5)`,
`$rtoi(1.5)`, a conditional, an assignment pattern of reals, a variable
initializer, a localparam, a port default, an untyped parameter, a `realtime`
time literal, `**`, a package parameter); no-substitution overrides (`~`,
`+ g` in a generate-for, `? :`, concatenation, a real, a struct typedef, a
2-D range naming a parameter, a package typedef with and without a
parameter in its range, a type parameter, two instances); the package-bound
source (`$clog2`, `4'd4 + 4'd4`, `bit [7:0]`, `byte`, a typedef'd `int
unsigned`, a struct member, `int'(8.0)`, `int'(8)`, `$rtoi`, a conditional of
reals, an implicit `int W = 8.0`, a reference, an interface, a function, two
typedefs, a module instantiated twice).

What every cell shares (and the cell that flips it): one file (not flipped: the
laws read no file); `top` as the top (the name of the declaring module and
instance varies: child, dut, u, u1, x1); a parameter with an initializer
(flipped: the no-default port parameter is the implementer's NS ground); the
operation is the whole initializer (flipped: pl03 `8'hF0/0 + 1`, pl05, rl11,
rl19, rl21).

Verified binary, default mode (`[d]`), no-substitution mode (`[n]`):

| cells | pristine | verified | added objects (`idnew`) |
|---|---|---|---|
| AG ag01 ag03 ag04 ag06 | NOT_EQUAL | STRICT_EQUAL | 0 (the implementer's binary: 7, 0, 13, 18) |
| AG ag05 (struct member range naming W, two instances) | NOT_EQUAL | NOT_EQUAL (param_assign, a value fold) | 0 |
| RN rn01 rn03-rn07 (range naming a port / body / package parameter, localparam, two instances, generate, defparam, a typedef of the range) | NOT_EQUAL | STRICT_EQUAL | 0 |
| RN rn02 (`{N{1'b1}} / 0`) | NOT_EQUAL | NOT_EQUAL (golden folds the replication operand) | 0 |
| PL pl01 pl03 pl04 (interface, `+` over a division, signed unary minus) | NOT_EQUAL | STRICT_EQUAL | 0 |
| PL pl02 (an override `.P(2.5/0.0)`: golden keeps it, we fold it), pl06 (`**`) | NOT_EQUAL | NOT_EQUAL, same bytes | 0 |
| PL pl05, it04 (a chain over a kept real `P`) | NOT_EQUAL | NOT_EQUAL (golden folds; the link lands on our operation) | 1 (the ref_typespec, parent operation where golden's is a constant) |
| TP tp03 tp04 tp05 tq02 | NOT_EQUAL | STRICT_EQUAL | 0 |
| TP tp01 tp02 tq01 (type parameter) | NOT_EQUAL | NOT_EQUAL, same bytes (abstains) | 0 |
| RL rl01-rl07 rl13 rl15 rl16 | NOT_EQUAL | STRICT_EQUAL | 0 |
| RL rl10 rl11 rl14 rl18 rl19 rl21 rl22 rl23 | NOT_EQUAL | NOT_EQUAL: every literal the law rewrote reads golden's text; the first difference is a sub-operation golden folds (`-1.0`, `1.5 + 2.25`) or elsewhere | 0 |
| RL rl12 rl20 (`$ceil(1.5)`, `$rtoi(1.5)` inside) | NOT_EQUAL | NOT_EQUAL: golden `1.5`, ours `1.500000` (gap) | 0 |
| PK pk03 pk04 pk08 pk13 pk18 | NOT_EQUAL | STRICT_EQUAL | 0 (pk18: 1 by key, the base's package noise; the walk is golden's) |
| PK pk01 pk02 pk06 pk09 pk10 pk11 pk14 | NOT_EQUAL | NOT_EQUAL: the link is golden's (same int_typespec span); the first difference is the value's form or another object | 0 |
| PK pk07 pk12 pk15 pk17 (explicit real conversion) | NOT_EQUAL | same bytes (F4) | 0 |
| PK pk05 (typedef'd `int unsigned` source), pk16 (`int W = 8.0`) | NOT_EQUAL | same bytes: golden types it, the law does not (gaps) | 0 |
| NS ns_t03 ns_t06 ns_t08 ns_t09 ns_t13 ns_t14 nv02 | NOT_EQUAL | STRICT_EQUAL | 0 |
| NS ns_t04 ns_t07 | NOT_EQUAL | ns_t04 STRICT_NOTEQUAL (top's own pattern X, not the law's object), ns_t07 NOT_EQUAL | 0 |
| NS ns_t05 (real override `X[0] * 2.0`) | NOT_EQUAL | NOT_EQUAL (golden folds to a constant; the link lands on our operation) | 1 |
| NS ns_t11 ns_t12 nv01 (type parameter) | NOT_EQUAL | same bytes (F3) | 0 |

`--elabuhdm` mode on the law-1 cells (76): 41 STRICT_EQUAL (3 at base).  The
range cells rn01 rn04-rn07 read NOT_EQUAL there: the reference `N` in the
range of the parameter's logic_typespec is bound to the parameter `N` in
golden, unbound in ours (base and verified alike: the same typespec object,
which the law's link only makes reachable from the operation; in the default
mode the same reference is golden's and the cells read STRICT_EQUAL).  No
cell has an object neither golden nor the base has, except the folded-value
class (ot12, pl05, it04).

### The range reference (the master's note)

| cell | the reference in the parameter's range | golden | base | verified |
|---|---|---|---|---|
| rn01 (port `N`, two instances N=4 / N=8) | `N` | default: bound as ours; elab: the instance's `N` | default: golden's; elab: unbound | the same object as the base (the link adds no typespec) |
| rn03 (`pk::W`) | `pk::W` | bound | bound | STRICT_EQUAL |
| rn04 (generate-for, `N` from the genvar) | `N` | as rn01 | as rn01 | STRICT_EQUAL default |
| rn05 (defparam) | `N` | as rn01 | as rn01 | STRICT_EQUAL default |
| rn06 (localparam `N`) | `N` | as rn01 | as rn01 | STRICT_EQUAL default |
| rn07 (typedef `v_t` of `[N-1:0]`, two instances) | `N` | as rn01 | as rn01 | STRICT_EQUAL default |

### The folded-value class (named, not fixed)

`ot12` (`2.0/0.0 + 1.0`), `pl05` (`Q = P * 2.0`), `it04` (`Q = P + 1.0`),
`ns_t05`: golden folds the value to a constant (UINT:1, UINT:0, UINT:3) and
puts its ref_typespec (actual: the parameter's real_typespec) on that
constant; we keep the operation (pass 617's C1, before this pass) and the law
puts the same ref (same actual) on it.  By the object key the ref's parent
kind differs; no typespec is added.  The integer-atom arm the law extends
does the same (`parameter int P = 2/0 + 1`: golden keeps it there, it01
STRICT_EQUAL; it02 `Q = P * 2` the same class).  The law cannot tell where
golden folds (no rule: pass 617); the master's note counts such a link as an
object golden lacks: if the master holds it so, the abstention is the
whole real clause, since `1.0/0.0` (golden keeps) and `2.0/0.0 + 1.0`
(golden folds) differ in the fold only.

### Coverage (verified binary, default mode)

| law | cells where golden links / keeps the text | the law reproduces it | not |
|---|---|---|---|
| elabParamOpTs | 53: OT 21 (ot01 02 03 05-10 13-21 23 25 27), AG 5, RN 7, PL 3, TP 7, RL 10 | 46 | ot03 ot18 ot25 tp01 tp02 tq01 (abstains: our parameter typespec is not golden's), ot20 (a generate block, another site) |
| realOperandKeepsText | every RL / OT cell with a real literal operand of a kept operation | every literal the law rewrites reads golden's text | rl12 rl20 (a literal inside a system call: not rewritten) |
| noSubstOpTs | NS cells whose override stays an operation and golden types it | all of them | ns12 ns13 ns15 (a range naming a parameter), nv01 ns_t11 ns_t12 (a type parameter): abstains |
| foreignPkgBound | PB cells and PK cells golden substitutes and types | all but four | pk05 (typedef'd source), pk16 (implicit `int W = 8.0`), pb12 (signed untyped), pb18 (another site) |

## 4. Gaps (golden does it, the law does not)

| law | cell | golden |
|---|---|---|
| realOperandKeepsText | rl12 rl20 | a real literal in a system call inside a kept operation keeps its text |
| foreignPkgBound | pk05 | a typedef'd `int unsigned` source: the constant typed by the typedef |
| foreignPkgBound | pk16 | an implicit `int W = 8.0`: typed |
| elabParamOpTs | pl02 | an override `.P(2.5/0.0)` kept as an operation (we fold it) |
| elabParamOpTs | tq01 tp01 tp02 | a type-parameter-typed parameter (our typespec is an int_typespec) |
| elabParamOpTs | ot03 ot18 ot25 | shortreal, realtime, a typedef of real: golden types them (short_real_typespec, time_typespec, the typedef); our parameter's own typespec is another kind or name: our defect, kept as the implementer's abstention, residues not clauses |

### Residues ranked (by the rows they hold)

1. R4 / pass 617's C1 (object sharing, values golden folds): 8 rows, and the
   folded-value class above (ot12 pl05 it04 ns_t05, rl10 rl11 rl19 rl21).
2. R2 (UHDM `hierarchicalSelector` member typespecs): 6 rows.
3. R5 structural singletons: 7 rows.
4. R3 (constant-function evaluation): 4 rows.
5. R1 (wildcard-import re-bind): 2 rows (param_shadows_wildcard_import; the
   law's link there is golden's).
6. This verifier's cells: tq01 tp01 tp02 nv01 ns_t11 (our typespec of a
   type-parameter-typed parameter), rl12 rl20, pk05 pk16 pk07 pk12 pk15 pk17
   (golden keeps the bound unsubstituted: our base substitutes), pl02 (an
   override golden keeps as an operation), ag05 rn02 it02 it03 pl06 (a value
   or operand golden folds), the elab-mode range reference of rn01 rn04-rn07.

## 5. Switch-off identity (verified binary)

187 cells (every implementer cell and every attack cell in its mode, plus the
law-1 cells again in `--elabuhdm` mode), each a database pair written in one
directory:

| setting | against | SAME |
|---|---|---|
| `R11U618_OFF=1` | the pristine (base) binary | 187 / 187 |
| the four law switches set together | the pristine binary | 187 / 187 |
| `R11V618_OFF=1` (the verifier's fixes off) | the implementer's binary (rebased) | 187 / 187 |

A first version of fix F2 failed this check on two cells (it01, it02: the
integer-atom arm's own refs were re-bound with `R11U618_OFF=1` set); F5 is
that fix.

## 6. Gate

Prediction, written before the run (verified binary, `tests/sweep.sh --corpus
"probe surelog uhdm2rtlil svtests"`): probe regressions=0, the 33 cases of
tests/probe/r11u618repro and the 32 of tests/probe/v11u618repro new (EQUAL);
surelog conversions DivByZeroWarning default and testflags, NoParamSubs
testflags; uhdm2rtlil conversions iface_struct_field_param_width default and
testflags; svtests no mover (no sv-tests row the census lists has a
non-integer parameter kept as an operation).  No regression.

Result (verified binary; exit 0):

    probe      regressions=0 conversions=0 changes=0 only-fresh=65 only-committed=0
    surelog    regressions=0 conversions=3 changes=0
               CONVERSION DivByZeroWarning default / testflags, NoParamSubs testflags
    uhdm2rtlil regressions=0 conversions=2 changes=0
               CONVERSION iface_struct_field_param_width default / testflags
    svtests    regressions=0 conversions=0 changes=0 (the prediction; first run of the stage for this pass)

The movers are the prediction exactly.  Where each law fires in the suites
(`R11U618_TRACE` over the gate): § elabParamOpTsAnyType618 DivByZeroWarning
d/t and iface_struct_field_param_width d/t only; § noSubstOpTsAnyOp618
NoParamSubs t only; § foreignPkgBoundComputedTs618 param_shadows_wildcard_import
d/t (open, R1) and one sv-tests row whose Surelog run crashes (no golden);
§ realOperandKeepsText618 has no trace and changes DivByZeroWarning's operands
only.  The only OPEN suite rows a law fires in are param_shadows_wildcard_import
d/t: the bound constant's link is golden's (same int_typespec, same span); the
first difference stays R1.

Content scan (`scripts/content_scan.sh` against the control sweep of the base,
control/4079c0e9a): 47854 pairs differ in bytes; 273 move in content:

| rows | count | reading |
|---|---|---|
| new probe cases (ONLY_SWEEP) | 65 | the 33 + 32 cases of the pass |
| the five conversions | 5 | DivByZeroWarning d/t, NoParamSubs t, iface_struct_field_param_width d/t |
| param_shadows_wildcard_import d/t (open) | 2 | the one change is the bound constant's `ref_typespec (q::q::ptr_t)` -> the int_typespec 14:14-14:26: golden's object at the same place (golden has it; the control lacks it); `idnew` empty; the row stays open on R1 |
| path noise, suites: the 36 ibex / prim rows, SimpleUVM, MiniAmiq, SeqDriver d/t, Scoreboard d, ApbSlave d/t | 45 | the pristine binary rerun in this worktree on each row writes a database STRICT_EQUAL (`--canon-fullname 2`) to the gate's: 45 / 45 |
| path noise, sv-tests: chapter-18 constraint rows, chapter-16 `-uvm` rows, the generated UVM classes, testbenches, uvm_files | 156 | a spread sample of 9 (chapter-18 x3, chapter-16 x2, generated x2, testbenches, uvm): pristine rerun STRICT_EQUAL to the gate's 9 / 9 |

No open row moved by the pass other than param_shadows_wildcard_import, and
there toward golden.  No uhdm2rtlil row moved its bytes while its verdict
stayed not equal except param_shadows_wildcard_import d/t (the downstream
stage could move only there).

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 611 and 617.
45 held-out cells (sources under `landing/`; goldens of Surelog v1.95)
in three modes: default, `--elabuhdm`, and `--elabuhdm` with the
parameter substitution disabled. Judged by the lines the patched dump
adds to or removes from the base's against golden's and by the list of
all objects of the database.

- a01-a24, one base (`parameter <type> p = <value>;` in `top`) with one
  thing changed: two declarators in one declaration with the kept
  operation first and second, a localparam, the types `time`,
  `shortint`, `byte signed`, `bit`, `logic signed [7:0]`, an enum, a
  module-local and a `$unit` vector typedef, `integer`, `int unsigned`,
  `longint`; the value in parentheses, in a conditional, in a
  concatenation, in a cast, a modulo by zero, a real divided by an
  integer zero, a product over the division, a second parameter that
  names the first.
- b01-b08: the parameter in a class, a program, a function, `$unit`; a
  child under a parent instantiated twice, a child twice with one
  override, a child in a generate-for, three parameters of two kinds
  in one module.
- c01-c13 (§ foreignPkgBoundComputedTs618): the imported computed
  package parameter in both bounds, in a one-based bound, twice in one
  bound, in two packed dimensions, in an enum's base, in a struct
  member's range; computed by a division, by a function, untyped,
  declared `parameter`; two typedefs, three packages in a chain, two
  instances of a module that uses the typedef.

The three modes read alike: 23 from not equal to STRICT_EQUAL, 11 equal
before and after, the rest not equal before and after (6 with the
base's bytes). An object key the patched database has more often than
golden and the base both: 0 in the 135 cell-modes.

One residue the verifier's grid does not have, a21: `parameter real r =
1.0/0.0; localparam real p = r;`. Golden gives the operation of `r` a
link to the typespec of `p` (the `real` at column 42, the parameter
that read the value last), the law the typespec of `r` (column 13);
the base wrote no link. The cell moves toward golden (17 differing
lines to 8; it stays open on `p`'s value, which golden writes as the
operation and ours as a reference) and its link is bound to another
object than golden's: a clause of § elabParamOpTsAnyType618 that is not
measured ("the parameter's OWN typespec" holds while no other
parameter reads the value). Named for the pass that takes the value of
a parameter that names a kept parameter; it does not hold the landing
(a residue no further from golden than the base). a10 (`-8'sd5/8'sd0`)
holds golden's link; what is left is the base's unary minus where
golden folds the literal.

Pairs rerun: ot01 / ot04 differ in the keyword `real` alone, ot01 /
ot26 in `/0.0` alone, ns01 / ns03 in the operator `~` alone, pb02 /
pb01 in the initializer (`$clog2(N)` against `10`), pb06 / pb02 in the
type `int unsigned` alone.

### The landing gate

The full gate on the landing binary: exit 0, no regression in any of
the five stages.

| stage | regressions | conversions | new cases |
|---|---|---|---|
| probe | 0 | 0 | 65 |
| surelog | 0 | 3 (DivByZeroWarning default and testflags, NoParamSubs testflags) | |
| uhdm2rtlil | 0 | 2 (iface_struct_field_param_width default and testflags) | |
| downstream | 0 | 0 | |
| svtests | 0 | 0 | |

Bytes against the control sweep: surelog 3 databases of 1242 (the three
conversions), uhdm2rtlil 4 of 3132 (the two conversions and
param_shadows_wildcard_import in both modes), downstream 2 of 1570 (the
same two tests). param_shadows_wildcard_import stays open (residue R1
of the implementer); against golden the patched database has one object
more of golden's (622 to 623 of 642 in default mode, 538 to 539 of 558
with the test's flags) and no object key golden and the control both
lack.

Content scan (our databases against the control's, all four stages
that keep them): the seven pairs above read NOT_EQUAL, 65 are the new
cases, 173 byte movers read STRICT_EQUAL. One pair had no verdict in
the scan: the generated tnoc of sv-tests, too large for the re-expanded
walk, whose raw walk ended without a line while builds ran beside it.
Run again alone, the raw walk reads STRICT_EQUAL over 3,215,847
objects, and the lists of all objects of the two databases
(3,386,959 each) are the same.
