# v11u592repro: adversarial verification of pass 592 (rebased on pass 591)

Matrix slang v12.2, Surelog / UHDM v1.94. Base: the head that holds pass
591. Direction: LHS / `-` / golden = Surelog v1.94; RHS / `+` = ours. Judge:
golden's database, cell by cell, by what a binary changes against the
head's binary (pristine).

## Verdict

| law | verdict |
|---|---|
| § realTsBits64_592 | **ACCEPT-WITH-FIX** (three breaks: the untyped-default override clause, a hex literal wider than 64, the `64'h` decompile in a package) |
| § realtimeTsBits64_592 | **ACCEPT-WITH-FIX** (the wide-hex break, shared site) |
| § ndaParamReadMask592 | **ACCEPT-WITH-FIX** (one clause not measured and wrong: the based-literal guard; one break caused by realTsBits64_592's override clause: a 32-bit parameter constant lost the net resize) |
| the cell taken back from 591 | **ACCEPT, narrowed**: golden writes 32 only when the untyped default is an UNSIZED DECIMAL literal; every other default keeps § realTsBits64Param591's 64 |

## Reproduction

The implementer's final binary and the patch built here are the same file
(md5 equal). Over the implementer's 450 grid cells (its own, 591's and
v11u591's cases): pristine -> implementer EQUAL -> EQUAL 231, not equal ->
EQUAL 25, no cell leaves EQUAL; `R11U592_OFF=1` gives pristine's database
md5 in every compiled cell. Reproduced.

## What broke and the fixes (all switched; `R11V592_OFF=1` drops every fix and gives the implementer's bytes)

1. **Untyped-default override, too wide** (`R11V592_OVDEF_OFF`, src/ParamEmit.cpp).
   The clause "default is not floating -> 32" fires on any integer default.
   Golden (override `.R(4.0)` of `parameter R = <default>`):

   | default | golden size | pristine (591) | implementer |
   |---|---|---|---|
   | `1`, `15`, `1_0`, `(1)`, `5000000000` | 32 | 64 | 32 |
   | `8'd1`, `32'd1`, `64'd1`, `8'sd1`, `'d1`, `-1`, `1+1`, `+1`, `2**2`, `int'(1)`, `'1`, `$clog2(4)`, a parameter name, `"a"`, `'h1`, `64'b1` | 64 | 64 | **32** |
   | `8'h1`, `8'b1`, `8'o1` / `4'b0101` / `40'h1` / `70'b1` | 8 / 4 / 40 / 70 | 64 | 32 |
   | `1'b1`, `'b1`, `2'b01` | 1 / 2 / 2 (value masked to 0) | 64 | 32 |

   14 cells were EQUAL on the head and left EQUAL (o02 o06 o07 o11, OD d08
   d09 d12 d13 d14 d15 d18 d19 d21 d24); 4 more moved a golden 64 to 32.
   Fix: the clause reads "the default is an IntegerLiteral without `'`".
   Pair OD d01_dec (tools; golden 32, still open at the parameter's
   int_typespec, which golden writes and ours writes real_typespec) /
   d02_sized_dec (tests; 64). Sized hex / binary / octal defaults are an
   abstention (the literal's width; residues OD d07 d08 d09); the law
   leaves them at 591's 64 as the head does.
   The correction belongs to 592's switch, not 591's clause: 591's
   § realTsBits64Param591 sizes every real Value 64 and is right on every
   other default form; 592's arm takes the one cell over, beside it.
2. **Hex literal wider than 64** (`R11V592_HEXWIDE_OFF`, src/ParamEmit.cpp).
   `localparam real R = 80'h123456789abcdef` was EQUAL on the head (size
   80) and the law wrote 64. Golden: a HEX literal wider than 64 keeps its
   size (65'h5: 65), a decimal or octal one is sized 64 (65'd5, 65'o5: 64),
   a HEX one up to 64 grows (63'h5: 64). Same for `realtime`. Pairs PW
   real_w63 / real_w65, real_w65o / real_w65.
3. **`64'h` decompile in a package** (`R11V592_PKGDEC_OFF`, src/ParamEmit.cpp).
   In a package golden sizes `localparam real R = 4'h5` at 64 and keeps the
   decompile `4'h5`; the law wrote `64'h5`. Module, interface: `64'h5`.
   Pair SC mod_h4 / pkg_h4.
4. **The mask's based-literal guard** (`R11V592_NDABASED_OFF`, src/ModuleEmit.cpp).
   The clause "a parameter whose initializer is a based literal keeps its
   value" (pair n42 / n47: varies type, value and literal form at once) is
   not golden's: golden masks an octal-literal parameter (`logic [63:0] P
   = 64'o454`, `bit [63:0] P = 64'o454` -> UINT:44); decimal, hex and binary
   based literals keep their value because they are INT / HEX / BIN
   constants and § varInitUintMask414's UINT gate stops them. The guard
   fired on `bit [63:0]` and not on `logic [63:0]`. Fix: the guard is
   skipped. Pair NB dec_longint / d64_longint (300 / 64'd300, both longint).
5. **A 32-bit parameter constant lost the net resize** (`R11V592_NDAWIDTH_OFF`, src/ModuleEmit.cpp).
   `parameter R = 1`, `.R(4.0)`, `wire [7:0] n = R;`: golden and the head
   size the net init 8; with the parameter's constant now 32 the resize
   (gated on size 64) was skipped and it stayed 32 (also `[39:0]`: 40, and
   `.R(300.0)` lost UINT:44). Golden's rule is general: a whole parameter
   name at a net init is sized to the net whatever its size (int 300 into
   `[7:0]` UINT:44 size 8; into `[79:0]` size 80; byte into `[15:0]` 16;
   `int P = -3` INT:-3 size 8; `bit [39:0]` INT:300 size 8). Fix: an INT or
   UINT constant of a whole parameter read is resized at any size (the
   mask then applies as before). Pair NW w02_int_8 / w14_int_expr. HEX and
   BIN constants are resized by golden too with their digits rewritten
   (BIN truncated): abstention, residues NX x1_hex12, x2_bin12, x12_concat.

## Attack grid (held out; built from the axes, not from the targets)

| group | axes | cells |
|---|---|---|
| OV | the override cell: default form (11), declaration (untyped, integer, int, real, realtime, shortreal, a type parameter beside), override form (positional, localparam, expression, fraction, 1e10, `$itor`, int, `real'()`, 0.0, negative, defparam, two levels x3, interface, generate, two instances), read (assign, net init, generate condition, width, int assign, localparam) | 41 |
| OD | 25 default forms against `.R(4.0)` | 25 |
| NM / NB / NW / NX | the mask: value (negative, fractions, 2^33, 2^65, 255, 256, 3e2, param from param / expr), net (wire, logic var, signed, 80, 63, 32, 1, struct, enum, array, generate, interface, package param, override), parameter (real, shortreal, realtime, time, longint, int, integer, int unsigned, byte, shortint, bit 16 / 40, logic 40, untyped real / dec), literal form (300, 64'd, 64'h, 'd, 64'o, 64'b), constant kind (hex, bin, oct, `'1`, concat, enum, struct, x) | 85 |
| PL / PW / SC | the literal form into real / realtime / shortreal / time (signed of each base, unsized based, `'1`, x, z, underscore, width 63 / 64 / 65 / 80, upper-case bases, parentheses, negation) and as parameter / localparam / override / class property / package / read / generate / function / interface / program | 159 |
| SH / BT / ST / GV | the shared-constant and clone sites at interface, generate, package, override, program, struct member, array element, two reads in both orders; `$bits` of type, array, struct, realtime, typedef, expression, package, function; struct patterns named / default / initial / var init; genvar sites real / realtime / shortreal x whole / cast / plus / generate parameter / interface | 49 |

On the verified binary, over the 341 held-out cells plus 38 cases of this
pass and the implementer's 450 cells (`scan.py`, md5 per binary):

| set | pristine -> verified |
|---|---|
| held out | EQUAL -> EQUAL 74; not equal -> EQUAL 82; not equal -> not equal 180; slang rejects 5 |
| this pass's cases | 24 under tests/probe/v11u592repro (EQUAL -> EQUAL 10, not equal -> EQUAL 14), all strictly EQUAL; 15 residues under tools/probe/v11u592repro |
| implementer's grid | EQUAL -> EQUAL 231; not equal -> EQUAL 27 (its 25 plus r11u592 NM n45_int_300, n49_shortreal_300 through fix 5); not equal -> not equal 187 |

No cell leaves EQUAL. Of the 151 constant rows the verified binary moves
against pristine, every one is golden's (value and size) except three
objects golden does not write at that place at all (the value changed, the
object is the head's): BT t07 (`$bits(pk::r)`, allModules), OV o35 / o37
(an `$itor(4)` / `real'(4)` override golden keeps as an operation). One
cell (SH s15, `assign s.a = P` on a real struct member) moves one byte the
dump and both comparators do not reach (a size 32 -> 64 on an unreached
object); it stays EQUAL.

Coverage, held-out grid: constant rows where golden's (value, size)
differs from the head's at an object both write, and how many of them the
verified binary writes as golden does:

| group | reproduced / golden shows | not reproduced |
|---|---|---|
| PL real (module, interface, read, parameter, package, generate, function) | 23 / 41 | shortreal 12 (abstention, a v1.92 rule), override of a real parameter by a literal 4 (`ovr_*`: golden keeps the literal's kind, another site), `-5` 1 (golden INT:-5, ours UINT:11 on the head too), package binary 1 (pkg_bin4: golden 64, abstention) |
| PL realtime | 14 / 15 | `-5` |
| PW real / realtime | 8 / 8 | - |
| SC (scopes) | 12 / 12 | - |
| OV override cell | 20 / 23 | `2'b01` default (width 2), shortreal default, defparam (not applied on the head either) |
| OD default forms | 4 / 12 | the 8 sized hex / bin / oct defaults (abstention) |
| NM / NB / NW / NX mask and width | 49 / 59 | HEX / BIN net constants 5, `logic` variable initializer 1, interface net 1, a 2^65 real 2 (parameter and net), longint from a binary literal 1 |
| SH shared constant / clone | 6 / 7 | an override read s04 |
| ST pattern member | 3 / 4 | u01's int member (64 on the head, golden 32) |
| BT `$bits` | 2 / 4 | `$bits(real)` of the type (golden 0) |

## Switch identity

- `R11U592_OFF=1` against pristine: database md5 equal in every compiled
  cell of all grids (829 cells).
- `R11V592_OFF=1` against the implementer's binary: md5 equal in every cell.
- Each law switch alone moves only its own cells: `R11U592_REAL64_OFF` 108
  cells (PV PL PW SC OV OD SH BT ST CA RP TP and the override net inits it
  feeds), `R11U592_TIME64_OFF` 29 (realtime cells only),
  `R11U592_NDAMASK_OFF` 49 (NM NB NW NX net-init cells only).

## Residues (first differing object, verified binary)

- OD d01_dec, NW w20_ov_untyped: the untyped parameter's typespec (golden
  int_typespec, ours real_typespec).
- OD d07 d08 d09: the override sized to the default literal's width.
- OD d10 d11: a string / unsized-hex default; the first difference is the
  parameter's typespec, the size is golden's 64.
- PW realtime_w65: the realtime typespec kind (size golden's).
- PL pkg_bin4: a binary literal of a package parameter (golden size 64,
  ours 4: the module's binary clause does not hold in a package).
- NX x1 x2 x12: HEX / BIN net-init constants not resized.
- NM m44 m45 m47: a net in a generate scope / a package parameter read / an
  interface net: the net-init constant is not resized there.

## Gate (verified binary; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

    probe       regressions=0 conversions=3 changes=0 only-fresh=51 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Conversions: r11u582repro WR/w08_real_intlit, WR/w43_real_intlit_lhs8,
v11u582repro FL/f52_real_lhs_intlit_param; uhdm2rtlil realexpr default and
testflags: the implementer's movers, no other. The 51 fresh probe rows (27
of r11u592repro, 24 of v11u592repro) are all EQUAL. Downstream not run
(the landing gate runs it).

## Landing check (master, land-change 1a)

The patch was rebased on passes 593, 594 and 595 (every pass appends a
section at the end of src/law/LawState.h; all are kept).

Pairs rerun on golden v1.94, reading the constants (decompile, size,
value) golden writes and the base binary (the head) does not, and the
constants the landing binary writes that golden lacks:

| pair | golden, not the base | landing binary |
|---|---|---|
| OD/d01_dec / OD/d02_sized_dec | `4`, size 32, in d01; nothing in d02 | golden's in d01; d02 keeps its bytes |
| PV/p37_ov_untyped_intdefault / PV/p38_ov_untyped_realdefault | `4`, size 32, in p37; nothing in p38 | golden's in p37; p38 keeps its bytes |
| PW/real_w63 / PW/real_w65 | `64'h5`, size 64, in w63; nothing in w65 | golden's (STRICT_EQUAL); w65 keeps its bytes |
| PW/real_w65o / PW/real_w65 | `5`, size 64, in w65o | golden's (STRICT_EQUAL) |
| SC/mod_h4 / SC/pkg_h4 | `64'h5` in the module, `4'h5` at size 64 in the package | golden's, both (STRICT_EQUAL) |
| NW/w02_int_8 / NW/w14_int_expr | `44`, size 8, in w02; nothing in w14 | golden's in w02 (STRICT_EQUAL); w14 keeps its bytes |
| NM/n41_real_300 / NM/n43_real_3 | `44`, size 8, in n41; nothing in n43 | golden's in n41 (STRICT_EQUAL); n43 keeps its bytes |

No constant of the landing binary is one golden lacks in any of the 13
cases.

Held-out cells (cases/landing, 24) on the axes the grids varied least,
the declaration and the reader: a real parameter through a typedef; a
class parameter; an interface and a program home; a function's and a
generate block's localparam; three instances of one module with a real
override, an integer override and none; an override through two levels;
body parameters overridden; a real from an expression and from an integer
parameter; a real array parameter; two declarators; `+5` and `(5)`; and
for the net initializer: a package parameter, an overridden parameter in
two instances, wand / tri / uwire, two declarators, a signed net and a
negative value, a net wider than the parameter (40 and 100 bits), `bit
[3:0]` and `byte` parameters, scalar nets, and a continuous assignment
and a variable initializer beside (not a net initializer).

| result | cells |
|---|---|
| the landing binary changes the dump, every changed line is golden's | 11 |
| of these: base not equal, landing binary STRICT_EQUAL (the seven net cells c17 to c23) | 7 |
| of these: not equal on both, closer (c01, c07, c14, c15) | 4 |
| the landing binary writes the base's bytes | 13 |

In no cell does the landing binary write a line golden lacks or remove a
line golden has. c24 (`assign n = P` and `logic [7:0] v = P`) keeps the
base's bytes: the mask is the net initializer's.

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe r11u582repro WR/w08_real_intlit, WR/w43_real_intlit_lhs8 and
v11u582repro FL/f52_real_lhs_intlit_param to EQUAL, 51 new cases, all
EQUAL; uhdm2rtlil realexpr to CMP_EQUAL in both modes. No Surelog-suite,
sv-tests or downstream verdict moves.

Bytes against the control sweep: no database of the Surelog suite moved;
in uhdm2rtlil only realexpr (both modes), and its downstream copy with
it (its downstream verdict is unchanged). The downstream copy of
ibex_top_tracing differs in bytes with an identical dump, as it did in
the landing gate of pass 595: that database has two serializations from
one binary, the uhdm2rtlil stage's copy of the same test is
byte-identical in both sweeps.
