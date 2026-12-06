# Pass 601, verifier (v11u601repro)

Adversarial verification of tools/probe/r11u601repro (three laws). Direction
everywhere: LHS, `-`, G = golden (Surelog v1.94); B = the base binary
(f72fad7f4); N0 = the implementer's binary; V = the verified binary (N0 plus
the three fixes below). A cell is judged at the constant the law sizes
(decompile, vpiSize, value, in every listing), golden against B against V,
not by its verdict.

## Verdict

| law | verdict | fix |
|---|---|---|
| § paramRunFillFullWidth601 | ACCEPT | none (no break; residues below) |
| § pkgParamFillFolds601 | ACCEPT-WITH-FIX | R11V601_BASEDVAL_OFF: a based value reached through a reference, `+`, a conditional's taken side, a concatenation or a replication keeps width 1 (12 breaks) |
| § structPosInitElemBits601 | ACCEPT-WITH-FIX | R11V601_ZEROFILL_OFF: a `'0` element keeps `'0` / BIN:0 (1 cell, wrong to right); R11V601_ARRMEMBER_OFF: an unpacked array member abstains (2 cells, law wrote a size golden does not) |

## Reproduction

- The tree is the implementer's patch (`git apply -R --check` passes, the
  build had nothing to do, `build/slang-uhdm` md5 = N0's).
- The implementer's 58 cells (tools/probe/r11u601repro/cases,
  tests/probe/r11u601repro/cases) on G / B / N0: every verdict of its
  grid reproduced (PR, CA, PK, SV tables); vt05 converts.
- Switch identity on N0: `R11U601_OFF=1` and the three law switches
  together give B's bytes on 58 / 58.

## Breaks and fixes

1. § pkgParamFillFolds601 is wider than golden (12 cells where B equals
   golden at the fill, N0 does not). The law reads "a package parameter
   that is not a literal" as folded; golden keeps width 1 whenever the value
   it holds is a BASED constant, also when it reaches it through another
   expression:

   | cell (cases/K) | W | G | B | N0 | V |
   |---|---|---|---|---|---|
   | f17_ref_sized | `V = 32'd12; W = V` | 1 | 1 | 12 | 1 |
   | g03_ref_based_unsized | `V = 'd12; W = V` | 1 | 1 | 12 | 1 |
   | g08_ref_ref_based | `U = 32'd12; V = U; W = V` | 1 | 1 | 12 | 1 |
   | g09_ref_paren_based | `V = (32'd12); W = V` | 1 | 1 | 12 | 1 |
   | g12_ref_hex | `V = 32'hc; W = V` | 1 | 1 | 12 | 1 |
   | g07_unary_plus | `+32'd12` | 1 | 1 | 12 | 1 |
   | g01_cond_based | `1 ? 32'd12 : 32'd4` | 1 | 1 | 12 | 1 |
   | h04_cond_mixed_rev | `1 ? 32'd12 : 4` | 1 | 1 | 12 | 1 |
   | f21_concat | `{28'd0, 4'd12}` | 1 | 1 | 12 | 1 |
   | g11_concat_dec | `{32'd12}` | 1 | 1 | 12 | 1 |
   | g04_repl | `{1{32'd12}}` | 1 | 1 | 12 | 1 |
   | g05_ref_concat | `V = {28'd0, 4'd12}; W = V` | 1 | 1 | 12 | 1 |

   Golden sizes (12) where the value is computed: `32'd6 + 32'd6` (f19),
   `int'(32'd12)` (g02), `32'd12 + 0` (g06), `V = 2 * 6; W = V` (g10),
   `-(-32'd12)` (h01), `~(~32'd12)` (h02), `1 ? 12 : 32'd4` (h03),
   `V = int'(32'd12); W = V` (h06), `0 ? 32'd4 : 12` (h08), and the
   implementer's forms. Fix `pkgBasedVal601` (src/EmitHelpers.h), switch
   R11V601_BASEDVAL_OFF: with the switch set, N0's bytes (160 / 160 of my
   cells). Pairs: K/f18_ref_lit / K/f17_ref_sized (`12` / `32'd12` behind
   a reference), K/h03_cond_mixed / K/g01_cond_based (the taken side).

2. § structPosInitElemBits601 wrote `'0` out as N zeros. Golden keeps the
   element's `'0` decompile and `BIN:0` value and only sizes it; a `'1` is
   written out (S/s11_zero_fill / S/s11b_ones_fill, one token). B wrote
   `'0` -1 (wrong), N0 96 zeros (wrong), V `'0` 96 BIN:0: STRICT_EQUAL.
   Switch R11V601_ZEROFILL_OFF.

3. § structPosInitElemBits601's member clause accepted an unpacked array
   member (`sized601` recursed into the element type, no case measured
   it). Golden counts such a member otherwise than its bits: `int a[2];
   int b` gives 34, `byte a[3]; int b` 35 (S/s03, S/s25); N0 wrote 96 / 56
   where B wrote 64. Not a pristine-right cell, but a width golden never
   writes and the clause had no measurement: the law abstains on an
   unpacked array member (B's bytes), switch R11V601_ARRMEMBER_OFF.
   Recorded as an abstention with the two residue cases.

## Clause audit (CLAUSES holds every line)

§ paramRunFillFullWidth601
- "a parameter initializer's run": implementer pair m03 / q09 (kept).
- "the FIRST instance gives the width": two instances could not tell first
  from not-last. Three instances, three widths (R/a01 3,5,7: 12; a02
  7,3,5: 28; a03 5,7,3: 20): the first in source order, not the last, not
  the middle. Names do not order it (a04 / a05, names reversed: 12 both).
  Depth first through the hierarchy: two wrappers (a07 / a08: 20 / 12),
  direct against wrapped (a09 / a10: 20 / 12), the first iteration of a
  generate-for (a06: 12), the default instance first (a11: 4) or second
  (a12: 20). Law right in all of them. Boundary pairs a01 / a02 and a07 /
  a08. Two top modules (a13 / a14): golden takes the first top in source
  order; ours takes slang's top order (alphabetical): a13 golden 12, ours
  20 (B 1); a15 with literal overrides shows B already wrong there (20):
  an older order residue, recorded as an abstention line.
- The definition view (allModules) holds one fill object in golden and in
  ours; the law writes that one object.

§ pkgParamFillFolds601
- "the range's parameter is a package's": implementer pair k07 / k14
  (kept). A module parameter whose value IS a package parameter
  (`localparam int W = pk::W`, K/f26) golden sizes (12) and the law
  abstains (1, B's bytes): abstention line.
- "not itself a based or sized literal": extended by the fix above to the
  based value reached through other expressions (two pairs).

§ structPosInitElemBits601
- positional / unsized literal / string vs real: implementer pairs kept.
- "every member has a width": held out member kinds without a width:
  string (w01, w01b), event (w02), chandle (w03), class handle (w06),
  virtual interface (w08): golden keeps 64 everywhere, the law abstains:
  right. Dynamic array (w04) and queue (w05): golden sizes the elements
  (96, 65), the law abstains: abstention line (residue).
- Unpacked array member: abstention (fix 3).

## Held-out grid (cases under tests/probe/v11u601repro/cases when V is
## STRICT_EQUAL, else tools/probe/v11u601repro/cases)

Template invariants and the cells that flip them.

R (law 1): module `sub #(parameter int N = 1)` ANSI header, output `logic
[N-1:0][3:0] y`, `function automatic bit [N-1:0][3:0] f(int n)`, local
`bit [N-1:0][3:0] l; l = '0; return l;`, typed `localparam ... P = f(N)`,
`assign y = P`, top `dut` with one named instance `#(.N(A))`, `A = 1 + 2`.
Flips: static function i01; untyped N i02; one dimension i03; logic i04;
untyped localparam i05; interface i06; function after the localparam i07;
non-ANSI body parameter i08; positional override i10; `'1` / `'x` / `'z`
b10 b11 b12; part select b13; zero-trip loop b14; if / else b15; result
variable b16; int-returning function b17 and the c cells; call in an
operation b18 c01-c06 c14 c15 d03; variable initializer b19; header
parameter calling f b20 e01-e03; packed struct variable b21; int variable
b22; generate-if condition b23; range bound b24 c11; enum member b26 c12;
`$clog2` b27 c13; statement after return b28; call as argument c09 d01;
conditional c10 d02; comparison d05; cast d07; two localparams c16 c17
d08-d10; both runs on one function d04 e04; instance count, order, names,
parents, generate-for, tops a01-a15. Not flipped: the formal `n` is never
read.

K (law 2): package `pk`, `localparam int W = <form>`, a package function
`bit [W-1:0] f(int n)` with `l = '0`, called by a module continuous
assignment. Flips: value forms f01-f13 f16-f22 g01-g12 h01-h08; `[W:1]`
f14 (and the module literal f14m); `[0:W-1]` f15; package typedef f23; a
second package importing the first f24; named import f25; module
`localparam W = pk::W` f26; body wildcard import f27; parameter-run call
f28; two package dimensions f29; a package and a module parameter in one
range f30 f31; `parameter` f10; `int unsigned` f11; narrower typed literal
f16.

S (law 3): module `dut(output int y)`, a typedef'd unpacked struct, one
module variable with a positional initializer, `assign y = s.b`. Flips:
member widths s01 s24; nested struct s02 s13; unpacked array member s03
s25; enum member s04; shortreal s05; time s06; logic scalar s07; member
default s08; packed struct member s09; `'x` s10; `'0` s11 / `'1` s11b;
real member and element s12; replication s14; procedural assignment s15;
function local s16; static function variable s26; parameter s17; array of
structs s18; continuous assignment s19; `'sh1` s20; cast element s21; two
variables in one declaration s22; anonymous struct s23; members without a
width w01-w08.

## Coverage (V)

| law | cells built | golden differs from B at the constant | V right | breaks on N0 | breaks on V |
|---|---|---|---|---|---|
| § paramRunFillFullWidth601 (R) | 76 | 67 | 52 | 0 | 0 |
| § pkgParamFillFolds601 (K) | 52 | 30 | 27 | 12 | 0 |
| § structPosInitElemBits601 (S) | 36 | 23 | 15 | 0 | 0 |

(Over my held-out cells, every constant on the law's source lines (the
fill lines of R and K, the pattern line of S: decompile, size, value),
golden against B, N0 and V. "golden differs": golden's constants are not
B's; "V right": V writes golden's; a break: B wrote golden's and the
binary does not. The R and K cells where V is not golden's are the
residues below.)

## Residues (V, first differing object at the law's constant)

- Law 1, the call inside an arithmetic / bitwise operation or a
  concatenation over a vector-returning function (`f(N) + 0`, `~f(N)`,
  `{f(N)}`, `f(N) | 1`: R/c02 c03 c05 c15 b18 d03) and an enum member's
  value (R/b26 c12): golden sizes the fill at the DEFINITION's default
  width (4), B wrote 1, V the instance's (12). Wrong before and after; with
  no override (c03_f_plus0_D) and with a literal override (c03_f_plus0_L)
  V equals B. Not decoded (the same operation over an int-returning
  function sizes at 12, c01 c06 c14, and h2(f(N)), a conditional, a
  comparison and a cast size at 12).
- Law 1, two top modules: R/a13 (above).
- Law 2, `[W:1]`: golden 2 (K/f14; the module-literal f14m: golden 2, B
  12: older).
- Law 2, module parameter of a package parameter: K/f26 (abstention).
- Law 3, unpacked array member: S/s03 s25 (abstention); dynamic array and
  queue members: S/w04 w05 (abstention); a cast element S/s21 (golden
  folds it to a constant at 96, as v08 / v09).
- Older, unchanged by the pass: b12 (`'z` typespec), b22 (an int
  variable's `'1`: golden INT:4294967295 size 12), e01 (a cont-assign run
  of an overridden header parameter: golden the default width), s17 s19
  (parameter / net copies).

## Switch identity (V)

219 cells (mine and the implementer's): `R11U601_OFF=1` = B 219 / 219;
the three law switches together = B 219 / 219; the three verifier
switches together (`R11V601_BASEDVAL_OFF`, `R11V601_ARRMEMBER_OFF`,
`R11V601_ZEROFILL_OFF`) = N0 218 / 218 (s11b has no N0 run). Each law
switch alone gives B's bytes on every cell where only that law fires
(paramRunFill 90, pkgParamFill 47, structPosElem 31); two cells (K/f28,
PR/k01) fire both law 1 and, under law 1's switch, law 2.

## Where the laws fire in the suites (trace scan on V, before the gate)

One scan, `tests/sweep.sh --corpus "surelog uhdm2rtlil svtests"` on V with
`R11U601_TRACE` set (regressions=0 conversions=0 changes=0 in all three;
its exit 1 was the stale tests/LAWS.md only). Every database a law fired
in, judged at the constant against the base binary rerun on the same row
and against golden:

| row | law | B vs V | at the constant |
|---|---|---|---|
| surelog Rggen (default, testflags) | paramRunFill | moved | `'0` at rggen_or_reducer.sv:14:19: G 400, B 1, V 400 (toward golden; the row stops later) |
| surelog ParamUnpacked2DDefault (both modes) | paramRunFill | identical | 19:17: G = B = V = 64 bits |
| uhdm2rtlil const_func_case_chain, func_unbound_module_param_ref, packed_param_array_elem_if_arm, param_2d_unpacked_default_map (both modes) | paramRunFill | identical | the law writes the width B already wrote |
| sv-tests generated/rggen/rggen.sv | paramRunFill | moved | the same fill, V 464 (golden 464 per the implementer; same rule as Rggen) |

§ pkgParamFillFolds601 (and its fix) and § structPosInitElemBits601 fire in
no suite database. No uhdm2rtlil database moves bytes: no downstream
verdict can move.

## Prediction for the gate (written before it ran)

- probe: `CONVERSION v11u420repro/cases/VT/vt05`; only-fresh 87 (28 cases
  of tests/probe/r11u601repro and 59 of tests/probe/v11u601repro, all
  EQUAL); regressions=0, no other mover.
- surelog: regressions=0 conversions=0 changes=0; Rggen (both modes)
  moves bytes with the verdict unchanged.
- uhdm2rtlil: regressions=0 conversions=0 changes=0; no byte mover.
- svtests: regressions=0 conversions=0 changes=0; rggen.sv moves bytes
  with the verdict unchanged. A TIMEOUT the baseline records is not a mover.

## Gate (V, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

    probe:      CONVERSION v11u420repro/cases/VT/vt05 NOT_EQUAL -> EQUAL
                regressions=0 conversions=1 changes=0 only-fresh=87 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Every mover as predicted; the 87 fresh probe cases all EQUAL. The
surelog, uhdm2rtlil and svtests csvs are byte-identical to the scan's.
Byte movers with the verdict unchanged: Rggen (default, testflags) and
generated/rggen/rggen.sv, each toward golden at the fill (400 / 464 bits);
no uhdm2rtlil database moves. The surelog testflags TIMEOUT and the
sv-tests TIMEOUT are the baseline's (no CHANGE line).

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 600, 603, 602, 605 and 604 and
on the comparator that also reads the object a reference is bound to
(no conflict). Judge: the strict comparator of the head, the line
comparison of the three dumps (golden v1.94, the head's binary, the
landing binary) and every constant of each cell read by position, form,
size and value.

Pairs rerun: the 25 cells of the B lines of
`tools/probe/r11u601repro/CLAUSES`: 11 go to STRICT_EQUAL, 3 leave
uhdm-cmp's difference and keep a full name (pass 611's head), 1 is
nearer, 10 keep the head's bytes (4 of them STRICT_EQUAL). No cell is
farther from golden.

Held-out cells (cases/landing, 24), from another template than the
grids: law 1 with the fill written to the function's own name, in a
loop, in both branches of an `if`, under a header parameter's default,
two instance levels down, beside a continuous assignment's call, in a
function the initializer's function calls, in an interface, on a
`logic` local, under a generate loop's instances; law 2 with the
package value a shift, a sum over another package's parameter, a
scoped `pkg::W` in the range, an unsized based literal, a sized hex
literal, and the function in an interface; law 3 on a typedef of two
ints, mixed member widths, vector members, a localparam, a nested
struct, an assignment in an initial block, a packed struct, a longint
member with a `'1` element.

| result | cells |
|---|---|
| head not equal, landing binary STRICT_EQUAL | 10 |
| STRICT_EQUAL before and after | 2 |
| the fill or the element takes golden's size, another object still differs | 6 |
| the head's bytes, not equal before and after | 6 |
| a constant the landing binary moves away from golden | 0 |

Residues these cells add (the head's bytes before and after):

- q14, q15: a FUNCTION OF A MODULE that imports the package, the
  package parameter a based literal (`'d9`, `8'h0c`): golden sizes the
  fill (9, 12) and writes the literal itself as the bound; the law
  abstains as for a package's function (the K grid measured the
  based-literal clause with the function in the package), ours 1.
- q13: the range written `cfg_pkg::W`: golden folds the bound to a
  constant, ours keeps the reference; the fill is equal.
- q01: the fill written to the function's own name: the localparam's
  value is `10'b1111111111` on golden, `1023` on ours.
- q20 (a localparam's pattern) and q23 (a packed struct's pattern):
  golden keeps other constants; the law does not fire.

### The landing gate

Exit 0, `regressions=0` in the five stages. Probe: one older case
converts (`v11u420repro/cases/VT/vt05`), 87 new cases, all EQUAL. No
verdict moves in the Surelog suite, uhdm2rtlil, sv-tests or the
downstream stage. Bytes against the control sweep with the verdict
unchanged: Rggen (both modes), toward golden (the fill is 400 bits as
on golden; the row stays open on other objects).
