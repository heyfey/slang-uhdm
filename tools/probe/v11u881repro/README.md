# Pass 881 (verifier): the constant of an overridden or redeclared parameter

Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.

Verdict: ACCEPT-WITH-FIX for all four laws of the implementer
(§ dpWideLitValue881, § ovWideFormalLitForm881, § ovEnumRefChain881,
§ dupParamValueByName881), with five fixes of this pass
(§ wideValueKeepsBase881v, § decDigitsByValue881v, § enumChainLen881v,
§ enumChainLitMember881v, § dupOverrideKeepsValue881v).

Base: the pushed head 7e26ef7dff (every pass up to 880); the implementer's
patch moved onto it by the master without conflict. Base binary: the slot's
pristine build of the head. The implementer's cells (74 cells, both views)
read on the moved build exactly as in the implementer's record (the same
verdict line on every cell-view): the merge with pass 879 as verified, 878
and 880 changed nothing of them.

## Item (0): the value form golden never writes

Measured (cells X, T of cases/):

- golden's form of a sized literal whose VALUE is wider than 64 bits, where
  golden keeps it: the literal AS WRITTEN: `BIN:<digits>` ct 3
  `72'b<digits>` (the default road, X x01, and the `#()` road, X x06, T
  ov_b72, at the literal's size), `DEC:<digits>` ct 1 `72'd<digits>` (the
  definition's constant, X x03, a net initializer, X x05), `OCT:<digits>` ct
  4 `72'o<digits>` (X x11, x12), `HEX:<digits>` ct 5 `'h<digits>` size -1
  for an unsized hex literal (X x10, x13). Golden never writes the hex form
  of a non-hex literal's value.
- where golden loses the value (the defparam road: `72'h0` or the default's
  0, P a12, a16, X x08, O o11 u14 u15 u18, T dp_b72; the `#()` road with a
  `'d` literal: INT:0, W w11, O o10 u15), the implementer's arms wrote the
  hex form of the value: a third form. Writing golden's as-written form
  instead is further from golden than the base on a12 (the base keeps ct 5,
  golden's; BIN would be ct 3) and the hex arm's size 72 at a 256-bit or
  untyped formal is further than the base's size (T dp_b72 u_w256, u_u:
  golden and base 256 / 32, the arm 72).
- the base's object (decimal text beside `UINT:0`) is self-contradictory,
  but no law wrote it: no switch `R11U<N>_OFF` of passes 1 to 880 moves the
  line on a12 (measured one by one); it is the listing render of a value no
  64-bit LValue holds. Not this pass's ground: a law of its own.
- so the three arms are CUT (§ wideValueKeepsBase881v): a12, a16, w11, x08,
  o10 u15, o11 u14 u15 u18 and T dp_b72 read the base's bytes (by keys the
  same as the base: no key moved; by fields the base's).

## Item (a): one rule or several

The table (cases/T: 22 value forms x 7 formals x 3 roads, 462
instance cells; golden / base / patched per cell in the pass record's
scratch, summarized): where both the `#()` road and the defparam road are
defined, golden's constant DIFFERS in 94 of 154 (value, formal) cells. Golden's
rule per road, one sentence each:

- the default (the declaration's own value): the literal as written at the
  literal's own size (`72'h8..1` size 72 at every formal).
- `#()`: the actual's literal as written re-sized at a typed formal (the
  literal's size at an untyped one, -1 unsized); a sized `'d` is INT ct 7, a
  sized `'o` UINT ct 9, a decimal UINT of its digits, `'1` UINT of the ones
  up to 64 bits and BIN of the ones above; a `'d` value above 64 bits is lost
  (INT:0).
- defparam: the VALUE as a decimal at the formal's width (32 untyped): UINT
  ct 9 for a sized literal of any base up to 64 bits, INT ct 7 for an
  unsized based literal, SCAL ct 17 for `'0` / `'1`, STRING ct 6, REAL for a
  real; a sized hex literal above 64 bits is kept as written at its own
  size; any other value above 64 bits, a concatenation and `'x` are lost
  (the default's 0).

Verdict: several functions, not one. The two post-passes are not one law:
golden differs by road. But each law writes its road's rule a SECOND time:
§ dpWideLitValue881 is the defparam road above 64 bits of the rule
dpBasedValueUint865 (with dpScalarTok865v and dpLitOwnBits865v) states at 64
bits and less (INT for an unsized based literal, SCAL for a scalar token,
UINT ct 9 for a sized one); § ovWideFormalLitForm881 is the `#()` road above
64 bits of the rule the model functions (srlgAdjustSize, srlgOvValue) state
at 64 bits and less, where the base took a separate wide arm that wrote HEX
for every actual. What stops the merge here: dpBasedValueUint865's post-pass
renders from slang's converted value under its own predicates; a merge moves
its code and is the merge pass's work.

Coverage on the table: defparam road 63 cells where the base differs from
golden, 33 reproduced; `#()` road 44, 12 reproduced; no cell where the base
is right and the verified binary wrong.

The digit count (item (a)): the boundary is the VALUE, not 19 digits
(§ decDigitsByValue881v): `18446744073709551615` and
`12345678901234567890` (20 digits, below 2^64) are golden's UINT of the
digits on both roads (B b03, b08); `18446744073709551616` is lost (b04); a
leading zero and 19 digits (b05) read as the digits; underscores (b06) read
right on the `#()` road and as `9` on the defparam road (golden's bug, below).
The same boundary for a name whose source constant is a UINT of 20 digits
(b12 against b13). Arm (c)'s clause "the constant still holds a based
encoding" was narrower than golden: golden writes the digits also where the
constant holds slang's 32-bit value of an unsized decimal (b01_dp64, b10,
T dp_dec33); the boundary is the literal's form (b10 decimal against b14
unsized hex: INT).

§ ovEnumRefChain881: the walk's length is no boundary (nine hops, EE ee01,
as seven, ee02: golden the member's encoding; § enumChainLen881v raises the
loop bound to 64, ee18 at 70 hops is the named residue); a package
parameter hop (ee03), a member through `pkg::` (ee04), a module parameter
hop (ee09), a generate-for of three instances (ee11), a hop through a
generate block (ee12), an interface (ee13): equal. A member whose
initializer is an expression (ee08 `T_B = K + 1`): the chain copied the
member's decompile `K + 1` where golden and the base write 31: a break,
fixed (§ enumChainLitMember881v; the direct actual ee15 carries the same
difference on the base). enum int (ee05), decimal members (ee06), a cast
(ee07): the base's bytes, equal. A hop set by a defparam (e05) keeps the
base's bytes (checked).

§ dupParamValueByName881 (illegal source): Surelog prints NO error and no
warning on a parameter declared twice (the cell's log: `[  ERROR] : 0`,
`[WARNING] : 2`, both PA0205 timescale lines). Measured: typed then typed
(DD dd01), untyped then typed (dd02), the same value (dd03), localparams
(dd05), two instances (dd09), int then untyped (dd12), the top module itself
(dd13): equal. A header parameter redeclared in the body with an override
(dd08): slang rejects it (out of scope). An overridden redeclared parameter
(dd10): the law wrote the override as the second parameter's value line,
golden writes the declaration's own literal (7) and the base the first's
(5): fixed to the base's line (§ dupOverrideKeepsValue881v), residue. A
READ of the name (dd04 `localparam Q = P + 1`, dd14 a port range): golden
reads the last declaration (Q = 8), slang binds the first (Q = 6): after the
law the param_assigns carry 7 and the reads 6: the row is nearer by lines
(18 to 8) and holds no key neither golden nor the base has; the contradiction
of the value and its reads is a named residue. A generate block (dd06), a
package (dd07) and string values (dd11): the law abstains (the base's bytes).

The order of the end-of-design drains in drainPaNameCopySrc38: the listing
values of paramValueIsDefRhs124 (at emit), pass 38's copies, the settled
sizes of pass 879, the value lines and typespecs of
§ dupParamValueByName881, boundReadsParamConst863, realParamVarInitConst875.
Required: 881 after the listing values (it overwrites them) and before 875
(875 reads parameter values). 879 and 881 commute (879 writes constant
sizes, 881 parameter value lines and a ref_typespec's actual: disjoint); 881
and 863 commute (863 reads param_assign constants, which the 881 drain does
not write).

## Item (b): the seven golden departures

| # | claim | side | minimal source | golden |
|---|---|---|---|---|
| 1 | bare `#NAME` override dropped | ILLEGAL SOURCE (outside A.4.1.1; slang only under its bare-value option): golden's answer is an absent override, which reproduces like an absent object: the master decides | r11u881 V v01 (`sub #Q u();`) against VV vv08 (`sub #5 u();`: golden applies it, equal) | `UINT:10` (the default), no vpiOverriden |
| 2 | defparam in a generate block dropped | wrong value, legal (23.10.1): not copied | narrowed: dropped only when the value is a parameter NAME (VV vv13); a literal is applied (vv01, vv09, vv10, vv11, vv12: equal) | `1` (the default) where 10 is required |
| 3 | `A3[2]` reads `1'b0` | wrong value, legal (7.4.6, 10.10): not copied | r11u881 V v03 | `1'b0` BIN size 1 where 3 is required |
| 4 | t_select_param size 1 | ILLEGAL SOURCE (a parameter used before its declaration; slang only under its use-before-declare option): golden's size 1 contradicts its own 4-digit decompile: recommend not copied, the master decides | the trigger found: both range bounds are selects of a parameter and declared after the use (VV vv04 reproduces golden's `1'b0011` size 1; vv05 declared before, vv06 / vv07 one select bound, v04 literal bounds: equal) | `1'b0011` size 1 |
| 5 | bits above 64 lost | wrong value, legal (5.7.1): not copied; the cells keep the base's bytes | P a12, a16, W w11, X x08 | `72'h0`, INT:0 |
| 6 | undefined macro's marker text | ILLEGAL SOURCE (22.5.1; Surelog itself prints ERR:PP0102 and writes the database): golden's marker is a value for illegal source: not copied, the master decides | r11u881 S s01 | `SURELOG_MACRO_NOT_DEFINED:NOT_DEFINED_MACRO!!!` |
| 7 | defparam to an enum member dropped | wrong value, legal (23.10.1): not copied | VV vv03 (`defparam u.P = T_B` with no hop: dropped too); through a localparam the defparam is applied (EE ee14, ee17) | `5'b11111` (T_A, the default) |

A departure found here: an unsized decimal with underscores as a defparam
value (`9_223_372_036_854_775_807`, B b06_dp) reads `9` in golden; the
`#()` road reads it right (b06_ov, equal). 5.7.1 allows the underscores: not
copied (ours writes the true value: nearer than the base by the constant
type).

## The 16 rows left, first key on the base (control of 7e26ef7dff)

| row | first key (uhdm-cmp, golden / ours) | mechanism |
|---|---|---|
| Verilator t_param_no_parentheses | 42:28 decompile | 1 (bare `#NAME`) |
| Verilator t_package_dimport | 32:38 decompile | 2 (defparam with a name in a generate block) |
| Verilator t_select_param | 7:34 decompile | 4 |
| Verilator t_sys_fread, t_lint_unused | 42:22, 31:25 decompile | 6 |
| Verilator t_param_wide_io | 13:9 decompile | a range bound folded over a 97-bit parameter: BIN of 97 digits |
| Unisim FIFO18E1, RAMB18E1, RAMB36E1 | 255:27, 368:34, 469:34 decompile | a concatenation fold kept as BIN at its width |
| Verilator t_func_const | 33:54 decompile | a function call golden keeps |
| Yosys, YosysTestSuite syntax_err09 | 1:25 decompile | a port default's literal |
| Zachjs cache_request.sv | 51:26 decompile | an enum name in a function's return pattern |
| BlackParrotComplex | 82:17 decompile | 3 |
| YosysTests faxi_master | 54:25 decompile (109:14 after the law: a read of the redeclared name) | the reads of a redeclared name |
| uhdm2rtlil simple_abc9 | the unlocated constant of a continuous assignment | a right side golden reduces |

## The verifier's fixes (switches; with every switch of the pass set the base's bytes, with only these set the implementer's)

| law | switch | site | what | cells |
|---|---|---|---|---|
| § wideValueKeepsBase881v | R11V881_WIDEVAL_OFF | dpWideLitValue881 arm (e) and its unsized branch, ovWideFormalLitForm881's wide `'d`/`'o` branch | abstain (the base's bytes) | 12 cell-views move |
| § decDigitsByValue881v | R11V881_DECVAL_OFF | the decimal arms of both laws and the name arm | the boundary is the value (20 digits below 2^64); arm (c) also over a UINT / INT constant | 26 cell-views move |
| § enumChainLen881v | R11V881_WALKLEN_OFF | ovEnumRefChain881's walk | 64 hops in place of 8 | 2 |
| § enumChainLitMember881v | R11V881_ENUMLIT_OFF | ovEnumRefChain881's end | a member whose initializer is not a literal stops the walk | 2 |
| § dupOverrideKeepsValue881v | R11V881_DUPOV_OFF | dupParamValueByName881's record and drain (a `keepVal` field in LawState.h) | an overridden param_assign keeps the parameter's value line | 2 |

## Cells

236 cells (74 of the implementer, 162 of this pass: grids X, T, B, DD, EE,
VV), both views: 472 cell-views. Base 144 STRICT_EQUAL, verified 320. Right
before and wrong after: 0. Objects (idlist23 keys) neither golden nor the
base has: 0 in 470 cell-views (dd08 writes no database on either binary:
slang rejects it). Exit status 0 of our binary, uhdm-dump and both
comparators on every cell-view with a database. Surelog failures: 0.

Switch-off identity: `R11U881_OFF=1` gives the base's bytes on 470 of 470
cell-views; `R11V881_OFF=1` gives the implementer's (moved) binary's bytes
on 434 of 434 cell-views where it was run; each implementer switch alone gives the base's
bytes on its own law's cells (P 48, W 22, E 14, D 14, EE 34, DD 26).

The 52 cells of this pass that read STRICT_EQUAL in both views and whose
bytes a law of the pass moves are under tests/probe/v11u881repro with LAW
files.

## Neighbours (base against the verified binary, byte for byte, both views)

4815 cases (passes 8, 38, 49, 124, 276, 487, 489, 520, 578, 582, 584, 592,
755, 764, 779, 837, 859, 863, 865, 867, 871, 875, 877, 878, 879, 880,
implementer's and verifier's, tests/probe and tools/probe): no exit status
changed, no signal, none under tests/probe moved. 10 cases move, each
toward golden (cell runner, both views): v867 D d_dec0, d_sz1b0, landing
z04, v865 DV rg_w65, r871 M m08_redecl, r867 S s15_rng_str_defp, v837 PP
defp_ds (a string defparam on an untyped parameter: arm (g), STRICT_EQUAL
in both views; not in the implementer's list: its neighbour run did not
hold pass 837) reach STRICT_EQUAL; v867 D d_str, v755 H h11, h18 move
nearer (fewer lines); none gains a key.

## Prediction of the gate (written before it runs)

probe: regressions 0, conversions 0, the 91 new cases (39 + 52) EQUAL;
evidence census: the four known deaths only. surelog: 3 conversions
(UtdSV std-3.11.1-parameters default and testflags, Verilator t_param_long
default), regressions 0. uhdm2rtlil: 4 conversions (LargeModuleParameter,
EnumParameterInNestedModules, both modes), regressions 0. sv-tests: 0 and 0.
Content movers expected besides the conversions: faxi_master (both modes),
t_altera_lpm, Tnoc (both modes), sv-tests tnoc, YosysOpenSparc; possibly a
row with a 20-digit decimal or an unsized decimal defparam over a decimal
default (§ decDigitsByValue881v).

## Gate and content scan

Gate on the verified binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`), exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=91 (every new
  case EQUAL); evidence census runs=149421 deaths=4, all four KNOWN
  (slang's std::get, r11u853repro), none new.
- surelog: regressions=0 conversions=3 (UtdSV std-3.11.1-parameters
  default and testflags, Verilator t_param_long default).
- uhdm2rtlil: regressions=0 conversions=4 (EnumParameterInNestedModules,
  LargeModuleParameter, both modes).
- sv-tests: regressions=0 conversions=0 (EQUAL 1961 of 2346; the one
  TIMEOUT, uvm_tb_build_ss_tb, is TIMEOUT in the baseline and the control).

The movers are the prediction exactly.

Content scan against the control of the base (two jobs): 105 pairs moved =
91 ONLY_SWEEP (the new probe cases of the pass) + 14 NOT_EQUAL; one
RAW_STRICT_EQUAL (the known t07 probe case). The 14: the 7 conversions and
the 7 open rows below, each read against its golden:

| row | what moved | against golden |
|---|---|---|
| faxi_master (d, t) | one param_assign constant: the redeclared name's first param_assign, `10` to `UINT:3` | the new constant is golden's (1 of 1 in each mode); no key above golden's and the base's |
| t_altera_lpm (d) | `defparam WR_FE.lpm_mode = "WRITE"`: `UINT:375042692165` ct 6 to `STRING:WRITE` | value and decompile golden's; size 32 against golden's 40 unchanged (the base's size); no surplus key |
| Tnoc (d) | 179 param_assign constants in the dumped part of the database (the dump is bounded at 40 minutes): `UINT:1` / `UINT:0` ct 9 to `BIN:1` / `BIN:0` ct 3 `1'b1` / `1'b0` | all 179 equal golden's constant at the same instance and line; 20 read spread over g_y[0..2] x g_x[0..2] (u_flicer_fifo 9:35, the receiver_if / sender_if interfaces 8:33): golden's |
| Tnoc (t), sv-tests tnoc | the same source and law | toward, by the same sites (not read separately) |
| YosysOpenSparc (d) | `defparam mem_harness0.memfilename = "memory0.hex"`: `UINT:0` with decompile `132251892078482781949683064` to `STRING:memory0.hex` decompile `memory0.hex` (the first of the three string defparams in the dump, read in a filtered dump of the cached golden) | value and decompile golden's; size 80 against golden's 88 (the base's size, unchanged: the size of a string defparam is not this pass's) |

No row moved away from golden; no row outside the prediction's sources
moved; every UVM row reads STRICT_EQUAL against the control.

## Landing check (master, land-change 1a)

The verified patch applied without a conflict on the head that holds
pass 882 (the verifier's base did not), and src/ParamEmit.cpp and
src/law/LawState.h in the landing tree are the verifier's files byte
for byte. The base binary of this check is the landing build of pass
882, both views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`), written before
the verified patch was read: written forms of parameter values (z01);
wide, long and x/z values (z02); string and real parameters and a
macro in a string (z03); a constant function, selects of a parameter,
a package parameter and an enum (z04). All four write the same bytes
before and after in both views: they hold parameter declarations and
plain overrides, which this pass does not touch, and none holds a
defparam, a formal wider than 64 bits, a chain to an enum member or a
name declared twice. They are not equal on either binary (z03 by an
end column only) and are no worse than the base.

Deaths: the patched binary was run on every source of the pass's four
directories (333 sources) in both views: every run exits 0.

Held cells (the landing cells of the earlier passes, 348 and 350 a
view): every one writes the same bytes before and after in each view,
except `v11u867repro/landing/z04`, which goes from CMP_FAIL to
STRICT_EQUAL in both views (two of the elaborated view,
`v11u771repro/landing/z02` and `v11u793repro/landing/z03`, were
compared by hand: Surelog passed the cell runner's time limit on them
in this run). `v11u844repro/landing/z04` has no database on either
binary.

Own cells (329 a view): the 91 gated cases (39 of the implementer, 52
of the verifier) are STRICT_EQUAL after in both views (10 before). Of
the 238 evidence cells 161 are STRICT_EQUAL after in each view (73
before); the others are the residues the two READMEs name. The pass
changes the fields of constants, not the set of objects: by object
keys every cell view is the same before and after, none holds a key
that neither golden nor the base has, and no cell view holds a
reached object above golden's and the base's count.

### The landing gate

The landing binary, all five stages, exit 0, one gate with pass 884:

    probe       regressions=0 conversions=0 changes=0 only-fresh=199 only-committed=0
    evidence    runs=149876 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's rows are the ones the verifier's gate read: UtdSV
std-3.11.1-parameters.v in both modes and Verilator t_param_long.v
in the Surelog stage, LargeModuleParameter and
EnumParameterInNestedModules in both modes in the uhdm2rtlil stage
(the downstream verdict of LargeModuleParameter goes from EQUIVALENT
to IDENTICAL), and the 91 fresh probe cases (39 of the implementer,
52 of the verifier), all EQUAL. Content scan against the control
sweep of the head: the 218 moved databases are the 105 the verifier's
scan names and the 113 of pass 884's verifier, and none else.
