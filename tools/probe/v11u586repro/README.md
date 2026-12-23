# v11u586repro — verification of pass 586

Verifier of pass 586 (tools/probe/r11u586repro). Base 8b8272eed (the pushed head plus pass 584
verified; the implementer worked on the head plus passes 585 and 583). slang v12.2, Surelog and
UHDM v1.92, uhdm2rtlil v0.71. Direction: LHS / `-` / golden = Surelog v1.92, RHS / `+` = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict differs;
NOT_EQUAL = uhdm-cmp differs. A cell is judged at the law's site (fld.py: the member value in
every listing; ovrhs.sh: the overridden param_assign Rhs), by what the patched binary writes
there against golden's object at the same place, not by the cell's verdict.

The held-out grid was written from the construct's axes before the implementer's cases were read.
mkgrid.py writes it (grid AE: the cast member of a package struct pattern, law 3; grid AO: an
untyped parameter's override actual and default, laws 1 and 2). cell.sh runs one cell (golden,
pristine `$PRISTINE`, patched `$PATCHED`). Cells EQUAL or STRICT_NE on the verified binary:
tests/probe/v11u586repro/cases/<grid>/ (with LAW); NOT_EQUAL cells (residues and abstentions):
tools/probe/v11u586repro/cases/<grid>/.

## Verdict per law

| law | verdict | fixes (switches; `R11V586_OFF=1` drops all of them) |
|---|---|---|
| § ovSysCallSimpleValue586 | ACCEPT-WITH-FIX | 64-bit operand arithmetic (R11V586_WIDTH64_OFF); `$clog2` of a negative value (R11V586_CLOG2NEG_OFF); `$bits` of an unsized-decimal value (R11V586_BITSUNSIZED_OFF); operator class under `$unsigned`/`$signed` (R11V586_OVCLASS_OFF); a real default (R11V586_REALDEF_OFF) |
| § ovDefaultWideWidth586 | ACCEPT-WITH-FIX | a negative value abstains (R11V586_WIDENEG_OFF) |
| § patMemberCastEvalTable586 | ACCEPT-WITH-FIX | operand with x/z digits, wider than 64 bits, 64-bit arithmetic, `logic'` of a negative expression (R11V586_CASTOPND_OFF, R11V586_WIDTH64_OFF); enum: a sized literal operand is its own bits (R11V586_ENUMLIT_OFF); enum: a typedef of an enum typedef abstains in the definition listing (R11V586_ENUMALIAS_OFF) |

New helper: `width64Differs586` (src/EmitHelpers.h): true when an arithmetic node of an operand
(`+ - * << <<< **`), recomputed on its operands' values extended to 64 bits, differs from slang's
value of the node (UHDM's ExprEval reduces in 64-bit arithmetic, slang in the operand's width),
or an unsized decimal literal holds more than 31 bits (slang truncates it); a nested system
call's argument is searched too. New state: `pkgDefListing586()` (src/law/LawState.h).

## Reproduction of the implementer's numbers (own build of the patch at 8b8272eed)

- tests/probe/r11u586repro (93 cases): 88 EQUAL, 5 STRICT_NE (EC e06 e27 e34 e38 e39), all wrong
  on pristine except 23 EQUAL controls; as reported.
- tools/probe/r11u586repro (40 residues): NOT_EQUAL or STRICT_NE on both binaries; as reported.
- The fixes change the bytes of none of the implementer's 133 cases except OV/v28 (`$clog2(1 <<
  40)`, now abstaining: the pristine bytes).
- Pairs: every pair of the implementer's clause tables was `diff`ed; each differs in one line.
  v02/v06 varies the call AND its argument (`$clog2(8192)` / `$countones(13)`): replaced by the
  one-token pair AO/c01_clog2_8192_d32 / c02_countones_8192_d32 (golden UINT:13 / the call kept).

## Breaks found (pristine wrong, the implementer's law writes a value golden does not have)

| cell | form | golden | implementer's law | verified |
|---|---|---|---|---|
| AO/o01 o03 o04 o25 o40 o42 o43, OV/v28 | `$clog2(1 << 40)`, `(100000 * 100000)`, `(2 ** 40)`, `($clog2(1 << 40))`, `(32'hFFFFFFFF + 1)`, `(5000000000)` | 40 34 40 6 40 32 33 | slang's 32-bit value: 0 31 0 0 0 0 30 | abstains (WIDTH64) |
| AO/o26 o48 a11 | `$unsigned(1 << 40)`, `$signed(1 << 40)`, `$unsigned(2 ** 40)` | 2^40 | 0 | abstains (WIDTH64) |
| AO/o05 a15 | `$clog2(-1)`, `$clog2(NG)` NG=-4 | UINT:0 | 32 | abstains (CLOG2NEG); `$clog2(1 << 31)` (o41, negative only in 32 bits) acts: 31 |
| AO/o10 a02 a03 | `$bits(1 << 40)`, `$bits(3)`, `$bits(3 + 4)` | 64 | 32 | abstains (BITSUNSIZED) |
| AO/b02 b03 b04 b06 b11 | `$unsigned(3 * 4)` `(7 - 2)` `(8 / 2)` `(2 ** 3)` `(7 % 3)` | INT (vpiIntConst) | UINT | INT (OVCLASS) |
| AO/o20 | `$clog2(8)` over default `1.5` | UINT:3 size 32 + real_typespec | UINT size 64 | abstains (REALDEF) |
| AO/o30 o35 (law 2) | `-1`, `18446744073709551615` over `128'h0` | INT:-1 128; UINT:2^64-1 128 | UINT 2^128-1 size 128 | abstains (WIDENEG) |
| AE/x05 x41 | `int'(4'b1x01)`, `bit'(4'b0x01)` | UINT:1; BIN:0 (ExprEval reads the digits before the x) | 9; 1 | abstains (CASTOPND) |
| AE/x06 | `int'(65'h1_0000_0005)` | the cast operation | UINT:5 | abstains (CASTOPND) |
| AE/x15 | `logic'(-1)` | the cast operation | UINT:1 size 1 | abstains (CASTOPND) |
| AE/x42 | `int'((1 << 40) >> 20)` | UINT:1048576 | 0 | abstains (WIDTH64) |
| AE/y02 y12 y13 | `sel_e'(1 << 40)`, `(32'hFFFF_FFFF + 1)`, `(100000 * 100000)` | 2^40, 2^32, 10^10 | 0, 0, 1410065408 | abstains (WIDTH64) |
| AE/y15 | `sel_e'(4'sb1110)` | UINT:14 | 18446744073709551614 | 14 (ENUMLIT) |
| AE/y10 y21 | `sel2_e'(1)` (typedef of an enum typedef) | definition listing: the cast operation; elaborated listings: UINT 64 | 64 in all listings | definition listing abstains, the others act (ENUMALIAS) |

## § ovSysCallSimpleValue586 — clause table (verified)

| clause | class | evidence (tests = tests/probe/v11u586repro/cases, tools = tools/probe/v11u586repro/cases) |
|---|---|---|
| `$clog2 $bits $size $high $low $left $right` -> UINT | B | tests AO/c01 `$clog2(8192)` vs tools AO/c02 `$countones(8192)` |
| `$unsigned` keeps its operand's class, `$signed` makes an INT | B | implementer v03/v04; held-out tests AO/o44 `$signed($unsigned(13))` INT, o45 `$unsigned($signed(13))` INT |
| operator class: `+ << >> & | ^` UINT, `- * / % **` INT | B | tests AO/b07 `$unsigned(3 + 4)` UINT:7 vs b02 `$unsigned(3 * 4)` INT:12 (one token); b01 b10 b05 b12 b18 / b03 b04 b11 b06 |
| unary over a literal only (`-5` `~5` `!5`) | B / A | tests AO/o08 b13 b14; tools AO/b17 `$unsigned(-(3 + 4))` (golden UINT:4294967289): abstention |
| an operator over literal leaves only | A | tools AO/b19 `$unsigned(1 + 2 + 3)` (golden UINT:6), b15 (`?:`): abstentions |
| the argument's 64-bit arithmetic equals slang's | B | tests AO/o02 `$clog2(1 << 20)` vs tools AO/o01 `$clog2(1 << 40)`; tests a17 vs tools o25 (nested); tests a12 vs tools a11 (`**`) |
| `$clog2` of a negative value abstains | B | tests AO/o06 `$clog2(0)` (UINT:0, acts) vs tools AO/o05 `$clog2(-1)` (golden UINT:0, slang 32) |
| `$bits` of an unsized-decimal value abstains | B | tests AO/a01 `$bits(4'd3)` (4) vs tools AO/a02 `$bits(3)` (golden 64); a05 vs a03 |
| a real default abstains | B | tests AO/o19 (default `"ab"`, acts) vs tools AO/o20 (default `1.5`) |
| the INT needs a default | A (measured) | tools AO/o23 `$signed(13)` with no default: golden INT:13 size 64; o22 `$clog2(8)` no default: golden UINT:3 size 64 (no location): abstention, as the host's bare-decimal path |
| based-literal or parameter operand of `$unsigned`/`$signed` | A | implementer v08 v45 v50 v51 |
| the instance path (one parameterization of the module) | A | tools AO/g03: two instances with different actuals take the multi-parameterization path; golden INT for `$signed(13)` there, ours UINT on both binaries |

Grid AO (87 cells; law 2 cells included). At the overridden Rhs: acts and right 51, acts and
wrong 1 (o32: `1 << 40` over `128'h0`, law 2 gives golden's size 128; the value 0 is the host's
bare-decimal value, wrong on pristine at size 64 too, o33), not acting and right 7, not acting
and wrong 28 (22 abstentions above with golden's reduced value; c02 golden keeps the call;
a08 a13 o30 o33 o35 literal actuals of the host). Coverage of the cells where golden writes a
reduced system-call value: 48 of 70.

## § ovDefaultWideWidth586 — clause table (verified)

| clause | class | evidence |
|---|---|---|
| the default literal is wider than 64 bits | B | implementer v49/v29; held-out tests AO/a14 (`13` over `128'h0`: UINT:13 128), o27 (`65'sh1`), o28 (`65'bx1`), o17 o18 o34 o36 a09 |
| a decimal-based or expression default is not this path | B | tests AO/o29 `65'd1`, o37 `65'h1 + 1` (golden 64, unchanged) |
| a negative value abstains | A | tools AO/o30 (`-1` over `128'h0`: golden INT:-1 size 128), a13 (`-3` over `65'h0`: INT:-3 65), o35; `$signed(-5)` (a09) is the INT path and acts (golden INT:-5 128) |

The commit that placed the 64-bit bound (f6e3a8a71, the adjustSize port) cites no wider witness;
its tests (LargeConst, LargeHex, LargeHexString, ...) are rows of the gate, unchanged.

## § patMemberCastEvalTable586 — clause table (verified)

| clause | class | evidence (all tests/tools AE) |
|---|---|---|
| keyword table int/longint 64, integer 32, shortint 16, bit BIN 1, logic UINT 1 | B | implementer e25 e28 e31 e32 e33 e29; held-out x01 x08 x12 x34 x13 x36 |
| `byte'` `time'` abstain | B | tools x17 x18 (golden keeps the cast) |
| a typedef of a keyword type is not this arm | A | tools x19 `myint_t'(7)` (golden UINT:7 64), x20 `mybit_t'(1)` (BIN:1): gaps |
| a negative cast value abstains | A (measured) | tools x04 `int'(-1)` (golden `UINT:-1`), x11 `integer'(-1)` (UINT:4294967295), x33 `int'(4'sb1111)` (UINT:15), x09 x40, x25 `int'('1)` (UINT:1) |
| the operand has no x/z digit | B | tests x44 `int'(4'b1001)` (UINT:9) vs tools x05 `int'(4'b1x01)` (golden UINT:1) |
| the operand is at most 64 bits | B | tests x45 `int'(64'h1_0000_0005)` (UINT:5) vs tools x06 (`65'h…`: golden keeps the cast) |
| the operand's 64-bit arithmetic equals slang's | B | tests x43 `int'((1 << 4) >> 2)` vs tools x42 `int'((1 << 40) >> 20)`; tests y20 `sel_e'(1 << 20)` vs tools y02 `sel_e'(1 << 40)` |
| `logic'` of a negative expression abstains | B | tests x31 `logic'(4'sb1111)` (UINT:1) vs tools x15 `logic'(-1)` (golden keeps the cast) |
| enum: a sized literal operand is its own bits | B | tests y22 `sel_e'(4'b1110)` and y15 `sel_e'(4'sb1110)`: both UINT:14; a signed expression sign-extends: tests y18 `-4'sd2`, y04 `-2` |
| enum: a typedef of an enum typedef abstains in the definition listing only | B | tests y01 `sel_e'(2)` vs tools y21 `sel2_e'(2)` (golden: the cast operation in uhdmallPackages, UINT:2 64 in the elaborated listings, which the law writes) |
| placement: package localparam / parameter, explicit import, two importers, unused, nested pattern, array of structs | B | tests z01 z08 z09 z10; tools z04 z05 z11 (law site right, other sites differ) |
| placement: module localparam | B | tests z03 (golden keeps the cast; the law does not act) |
| placement: `$unit`, `default:` key, positional pattern | A | tools z02 z06 z07 (golden folds; not reached) |
| the module copy (elaborated module listing) | A | the STRICT_NE cells (x03 x07 x10 x27 x32 y04 y06 y15 y18 y19 y22 ...): golden writes the same ExprEval value there at the member's size; ours keeps the member-width value (ParamEmit's member fold): a gap, not a boundary |

Grid AE (78 cells). Definition listing: golden writes a constant in 67 cells; the verified law
reproduces it in 45 (2 more right on pristine); 20 abstentions above; 0 cells where the law acts
and golden writes another object. Every listing: acts and right 41 cells, acts and wrong 7
(x23 x30 y07 y16: the topPackages listing's size is another site's, the law's value is
golden's; y10 y21: the elaborated listings now golden's, the definition listing pristine;
z05: the array's elaborated listing keeps the operation, residue D of the implementer).

## Switch-off identity (298 runs: the implementer's 133 cases and the 165 held-out cells)

- `R11U586_OFF=1`: 298 identical to the pristine binary.
- `R11U586_OVSYSCALL_OFF=1 R11U586_OVDEFWIDE_OFF=1 R11U586_PATCASTEVAL_OFF=1`: 298 identical to pristine.
- `R11V586_OFF=1`: 298 identical to the implementer's binary.

## On/off scan (onoff.py of r11u586repro, law 3's switch added, on the final verified binary)

Probe set (with the implementer's cases; the held-out cells were placed after the scan started and
are covered by the identity runs above) and both suites in both modes,
fence-filtered: rows=44476 same=44402 DIFF=74 TIMEOUT=0 OFFDIFF=0. The DIFF rows: the 70 cases of
tests/probe/r11u586repro that the laws change, ParamDefaultRefsComplexOverride default and
testflags (R11U586_OVSYSCALL_OFF), struct_array_param_pattern default and testflags
(R11U586_PATCASTEVAL_OFF). No other probe case and no other suite row changes bytes; the
switched-off bytes equal the pristine bytes on every row.

## Full gate on the verified binary (tests/sweep.sh, all five stages)

    probe       regressions=0 conversions=0 changes=0 only-fresh=258
    surelog     regressions=0 conversions=2 changes=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Movers: CONVERSION ParamDefaultRefsComplexOverride default and testflags CMP_NOTEQUAL ->
CMP_EQUAL (the pass's target); fresh probe cases: r11u586repro 93, v11u586repro 97 (and the
68 cases of passes 584 on this base). The exit status was 1 for one reason only: `law index
STALE` (tests/LAWS.md, stale already at the base for pass 584's cases; the master regenerates
it at landing). Every other check of the gate passed.

## Pairs rerun at landing, and a held-out sample

The master reran eight pairs on golden with the landing build and its
output under `R11U586_OFF` (`diff` of the two sources: one line each):
AO c01/c02, b07/b02, o06/o05, a01/a02, o02/o01; AE x44/x05, y01/y21,
x45/x06. Golden reads as the clause tables say in all sixteen cells; in
the eight where the laws act every changed line moves to golden's, and in
the eight where they abstain the bytes are the switched-off ones. Three
of these pairs are abstentions rather than boundaries of golden, and are
to be read so: o06/o05 (`$clog2(0)` against `$clog2(-1)`), a01/a02
(`$bits(4'd3)` against `$bits(3)`) and o02/o01 (`1 << 20` against
`1 << 40`): golden reduces the call on both sides; the law stops where
slang's value of the argument is not golden's.

Held-out sample on where the construct stands and how it is written (30
cells, some kept under `cases/landing/`). Law 3: positional pattern, a
keyed member beside `default:`, `parameter` keyword, two casts in one
pattern, an enum cast of an enum name, a scoped read, a member read, a
pattern nobody reads, an array of structs, an unpacked struct, a module's
own localparam, a nested struct, a cast inside an expression, two
parameters. Laws 1 and 2: positional override, the second of two
parameters, both overridden, a parameter declared in the body, defparam,
an instance in a generate block, two instances, a typed parameter (`int`,
`logic [7:0]`), an argument that reads a localparam, a sized default, a
call inside an expression, a default wider than 64 bits with a literal
and with a call, a `signed` untyped parameter. Each cell judged by the
dump lines whose count changes between the switched-off and the landing
output: 20 cells change, every changed line toward golden's count, none
away (10 of them reach golden's whole line set); 10 cells do not change
(7 already golden's, 3 not reached: the positional pattern, the cast
inside an expression, defparam).
