# Pass 706, verifier (v11u706repro)

Base 3a027a8e6 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Verified on the implementer's tree as it left it (no rebase).

## Verdict

§ caConstStructMemberSlice706: **ACCEPT-WITH-FIX.**

Before: the law fired only for a packed struct parameter whose value is a
call of a function that RETURNS a pattern, or a literal, or a fill. It left
out every base of the member-by-member builder family (`r.a = x; ...
return r;`, the family of § caAsmMemberSliceFold) and every cell
§ caAsmMemberSliceFold had recorded. That clause (`!asmRefFamilyBase`, `!caMemSelBase`)
is not a boundary golden shows. Golden folds the builder family the same
way: c01, c04, c14, d05 to d11, e01, e03, e05, e06, e09, e10, h01, h03, h04,
h06 and z04 hold golden's fresh BIN with the scope's reference, as f11
does. The plainest held-out cell, z01, refused for exactly this reason.
§ caAsmMemberSliceFold declines nested structs and, on the shared slot, any
Lhs that is not a plain name. So neither law wrote those cells.

After: the law takes every elaborated continuous assignment whose whole
right side is a member chain of the scope's packed-struct parameter whose
value is no assignment pattern, the builder family included, with these
exceptions:
- a plain-name Lhs on a builder base without struct members stays
  § caAsmMemberSliceFold's;
- the builder abstains where its assembly is not golden's. Each case is
  measured: a member written by an assignment pattern, a cast to an enum
  type, an enum constant under an override or relay, or a below-first-level
  write under an override.

These clauses are pairs (B): pattern value (f11 / p01), whole Rhs (f11 / p02),
continuous assignment (f11 / f13), size by Lhs (f19 / p03), operation
under a select Lhs (f18 / f39), builder pattern member (c04 / c03), builder
enum cast (k01 / k02). The rest are named abstentions (A). See CLAUSES here
and the revised tools/probe/r11u706repro/CLAUSES.

## Fixes (switched)

- § caConstMemberFamily706v (`R11V706_FAMILY_OFF`, src/ModuleEmit.cpp,
  module record site): it lifts the builder-family clause and takes over
  § caAsmMemberSliceFold's records whose Lhs is not a plain name. The builder
  folds only when every member value in the builder is one whose assembled
  bits golden shares with ours. Those values are formal arguments, literals,
  selects, unary and binary operators, concatenations, replications and
  casts that are not to an enum type. An enum constant counts only when the
  parameter is neither overridden nor relayed. A write below the first member
  level also counts only then. A struct-typed leaf folds for the builder
  family: golden binds the member's own struct typespec (c01, d06, z01 u0).
  For a pattern-returning function it stays the implementer's abstention (f20).
- § caConstMemberVarSelParent706v (`R11V706_VARSELPARENT_OFF`,
  src/UhdmExporter.cpp, drain): a var_select Lhs (`q[1][3:0] = CFG.y`) of the
  elaborated cell left the part-select bounds without a parent. idnew found
  12 such objects in e03, e05 and e06. The implementer's own law has the
  same defect on a pattern-returning function (j01: 2 objects beyond golden
  removed in each mode). Golden parents them at the part_select.

## Held-out cells

There are 47 cells under cases/V and 7 equal cases under
tests/probe/v11u706repro/cases/V. The cells cover:
- builder with nested members;
- whole, pattern and nested writes;
- default, override, localparam and top parameter;
- generate-for of three and a relay through a middle module in a
  generate-for;
- Lhs part, bit, var-select, concatenation, struct member and net declaration;
- enum, int unsigned, signed, 40-bit, 72-bit and packed-array leaves;
- casts and binary operators in the builder.

Each is run in both modes against golden, the base (pristine) and the
verified binary.

| | elab | default |
|---|---|---|
| cells further from golden (order-free distance) | 0 | 0 |
| lcobjects FLAG (key above golden and base, more missing, more beyond, new unreached) | 0 | 0 |
| slang error / Surelog SNT or ERR | 0 | 0 |

Per cell, the cont_assigns that differ from golden, base to verified (elab):
- z01: 20 to 14;
- z03: 13 to 11;
- z04: 15 to 0;
- c01, c04, c14: 3 to 0;
- d05: 4 to 0;
- d07: 6 to 0;
- d11: 4 to 0;
- e03, e05, e06, e09, e10: 15 to 0;
- f_mw_partsel, f_mw_concat, f_mw_member, f_mw_bitsel: 1 to 0;
- h01, h03: 1 to 0;
- h04, h06: 2 to 0.

Where the law abstains, the bytes equal the base's: c02, c03, c13, d09,
e02, e04, e07 and e08.

## Residues

Each is named in CLAUSES:
- z01: u1 is an override of a nested-write builder: golden folds its quirk
  bits, our value differs. u2 is a pattern override, golden's other arm.
  wlo is a net declaration assignment. `CFG.a[7:4]` is a select at the end
  of the chain.
- z02: the interface (f34's residue). Every module read is already equal.
- z03: `A.i` is a signed int leaf. `A.arr[1]` is a select. F is a
  conditional value. In u1, golden keeps the default's bits under the
  override (enum constant `r.e = E2`).
- The builder bodies themselves differ from golden before this law. These
  are the leftover constants of the function's own statements. So no
  builder cell is equal, and all of them are residue cases here.

## Switch-off identity

81 cells times 2 modes = 162 runs:
- `R11U706_OFF=1` and `R11U706_CONSTMEMBER_OFF=1` write the pristine
  binary's bytes in 162 of 162 runs.
- `R11V706_FAMILY_OFF=1` with `R11V706_VARSELPARENT_OFF=1` writes the
  implementer's bytes in 162 of 162.
- `R11V706_FAMILY_OFF` alone writes the implementer's bytes in 162 of 162.

## The converting row

uhdm2rtlil pkg_struct_param_default_const_function: STRICT_EQUAL on the
verified binary in both modes (870 and 780 objects). Its default-mode
database is byte-identical to the implementer's gate database.

## Predicted movers (written before the gate)

- uhdm2rtlil: pkg_struct_param_default_const_function, default and
  testflags, to EQUAL. No other conversion. The rows whose content can
  move are those with a member-by-member const function and a select,
  concatenation or member Lhs, or a nested struct.
- surelog: none.
- svtests: none.
- probe: only-fresh = the implementer's 24 cases plus these 7, all EQUAL.
  No existing case changes.

## Gate (verified binary, probe surelog uhdm2rtlil svtests; exit 0)

| Stage | regressions= line |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=31 only-committed=0` (the 24 cases of r11u706repro and the 7 of v11u706repro, all EQUAL) |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

The movers are `CONVERSION pkg_struct_param_default_const_function` in
default and in testflags, CMP_NOTEQUAL to CMP_EQUAL. That is the
prediction above, and nothing else moved.

## Content scan against the control sweep of 3a027a8e6

234 pairs moved content:
- 199 NOT_EQUAL, 4 STRICT_NOTEQUAL, 31 ONLY_SWEEP (the new probe cases) and
  4 RAW_STRICT_EQUAL;
- outside the target's two pairs, none is a row the pass moved.

Each one was rerun with the base binary in this worktree:
- the 45 suite rows (ibex, prim_lfsr_perm, ApbSlave, MiniAmiq, Scoreboard,
  SeqDriver, SimpleUVM, both modes) are byte-identical, 45 of 45;
- Tnoc (RAW) is byte-identical in both modes;
- the probe case r11u123canon t07 (RAW) is byte-identical;
- 16 sv-tests rows, a spread sample of the 157, read STRICT_EQUAL under
  `--canon-fullname 2`, 16 of 16.

They are checkout-path noise. No open uhdm2rtlil row had its database bytes
moved by the pass, so a downstream verdict can move only on the target.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 702 to 707 (the
state header merged by taking both sides whole; the sources
applied without a conflict), built in the main tree, against the
binary of that head. Four held-out cells (`landing/`) and the six
cases of the three clause pairs, default and `-elabuhdm`: every run
exits 0, no cell is further from golden than the base by
order-free distance, none holds fewer of golden's objects or more
objects beyond golden, no key stands above golden's and the base's
count and the object lists flag nothing. Distance of the dumps to
golden (base to patched; golden's objects missing; objects beyond
golden), default mode, then the elaborated mode:

| cell | default | elaborated | verdict |
|---|---|---|---|
| z01 a child whose struct parameter defaults to a builder call, overridden by another call and by a pattern, nested members | 5854 to 5688 (823 to 797; 28 to 28) | 5824 to 5658 (819 to 793; 78 to 58) | CMP_FAIL |
| z02 a package parameter, a localparam, a generate block and an interface | 2089 to 2089 (301; 8) | 2097 to 2097 (301; 9) | CMP_FAIL, the base's bytes |
| z03 member kinds (enum, signed, wide, array) and value kinds (fill, cast, conditional) | 7485 to 7435 (1051 to 1043; 57 to 57) | 7502 to 7450 (1051 to 1043; 96 to 90) | CMP_FAIL |
| z04 member chains and left-side shapes (bit, part and variable selects, concatenations) | 6725 to 5765 (986 to 818; 61 to 61) | 6817 to 5857 (992 to 824; 157 to 67) | CMP_FAIL |

The four cells stay not equal on the residues the pass names: the
builder function bodies differ from golden before this law runs
(z01, z03, z04), and z02's module reads were equal already, its
interface is the named residue. z01 was the cell on which the
implementer's law did not fire; with the verifier's widening it
moves. The clause pairs read as the laws state: the plain case
and both cases of the var_select pair go from CMP_FAIL to
STRICT_EQUAL in both modes.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil pkg_struct_param_default_const_function
converts (default and testflags); 31 new probe cases, all EQUAL;
Surelog, the downstream stage and sv-tests: no mover. Content scan
against the sweep of the previous head: that row only; every other
database is identical.
