# Pass 823 (implementer): folded constants nearest to golden

Base: the pushed head 7a7dd56119 (passes 803 to 817). Matrix slang v12.3,
Surelog and UHDM v2.3. Direction everywhere: `<` / LHS / golden = Surelog,
`>` / RHS = ours.

## Step 0: the 17 cases on the base binary

Each case run on the base binary in both modes (parse: `-sv` /
`--single-unit`; elaborated: `-elabuhdm` / `--elabuhdm`) against its golden;
every one reads CMP_FAIL in both modes. "Pin" says whether the slang v12.3 /
Surelog v2.3 move opened the case (`results/moved_by_slang-v12.3-surelog-v2.3.txt`);
every case but vm05 has read NOT_EQUAL since the baseline of 28bde8815c
(Surelog v1.88), and Surelog v1.96 writes the same golden as v2.3 on every one
checked (vs04, vx21, vd10, cb02, a26, and the grid cells U/u01, u04, u11).

| case | first difference (golden < ours >) | shape of the source there | pin | cause |
|---|---|---|---|---|
| r11u424repro/cases/CB/cb02 | class localparam Rhs operand `UINT:4` < `UINT:1` | `$bits(logic [3:0]) + 1` in a CLASS parameter | old | K |
| v11u424repro/cases/VQ/vq02 | class localparam `UINT:8` < `UINT:1` | `$bits(logic [7:0])` in a class parameter | old | K |
| r10earl_repro/o | elaborated param_assign `1'b1` size 1 BIN < `-1` size 32 INT | `parameter int I1 = 'b1` (module parameter port) | old | B |
| r10earl_repro/p | the same, `parameter int AI1 = 'b1` | same | old | B |
| v11u427repro/cases/VS/vs04 | `32'b0...01x10` size 4 < `4'b1x10` | untyped `parameter D = 4'sb1x10`, read in a cont_assign | old | X1 |
| v11u427repro/cases/VX/vx21 | instance param_assign `8'b0000001x` size 8 < `4'b1x` size 4 | `parameter [7:0] P` overridden with `4'b1x` | old | X2 |
| v11u427repro/cases/VD/vd10 | instance param_assign size 5 < 3 (decompile `5'b10101` equal) | untyped `P = 3'b101` overridden with `5'b10101` (§ ovUntypedTsDeclWidth427 writes the declaration's width) | old | X3 |
| r10vrgg9repro/cells/w_arm_cast | folded ternary arm `UINT:3` size 8 < `INT:3` size 64 | `(P) ? 8'(3) : 7` under an instance parameter, elaborated | old | T |
| r10vrgg9repro/cells/w_unpk_param | folded arm `UINT:5` size 32 with a span < `INT:5` size 64 no span; then a typespec order | `(P) ? A[1] : 7`, `localparam int A[2]` | old | T |
| v11u475repro/cases/VX/vx08 | cont_assign `BIN:` 96 digits, decompile without a size prefix, ct 3 < `UINT:0` ct 9 | `W ^ 96'h1`, a fold wider than 64 bits | old | W |
| v11u114repro/grid/set2/n06 | package param `INT:-18` ct 7 < `UINT:238` ct 9; a case_item parent | `logic [7:0] P = -{4'h1, 4'h2}` | old | N |
| r11v11u118repro/grid/v1/v27_vs_bit | parse view: the var_select's parent is the package parameter < the cont_assign; elab: folded constant with no span and no decompile < span 5:36 and `1'b1` | `cfgp::A2[1][cfgp::N-5]`, A2 `logic [3:0][7:0]` | old | V |
| v11u489repro/cases/VU/vu15 | elab localparam constant size 1 < 64 | `localparam B = !(4'd15 + 4'd1)` | old | L |
| v11u113repro/grid/brk2/a21_unit_var | `$unit` var range bound size 32 with a typespec < size 64 without | `parameter int unsigned P` at `$unit`, `logic [P:0] uv` at `$unit` | old (moved by Surelog v1.92) | U |
| r11u409repro/cases/EW/ew03 | `81'b0...0110000...` size 81 BIN < `196608` size 64 UINT | `parameter R = (B|C)`, B and C enum members `(1<<16)`, `(1<<17)`: the 81 is 64 + 17, the folded LEFT SHIFT's size | old | pass 819's ground: DROPPED |
| v11u487repro/cases/VM/vm05 | `21` < `5` | `defparam u.A = 20` on `parameter logic [3:0] A`, `localparam B = A + 1` | OPENED by Surelog v2.3 (v1.96 wrote 5) | Surelog bug: DROPPED |
| r11v140repro/sca/a26_range_in_bitsel | bit-select index `2` < `8` | `x[$bits(a[$bits(~a)-1:0])]`, a 8 bits | old (STRICT_EQUAL at pass 140) | Surelog bug: DROPPED |

Causes, by the number of cases: K (2), B (2), T (2), then X1, X2, X3, W, N,
V, L, U one each. Dropped: ew03 (the folded `<<` size is pass 819's law,
not in this base), vm05 and a26 (below, Surelog bugs decidable from the LRM).

Taken, in order: K (law 1) and B (law 2), each a general rule shown on a
grid of its own; T is the third candidate.

### Surelog bugs found (not targets)

- vm05: `module m #(parameter logic [3:0] A = 4) (output logic [7:0] o);
  localparam B = A + 1; assign o = B; endmodule` with `defparam u.A = 20`:
  Surelog v2.3 writes B = 21 (v1.96 wrote 5). IEEE 1800-2017 6.20.2 and
  23.10: a parameter with an explicit data type keeps that type for any
  override, so A is 4'd4 (20 truncated) and B = 5.
- a26: `assign o = x[$bits(a[$bits(~a)-1:0])];` with `logic [7:0] a`:
  golden folds the index to 2. IEEE 1800-2017 11.4.10 / 11.6.1 (the result
  of `~a` has a's 8 bits) and 20.6.2 (`$bits` returns the bits of its
  argument's type): `$bits(~a)` is 8, so the select is `a[7:0]` and the
  index 8; golden writes 8 for the same select written `a[$bits(a)-1:0]`,
  `a[7:0]` or `a[8-1:0]` (tools/probe/r11u823repro/cases/R r01, r02, r03,
  STRICT_EQUAL on the base).

Pass 819 (not in this base): ew03 only.  No case of the 17 is pass 818's or
820's ground.

## Law 1: § clsBitsKwPackedDims823 (switch R11U823_CLSBITSDIMS_OFF)

Site: src/TypeEmit.cpp, inside § classParamBitsKeywordFold424's keyword
fold of `$bits(<keyword type>)` in a CLASS parameter's initializer
(armed by UhdmExporter emitClassParameters).  Law 424 folds from the
keyword alone ("a range not counted", what Surelog wrote at pass 424);
Surelog v1.96 and v2.3 count the packed dimensions.  The rule: a bit /
logic / reg keyword written with packed dimensions and no signing keyword
folds to the whole type's width (slang's type of the written syntax, bound
in the class scope); everything else of law 424 (UINT, size 64, the span of
the `$bits` name) stays.  This law decides before law 424 under its own
switch; with the switch set the base's 1 comes back.

Grid (cases/C; parse and elaborated; golden UINT value in brackets):

| case | source | golden | base | law |
|---|---|---|---|---|
| c01 | `$bits(logic)` | 1 | EQUAL | EQUAL (same bytes) |
| c02 | `$bits(logic [3:0])` | 4 | 1 | EQUAL |
| c03 | `$bits(bit [7:0])` | 8 | 1 | EQUAL |
| c04 | `$bits(logic [1:0][3:0])` | 8 | 1 | EQUAL |
| c05 | `$bits(logic signed [7:0])` | 1 | EQUAL | EQUAL (same bytes) |
| c06 | `$bits(reg [2:0])` | 3 | 1 | EQUAL |
| c07 | bound reads a class localparam `W` | 4, Surelog ERR:UH0700 | 1 | abstains (base bytes) |
| c08 | `$bits(logic [0:5])` | 6 | 1 | EQUAL |
| c09 | `parameter int D = $bits(bit [15:0]) / 2` | 16 | 1 | EQUAL |
| c10 | bound reads a class parameter port | 3, Surelog ERR:UH0700 | 1 | abstains (base bytes) |
| c11 | bound reads a package parameter `p::W` | 4 | 1 | EQUAL |
| c12 | class declared inside a module | 4 | 1 | EQUAL |
| c13 | `$bits(logic signed [3:0])` | 1 | EQUAL | EQUAL (same bytes) |
| c14 | `$bits(logic unsigned [3:0])` | 1 | EQUAL | EQUAL (same bytes) |
| c15 | `$bits(bit signed [3:0])` | 1 | EQUAL | EQUAL (same bytes) |
| c16 | `$bits(logic [3:0]) + $bits(byte)` | 4, 8 | 1, 8 | EQUAL |
| c17 | `$bits(logic [3:0])` in a class FUNCTION (not a parameter) | 4 | EQUAL | EQUAL (same bytes) |
| c18 | class parameter PORT `#(parameter int P = $bits(logic [5:0]))` | 6 | 1 | EQUAL |

Coverage: of the 12 cells where golden counts the dimensions (c02-c04,
c06, c08, c09, c11, c12, c16, c18 and the targets cb02, vq02), the law
gives golden in 12.  Clauses (CLAUSES): dimensions counted c01/c02; no
signing keyword c02/c13 and c02/c14; abstention on a bound naming a class
member c07, c10 (Surelog rejects the bound; golden is no evidence there).

## Law 2: § unszBinOneElabRespell823 (switch R11U823_UNSZBINONE_OFF)

Site: src/ParamEmit.cpp, the elaborated respell of a typed parameter whose
default is an UNSIZED based literal (§ unsizedBasedTypedParamElab, after
§ defFlipUnszBasedRaw459).  That site measured, with an older Surelog,
"plain signed `int` = `'b1` is the ONE exception (INT:-1 at size 32)" and
respelled every single-digit binary literal `1'b<d>` size 1.  Surelog v2.3
(CompileHelper::adjustSize, CompileHelper.cpp:4649-4665, 4724-4774) reads
the literal's signedness from the literal and maps a value-1 unsized
binary constant (VpiSize -1) to the all-ones mask; the `'b0` / `'b1`
token (Surelog's Tickb0 / Tickb1 rule) has size 1 and keeps `1'b<d>`.  So:

- the bare token `'b0` / `'b1` (no `s`): `1'b<d>` size 1 at every target,
  plain signed `int` included;
- any other unsized binary literal whose value is 1 (`'b01`, `'b0001`,
  `'sb1`, `'sb01`): `UINT:<2^w-1>`, decompile the same digits, size w;
- `'sb0`: the width respell `w'b0` size w.

The `s` is read off the written literal (the constant's decompile has lost
it at this point); a parenthesized default is read through its
parentheses (u40).  Abstains on a target wider than 32 bits.

Grid (cases/U; golden elaborated param_assign; every cell both modes):

| case | source | golden | base | law |
|---|---|---|---|---|
| u01 | `int P = 'b1` | `1'b1` size 1 | INT:-1 size 32 | EQUAL |
| u02 | `int P = 'b11` | `32'b11` | EQUAL | EQUAL (same bytes) |
| u03 | `int P = 'b10` | `32'b10` | EQUAL | EQUAL (same bytes) |
| u04 | `int P = 'b01` | 4294967295 size 32 | `32'b01` | EQUAL |
| u05, u06 | `int P = 'h1`, `'hf` | `32'h1`, `32'hf` | EQUAL | EQUAL (same bytes) |
| u09 | `integer P = 'b1` | `1'b1` | EQUAL | EQUAL (same bytes) |
| u10 | `int P = 1'b1` (sized) | | EQUAL | EQUAL (same bytes) |
| u11 | `int P = 'sb1` | 4294967295 | INT:-1 | EQUAL |
| u12 | `int unsigned P = 'b1` | `1'b1` | EQUAL | EQUAL (same bytes) |
| u14 | `int P = 'b0` | `1'b0` | EQUAL | EQUAL (same bytes) |
| u15 | body `parameter int P = 'b1` | `1'b1` | INT:-1 | EQUAL |
| u16 | u01 read in `assign o = P` | | other diffs | residue (a typespec's sign at the read) |
| u17 | `logic [7:0] P = 'b01` | 255 size 8 | `8'b01` | EQUAL |
| u18 | `int P = 'b001` | 4294967295 | `32'b001` | EQUAL |
| u19 | `int P = 'sb0` | `32'b0` size 32 | `1'b0` | EQUAL |
| u20 | `byte P = 'sb1` | 255 size 8, the literal's int_typespec unsigned | `1'b1`, signed | value right, residue: the typespec's sign |
| u21 | `int P = 'B1` | `1'b1` | INT:-1 | EQUAL |
| u22 | `localparam int Q = p::P`, `p::P = 'b1` | module copy `32'b1` size 32 | INT:-1 | moves to `1'b1`, residue (another site) |
| u23 | `'b1` default, one instance overridden with 2 | `1'b1` | INT:-1 | EQUAL |
| u24 | generate-for localparam `int P = 'b1` | `1'b1` x3 | `'b1` raw | residue (another site; unchanged) |
| u25 | `shortint P = 'sb1` | 65535 size 16 | `1'b1` | value right, residue as u20 |
| u26 | `bit [7:0] P = 'b01` | 255 | `8'b01` | EQUAL |
| u27 | `integer P = 'b01` | 4294967295 | `32'b01` | EQUAL |
| u28 | `longint P = 'sb1` | 4294967295 at size 64 | `1'b1` | abstains (base bytes) |
| u29 | `int unsigned P = 'sb1` | 4294967295 | `1'b1` | EQUAL |
| u30 | `logic [3:0] P = 'sb01` | 15 size 4 | | EQUAL |
| u31 | `int P = 'b0001` | 4294967295 | `32'b0001` | EQUAL |
| u32 | `logic [99:0] P = 'b01` | 100 ones, BIN | | abstains (base bytes) |
| u33 | `int P = 'b0x1` | `32'b0x1` | EQUAL | EQUAL (same bytes) |
| u34 | `localparam int P = 'b01` read in a cont_assign | param 4294967295, read 4294967295 | | param right; read site residue (ours UINT:1) |
| u35 | `int P = 'b10` | `32'b10` | EQUAL | EQUAL (same bytes) |
| u36, u37, u39 | override ACTUAL `'b1`, `'b01`, `'sb1` | `1'b1`, 4294967295, 4294967295 | raw / 1 | abstain (another site; base bytes) |
| u38 | default `'sb1` overridden with `'b1` | `1'b1` | raw | abstain (base bytes) |
| u40 | `int P = ('sb1)` | 4294967295 | INT:-1 | EQUAL |

Coverage: of the 25 cells where golden writes the new respell at this
site's parameter (u01, u04, u11, u15, u17-u21, u23, u25-u27, u29-u31, u40
and the targets o, p; u20/u25 counted for the value), the law gives golden's
value in all; the residues are other sites (u16, u22, u24, u34, u36-u39)
or the abstention above 32 bits (u28, u32).

## Measurements (final binary scratch final.bin)

- Both views on every cell of both grids, the 17 targets and the R cells:
  exit status 0 for our binary, uhdm-dump and both comparators; Surelog's
  log free of `ERR:` and `SNT:` on every cell but c07 and c10 (named
  above, not evidence).
- Object keys (idlist23, type / name / parent type, both views): 0 cells
  with a key above both golden's and the base's count.
- `R11U823_OFF=1`: the base's bytes on all 75 own cells and targets, both
  views.  With `R11U823_CLSBITSDIMS_OFF=1` alone the cells that still differ
  from the base are exactly law 2's (U cells, the earl targets); with
  `R11U823_UNSZBINONE_OFF=1` alone exactly law 1's (C cells, cb02, vq02).
- Neighbours, byte for byte against the base, both views: every probe case
  with an unsized binary literal or a `$bits(<bit/logic/reg>` call, and the
  whole probe directories of the laws at both sites (r10earl*, r11u459,
  v11u459, r11u424, v11u424, r11u410, v11u410, r11u742): 963 cases, 1926
  databases; the only movers are the four targets.
- Targets converted: r11u424repro/cases/CB/cb02, v11u424repro/cases/VQ/vq02,
  r10earl_repro/o, r10earl_repro/p (STRICT_EQUAL both views).

## Residues (causes left, one minimal source each)

- T (w_arm_cast, w_unpk_param): a ternary under an instance parameter folds
  to its taken arm in the elaborated cont_assign; golden types the fold by
  the ARM: `(P) ? 8'(3) : 7` with P=1 is UINT:3 size 8 with no span and no
  decompile, `(P) ? A[1] : 7` with `localparam int A[2] = '{3, 5}` is the
  pattern element's own UINT:5 size 32 (span 2:30); ours INT size 64.  The
  cases themselves are the minimal sources (r10vrgg9repro/cells).
- X1 (vs04): untyped `parameter D = 4'sb1x10; assign o = D;` golden
  `32'b0...01x10` at size 4, ours `4'b1x10`.
- X2 (vx21): `parameter [7:0] P = 0` overridden with `4'b1x`: golden
  `8'b0000001x` size 8 (the x/z widening of § xzLitWidens503 at the
  override site, whose producer srlgLitEnc refuses x digits), ours `4'b1x`.
- X3 (vd10): untyped `P = 3'b101` overridden with `5'b10101`: golden size 5
  (the actual's own width; § ovUntypedTsDeclWidth427 writes 3).
- W (vx08): `parameter logic [95:0] W = ...; assign y = W ^ 96'h1;` golden
  a 96-digit BIN without size prefix; ours UINT:0.
- N (n06): `parameter logic [7:0] P = -{4'h1, 4'h2};` golden INT:-18 ct 7,
  ours UINT:238.
- V (v27_vs_bit): `assign o = cfgp::A2[1][cfgp::N-5];` A2 `logic
  [3:0][7:0]`: golden's elaborated fold has no span and no decompile.
- L (vu15): `localparam B = !(4'd15 + 4'd1);` golden size 1, ours 64.
- U (a21_unit_var): `parameter int unsigned P = 5; logic [P:0] uv;` at
  `$unit`: golden bound size 32 with P's int_typespec.

## Predicted gate movers (written before the gate)

- probe: CONVERSION r11u424repro/cases/CB/cb02, v11u424repro/cases/VQ/vq02,
  r10earl_repro/o, r10earl_repro/p; 41 new rows under
  tests/probe/r11u823repro (all EQUAL); no REGRESSION.
- surelog, uhdm2rtlil, svtests: no mover (no class parameter with
  `$bits(<bit/logic/reg> [..])` and no typed parameter with an unsized
  value-1 binary default in either suite or in sv-tests; the one `'b1`
  default found is a class variable, `riscv_asm_program_gen.sv:703`, not
  this site).
- regressions=0 on every stage.

No independent verifier has run on this pass yet (the campaign's verifier
follows).
