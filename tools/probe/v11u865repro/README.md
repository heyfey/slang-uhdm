# Pass 865 (verifier): the constants an elaboration reduces, second part

Verdict: **ACCEPT-WITH-FIX** (every law of the implementer kept; eight fixes,
each switched; fixes 6 to 8 came from the content scan of the first gate,
see "The content scan"). Direction everywhere: LHS, `-`, golden = Surelog v2.3;
RHS, `+` = ours. Base: the pushed head 092da8b50b (passes up to 863 as
verified); the implementer's patch moved onto it with `git apply -3` (no
marker). Clauses: `CLAUSES` here (the fixes) and
tools/probe/r11u865repro/CLAUSES (the implementer's, its `'d9` line
changed, see below). No independent agent verified these fixes.

## Reproduction

- The merged hunks: passes 859 and 863 as verified changed no function the
  pass touches (`srlgLitEnc`, `emitParameters`, `isOverriddenParam`); 863's
  drain at the end of `drainPaNameCopySrc38` and its guards in
  src/TypeEmit.cpp stand beside the pass. The probe directories of passes
  859 and 863 (implementer and verifier, tests and tools, both views, 282
  cells) on the merged binary against the base: byte-identical except
  **two cells of pass 863 that the merged tree moves without my doing**:
  tools/probe/v11u863repro/cases/A/a01_ranged_tickd and E/e01_r4_ud
  (`[3:0] P = 'd2` read by `logic [P:0]`): law 2 makes their param_assign
  golden's INT:2, the bound stays held by boundParamConstTrusted863v
  (gn 12 -> 6). With fix 5 below both read STRICT_EQUAL in both views.
- The implementer's 31 cases: 20 CMP_FAIL -> STRICT_EQUAL, 11 equal on both,
  both views; its 7 residues: 2 nearer golden (OV/dp_ca_read, OM/macro_dp),
  5 unchanged on the merged binary (LU/ud9_ranged converts with fix 4).
- Switch-off identity, 2732 cells on the final binary (my grids including
  SP, SQ, SR, SS, ST, the implementer's cases and residues, mine), both views: the verified binary with `R11U865_OFF=1` against
  the base binary 0 differ; with `R11V865_OFF=1` against the implementer's
  merged binary 0 differ. No exit status moved (four cells of mine that slang
  rejects, DO enum and unpk, exit 3 on every binary: not legal sources).

## Attack grids (scratch, both views, golden / base / merged / verified)

DP (26 defparam value forms x 8 declarations), DD (11 default forms x 3
declarations x 11 values), DO (real, string, enum, struct, readers by a
localparam, a bound, a cont_assign, a net, a function; two defparams), DL
(two levels, from a middle module, generate-for one and all, two instances,
an interface, a defparam over an actual at an untyped parameter, equal
values, a parenthesis, an ANSI header), DN (21 default forms of an untyped
parameter x 8 values), DU (7 declarations x 18 unsized, signed, x/z and wide
values), LU (8 widths x 23 unsized literals x parameter / localparam), LD
(literal range, logic, bit, signed, int, untyped, packed 2-D at widths 3
and 8), LS2 (signed, x/z, uppercase, underscores, a blank), LP (generate
if/for, two instances, bound, cont_assign, comparison, chain, package,
interface, function, class, defparam, override, ANSI, parenthesis), BL (11
blank spellings x 11 sites: parameter defaults, net, cont_assign, case item,
range, override, defparam), MC / MP (law 4: macro with arguments, nested,
first-only, last-only, token paste, ifdef, equal override, macro override,
an operation, typed, localparam, type parameter, interface, class, package,
defparam, non-ANSI, bound, generate), BG (9 declarations x 11 values x 6
bound sites; instances, port, chain, interface, generate-for), SF (the
Surelog faults). 3700 cell views. The neighbour evidence cells of passes 427,
483, 485, 487, 489, 491, 537, 538, 601, 755, 804, 806, 815, 823, 843
(implementer and verifier, tools/probe, 1060 cells, both views): no cell
right before and wrong after, none further from golden; 10 convert, 18
nearer golden.

On the implementer's binary (merged) the grids found cells further from
golden than the base, or moved to a value neither has:

| cell | golden | base | merged | fix |
|---|---|---|---|---|
| DP rg_w65 (`65'h1_0000...` into [5:0]), and lg, bt, int, intg, sg, rg64 | HEX 65 bits ct 5 | UINT:0 ct 5 | UINT:0 ct 9 | 1 |
| DU ut_hFF (`'hFF` into an untyped `5'h11` default), and h3F, h40, b7, d100, o777, h32, h33, sdm, sh3F, shFF | INT:255 size 5 | UINT:255 ct 5 | INT:31 (masked) | 1 |
| DU rg_hFF (`'hFF` into [5:0]) and 50 neighbours | INT:255 size 6 | UINT:63 | INT:63 | 1 |
| DP int_xz (`5'b1x0z1` into `int`), bt_xz, DU int_xu, bt_xu | BIN of the literal's bits | HEX / UINT | UINT:17 (slang's 2-state value) | 1 |
| DU rg_xu2 (`'hx`), rg_zu (`'bz1`) | the default's HEX:11 / BIN:0000z1 | HEX:11 | BIN:xxxxxx / zzzzz1 | 1 (abstains) |
| DD ut_dn_* (default `-5'd1`), DN negd, negh, addd, addh, ref, refd, tern, ternd, cast, cat x dwide, hwide, w40 | UINT:200 size 8 | UINT:200 size 64 | UINT:8 (masked to slang's width) | 2 |
| LP pkg (`localparam [N-1:0] X = 'd5` in a package) | DEC:5 `'d5` | equal | INT:5 | 3 |

## Fixes (each switched; `R11V865_OFF=1` gives the implementer's bytes)

1. § dpLitOwnBits865v (R11V865_DPLITVAL_OFF; src/ParamEmit.cpp, inside
   § dpBasedValueUint865): the value comes off the defparam LITERAL: an
   unsized literal is INT of its whole value (not masked to the declared
   width; size as the law has it), an x/z literal is BIN of the literal's
   bits zero-extended to the width (also at a two-state type), a literal
   over 64 bits abstains, as do an unsized x/z with a leading x/z digit, a
   signed x/z literal and an unsized decimal x/z.
2. § dpUntypedDefaultForm865v (R11V865_DPLITOWN_OFF): the implementer's
   "sized decimal default takes the literal's own value and size" is the
   rule for EVERY untyped default that is not a sized hex/binary/octal
   literal and not a plain decimal (grid DN: name, operation, cast,
   concatenation, conditional, sized decimal: 155 of 168 cells convert);
   under it an unsized defparam literal is INT of size 0 (golden writes no
   size: DN dd_h6u, ref_h6u).
3. § rangedUnszPkgKeeps865v (R11V865_RANGEDPKG_OFF): law 2 abstains on a
   package's parameter (golden keeps `'d5`).
4. § rangedUnszDecUnmasked865v (R11V865_UNSZDECWIDE_OFF): law 2's `'d`
   arm writes the INT of a value the range does not hold (golden INT:9 at
   `[2:0]`, the same as golden's and the base's typed `logic [2:0] A = 'd9`):
   the implementer's IEEE abstention was a gap, not a fault avoided; its
   CLAUSES line is now a B line.
5. § boundUnszDecRanged865v (R11V865_BOUNDUNSZ_OFF; src/TypeEmit.cpp, the
   guard of pass 863 and its drain): pass 863's guard is lifted for exactly
   the shape law 2 fixes, a RANGED untyped parameter set by an unsigned
   unsized decimal: the bound takes the param_assign's INT at size -1
   (golden's table of pass 863: `INT:v size -1`), through the existing
   `boundLitSize863v` map; the drain abstains where the param_assign is not
   an INT. Grid BG: 48 -> 109 converted cell views; a01 and e01 of pass 863
   converted.
6. § dpXzHexKeeps865v (R11V865_XZHEX_OFF; inside fix 1): a sized hex or
   octal literal with an x / z / ? digit is, in golden, the UINT of the
   digits before the first one, then masked and sized as a known literal
   (ST r_4qb0_12qh12z UINT:2 at [3:0], i_4qb0_12qh12z UINT:18 at
   `integer`, u_4qd3_9qo12x UINT:10 size 9 at an untyped sized-decimal
   default); with no digit before it (`4'hx`, `4'hz1`, `8'h?1`) golden keeps
   the default's constant and the law abstains (the base's bytes), as for
   the single bit `1'bx` (SQ c_1qb0_1qbx; `1'bz` is BIN:z). Fix 1 alone
   wrote BIN:xxxx / UINT:1 there (SR: 20 cells further than the base).
7. § dpScalarTok865v (R11V865_SCALTOK_OFF): the scalar tokens `1'b0`
   `1'b1` `'b0` `'b1` (either case of b) are SCAL:<digit> ct vpiScalar at
   every declaration, the size as the law writes it (SR r_4qb0_1qB1,
   i_5_1qB1, SQ c_1qb0_qb1; against `1'h1`, `2'b1`, `'b01`, `1'sb1`:
   UINT / INT). The same token rule as anonEnumScalarLit653v. The law alone
   wrote UINT:1 ct 9 (the base UINT:1 ct 3): YosysOpenSparc's
   `defparam i_uart_sync_flops.init_value = 1'b1` is this shape.
8. § dpXzBinAsWritten865v (R11V865_XZBINWR_OFF; inside fix 1): a sized
   binary x / z literal as wide as the width, or wider at an untyped
   parameter, or wider with an x / z first digit, is golden's literal as
   written: BIN of its digits, its decompile and size (SR r_4qb0_4qbx BIN:x
   `4'bx`, l_4qb0_4qbx01z size 4 at `logic`, u_1qb0_4qbx01z), the
   default's width as the size at an untyped parameter whose literal starts
   with a known digit (u_1qb0_4qb1x0z `4'b1x0z` size 1); a narrower
   one is zero-extended as fix 1 wrote it, x and z in the case written
   (SS i_4qb0_4qbX `...XXXX`); wider than a declared type with a known
   first digit (`4'b0x` at `logic`: golden `0x` at size 1, `4'b1x0z`: `z`)
   the law abstains.

What the guard still holds back: a TYPED parameter (`logic [3:0] P = 'd2`,
`int P = 'd2`: our param_assign is not golden's, BQ l_d2), a signed `'sd`
(BQ r_sd2), a fill chain, a narrower chain, a class member, a ternary with a
based arm, a sized decimal over 64 bits under a type.

## Item answers

(a) Is a rule written twice.
- The param_assign constant of a defparam'd parameter, which law writes each
  field last (laws in order: ovDefparamWinsValue485 with
  ovDefparamMaskWidth487, dpConstUintForm489, § dpBasedValueUint865
  with fixes 1 and 2; no one of them writes the typespec, which stays the
  base's):

  | defparam value x declaration | value | decompile | const type | size |
  |---|---|---|---|---|
  | unsized decimal `6`, untyped | 489 (485 first) | 485 | 489 | 489 (64) |
  | unsized decimal `6`, typed or ranged | 485/487 | 485 | 489 | 865 (the declared width) |
  | sized decimal `5'd6`, any | 865 (485 first, overwritten) | 865 (485 overwritten) | 865 (489 overwritten) | 865 |
  | based sized / unsized, x/z | 865 / 865v | 865 / 865v | 865 / 865v | 865 / 865v |
  | an operation, a name, a real, a string | the base arms | | | |

  Overwritten: 485's sized-`'d` arm and 489's `decU` arm for a sized `'d`
  value write what 865 writes again (same value, decompile and type on the
  DD and DP cells; 865 adds the size). They are not deleted: with
  `R11U865_OFF` they give the base's bytes, which the switch-off identity
  needs; one function for the rule is a merge for the pass that retires the
  switches. Not merged here.
- Law 2 is a second rerender beside elabRangedRerender, not the same
  function: `srlgLitEnc` is also the producer of the override sites, so
  teaching it unsized literals would move those sites unmeasured. Its `'d`
  arm restates srlgOvRender's "a `'d` lands INT with bare digits" for the
  unsized form.
- Pass 863's bound: see fix 5.
- Law 4: `isOverriddenParam` is the one span comparison of a default with
  its initializer (grep of src/*.cpp, src/EmitHelpers.h: `hierNodeOverridden90`
  reads the hierarchy node, `tpDefaultStructOverridden611` and
  `aliasOverriddenTypeParam43` type parameters; no second span decision).

(b) The predicates: grids above. The sized-decimal clause has its pair now
(DW ut_dec_nar against ut_hex_nar: the default's base alone; golden size 3
against 5) and is wider than the implementer wrote (fix 2). Law 3: the
net, cont_assign, case item and range sites do not go through `srlgLitEnc`
and are golden's on the base already with every blank spelling (BL); a tab,
a newline or a comment inside a literal makes Surelog reject the source (33
cells SURELOG_FAIL, not evidence). Law 4: no cell moved away; MC/MP 14
conversions. Pass 863's drain on a defparam'd parameter: still abstains (BG
inst_dp: the bound unchanged).

(c) `parameter logic [2:0] X = 'o17`: golden UINT:7; base UINT:15; merged and
verified UINT:15 (SF o17_l3, both views): the base's bytes, written by the
typed-literal arm of `emitParameters`, not by this pass. Left.

(e) Surelog faults, from the standard:
- `localparam [7:0] A = 'b01` (and `'b001`, `[3:0]`, `parameter`): golden
  UINT:255 (UINT:15 at 4 bits), decompile 255. IEEE 1800-2017 5.7.1: an
  unsized `'b01` is the 32-bit value 1; 6.20.2: converted to the range
  [7:0] it is 1. Golden is wrong; ours BIN:01 (base and patched); the law
  abstains (SF b01_r8, b001_r8, b01_r4, b01_p8). `'b10` is golden's BIN:10.
- `[2:0] A = 'd9`: golden INT:9 size 3; 6.20.2 says 1. Golden is wrong, but
  it is consistent with golden's own typed form, which the base already
  reproduces; fix 4 reproduces it.
- `[2:0] A = 5'b10101`: golden BIN:10101 size 3 decompile `3'b10101`; 5.7.1
  truncates a sized literal to its size, 6.20.2 converts to the range:
  3'b101. Golden is wrong; ours `3'b101` (base and patched): reproduced by no
  law (SF b5_10101). `3'b10101` itself (5.7.1: truncated at the literal)
  reads equal on both.

## Prediction (written before the first gate, fixes 1 to 5)

- probe: regressions=0; only-fresh = 31 (r11u865) + 30 (v11u865) = 61.
- surelog: regressions=0; the implementer's 16 lines (defparam3.5, select3,
  escape1, param_vec2, issue_00810 Master_AXI_Read_Sequencer,
  Master_AXI_Write_Sequencer, skid_buffer_fsm in both modes;
  t_gen_cond_const, t_gen_cond_bitrange_bad default); possibly more from
  fixes 1, 2, 4, 5 on rows with an unsized or x/z defparam value, an untyped
  parameter with a name or operation default under a defparam, or a ranged
  `'d` read by a bound (issue_00810 Master_AXI_Read_Data_Channel is the
  candidate).
- uhdm2rtlil: regressions=0, conversions=0. svtests: regressions=0,
  conversions=0.

## The first gate (the binary of fixes 1 to 5; probe surelog uhdm2rtlil svtests; exit 0)

- probe: regressions=0 conversions=1 changes=0 only-fresh=61: the 61 cases
  predicted (31 r11u865, 30 v11u865) and one committed case,
  tests/probe/v11u489repro/cases/VD/vd04 (`parameter A = 4'd4`,
  `defparam u.A = 'd6`) STRICT_NOTEQUAL value -> EQUAL: fixes 1 and 2
  (an unsized literal at a sized-decimal default: INT:6 size 0), not
  predicted by name, in the class predicted.
- evidence cells: runs=144149 deaths=4, the four known (slang v12.3
  `std::get` on tu03_packed_fn and cq04_param, both views); 0 new.
- surelog: regressions=0 conversions=16: exactly the implementer's 16
  lines (defparam3.5, escape1, param_vec2, select3, Master_AXI_Read_Sequencer,
  Master_AXI_Write_Sequencer, skid_buffer_fsm in both modes;
  t_gen_cond_const and t_gen_cond_bitrange_bad default).
  Master_AXI_Read_Data_Channel did not convert (its first difference is a
  parameter of the skid_buffer instance golden lists, not the bound).
- uhdm2rtlil: regressions=0 conversions=0.
- svtests: regressions=0 conversions=0 (uvm_tb_build_ss_tb TIMEOUT, as in
  the baseline).

## The content scan of the first gate (control base863 against the gate)

88 rows moved: the 61 new cases, vd04, two RAW_STRICT_EQUAL rows (a shared
object listed once by the raw walk: probe r11u123canon t07_nested_struct_dag16
and svtests tnoc, both STRICT_EQUAL on the canonical walk, bytes only) and
24 NOT_EQUAL rows: the 16 conversions, and t_gen_cond_bitrange (default),
picorv32 and issue_00935 (both modes), Master_AXI_Read_Data_Channel (both
modes), YosysOpenSparc (default) and Earlgrey_f49474bc (both modes).

Item (d) on the first gate's binary: every dump line of
t_gen_cond_bitrange, picorv32, issue_00935 and Master_AXI_Read_Data_Channel
that differs from golden after the pass already differed before it (lines
of the patched dump against golden not in the base's: 0 in every row and
mode; distances 155 -> 136, 3876 -> 3816, 3876 -> 3816, 43 -> 19 lines),
no key golden and the base lack. YosysOpenSparc's first moved object
(strictcmp of the control against the gate) is the param_assign of
`defparam i_uart_sync_flops.init_value = 1'b1` (default `1'b0`, untyped):
golden SCAL:1 ct vpiScalar, base UINT:1 ct 3, first gate UINT:1 ct 9: one
wrong value replaced by another. That cell (scratch SP) and the grids
built around it (SQ: 1-bit defaults x 8 values; SR: 4 declarations x 3
defaults x 17 binary / hex x / z and token values; SS: 5 x 3 x 14; ST:
5 x 2 x 13 hex and octal with an x after a known digit) found, on the
first gate's binary against the base (elaborated view), SQ 5 cells further
from golden and 11 moved at the same distance, SR 20 further (hex x / z)
and 26 moved at the same distance (1'b tokens, binary x / z as written):
fixes 6 to 8. On the final binary, against the base: 0 further, 0 with a
new key; converted SQ 34, SR 142, SS 129, ST 110 and SP 1 of 610 cells per
view (the rest: equal on both, or the base's bytes where a fix abstains).

## Prediction for the second gate (verified.bin, fixes 1 to 8)

- probe: regressions=0; only-fresh 78 (31 r11u865 + 47 v11u865); vd04
  converts again; possibly a committed case with a 1'b token or an x / z
  hex defparam value.
- surelog: regressions=0; the same 16 lines; YosysOpenSparc and
  Earlgrey_f49474bc stay open.
- uhdm2rtlil, svtests: regressions=0, conversions=0.

## The second gate (verified.bin, fixes 1 to 8; probe surelog uhdm2rtlil svtests; exit 0)

- probe: regressions=0 conversions=1 changes=0 only-fresh=78 only-committed=0:
  the 78 cases predicted and vd04 STRICT_NOTEQUAL value -> EQUAL.
- evidence cells: runs=144180 deaths=4, the four known (slang v12.3
  `std::get`, tu03_packed_fn and cq04_param, both views); 0 new.
- surelog: regressions=0 conversions=16 changes=0: the implementer's 16
  lines, the same as the first gate. Of every surelog database only
  YosysOpenSparc (default) differs in bytes from the first gate's.
- uhdm2rtlil: regressions=0 conversions=0. svtests: regressions=0
  conversions=0 (BOTH_REJECT=323 DIFFERENT=13 EQUAL=1958 SLANG_ONLY=8
  SURELOG_CRASH=7 SURELOG_ONLY=36 TIMEOUT=1, uvm_tb_build_ss_tb as in the
  baseline).
- Against the prediction: as written, nothing more.

## Item (d) on the final binary

- t_gen_cond_bitrange (default), picorv32, issue_00935 and
  Master_AXI_Read_Data_Channel (both modes): their databases are the first
  gate's bytes (only YosysOpenSparc moved between the gates); every dump
  line that differs from golden differed on the base (0 new lines; 155 ->
  136, 3876 -> 3816, 3876 -> 3816, 43 -> 19 lines), no new key.
- YosysOpenSparc (default), first moved object (control against the
  second gate): the param_assign of `defparam i_uart_sync_flops.init_value
  = 1'b1`: control UINT:1 ct 3, now SCAL:1 ct vpiScalar, golden's (cell
  scratch SP and SQ c_1qb0_1qb1: STRICT_EQUAL). The first difference
  against golden is unchanged (a constant at line 126010, before the pass).
- Earlgrey_f49474bc (both modes), first moved object: the param_assign of
  `parameter logic [15:0] LcCtrlSiliconCreatorId = 16'h 4001` in
  earlgrey_pd_main, set by top_earlgrey's actual of the same name: control
  UINT:16385 ct 9 decompile 16385, now HEX:4001 ct 5 decompile `16'h4001`,
  litSpellingDropsBlanks865's work. Golden of the same shape (cases
  EG/blank_actual, EG/blank_lit here; neither Surelog nor our binary was
  run on Earlgrey): HEX:4001 `16'h4001`, STRICT_EQUAL on the final binary,
  CMP_FAIL on the base.

## Item (g): the rows left, golden's line at the first difference (final binary)

(`golden ... / ours ...`; every row reads the base's bytes.)
- OV2 hierarchy, hierarchy_error, hierarchy_huge top.v: the range bound at
  line 81:16, golden UINT:0 size 64 / ours size 32.
- LIT2 pr860: the param_assign at 10:31, golden UINT:7 size 64 / ours another size.
- OV4 t_package_dimport: the param_assign at 32:38, golden `""` STRING
  with no parent written / ours a parent.
- LIT4 t_param_long: 104:28, golden HEX of 256 bits `256'h0000123...cdef`
  with its typespec / ours another decompile. t_inst_dff: 116:22, golden
  `'b0` BIN:0 size -1 / ours another size.
- BND constadd: the range at 25:6, golden INT:10 size -1 / ours size 64;
  t_param_wide_io: 13:9, golden BIN of 97 bits / ours another decompile;
  t_param_package: 22:17, golden UINT:7 size 32 span to 22:25 / ours size
  64, span to 22:23; t_param_func: 17:12, golden UINT:10 size 32 / ours 64.
- F t_static_elab: 34:44, golden INT:-559038736 / ours UINT; t_trace_param:
  18:60, golden UINT:12 at 18:60 / ours INT:12 spanning 18:48-63;
  function6: golden a constant 1 as the cont_assign's Rhs / ours the
  func_call f_0; t_func_real_param: golden REAL:1.100000 / ours the
  func_call get_real_one (issue_1883 and issue_196: uhdm2rtlil rows, not read).
- S t_param_ceil: golden INT:4 under the cont_assign at 49:11 / ours UINT:4
  under the param_assign; t_bitsel_enum: golden `1'b1` BIN:1 / ours the
  bit_select ENUM_VAL; t_param_bit_sel: golden `1'b0` BIN:0 / ours the
  bit_select a.

## The content scan of the second gate (control base863 against it)

105 rows moved (75654 pairs with different bytes, 75547 STRICT_EQUAL):
ONLY_SWEEP 78 (the new cases), STRICT_NOTEQUAL 1 (vd04, a conversion),
RAW_STRICT_EQUAL 2 (r11u123canon t07_nested_struct_dag16 and svtests tnoc,
as on the first scan: a shared object listed once by the raw walk), and
NOT_EQUAL 24: the 16 conversions and the eight open rows of item (d),
read there. No other row moved.

## Landing check (master, land-change 1a)

The verified patch merged on the head that holds pass 864 (the verifier's
base was the head before it: the two passes meet in src/EmitHelpers.h in
separate functions, and the merged file is the verifier's plus pass 864's
lines, nothing else), the landing binary against the head's binary, both
views, golden Surelog v2.3.

Held-out cells of the master (`landing/z01` to `z06`, written without the
pass's cases open):

- `z01` (`defparam u.P = 6'o17` on `parameter [5:0] P = 6'd9`): not equal
  on the head, STRICT_EQUAL in both views.
- `z02` (`parameter [3:0] A = 'd5`, `localparam [11:0] B = 'o17`,
  `parameter [0:0] C = 'b1`): not equal on the head, STRICT_EQUAL in both
  views.
- `z03` (`16 'h 00_ff` at a typed localparam and `8 'b 1010_0101` in a
  continuous assignment) and `z04` (an override `.W(4)` of a parameter
  whose default is a macro): STRICT_EQUAL before and after, the same
  bytes: neither reaches a law of the pass.
- `z05` (blanks in the literals of a ranged parameter's default, of a
  ranged parameter of the unit's top and of an override): not equal on
  the head, STRICT_EQUAL in both views.
- `z06` (two instances whose overrides are the default's value, one as
  literals, one as the default's own macros): not equal before or after,
  nearer in both views (16 to 12 differing dump lines). The instance
  overridden with the macros now has golden's `vpiOverriden` and golden's
  place for the constant (the default's), and its constant of
  `` `TWO * `DW `` reads UINT:16 where golden and the head read INT:16:
  one field that was golden's on the head is not now, on an object whose
  place and flag were not. A residue for the pass that writes what an
  override that is an operation is.

No held-out cell has an object key golden lacks that the head did not
have.

The landing cells of the earlier passes (278): 277 give the head's bytes
in the definition view and 275 in the elaborated view. The others are
Surelog's deaths on v11u771 `z02` and v11u793 `z03` in the elaborated
view (as on every landing) and v11u844 `z04`, which gives no database on
either binary.

The pass's own cells (100): the 78 gated cases are STRICT_EQUAL in both
views, and three evidence cells more. By object keys 10 cell-views are
nearer, 190 the same (the laws write values, sizes and texts: fields, not
keys) and none further. One cell is flagged for a key neither golden nor
the head has: the implementer's residue `cases/OV/dp_ca_read` (a
continuous assignment that reads a defparam'd parameter). Golden's clone
of the parameter at the assignment carries an `int_typespec` at the
parameter's range; ours carried a shared typespec without a place and now
carries one at the parameter's declaration. The cell is nearer (10 to 9
keys), the place is not golden's: the README's residue "the reader's
clone typespec", named. No run died.

### The landing gate

One gate for passes 865 and 866, on the binary that holds both, all five
stages, exit 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=188 only-committed=0
    evidence    runs=144583 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=150 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Of the 150 conversions of the Surelog stage 16 are this pass's, the
verifier's: defparam3.5.v, escape1.v, param_vec2.v and select3.v of
Icarus and Master_AXI_Read_Sequencer.v, Master_AXI_Write_Sequencer.v and
skid_buffer_fsm.v of YosysTests issue_00810 in both modes, and
t_gen_cond_const.v and t_gen_cond_bitrange_bad.v of Verilator in the
default mode. 132 are pass 866's. Two need both passes:
Master_AXI_Read_Data_Channel.v of issue_00810 in both modes, which this
pass moved from 43 to 19 keys and pass 866 finishes. The probe conversion
(v11u489repro VD/vd04) and 78 of the 188 fresh probe cases are this
pass's (31 of the implementer, 47 of the verifier), all EQUAL. Content
scan against the control sweep of the head: every moved database is one
the scan of this pass's verifier or of pass 866's verifier names, and
none else.
