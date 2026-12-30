# Pass 863 (verifier): the constant an elaboration reduces

Verifier of tools/probe/r11u863repro (§ boundReadsParamConst863,
§ ternParamArmClonesPaConst863). Base: the pushed head 830417dbdc plus pass
859 as delivered (scratch commit fb0dbcf374); the implementer's patch applied
on it. Direction: golden = Surelog v2.3 (the specification), base = the
build of the base's sources, patched = the build with the patch.

## Reproduction

The implementer's binary rebuilt from the patch has the md5 of its final
binary. On its 27 cases and its 392 grid cells, both views: every number of
its README reproduced (own cases: 16 CMP_FAIL to STRICT_EQUAL, 4 equal at the
base, 6 CMP_FAIL unchanged, 1 STRICT_NOTEQUAL type unchanged; grid per view:
123 conversions, 10 to STRICT_NOTEQUAL col, 18 closer, 159 equal at the base,
no regression); no cell with an object key neither golden nor the base has;
with both switches off (or R11U863_OFF=1) every cell gives the base's bytes;
every exit status 0.

## Attack grids (verifier, scratch; both views)

A (value forms), B (sites, packed and unpacked), C (instances), D (law 2
shapes), L (law 2 Lhs), T (law 2 widths), E (typed or ranged parameters
over every literal form), F (function results, enums), G (class, interface,
modport, function return), H (signed, wide, chains, ternaries), I (the
pass-865 rows), J (sized decimal literals under a type), K (a folded Rhs
that reads a parameter). 258 cells, both views.

On the implementer's binary the law wrote values neither golden nor the base
has on: typed or ranged `'d` / `'sd` literals (A a01, E e01 e04 e09 e21,
H h12 h13), a chain ending at a fill (A a02, E e15 e23), a chain to a
narrower parameter under a type (E e16, H h18), a ternary initializer with a
based arm (H h08), a class property (B s27_class, G g01), an int enum's
negative member through a function (F f40, law 2), a sized decimal literal of
another width under a type (J j02 j03 j11, v11u537 U u32_based_init), a 97-bit
sized decimal under a range (r11u843 R t_param_wide_io: 10 to 12 keys). It
also left STRICT_NOTEQUAL fullname on F f01 f04 (law 2's clone renamed by
paramFoldRetTs515's cont_assign arm), and an enum parameter's clone wrote an
int_typespec golden does not parent (F f41).

## Fixes (each switched; R11V863_OFF=1 gives the implementer's bytes)

- § boundParamConstTrusted863v (R11V863_PACONSTGUARD_OFF, TypeEmit.cpp
  boundReadsParamConst863 and drainBoundReadsParamConst863): law 1 abstains
  where our param_assign constant or golden's bound parts from the rule
  (class member; unsized decimal literal typed, ranged or signed; a sized
  decimal literal over 64 bits under a type; a fill chain; a narrower chain
  under a type; a ternary initializer with a based arm), and the drain skips
  a constant whose value, at the constant's width, is not the bound's.
- § boundLitSize863v (R11V863_LITSIZE_OFF): a typed or ranged parameter set by
  a sized decimal literal of another width (`int R = 8'd3`, `[7:0] R =
  4'd3`): golden's bound is the param_assign's INT value at the literal's
  width. J j02 j03 j11 converted; u32_based_init and J j08 (unpacked) closer.
- § ternArmPaConstTrusted863v (R11V863_TERNGUARD_OFF, ModuleEmit.cpp law 2's
  site): law 2 abstains on a value that is not a known non-negative integer,
  on a UINT constant whose digits are not the parameter's value, and on an
  enum-typed parameter.
- § ternCloneRefUnnamed863v (R11V863_CLONEREFNAME_OFF, LawState.h
  ternClone863v, TaskFuncEmit.cpp paramFoldRetTs515's cont_assign arm): the
  clone of law 2 keeps its unnamed reference (golden F f01 f04: no name);
  the base's bare-read copy stays named (F f30).

After the fixes: 0 cells right before and wrong after; 0 cells with a key
neither golden nor the base has; every break above gives the base's bytes or
converts; the implementer's 392 grid cells and 27 cases are byte-identical to
its binary (both views). Converted on my grids, both views: 125 (v2) plus 8
of J; cases under tests/probe/v11u863repro (118), residues under
tools/probe/v11u863repro/cases (33), clauses in CLAUSES.

## Golden's table: a bound reading a parameter (elaborated bound constant)

| value form (parameter) | golden's bound |
|---|---|
| untyped, any literal | the param_assign constant (value, encoding, size) |
| typed/ranged, based literal (`'h`, `'b`, `'o`), sized or not | the param_assign constant (resized to the type) |
| typed/ranged, sized decimal of the type's width | the param_assign constant |
| typed/ranged, sized decimal of another width | INT:v at the literal's width (§ boundLitSize863v) |
| typed/ranged/signed, unsized decimal (`'d`, `'sd`) | INT:v size -1 (ours: param_assign DEC, abstains) |
| an operation, a system call, a ternary of plain literals | the param_assign constant |
| a user function's result | abstains (r11u863 clause) |
| a chain to a fill or to a narrower parameter under a type | golden's param_assign; ours differs (abstains) |

Sites: net, variable, ANSI and non-ANSI port, struct member, unpacked range,
generate if/for, interface: the same table. Typedef, package, generate-local
parameter, function formal/return, a parameter's own range, `[P]` unpacked
size, class member: abstain (residues). Instances: default twice, two tops,
a generate-for instance, a shared typespec, a child override, a defparam
child: per instance, converted.

## Golden's table: a folded Rhs that reads a parameter (K grid)

| Rhs | golden's cont_assign Rhs |
|---|---|
| `P` (bare) | the param_assign value at the Lhs width (UINT:5 size 8), the parameter's span and typespec (base, equal) |
| `1'b1 ? P : 8'd0` | the same constant (law 2: was CMP_FAIL, now equal) |
| `{P}`, `{P, P}` | the reference stays (no constant; base, equal) |
| `P + 1` | the reference stays inside the operation (base, equal) |
| `f(P)` | the reference stays as the argument (STRICT_NOTEQUAL col at the base and after; not this pass) |

## Item answers

- (a) Law 1 is one drain fed by three record sites; it runs at the end of
  drainPaNameCopySrc38 because the instance's param_assign constants are
  written after the bounds. The base encoders (emitBound's arms 109, 82, 48,
  24, 113, 542) still write first and the drain overwrites four fields on
  the cases it records; the base arms still decide every case the law
  abstains on (overrides, operations: boundReduceEnc33; packages; typedefs).
  Law 2 resizes on its own (masks to the Lhs width), it calls none of
  litAtTarget, litAdjustAtTarget843, slAdjustBinConst, srlgAdjustSize. The
  bare-read case of the same golden rule is the base's cont_assign copy; law
  2 is its ternary member, written a second time.
- (b) every predicate word measured in the grids above; my fixes add the
  abstentions golden separates (CLAUSES).
- (c) shared typespec (C c09), two instances with different values (C c05,
  C2 c01 c03), both views, two tops: per instance, every exit 0; the
  recorded constants are erased only after the drain (emitBound's erase runs
  before the record; the save-time sweeps after the drain).
- (e) t_const_overflow_bad, t_math_width, t_gen_defparam: golden wrong
  (5.7.1, 6.20.2, 23.10.1). t_static_elab: ours wrong, confirmed on I
  i6_static_elab (UINT:0 ct 9 for golden's INT:-559038736 ct 7; written by
  the EvalFunc emulation Emu497::runCall under paramActInstVal521).
  t_gen_cond_const: not reproduced on a minimal source (I i7, i8 equal in
  both views).

## Prediction (written before the gate on verified.bin)

probe: regressions=0; only-fresh = the 20 cases of r11u863repro, the 39 of
r11u859repro and the 118 of v11u863repro; surelog: the implementer's 32
conversions, no regression, no other mover; uhdm2rtlil: the 2 conversions
(issue_38, both modes); svtests: no mover.

## Gate (verified.bin; probe surelog uhdm2rtlil svtests; exit 0)

- probe: regressions=0 conversions=0 changes=0 only-fresh=177
  only-committed=0; evidence: runs=143336 deaths=4, all KNOWN (slang v12.3,
  pinned; the base's four), none new.
- surelog: regressions=0 conversions=32 changes=0 (the implementer's 32: fifo,
  param_tern, issue_00867 and 13 Unisim rows, both modes).
- uhdm2rtlil: regressions=0 conversions=2 (issue_38, both modes).
- svtests: regressions=0 conversions=0 changes=0.

As predicted, no other mover.

## Content scan (the gate against the control of the base)

75265 pairs with different bytes: 75025 STRICT_EQUAL, 177 ONLY_SWEEP (the
cases of r11u863repro, r11u859repro and v11u863repro), 2 RAW_STRICT_EQUAL
(probe r11u123canon t07_nested_struct_dag16, svtests tnoc: shared objects in
the raw walk, no field moved), 61 NOT_EQUAL: the 34 conversions and the same
27 open rows as the implementer's scan (12 Unisim rows in both modes,
AzadiRTL testflags, Earlgrey_f49474bc in both modes); svtests none.

## Moved open rows, by object keys against golden (base / ours, new keys)

| row (both modes) | distance base / ours | new |
|---|---|---|
| Unisim FIFO36E2 | 63 / 13 | 0 |
| Unisim FIFO18E2 | 51 / 13 | 0 |
| Unisim RAMB18E2 | 106 / 38 | 0 |
| Unisim RAMB36E2 | 118 / 38 | 0 |
| Unisim IDELAYE3 | 34 / 6 | 0 |
| Unisim ODELAYE3 | 26 / 6 | 0 |
| Unisim PLLE2_ADV | 119 / 115 | 0 |
| Unisim PLLE3_ADV, PLLE4_ADV | 57 / 45 | 0 |
| Unisim RIU_OR | 7 / 3 | 0 |
| Unisim FIFO18E1, FIFO36E1 | 237 / 237 (values only) | 0 |
| AzadiRTL (testflags; default unmoved) | 407330 / 407330 (values only) | 0 |
| Earlgrey_f49474bc (default; keys only, from the kept databases) | 931374 / 931374 | 0 |

Earlgrey's first moved object (base against ours): the bound
`[BufferDepth:0]` of otbn_sec_add_mod (an `int` localparam over an
operation), INT:2 size 64 to 32. Its minimal source (grid M m01, m02, both
views) gives golden INT:2 size 32: toward golden (11 to 9 keys; the
reference golden adds stays, not this pass).

## Landing check (master, land-change 1a)

The pass on the head that holds passes 861, 862, 858 and pass 859 as
verified, the landing binary against that base's, both views, the
accept options on every run.

Held-out cells of the master (`landing/z01` to `z04`, written without
the pass's cases in view):

- `z03` (four continuous assignments whose ternary reads a parameter
  in the taken arm or in the other): not equal on the base (three keys
  only golden has, one only ours), STRICT_EQUAL on the landing binary
  in both views.
- `z01` (bounds that are a bare read of a parameter at ports, nets,
  variables and unpacked dimensions) and `z04` (a child instantiated
  with and without overrides, a localparam of a generate loop): equal
  on the base and on the landing binary, the same bytes.
- `z02` (a localparam and a package parameter read by the bounds of a
  typedef, a struct member, a variable and a function): the base's
  bytes in both views, where the law abstains (a typedef, a package).
  What is left on both binaries: golden binds two references to the
  `int_typespec` of the localparam and gives a constant a
  ref_typespec; ours writes a constant under a range and an
  int_typespec that golden does not.

The landing cells of the earlier passes (270): 268 give the base's
bytes in the definition view and 266 in the elaborated view. v11u823
`z02` moves toward golden in both views (dump distance 142 to 134 and
462 to 454, no object key beyond golden's and the base's). The
others: Surelog dies on v11u771 `z02` and v11u793 `z03` in the
elaborated view (as on every landing), and v11u844 `z04` gives no
database on either binary.

The own cells of this pass and of pass 859 (273): the 138 gated cases
of this pass are STRICT_EQUAL in both views (5 were on the base), the
71 gated cases of pass 859 and its 22 evidence cells give the base's
bytes, and of this pass's 42 evidence cells none is further from
golden. By object keys 90 cell-views are nearer, 456 the same, none
further; no cell holds a key above golden's and the base's count, and
no unreached object is new. No run died.

### The landing gate

One gate for passes 859 and 863, on the landing binary of the two,
all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=209 only-committed=0
    evidence    runs=144062 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=32 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: the 32 conversions of the Surelog stage, the 2 of
uhdm2rtlil and 138 of the fresh probe cases (20 of the implementer,
118 of the verifier), all EQUAL. In both modes: contrib/fifo.v and
ivltests/param_tern.v of Icarus, regression/issue_00867 of
YosysTests, of Unisim DIFFINBUF, DPHY_DIFFINBUF, HARD_SYNC,
HPIO_VREF, IBUFCTRL, IBUFDS_DPHY, IBUFDSE3, IBUFE3, IDDRE1, INBUF,
IOBUFDSE3, IOBUFE3 and OBUFDS_DPHY, and of uhdm2rtlil
sv_elab_issues/issue_38. A row belongs to the pass whose verifier's
gate read it as this gate does: every moved row of the gate has one
such pass. Content scan against the control sweep of the head before
the two passes: 270 databases moved (209 new cases, 61 rows of the
suites), the union of the two verifiers' scans (the 61 rows and 138
of the cases are this pass's).
