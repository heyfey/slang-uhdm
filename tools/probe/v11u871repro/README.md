# Pass 871, verifier (v11u871repro)

Base: the pushed head 3292cd2594 (every pass up to 872) with the implementer's
patch moved onto it by the master (`git apply -3`, no marker). Direction
everywhere: LHS, `-`, golden = Surelog v2.3; RHS, `+` = ours. Base binary:
the build of exactly the base's sources. Cells are judged per constant
(value, size, decompile, const type at the same object) and by the object-key
listing (idlist23: a key whose count in the patched database exceeds both
golden's and the base's), both views, exit status of our binary, uhdm-dump,
uhdm-cmp and the strict comparator checked on every cell.

## Verdict per law

| law | site | verdict | the rule written twice? |
|---|---|---|---|
| § unbasedDecElabDigits871 | ParamEmit, the pass-52 elaborated block | ACCEPT | no: one site; the same digits rule holds at a variable initializer and a port default (golden `7` for `007`, ours `007`: other sites, residue D d02) |
| § untypedRefTakesSourceSize871 | ParamEmit, pass 9's substitution copy | ACCEPT | it and ARMCOPY state "the reader of a bare parameter reference carries the source's elaborated constant" for two reader forms; golden separates them on a package source (P p05: `E1 = q::W` is 32, `F1 = Z ? q::W : 3` is 64), so they stay two sites |
| § condArmRefCopiesConst871 | ParamEmit, `tbLeaf9` (elabTernaryBranchFold) | ACCEPT-WITH-FIX | see above; fixed by § armCopyPkgLeafAbstains871v (a BREAK: package leaf) and § armCopyFormBounds871v (values neither golden nor the base writes: typed readers, signed leaves, unsized leaves) |
| § boundFoldAsksCaFold871 | TypeEmit, boundReduceEnc33 | ACCEPT-WITH-FIX | a different rule (the reduce encoder's sizing of a bound), not a copy; its second text of "set by a defparam" is now `hopSetByDefparam755v` (one function); fixed by § boundOneDigitBinNoSize871v (`'b0`/`'b1` operand: no size) |

## Step 1: the merge (implementer's 102 cells on rebased.bin)

The implementer's 51 cases in both views (the 29 under tests/probe and the
22 under tools/probe, K x22_ovdep included): rebased.bin (the master's build
of the moved patch) and the implementer's final.bin give BYTE-IDENTICAL
databases in all 102 cells. Nothing to repair from the merge with passes 867,
869, 870 and 872. Against the base: 48 wrong to right, 22 right both, 32
wrong both, 0 right to wrong (the implementer's 46/24/32 counted vd17 and
not x22).

## Item (a): one rule or several

Held-out grid (tools/probe/v11u871repro/cases A, T, P, O, R, D and the
equal cases under tests/probe/v11u871repro): 44 cases, 88 cells. The table,
golden / base / patched (the verified binary), a constant by its value, size,
decompile:

| reader's initializer (untyped reader) | source | golden | base | patched |
|---|---|---|---|---|
| `B = A`, `(A)`, localparam, two hops `C = B` | `A = W + 1` (64) | UINT:9 64 | 32 | 64 (REFSIZE) |
| `A + 0`, `A + 1`, `A[3:0]` | | the fold, equal on all three | | |
| `{A}` | `W + 1` | BIN of 64 digits, 64 | BIN of 32, 32 | 32 (not reached: same rule, residue) |
| `int'(A)` | | a folded constant UINT:9 64 | absent | absent (another cause) |
| `f(A)` | | UINT:9 32 | INT:9 32 | INT (another cause) |
| `Z ? A : 3`, `!Z ? 3 : A`, `(Z ? A : 3)`, `Z ? (A) : 3`, nested, `Z ? B01 : 3` | `8'h17` | HEX:17 8 `8'h17` | UINT:23 64 | golden (ARMCOPY) |
| the same | `5`, `-3`, `4'sd5`, `"ab"`, localparam `4'hA`, localparam `12` | the source's constant | 64 / UINT | golden (ARMCOPY) |
| the same | enum constant `E1` of a 3-bit enum | INT:5 3 | INT:5 64 | 64 (not reached: an enum leaf, residue) |
| the same | real `1.5` | REAL | | not reached (residue) |
| the same | `'h17` (unsized based) | HEX:17 -1 | UINT:23 64 | base (abstains: § armCopyFormBounds871v; the copy wrote 32) |
| the same | `logic signed [7:0] X = 8'd3` | INT:3 **32** | UINT:3 64 | golden (§ armCopyFormBounds871v; the copy wrote 8) |
| the same | `logic [7:0] X = 8'd3` | INT:3 8 | UINT:3 64 | golden |
| the same | package `q::W = 8` | UINT:8 **64** | 64 | golden (§ armCopyPkgLeafAbstains871v; the copy wrote 32) |
| the same | package `q::X = 8'h17` | HEX:17 8 | UINT:23 64 | golden (copied) |
| `E1 = q::W` (bare) | package `q::W = 8` | UINT:8 **32** | 32 | 32 |

| reader's declaration (`Z ? X : 7`) | X | golden | base | patched |
|---|---|---|---|---|
| untyped, localparam, `[7:0]` | `8'hA7` | HEX:A7 8 | UINT:167 64 | golden |
| `[15:0]` | `8'hA7` | HEX:A7 16 `16'hA7` | UINT:167 64 | base (abstains; the copy wrote 8 `8'hA7`) |
| `[7:0]` | `4'b1010` | BIN:1010 4 | UINT:10 64 | golden (a narrower binary keeps its width) |
| `[7:0]` | `4'hA` | HEX:A 8 `8'hA` | UINT:10 64 | base (abstains; the copy wrote 4) |
| `[7:0]` | `integer N = -5` | INT:-5 8 | UINT:4294967291 64 | base (abstains; the copy wrote 32) |
| `int`, `integer`, `logic [3:0]`, typedef `logic [5:0]` | `8'hA7` | HEX:A7 at 32/32/4/6, decompile re-rendered `32'hA7` .. | another site already sizes them (decompile `8'hA7`) | base (unchanged) |

Golden's answer is ONE rule: **the reader's constant is the source's VALUE
constant, then adjustSize at the reader's typespec** (CompileHelper.cpp
adjustSize: a UINT/INT takes the typespec width; a HEX is resized and its
decompile re-rendered; a binary narrower than the typespec keeps its width;
an untyped reader has no typespec, so no resize). What separates the sites
is where the source's VALUE constant is not the constant this listing stored
for the source:

- an explicitly SIGNED source (golden's value is an INT of 32 whatever the
  declared width: T t06, t08, s1 against s2);
- an OVERRIDDEN or DEFPARAM'd source: golden's value is the override
  ACTUAL's own constant, not the source's listed one (below);
- a PACKAGE source read through a conditional (golden 64, the package's
  listing; ours 32 in both maps at that time), while a bare package read is
  32 in golden (P p05 E1 / F1: the two sites differ on golden itself);
- an unsized based source (golden -1; the constant stored for the source is
  still 32 when the reader is written).

The three laws are therefore not one function: REFSIZE and ARMCOPY are the
same rule at two reader forms whose golden answers differ for a package
source; BOUNDCAFOLD is the reduce encoder's sizing of an operation (`'d4 +
'b110`: INT -1), not a copy. Earlier laws that state pieces of it: pass 9's
substitution (the form of a bare reference: the source's constant), § caFoldEnc27
(the encoder BOUNDCAFOLD now asks), pass 33's bound walk (stored widths of
overridden leaves), pass 755's hop (a defparam'd hop keeps its own road).

### Overridden and defparam'd sources: what golden writes

| cell | source and override | golden at the reader | source's listed constant (golden) | base / patched |
|---|---|---|---|---|
| K x20 w | `W = 5`, `#(.W(9))`, `A1 = Z ? W : 7` | UINT:9 **64** | UINT:9 32 | 64 / 64 (abstains) |
| K x15 u | `A = 3`, `#(.A(8'h12))`, `B1 = A` | HEX:12 8 | HEX:12 8 | equal |
| O o01 b | `#(.W(4'd9))`, `C = Z ? W : 7` | INT:9 **4** | 32 | 64 / 64 |
| O o01 d | `#(.X(6'h3))`, `E = Z ? X : 7` | HEX:3 **6** | | 64 / 64 |
| O o01 e | `#(.W('h3))`, `B = W`, `C = Z ? W : 7` | HEX:3 **-1** | | INT 32, UINT 64 |
| K x21 u, vd17 | `defparam u.A = 6`, `B = (A > 5) ? A : 3`, `C = A` | UINT:6 **64** | UINT:6 32 | 64 / 64 |
| K x21 v | `defparam v.A = 6'd7` | UINT:7 **6** | UINT:7 32 | 64 / 64 (B), 6 (C) |
| O o02 b, d | `defparam b.W = 4'd9`, `d.X = 6'h3` | UINT:9 4, UINT:3 6 | | 64 |
| R x07, O o02 a | `defparam a.W = 9`, `[W + 'd2 : 0]` | INT:11 64 | | UINT 64 |

So golden does NOT write the source's FINAL constant at an overridden or
defparam'd source: it writes the override actual's own constant (`9` 64,
`4'd9` 4, `6'h3` 6, `'h3` -1). Resolving the reader after the source is final
would write 32 at x20 w and x21 u where golden is 64: the abstentions are a
boundary of golden (x20 u.A1 32 = W's against w.A1 64 ≠ W's 32), not an order
problem. The base's 64 (redW9's literal chain) is right for an unsized
decimal actual and wrong for a sized one: that is the FIRST RESIDUE ("the
reader of an overridden source takes the actual's constant", O o01 b d e, O
o02 b d, K x21 v.B), for a next pass.

"Is this parameter set by a defparam": the inline walk in TypeEmit.cpp was
the same text as `hopSetByDefparam755v`; it now calls that function (made
non-static, declared in TypeEmit.cpp); bytes unchanged (switch-off identity
below).

Generate block and package readers (K x16, P p01, p02): golden is the same
rule there (`localparam C = Z ? X : 3` in a generate-for: HEX:17 8; in a
package `C = Z ? W : 3`: 32); ours is not reached (UINT:23 32; 64): residue,
another listing.

### § unbasedDecElabDigits871 against its residues

Sites that write the elaborated constant of an unbased decimal (grid D d01,
d02, d03): the pass-52 elaborated param block (this law; every declared
kind, a defparam'd and a default instance: d03 EQUAL); the `int` arm before
it; a based decimal `32'd007` (another site, residue); a real parameter
`real P = 007` (golden `7`, ours `007`, residue); a variable initializer
`logic [7:0] v2 = 007`, `integer x = 007` and a port default (golden `7`,
ours `007`: not parameters, other sites, residue). `0_0`, `00_7`, `0_10`
convert; `1_000`, `12345678901`, `-007`, an override `#(.Q(00))`, `#(007)`, a
read `P + R`, a range `[R : P]`, a generate condition and a loop bound are
equal on all three. An enum member `M0 = 007` is equal on all three. The rule
holds at one function for parameters; the variable / port sites are a
different emitter path.

## Item (b): the value

A copy "whole" copies value and kind; where the reader's width or signing
differs from the leaf's the copy wrote a size or decompile neither golden nor
the base had (T t01 B16, t02 B8, t05 C8, t07 B1 D1, t04 Bu, t06 A1 A3 A5, t08;
A a03, T t05 Cu): fixed by § armCopyFormBounds871v (below). After it: 0 cells
with a value, size or decompile golden and the base both lack, except T t06
A4 (`logic [7:0] X4 = -8'sd3`: our X4 itself is UINT:253 where golden is
INT:-3; the reader now carries golden's size 8 and the base's value: no new
field). No golden value against IEEE 1800-2017 found in this ground: the
`[3:0]` reader of `8'hA7` keeping HEX:A7 at size 4 (golden) is adjustSize's
decompile, not a value we copy (residue, the base's bytes).

## My fixes

1. § armCopyPkgLeafAbstains871v (`R11V871_PKGLEAF_OFF`, fixOn): a BREAK. A
   taken arm that is a package parameter with an unbased integer constant
   (`Z ? q::W : 3`): golden 64, base 64, ARMCOPY 32 (P p02 F, p05 F1 F3, p07
   F1 F3: base right, patched wrong). Both elabParamPa (the importing
   instance's copy) and pkgHolderPa715v hold 32 at that time (traced), so the
   law abstains for such a leaf. Pairs: P k1_pkgleaf / P k2_modleaf (package
   against module leaf); P k3_pkghex / k1 (a sized package leaf is copied:
   golden HEX:17 8).
2. § armCopyFormBounds871v (`R11V871_ARMFORM_OFF`, fixOn): (i) an explicitly
   signed leaf gives an untyped reader size 32 (pair T s1_signed / s2_unsigned;
   t08 for the widths); (ii) a typed or ranged reader whose width differs
   from the copied size abstains, except a binary narrower than the reader
   (pairs T w2_typed8 / w1_typed16, w3_bin8 / w4_hex4); (iii) a leaf whose
   constant is an unsized based literal abstains (pair A u1_unsized / u2_sized).
3. § boundOneDigitBinNoSize871v (`R11V871_BDIGIT_OFF`, fixOn): an operand
   `'b0` / `'b1` leaves the folded bound with no size where caFoldEnc27 says
   -1 (pair R b1_onebin / b2_twobin; R r04 for `'b01`, `'b10`, `'sb1`, `'o1`,
   `'h1`, `4'd4 + 'b1`). The implementer's residue R y01 (`'b1 + 'b1 + 'd8`)
   is now EQUAL in both views.
4. The defparam test of BOUNDCAFOLD calls `hopSetByDefparam755v` (no
   behaviour change).

What I changed in the pass's functions, names or switches: the implementer's
four laws, names and switches are kept as they are. ARMCOPY's body now reads
its leaf through the two fixes above (same switch on top); BOUNDCAFOLD's
defparam text is replaced by the call; `hopSetByDefparam755v` lost its
`static`.

## Grids

| grid | cells | base wrong, patched right | right both | right to wrong | wrong both |
|---|---|---|---|---|---|
| implementer's 51 cases | 102 | 50 (48 + y01 x2) | 22 | 0 | 30 |
| held-out 44 cases | 88 | 24 | 0 | 0 | 64 |

Per constant on the held-out grid, base against the verified binary: 272
constants moved to golden, 0 away, 6 sideways (4 the generate-instance key
artefact of P p04 whose multiset is golden's, 2 T t06 A4 above). Rebased
against verified: 46 more to golden, 0 away. Object keys above golden's and
the base's count: 0 cells (190 cells: both grids, both views). Exit status
0 everywhere (our binary, uhdm-dump, uhdm-cmp, strictcmp); no Surelog run
over 60 s or 2 GB, no SURELOG_FAIL cell.

Axes the held-out grid varies: reader initializer (bare, parenthesized,
localparam, two hops, `+ 0`, `+ 1`, concatenation, cast, select, function
call, conditional on either side, parenthesized arm, nested), reader
declaration (untyped, `[7:0]`, `[15:0]`, `[3:0]`, `int`, `integer`, `logic
[7:0]`, `logic signed`, `signed`, typedef, localparam), source form (sized
hex/binary, unsized based, decimal, negative, signed sized, fold, string,
real, enum constant, localparam, package parameter, imported), place
(module, generate-for x3, generate-if, a module instanced in a generate
block, package, class, interface), overrides (instance sized/unsized,
defparam sized/unsized, a chain through an overridden source), bounds
(`-`, `*`, `<<`, parenthesized, signed operand, localparam/enum/genvar/
package leaf, `$clog2`, unary minus, both bounds, every declaration site).
Every cell has one file and one top; a cell with two tops is not in the grid.

## Switch-off identity

`R11U871_OFF=1`: the verified binary gives the base's bytes in 190 of 190
cells. `R11V871_OFF=1`: the implementer's (rebased.bin) bytes in 190 of
190. All seven switches set: the base's bytes in 188 of 188 (before k3).
Each fix alone: R11V871_PKGLEAF_OFF moves P k1, p02, p05, p07 only;
R11V871_ARMFORM_OFF moves A a03, u1, T s1, t01, t02, t04, t05, t06, t07,
t08, w1, w4 only; R11V871_BDIGIT_OFF moves R b1, r01, r03, r04 only.

## Item (e): neighbours

Every case of tests/probe and tools/probe of passes 9, 27, 33, 52, 79, 487,
755, 837, 859, 863, 865, 867 and 868, implementer's and verifier's (2179
cases), both views, base against verified, byte for byte: one case moves,
tools/probe/v11u863repro/cases/E/e15_u_chain_fill (`parameter A = '1;
parameter P = A;`): P's constant BIN:1 size 32 on the base, -1 now, golden
-1 (REFSIZE; toward golden). Every cell of passes 487 and 755 (vd17
included) is byte-identical. Exit status equal in every run (four cells of
pass 868 exit 4 on both binaries).

## Item (c): the rows

The ten nearest open rows of the brief that did not convert (first
difference, base and verified alike):

| row | golden | ours | what decides it |
|---|---|---|---|
| UtdSV std-3.11.1-parameters.v | `parameter newconst` declared twice: UINT:4 `4` at 12:22 | HEX:4 3 `3'h4` | a duplicate declaration (illegal, IEEE 1800-2017 6.20.1; slang keeps the first) |
| Verilator t_param_long.v | 104:28 `256'h0`, overridden: HEX `256'h000012300...cdef` 256 | UINT:0 256 with a decimal decompile | the form of an override value over 64 bits (ParamEmit's override encoding) |
| Verilator t_select_param.v | 7:34 `[BMSB:BLSB] B = A[23:20]`: `1'b0011` size 1 | `4'b0011` 4 | a sized literal wider than the range keeps its digits at the range size (internal record) |
| Verilator t_math_pow.v | a case_item `32'd04:` with its body | missing (ours null) | the case statement's emitter, not a constant |
| Verilator t_math_signed2.v | logic_typespec 16:3 `reg signed[7:0] x[31:0]`: the range | the same constants, another object | the typespec of an unpacked signed array (TypeEmit) |
| Verilator t_param.v | 39:15 `PAR1MINUS1 = PAR1DUP-2-1` (use before declaration, PAR1 overridden): UINT:3 32 | INT:2 64 | the value of a localparam that reads one declared after it (slang's value) |
| Verilator t_param_no_parentheses.v | 42:28 the same: INT:-1 64 | INT:2 64 | the same (use before declaration) |
| Verilator t_param_wide_io.v | 13:9 `[P&7 - 1:0]`, P 97 bits: BIN of 97 digits | UINT:6 64 | the bound encoding of an operation over a parameter wider than 64 bits (boundReduceEnc33 declines; another arm) |
| Verilator t_static_elab.v | 34:44 `five_style_t THE_HIGH_FIVE = gimme_high_five()`: INT:-559038736 | UINT:0 (decompile right) | a function call's folded value into a typed parameter (the call fold) |
| Verilator t_var_ref.v | port `ref int vr`: the port's low conn and typespec | another typespec object | the port of a `ref` argument (ModuleEmit), not a constant |

Nested uhdm2rtlil: slang_issues/issue_2029: `assign z2 = (x == 5) ? 0 : 2;`
golden folds the conditional to the taken arm's UINT:0 at the target's size 1,
ours keeps the operation. yosys_issues/issue_50: `nbit_read_addr =
n_mem_elements == 1 ? 1 : log2(n_mem_elements)` golden folds it to UINT:9 32
(the user function evaluated), ours keeps the operation.

## Residues (ranked by what a next pass could take)

1. The reader of an OVERRIDDEN or defparam'd source takes the override
   actual's own constant (O o01, o02, K x21 v): base 64.
2. A typed reader of a copied leaf whose width differs (adjustSize: T t07,
   t01, w1, w4) and the REFSIZE typed readers (K x04, x09, x10).
3. A signed explicitly-typed source at a bare reader (T t06 B1 B3 B5: golden
   32, ours 8): the same rule as fix 2(i) at the REFSIZE site.
4. An enum constant source (A a06: golden its 3 bits), a concatenation of a
   source (`{A}`), readers in a generate block or a package.
5. An unsized based source at either site (A a03, u1, K x09; golden -1).
6. A sized package leaf at a bare reader, a real source.

## Surelog bugs

None confirmed. Golden quirks recorded (not copied where wrong): `'b0` / `'b1`
as an operand of a folded bound give a constant without size (`'b01` gives -1);
a `[3:0]` reader of `8'hA7` keeps HEX:A7 at size 4 with decompile `4'hA7`
(IEEE 1800-2017 11.8.3 would truncate the value to 4'h7; ours keeps the base's
bytes there, residue).

## Prediction for the gate (written before it)

Binary: verified.bin; stages probe, surelog, uhdm2rtlil, svtests.
- probe: 40 fresh cases EQUAL (the implementer's 29 and my 11); no
  conversion and no regression of an older case (the neighbour run moves only
  a tools/probe case).
- surelog: the implementer's 7 conversion lines: Icarus constadd.v and
  pr860.v, Unisim PHY_CONTROL.v in both modes, Verilator t_mod_recurse.v
  default. regressions=0.
- uhdm2rtlil: none. svtests: none.
- evidence census: the 4 known deaths, 0 new.

## Gate

One gate on the verified binary, stages probe, surelog, uhdm2rtlil,
svtests:
- probe: `regressions=0 conversions=0 changes=0 only-fresh=40
  only-committed=0`; the 40 fresh cases EQUAL (29 of the implementer, 11 of
  mine), as predicted.
- evidence: `runs=145932 deaths=4 exit5=4 exit4=268`, all four KNOWN
  (results/known_deaths.txt), 0 new; signal=0 timeout=0.
- surelog: `regressions=1 conversions=7`. The seven conversions are the
  implementer's seven lines, as predicted. The one regression is
  `Earlgrey_f49474bc default CMP_NOTEQUAL -> SLANG_CRASH signal 9`: the
  machine's memory (7 GB row, four sweeps queued on the machine), not a
  death of the binary (the evidence census has no signal); its testflags
  line ran and reads CMP_NOTEQUAL as in the baseline. The surelog stage was
  run again on the same binary: `regressions=0 conversions=7 changes=0`,
  the same seven lines, exit status 0; Earlgrey_f49474bc reads CMP_NOTEQUAL
  in both modes and its default database is byte-identical to the control's.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1961).
- exit status 1 (the Earlgrey line only).

## Content scan

Gate against control/base872, 2 jobs: 50 rows moved. 40 ONLY_SWEEP (the
40 fresh probe cases of the pass), 76354 STRICT_EQUAL, 2 RAW_STRICT_EQUAL
(tnoc, a probe case of pass 123), 10 NOT_EQUAL:
- the 7 conversion lines (constadd, pr860, PHY_CONTROL in both modes,
  t_mod_recurse default);
- Unisim FIFO36E1.v in both modes: two param_assigns at 273:16 and 274:16
  (`init_sdp`, `init_a`): UINT:0 size 64 decompile `0` on the base,
  HEX:0 size 72 `72'h0` now, golden HEX:0 72 `72'h0` (ARMCOPY; toward
  golden, the row has other differences);
- Ariane2024 default: 24 vpiSize lines of the param_assign at 42:12
  (`USER_WIDTH_ALIGNED`): 32 on the base, 64 now, golden 64 (toward golden).

## Landing check (master, land-change 1a)

The verified patch moved onto the head that holds passes 873, 874 and
875 (the verifier's base was three landings older); the base binary is
that head's, both views, the collection on. The patch applied with no
conflict and the two sources hold exactly the verifier's delta.

Held-out cells of the master (`landing/z01` to `z04`): unbased decimal
defaults with leading zeros at five declared kinds (z01); untyped
parameters that are another parameter, with a sized hex, a sized
decimal, a decimal and an unsized based source, and a second hop (z02);
a conditional whose taken arm is a parameter, in two instances of which
one is overridden (z03); range bounds over parameters and unsized based
literals (z04). z01 and z03 are not equal on the base and STRICT_EQUAL
on the patched binary in both views. z04 is STRICT_EQUAL before and
after. z02 is not equal before and after with the same bytes: one field
is left, the size of the reader's constant at `parameter RD = D` with
`D = 'h1f`: golden writes -1 (the size of the unsized based literal),
ours 32, on both binaries. It is the chained-parameter residue of this
README and goes to the pass on that ground.

Deaths: the patched binary was run on every source of the pass's four
directories (99 sources) in both views: exit 0 on every one.

Held cells (the landing cells of the earlier passes, 320 a view): every
one writes the same bytes before and after in each view.
`v11u844repro/landing/z04` has no database on either binary, and
Surelog dies on two cells in the elaborated view (`v11u771repro/
landing/z02`, `v11u793repro/landing/z03`), as on the base.

Own cells (95 a view): the 40 gated cases are STRICT_EQUAL after in
both views (7 before). Of the 55 evidence cells 4 are STRICT_EQUAL
before and after, 4 go from not equal to STRICT_EQUAL, 47 stay not
equal. By object keys every cell view is at the base's distance (the
pass moves the size, the digits and the value form of a constant, which
are not part of a key); 834 cell views were compared in reached
objects, none further.

### The landing gate

The gate of this pass alone, on the landing binary, all five stages,
exit 0 (the full measurement: the verifier's own full gate lost the
Earlgrey row to the machine's memory and only its Surelog stage was
run again):

    probe       regressions=0 conversions=0 changes=0 only-fresh=40 only-committed=0
    evidence    runs=147210 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=7 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The seven conversions of the Surelog stage are the verifier's seven
lines and the 40 fresh probe cases (29 of the implementer, 11 of the
verifier) are all EQUAL. Content scan against the control sweep of the
head: the 50 moved databases are the 50 the verifier's scan names (the
40 fresh cases, the four converted tests, FIFO36E1 in both modes and
Ariane2024 in the default mode), and none else.
