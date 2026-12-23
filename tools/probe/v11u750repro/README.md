# Pass 750, verifier (v11u750repro)

Adversarial verification of tools/probe/r11u750repro (the Earlgrey_0_1 row,
six laws), on base da0f33232 with the implementer's patch, Surelog and UHDM
v1.96. Clause table: `CLAUSES` here (the implementer's table stands, with
one pair replaced, see below). Cases: equal ones under
tests/probe/v11u750repro/cases (114, STRICT_EQUAL in both modes), the rest
under tools/probe/v11u750repro/cases (102: residues and pairs' other sides).

## Verdicts

| law | verdict |
|---|---|
| § selectActualStopsRun750 | holds; residue: member selects (S s01 to s03) |
| § constOpArgBare750 | holds; its package clause replaced by a one-property pair (K k2_pk_second_add against k2_mod_second_add); residue: module functions with other operators than `+` (golden bare, law abstains) |
| § lhsAncestorOneHop750 | holds; residue: a net two blocks out (F f2f) |
| § ternArmUintKept750 | holds; residues: arms the law does not take (G mul, neg, nested, paramarm, shr, range at depth 512) |
| § phantomSelfReadKeepsImportTs750 | BROKE on packed vectors (the master's x03): fixed by § phantomFoldReadTs750v (`R11V750_PHFOLDTS_OFF`) |
| § ancestorLhsRebind750 | holds (default view, as golden); residue: a parent localparam of the name (J q12) |

## The row

Earlgrey_0_1, verified binary: default STRICT_EQUAL 2173945 objects,
testflags STRICT_EQUAL 1343911 objects (uhdm-cmp 0, strict 0, both modes);
the databases are byte-identical to the implementer's final binary. With
`R11U750_OFF=1` both databases equal the base's bytes. Each law switched off
alone brings the row back to not equal in the default mode:

| switch | default mode, first divergence |
|---|---|
| R11U750_SELACTSTOP_OFF | NOT_EQUAL: prim_cipher_pkg sbox4_32bit, a stamped body literal (330:18) |
| R11U750_CONSTOPARG_OFF | NOT_EQUAL: a call argument's typespec (108:87 against the formal's) |
| R11U750_LHSONEHOP_OFF | NOT_EQUAL: prim_present gen_round data_state_sbox Lhs bound two blocks out |
| R11U750_TERNARMUINT_OFF | NOT_EQUAL: u_ram1p_ram_main Aw INT:14 against UINT:14 |
| R11U750_PHSELFREAD_OFF | NOT_EQUAL: usbdev_reg_pkg NEndpoints phantom (package against null) |
| R11U750_ANCLHSBIND_OFF | STRICT_NOTEQUAL actual (fifo_empty under u_hmac) |

In the testflags mode SELACTSTOP, CONSTOPARG, TERNARMUINT and PHSELFREAD
off each read NOT_EQUAL; LHSONEHOP off moves bytes and stays
STRICT_EQUAL; ANCLHSBIND off gives the same bytes (the law is default-view
only). `--parent 3` on the verified databases: 12398 (default) and 11262
(testflags) objects with another parent, as the implementer measured; with
every law off the row stops at stage 1, so the count is read with one law
off where the row still reaches the field pass: ANCLHSBIND off (default)
12398 parent plus 4 actual, LHSONEHOP off (testflags) 11262. No law adds a
parent difference.

## The break and the fix: § phantomFoldReadTs750v

The master's held-out cell cases2/x03 went further from golden with the
pass: the law gave the phantom of `localparam logic [3:0] Mask = rp::Mask;`
the package's vector typespec, where golden's phantom value (the constant
that a module-level `assign s = Mask;` folds and shares) refers to a
span-less copy of the own type. Golden's rule, on one-property pairs
(grids W, V, T, U, X, Y, Z; 150 cells, both modes):

- a packed own type (logic, bit, reg, signed vectors; for an untyped own
  parameter the package parameter's type) whose name a continuous
  assignment folds as a constant (bare, `1 + N`, `N[3:0]`, a concatenation
  with literals, `$bits(N)`), or which a child instance receives bare on a
  port (`.p(N)`): span-less copy (W w06 against w07, w05 against w11, T t01
  against t02, V v_untyped_vec_bare against _netop);
- int-family own types, scalar types, typedefs of int: the package
  typespec in every fold (W w03, V v_logic_bare, v_untyped_int_bare);
- no fold (an operation with a net, a read only in a procedural block, a
  range, no read): the package typespec, the law's case.

The base writes the span-less copy through the own value's typespec in the
whole-fold cases. The fix keeps the law's decision until just before the
save: the self-read phantom takes the base's steps at emit time, the
design-final drain hangs the package typespec under the phantom's package
reference as the law's reparent does, and at the save the law applies only
where the phantom's typespec is not span-less (a fold retyped it otherwise:
abstain, base bytes, the reparent undone). Two emit-time abstentions where
the base does not write the copy: a packed own parameter whose bare name a
port receives, and an untyped own parameter over a package vector that a
constant continuous assignment reads. x03 now reads STRICT_NOTEQUAL `file`
in both modes (base CMP_FAIL), keys default 541/529/531 and testflags
561/541/543 (golden/base/verified), no key above golden's and the base's.

Residue of the fix (law abstains, the base's bytes): U u09 (a ternary over
the vector with a net arm: golden keeps the package typespec, the base
retypes); the span-less copies the base writes beyond golden's in the fold
cases (STRICT_NOTEQUAL `file`, W w01, w05, w06, w13, w14, w16 to w18, V vec
and untyped vec bare, T t01 and t08, Y y07, y09, y10, y12, Z z03, z04, z06,
z07).

## Other attacks (item by item)

- x02 (two laws): default CMP_FAIL to STRICT_EQUAL 703, testflags equal
  before and after (701). The testflags bytes differ in one place per
  instance: the listed (weak) copy of the two-hop Lhs
  `work@top.u_a.g1.g2.g3.a1` (and u_b's) loses its vpiActual; the base
  bound it to `g1.a1`, golden's copy has no vpiActual, as ours now
  (§ lhsAncestorOneHop750; the elaborated tree's copy stays bound, as
  golden's). Grid J (q01 to q15): the rebind
  holds for a parent variable, net, declaration-assigned wire, output and
  input port, wider namesake, two instances, a generate-loop instance, two
  parents of which one has the namesake, a select Lhs; a procedural target,
  a sibling's namesake and a vector part-select Lhs stay unbound to the
  parent and equal; the elaborated view is equal on the base and unchanged
  (golden's elaborated view keeps the own local). The default-view binding
  is golden's quirk against IEEE 1800-2017 23.9 (the child's own variable is
  meant); minimal source J q01 (`ch` with `logic fe;` in a generate block,
  `top` with `logic fe;`): golden's Lhs `fe` in `u.g1` binds `top.fe`.
  Grid F: two hops through loop/if, case, else, an operation and an
  unnamed block convert; one hop and literal or select forms stay equal.
- x01: nearer (default 36 to 28 dump lines, testflags 641 to 633); the only
  change is the ternary kind (INT to UINT). What stays: `assign xa = '0;`
  and the like (golden decompile 0 at sizes 1, 6, 8, ours '0 at 4, 14, 12,
  the same on the base: an older cause) and the order of the int typespecs
  of the weak list.
- § selectActualStopsRun750, grid S (17 cells): converts a nested call,
  a constant first argument with a range second, a generate if, a generate
  loop index with a range, an indexed part-select with a signal index, an
  unpacked memory element, two instances; an operation around the call and
  two calls in a concatenation convert the testflags mode (default
  `type`, another cause); `initial`, an input range and element twins are
  equal before and after. Member selects stop in golden and the law
  abstains (residue). Of the 29 older probe conversions none comes from
  this law (below).
- § ternArmUintKept750, grid G (40 cells): integer, int, int unsigned and
  logic [31:0] returns with a literal against a clog2 arm, two clog2 arms,
  a literal against an addition, depth 1 and 512, a parameter port default
  convert; residues as in the table.
- § constOpArgBare750, grid K (36 cells): under a package function every
  operator of the law converts in the first and the second position, with a
  localparam operand and in one-argument functions; a division is a residue.
  Under a module function golden stamps `P + 1` and leaves `P - 1`, `P * 2`,
  `~P`, `P << 1`, `-P`, a literal operation, a sized operation and a division
  bare: the law abstains there (base bytes, residues K k2_mod_second_*).
  So "package callee" is not golden's whole rule; it is the law's narrowing
  to where it is proved, and the module side is a named abstention.
- The 31 probe movers of the implementer's gate (29 conversions, 2
  changes): with the verified binary each gives the implementer's bytes, and
  exactly one switch alone gives the base's bytes back: ANCLHSBIND for the
  r10earl98, r10vearl98, r10vearl113, r10vearl118 and r11u198 cases (14;
  default mode only), PHSELFREAD for r11u264 P p06, p15 and the 10 v11u264
  VQ cases, CONSTOPARG for v11u232 FX fx01, fx20, fx24 and v11u266 VA va02,
  va03, TERNARMUINT for r10earl63 c2_head63.

## Switch-off identity

On 368 cases (the implementer's 149, the verifier's 216, the master's 3),
both modes: `R11U750_OFF=1` (with and without `R11V750_OFF=1`) gives the
base's bytes in every run; `R11V750_OFF=1` gives the implementer's final
binary's bytes in every run. The verified binary differs from the
implementer's only in the 40 cells where § phantomFoldReadTs750v abstains;
in 34 of them it gives the base's bytes, in the other 6 (x03, Y y01 to
y05) the law holds on the int namesakes beside the abstaining vector. On
1176 cases of the neighbouring passes (547, 264, 276, 645, 571, 497, 98,
63, 723, 38, 643, 737, 740, 743, 745, 746, 748, 749) the verified binary
gives the base's bytes in both modes except the 12 phantom conversions of
the implementer's gate (r11u264 P p06, p15, v11u264 VQ).

## Predicted movers (written before the gate)

- probe: the implementer's 31 movers (29 conversions, 2 changes toward
  golden: r10earl98 g3_rhs98, r10vearl118 v2_fenceface); only-fresh 240
  (the implementer's 126 cases and the verifier's 114).
- surelog: Earlgrey_0_1 default and testflags, CMP_NOTEQUAL to
  STRICT_EQUAL.
- uhdm2rtlil: none (ibex_top and ibex_top_tracing the base's bytes).
- svtests: none.

## Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`)

Exit status 0.

- probe: `regressions=0 conversions=29 changes=2 only-fresh=240
  only-committed=0`; the 31 movers are exactly the implementer's (same
  rows, same new statuses); every fresh case EQUAL.
- surelog: `regressions=0 conversions=2` (Earlgrey_0_1 default and
  testflags, CMP_NOTEQUAL to CMP_EQUAL/strict equal).
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0`.

Movers as predicted.

Content scan against the control sweep of da0f33232: 273 moved pairs = the
240 new cases, the 31 probe movers and the two Earlgrey_0_1 databases;
two more read RAW_STRICT_EQUAL (r11u123canon t07_nested_struct_dag16 and
the sv-tests row generated/tnoc): on both the base and the verified binary
give the same bytes locally (both modes for t07), so no open row's content
moved by this pass.

## Landing check (master, land-change 1a)

The verified patch was written on the head before passes 747, 749,
745 and 751 and is landed on the head after them. The three-way
merge left one file to resolve, `src/law/LawState.h` (every pass
appends its state; every section kept); the line counts of all six
sources equal the patch's. On the landing binary, against the
control binary of the head, both modes, every run exits 0:

- The 365 cases of this pass (implementer's and verifier's, equal
  and residue): the landing binary gives the verified binary's
  bytes on every one, in both modes.
- Earlgrey_0_1 on the landing binary against the cached golden:
  `uhdm-cmp` exits 0 with no output and the strict comparator reads
  STRICT_EQUAL in both gate modes (2173945 and 1343911 objects).
- One pair cell of each of the seven laws: five read STRICT_EQUAL
  where the control does not (the rebind cell in the default mode;
  the elaborated view is equal before and after with the same
  bytes), `f07` reads STRICT_EQUAL before and after, and `w06`
  (the fold of a packed-vector namesake) gives the control's bytes,
  as the verifier's abstention intends.
- Three held-out cells of the master (`landing/z01` to `z03`:
  package function calls with select and operation actuals;
  assignment targets in ancestor blocks and with a namesake in the
  parent; a localparam named like an imported package parameter):
  `z01` is nearer golden and not equal (an older cause: the size
  of a fill constant), `z02` converts in the default mode and is
  equal before and after in the elaborated one, `z03` moves from
  CMP_FAIL to STRICT_NOTEQUAL on `file` in both modes. No cell
  holds fewer of golden's objects than the control and no reached
  key stands above golden's and the control's count.
- Eight held-out cells of passes 745, 748 and 751: the control's
  bytes in both modes.
- Our run of Earlgrey_0_1 with the test's flags took 165 s alone
  and 190 s beside other work on this machine, against the
  harness's limit of 180 s (the default mode takes 21 s). Stack
  samples put about four fifths of that time in one older drain
  (`memReadCopyDrain274`); nothing of this pass. A gate under load
  can read TIMEOUT on that row.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. Surelog suite: Earlgrey_0_1 converts in both modes
(CMP_NOTEQUAL to CMP_EQUAL with the strict comparator equal); in
this sweep our run with the test's flags ended inside the limit.
Probe: 29 older cases convert (the Earlgrey cells of passes 63,
98 and 113 and their verifiers', two ancestor-namesake cells of
pass 198, the import-shadow cells of pass 264 and its verifier,
the call-argument cells of the verifiers of passes 232 and 266),
two change and stay open (r10earl98repro g3_rhs98: `actual` to
`line`; r10vearl118repro v2_fenceface: two `actual` differences
fewer), 240 new cases read EQUAL. uhdm2rtlil, downstream and
sv-tests: no row moved. Content scan against the control sweep:
the two Earlgrey_0_1 rows, the 31 probe movers, the new cases, and
nothing else: as the verifier predicted.
