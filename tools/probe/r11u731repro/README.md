# Pass 731 (implementer): a struct type passed to a child's type parameter

Base: the scratch base 47c7f0905 (head fb7c48180 plus pass 725's verified
patch).  Targets, in the brief's order: StructParamPatternChildOverride (s),
TypeParamMemberAccess (s), ibex_cs_registers (u), ibex_if_stage (u).

**Result: StructParamPatternChildOverride reads STRICT_EQUAL in both modes**
(default 700 objects, testflags 610 objects; base STRICT_NOTEQUAL `fullname`
in both).  The other three rows are not moved (their databases are
byte-identical to the base's); their first causes are below.

## Table by cause

Direction: golden (Surelog) first, ours second.  Distances: order-free dump
distance (multiset of dump lines, indentation and file paths stripped) and the
key distance (object keys kind, name, line, parent kind that golden and ours do
not share, idlist).

| Row | Mode | What differs (first divergence first) | Cause | Taken |
|---|---|---|---|---|
| StructParamPatternChildOverride | both | 1. the definition's and the elaborated `type_parameter work@top.it_t`: its struct's member references `work@top.INT.S_SW` / `work@top.INT.M_SW` against ours `S_SW` / `M_SW` | the body `localparam type it_t = struct packed {..}` is named again in `child #(.it_t(it_t), .INT(INT))`; pass 167's parent half abstains on any second name, so the struct stayed unparented and its member refs bare.  Golden keeps it at the last value parameter declared with the type (`INT`) | yes: § tpOvrArgNotAUse731 |
| | both | 2. the elaborated child's `param_assign INT` pattern operation: its struct copy spans `11:26-11:32` (the `struct` keyword) against ours `11:26-11:97` | the copy of a parameter declared with an overridden type parameter whose type is an anonymous struct default took the whole struct's span (the span a typedef's copy keeps) | yes: § tpOvrAnonCopyAtKeyword731 |
| | both | 3. (after 1 and 2) `type_parameter work@top.dut.it_t`: member references `work@top.dut.it_t.S_SW` against ours `work@top.INT.S_SW` | the first version of law 1 also parented the ELABORATED listing's object, which pass 709's relay law hands to the child's type parameter; the law now runs on the definition listing only | yes (the clause "definition listing only") |
| | | after: STRICT_EQUAL both modes; order-free 203 -> 201 (both modes), keys 58 -> 58 (the rest is unreached and weakly referenced objects neither comparator reads; the key count is unchanged because the law parents an existing object) | | |
| TypeParamMemberAccess | both | 1. `module_inst work@is` (definition listing, shared with the elaborated `u_is`): `assign fwd = '0;` constant `vpiSize:8` against ours `56` | **Surelog's value contradicts IEEE 1800-2017**: `fwd_t` is `struct packed { logic [3:0] st; entry_t [3:0] sbe; }` with `entry_t` overridden by a 13-bit struct, so `fwd` is 56 bits and `'0` fills 56 bits (11.3.3 / 5.7.1); golden sizes a struct member written `T [n]` by the type parameter's DEFAULT (`logic`: 4 + 4 = 8) and the elaborated assignment shares that constant.  Minimal source: tools/probe/r11u731repro/cases/E/e01 (golden 8, LRM 12); e10 (default `logic [2:0]`: golden 16 = 4 + 4*3, the default again); e11 (`T [2:0]`: golden 7); e06 (a bare member `T sbe`: golden 6, the override's width, LRM-right, ours equal); e02 (no override: equal) | **left** (a value golden's evaluator writes against the LRM; not written) |
| | | distance on the base: order-free 138 (default) / 183 (testflags), keys 20 / 26; the chain behind cause 1 was not read (uhdm-cmp stops there and the cause is not taken) | | |
| ibex_cs_registers | default | 1. the header parameter `parameter logic [PMP_ADDR_MSB:0] PMPRstAddr[...]`: the bound `PMP_ADDR_MSB` (a package parameter read bare through the module's header import) golden folds to `UINT:33`, size 32, with a reference to a copy of the package parameter's `int_typespec` (instanced at the package); ours keeps a `ref_obj` | a bare package parameter in a header parameter's packed range.  Minimal case (not in the patch, scratch): `package pk; parameter int unsigned MSB = 33; endpackage module m import pk::*; #(parameter logic [MSB:0] R = '0) (output logic [MSB:0] o); assign o = R; endmodule` reads CMP_FAIL at the same object.  Not pass 729's `LfsrWidth-1` (that one is a reduced operation folded to INT at the parameter's span) but beside pass 723's ground | not taken (row 1545 keys from golden; the brief allows the ibex rows after row 1 converts and the time went to row 1's grid) |
| ibex_if_stage | default | 1. `ibex_dummy_instr`'s range `[LfsrWidth-1:0]` of `RndCnstLfsrSeed`: golden `INT:31` size 64, ours the operation | pass 729's ground (`LfsrWidth-1` folded to INT at the parameter's span, the widening of pass 723's law): left as the brief says | not taken (2416 keys from golden) |

Causes shared between rows: none of the four rows shares a cause with another.

## § tpOvrArgNotAUse731 (src/ParamEmit.cpp, at pass 167's registration; switch R11U731_OVRARGNOTUSE_OFF)

Golden's rule: a type parameter whose type is its written anonymous packed
struct or union default, declared in a module body (`localparam type T = struct
packed {..}`), keeps that one object at the last value parameter declared with
the type (`localparam T P`), or at its own type parameter when there is none,
also when the type is passed to an instance's parameter (`child #(.it_t(T))`,
`#(T)`, `#(.W($bits(T)))`).  Pass 167 counted every identifier of the body and
abstained on any name beyond the declaration and the value parameters; a name
inside a parameter value assignment is not a use that moves the struct
(Surelog compiles the override against the child's type parameter, which gets
its own copy).  The law subtracts those names, in the definition listing only.

Clauses: tools/probe/r11u731repro/CLAUSES.  Pairs:
- C/c01 (`child #(.it_t(T)) dut`) against C/c02 (`T v;` on the same line):
  golden's struct at `P` against at the net `v`.
- C/c06 (`child #(.it_t(T)) dut`, no value parameter) against C/c14 (`child
  dut`): golden writes the child's own copy `work@top.dut.it_t.a` only with the
  override; ours, with law 1 on the elaborated listing too, parented that copy
  at `T` (the first build, cells f01 and f03 left STRICT_EQUAL: caught on the
  grid before any gate).

Coverage of the two laws together (grids g1 and g2: 47 cells; golden differs
from the base in 34; 18 of them read STRICT_EQUAL on the final binary in both
modes, 12 more move nearer golden, none moves away, none of the 13 cells equal
on the base moves): C/c01, c03 (positional), c06, c07 (`$bits(T)` in
another parameter's override), c08 (two value parameters: the last wins),
c09 (a header `parameter type`), c10 (a relay through a middle module), c11
(an instance in a generate-if), f02 (the type in an instantiated module, not a
top), D/d01, d04, d05, d11 (with law 2).  Open after the law, nearer golden
than the base in every one (dump distance gn < gp in both modes): R/c04, c13
(two and three instances), c05 (a generate-for of three), a08, a10 (a child
signal of the type), d03, d07, d10 (two, three and a loop of instances with
the pattern parameter).

## § tpOvrAnonCopyAtKeyword731 (src/ParamEmit.cpp, mintParamOpClones; switch R11U731_OVRCOPYKW_OFF)

Golden's rule: every copy of an anonymous struct or union written as a type
parameter's default spans its `struct` / `union` keyword (pass 146 for the
type parameter, pass 167 for the defining module's value parameters).  The
elaborated pattern copy of a CHILD's value parameter declared with a type
parameter that the instance overrides with such a type (`child #(.it_t(T),
.INT(P))`) spanned the whole struct, the span a typedef's copy keeps.

Pair: D/d01 (`localparam type T = struct packed {..}`: every copy 5:23-5:29)
against R/d02 (`typedef struct packed {..} T;` on the same line: every copy
the typedef's 5:11-5:58).  Abstention: R/d08 (the child's type parameter at its
own default, the value parameter overridden by a pattern: pass 167's ground,
whose span is already golden's).

## Objects (idnew, both modes, every grid cell)

One key rises above golden's and the base's count, in every cell where law 1
fires with a value parameter: `struct_typespec '' ^parameter 'P'` (2 against
golden 1, base 1).  It is not a new object: the base had the definition's
struct unparented (`^-`) beside the parameter's own copy at `P`; the law
parents the first at `P`, which is golden's place for it.  Golden has the two
as ONE object (the parameter's reference binds the type parameter's struct);
the base writes two objects in the same way where no override names the type
(cell a01, STRICT_EQUAL on the base: 2 at `P`).  No cell gains an object
neither golden nor the base has; total object counts are unchanged.

## Grid and neighbours

Grids (scratch, both modes, cell runner): g1 (16 cells), g2 (31 cells).  Every
cell in both modes: exit status 0 of our binary where slang accepts the
source (c15 and b02 are slang errors and were dropped), no `SNT:` / `ERR:`
in Surelog's logs.  Switch-off identity: `R11U731_OFF`, and both law switches
together, give the base's bytes on all 60 grid cells in both modes (120 runs).

Neighbour families (passes 35, 45, 47, 146, 152, 160, 167, 273, 278, 577,
611, 637, 691, 698, 709, 725 r11u and v11u, tests and tools, plus every
r10rgg / r10vrgg family: 2674 case directories, both modes): no database
differs from the base's.  The whole probe tree (55429 case directories, both
modes): see "Gate" below.

## Surelog against IEEE 1800-2017 (for the master's record; nothing filed)

`'0` assigned to a signal of a module struct typedef whose member is written
`T [n]` with `T` an overridden type parameter: golden sizes the constant by
`T`'s default, not by the override (11.3.3, 6.20.3).  Minimal source
tools/probe/r11u731repro/cases/E/e01:

    module m #(parameter type T = logic) (output logic [7:0] o);
      typedef struct packed { logic [3:0] st; T [3:0] sbe; } f_t;
      f_t f;
      assign f = '0;          // golden vpiSize 8, LRM 12
      assign o = f[7:0];
    endmodule
    module top(output logic [7:0] o);
      m #(.T(logic [1:0])) u (.o(o));
    endmodule

## Predicted movers (written before the gate)

- surelog stage: StructParamPatternChildOverride, default and testflags:
  STRICT_NOTEQUAL -> STRICT_EQUAL (conversions).  No other suite row expected.
- uhdm2rtlil stage: none expected.
- probe stage: the 19 new cases of tests/probe/r11u731repro (only-fresh,
  EQUAL); no other probe case moves (the whole-tree byte comparison above).
- sv-tests (not run by the implementer): none expected; a row with a body
  `localparam type` struct passed to an instance would move toward golden.

## Gate (final binary, stages probe, surelog, uhdm2rtlil; exit status 0)

- probe: regressions=0 conversions=1 changes=0 only-fresh=179.  The 19 cases
  of this pass are only-fresh and EQUAL; the other 160 only-fresh cases and the
  conversion v11u572repro/cases/AT/at06_typeparam_byte are pass 725's (in the
  base, not yet in the committed baselines; the control sweep of the base reads
  them the same).
- surelog: regressions=0 conversions=4: StructParamPatternChildOverride
  default and testflags (this pass, as predicted); LocalParamShadowsImport
  default and testflags (pass 725's, EQUAL in the base's control sweep too).
- uhdm2rtlil: regressions=0 conversions=2: local_param_shadows_import default
  and testflags (pass 725's, EQUAL in the control sweep too).
- Movers against the prediction: exactly the predicted row and cases; every
  other mover is the base's own against the committed baselines.

Before the gate, the whole probe tree (55429 case directories, both modes)
gave the base's bytes on this binary.

Content scan against the control sweep of the base (our databases against
ours): content moved in 21 pairs: StructParamPatternChildOverride default and
testflags (STRICT_NOTEQUAL fullname: the conversion) and the 19 new cases
(ONLY_SWEEP); every other pair STRICT_EQUAL (one RAW_STRICT_EQUAL).

No independent verifier has run yet (the master assigns one).
