# Pass 664, verifier (v11u664repro)

Base 8ad517f19 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
The implementer's patch (written on 57c6cb88c) applied with `git apply -3`;
src/law/LawState.h merged, both sides kept. Verified binary: the build of
this tree (md5 in the report). Goldens are Surelog v1.96's.

## Verdict per law

| Law | Verdict | What broke | Fix (switch) |
|---|---|---|---|
| § topPortInitNoHighConn664 | ACCEPT-WITH-FIX | an INPUT with a default value (`input logic p = 1'b1`) at the top lost its HighConn; golden keeps it (q01, t04, the master's q09) | § topInputDefaultKeepsHc664v (`R11V664_INPUTDEF_OFF`): the law holds for the other directions |
| § portInitAssignRhsLiteral664 | ACCEPT | nothing; 19 of 30 literal-form cells convert, the rest are other rules (abstentions below) | none |
| § tfSigningOnlyFormalTyped664 | ACCEPT-WITH-FIX | a HEADER formal with a signing keyword and no direction (`f(signed b)`, `f(input logic a0, signed b)`, `f(input a0, signed b)`): golden gives it the previous formal's typespec or none; the law minted one at the keyword (h31 and h38 left STRICT_EQUAL; h19, h32, h35, h37 added an object golden lacks) | § tfSigningNoDirHeaderAbstains664v (`R11V664_NODIRFORMAL_OFF`): the law abstains when the formal's type syntax stands in a header port with no direction keyword (its followers with it) |
| § ansiNoDirNetPortTyped664 | ACCEPT-WITH-FIX | (1) the retirement of law 420 is golden's for `wire`, `tri`, `wand`, `wor` (and `uwire`, which slang rejects) only: `tri0`, `tri1`, `triand`, `trior`, `trireg`, `supply0`, `supply1` still lose their type in v1.96 (seven cells left STRICT_EQUAL); (2) a port with an unpacked dimension reached objects beyond golden (array_typespec at the declarator, golden at the keyword; under --elabuhdm one ref_typespec per port more), the master's n07 | § ansiNoDirNetKindTyped664v (`R11V664_NETKIND_OFF`): law 420 keeps the seven keywords; § ansiNoDirUnpackedAbstains664v (`R11V664_UNPACKED_OFF`): law 420 keeps a header with an unpacked dimension and its bare followers |

Surelog's source shows the keyword boundary of fix 1: CompileHelper.cpp's
ANSI port compile takes `typed_no_dir` for `paNetType_Wire`, `_Tri`,
`_Wand`, `_Wor`, `_Uwire` only; any other net header goes to the last
branch, which reuses the previous port's type (so a `tri1` header AFTER a
typed port is typed in golden by the previous port's typespec: residue
k2_wiretri1). Golden judged every clause on the K row (one keyword per cell).

## The evaluator-reach clause (note 4)

Golden has NO boundary at the evaluator's reach. A signing-only formal is
typed at its keyword (an unparented logic_typespec, vpiSigned for `signed`)
whether the function is reached from a continuous assignment (f06, h04,
h21, h23, h29, the master's s02), called procedurally (h05, h07, h24, h26,
s07), never called (f05, h06, h11-h18, s03), a class method (h08, h28), an
interface's function (h27) or a package function (h09, h30, s06): the
formal's objects are the same on both sides of each pair (f05/f06,
h05/h04). The clause in the code is where the BASE drops the type (its
§ bareFormalTsReached branch); on the reached branch the base's evaluator
road already writes golden's typespec (h04, h09, h21, h23, h29, s01, s06,
s08 equal on the base). So the clause partitions our code, not golden, and
the law plus the base road together give golden's rule on both sides. The
implementer's CLAUSES line is reworded to say so. Golden's real boundary on
the formal is the direction keyword of a header formal (fix above): pairs
h33/h19 (`input logic a0, input signed b` / `..., signed b`), h39/h31.

## Older laws (note 5)

| Law | What is left | Pair (its own cases, or this pass's) | Its cases that moved |
|---|---|---|---|
| § ansiNoDirNetPortUntyped420 | retired for `wire`/`tri`/`wand`/`wor` headers and their bare followers, and for none else: it still holds for `tri0`, `tri1`, `triand`, `trior`, `trireg`, `supply0`, `supply1` headers (first in the list or after an untyped port) and for a header with an unpacked dimension (abstention). With `R11U664_ANSINODIRTYPED_OFF=1` it acts as before (110 runs byte-identical to the base) | ap01 (`wire [31:0] bus`, converts) / ap03 (`input wire`, equal before and after); K k_wire / k_tri1 | r11u420repro AP ap01, ap02, ap05; v11u420repro VP vp02, vp03, vp06, vp11, vp12, vp13, vp15 convert; VP vp04 (`wire logic`) moves toward golden (logic_var residue) |
| § initCallFoldRetTs550 | its top-port HighConn half is gone for an output (no HighConn to stamp); its variable-vpiExpr half and an input default's HighConn keep it | r11u550 F f01_port_init_call converts (top output); this pass's Q q01/q02 for the direction | r11u550repro F f01; v11u550repro F fa01, fa15 convert |
| § portInitAssignAtHeader146 | unchanged: its cases were not equal only by the top HighConn | pi p2_ansi (top, converts) / pi p6_sub (child, equal before and after) | r11u146repro pi p1_nonansi, p2_ansi, p3_two convert |
| § ansiGroupedVecPortDirected514 | unchanged: g02 was not equal only by law 420's untyped `wire` port | GA g02_after_wire (`wire [3:0] bus, logic clk`) converts | r11u514repro GA g02_after_wire converts |

No case of those passes leaves EQUAL (the probe stage of the gate).

Pass 662 meets this pass at a direction-less ANSI header: 662's laws take a
VariablePortHeader whose type is a NAME (`t_t a`, `S5 [1:0] b`); law 420 and
this pass take a NetPortHeader (`wire ...`). The predicates are disjoint by
header syntax: pair N n09 (`t_t a`, untouched by 664) / N n10 (`wire t_t a`,
664's; golden a logic_var there, residue).

## Attack grid (held out, built from the axes before reading the implementer's cases)

Every cell ran both binaries in both modes (default, --elabuhdm); every exit
status was 0 except where slang rejects the source on both binaries (rc 3:
K k_uwire, N n14 `wire [3:0] a = 'h5`, Q q03 `output wire p = 1'b1`, the
master's n05 and n08) and Q q04 (Surelog rejects). Verdict counts are for
the final binary.

| Grid | Axis | Cells | Equal on base d/e | Equal now d/e |
|---|---|---|---|---|
| T | top port initializer: ANSI/non-ANSI, two tops, `var`, vector, struct, unpacked + pattern, '0 '1 'x, negative, parameter, package parameter bare/qualified, operation, $clog2, concat, unsized/sized, reg, program, interface, driven | 22 | 2/2 | 9/9 |
| C | the child: connected, `.o()`, input default omitted, instance array, generate-for of three (unsized and sized), generate-if, twice, a top beside a loop | 10 | 0/0 | 8/8 |
| Q | direction: input default / output / `output var`, child input omitted | 6 (2 rejected) | 0/1 | 1/2 |
| L | every literal form: bin/oct/hex/dec, sized/unsized based/unsized decimal, `'s`, `_`, x z ?, `'x`, real, string, time, unary minus, operation, parameter, cast, concat, wider/narrower than the port, 64-bit, `'1`, `bit`, `logic`, `'hz` | 30 | 0/0 | 19/19 |
| F | reach (localparam, range bound, cont-assign constant/variable args, procedure, never, task, class, package, interface, nested call, import) x formal (signed/unsigned, output/inout/ref, ranged, two names, default, non-ANSI, inheriting, no direction) x generate (for of three, if, child in a loop) | 39 | 8/8 | 28/28 |
| N | direction-less net port: two names, signed, `tri1`, `wand`, unpacked, after input/output/inout, type name with/without `wire`, child in loop/array, interface, `= init`, driven, ordered connection, `wire integer`, `supply0` | 18 (1 rejected) | 3/3 | 14/14 |
| K | every net keyword leading; followers across keywords; unpacked controls | 18 (1 rejected) | 9/9 | 14/14 |
| U | unpacked dimension on the leader / follower | 4 | 0/0 | 3/3 |
| X | typed/directed controls of the unreached split | 3 | 3/3 | 3/3 |
| M | the master's landing cells q01-q15, s01-s09, n01-n08 | 32 (2 rejected) | 3/3 | 15/15 |

Breaks found on the implementer's binary (pristine right, patched wrong, or
an object golden lacks): K k_tri0 k_tri1 k_triand k_trior k_trireg k_supply0
k_supply1, N n03 n18, K k2_tri1f (the keyword); F h31, h38 (left
STRICT_EQUAL), F h19 h32 h35 h37 (a typespec golden lacks); T t04, Q q01,
the master's q09 (input HighConn removed); the master's n07, N n05 (reached
beyond golden). Every one is fixed or abstains on the final binary.

Coverage: in every held-out cell where the law's object is the only
difference between the base and golden, the final binary is STRICT_EQUAL in
both modes (T 7, C 8, Q 1, L 19, F 20, N 11, K 5, U 3, M 12 such cells
convert); every other cell is a residue of another rule, listed below.

What every cell has in common and the cell that flips it: one file (no
cell flips it: the suite rows are multi-module); module named dut (T t02
dua/dub, M top); one instance (C c08, N n16 twice; C c05 generate-for);
the port first in the list (N n06-n08, A a03); an output initializer (Q q01
input); a module function (F h08 class, h27 interface, h09 package); a
literal argument (F h04 variable).

## Objects (all cells, both modes, final binary)

Totals over the grids above plus the implementer's 55 cells (232 cells):

| Mode | golden | base | patched | unreached base | unreached patched | new unreached |
|---|---|---|---|---|---|---|
| default | 10951 | 11160 | 11196 | 906 | 399 | 0 |
| --elabuhdm | 12276 | 14417 | 14578 | 2874 | 2433 | 15 |

The rise of the totals is golden's objects: every signing-only formal's
typespec and ref (F: base under golden in every cell, patched at golden),
every direction-less net port's typedef, net typespec and range (A, N, K, U:
reached now, unreached copies on the base). idnew prints nothing in default
mode; under --elabuhdm it prints 50 keys in 45 cells, every one
`ref_typespec ^port` / `ref_typespec ^io_decl`, and in every one the REACHED
count equals golden's (checked per key: reached = total - unreached); the
surplus is unreached and hangs on an object the base already leaves
unreached (the base's second copy of each top port; the base's per-instance
copies of a child's function). The 15 new unreached objects are in F h25
(12), F h28 (1), N n12 (2); the typed / directed controls X x25, x28, x12
hold exactly the same totals and unreached objects on the base (381/150,
28/6, 119/27): the law makes these formals and ports what the base writes
for a typed formal and a directed port.

Reached objects beyond golden rise only in residues of other rules where a
reached object is golden's kind and place but another parent: A a10, N n10,
M n04 (`wire logic` / `wire t_t`: golden's logic_var, ours a logic_net that
now carries the typespec), K k2_wiretri1 (golden's typespec of `a` is
shared with `b` and parented under `b`'s net).

Generate, multiplier and import cells: C c05 c06 c10, F h24 h25 h26, N n11,
the master's q07 s07 s08 (generate-for of three with sized and UNSIZED
based literals, generate-if, a child in a loop, an instance array C c04 N
n12): all STRICT_EQUAL in both modes, new unreached 0 except h25 and n12
(above). Imports: T t12 (package parameter, import), F h30 (import plus
qualified call), the master's q06 s06: no new object.

## Residues ranked (first differing object; none is further from golden than the base)

1. Q q01, T t04, the master's q09: an input default's top HighConn is the
   base's 64-bit UINT fold; golden writes the literal as written.
2. L l13, T t07-t09, the master's q04: an unbased unsized initializer;
   golden synthesizes the `initial` per port, the base writes none.
3. A a10, N n10, M n04 n06: `wire logic` / `wire <type name>` is a
   logic_var in golden.
4. F h19 h32 h35 h37 (and h20, not this law's): a header formal with no
   direction (or a bare `input b`) takes the previous formal's typespec in
   golden.
5. K k2_wiretri1: a `tri1`-like header after a typed port copies its type.
6. K n05 n07, U u1, K k3_inwarr2: an unpacked net port's array_typespec
   at the declarator (directed form the same).
7. L l17-l21, T t10-t16, M q03 q05 q13 q14: non-literal initializers and
   their folds (other rules); L l28, Q q05: `bit`/`var` outputs (no initial
   in golden). F h01-h03, h10, h22, h30, M s02 s05: folds of constant calls,
   a package's vpiInstance (formals equal).
8. The implementer's P/p06 and R/r01-r09 unchanged.

## Switch-off identity

- `R11U664_OFF=1` on the final binary against the base binary: 476 of 476
  runs byte-identical (238 cells, both modes).
- `R11V664_OFF=1` against the implementer's binary on this base: 476 of 476.
- `R11U664_ANSINODIRTYPED_OFF=1` against the base on the A, N, K, U cells:
  110 of 110 (law 420 acts as before). `R11V664_NETKIND_OFF=1`: 110 of 110
  against the implementer's; `R11V664_INPUTDEF_OFF=1`: 76 of 76;
  `R11V664_NODIRFORMAL_OFF=1`: 78 of 78; `R11V664_UNPACKED_OFF=1`: 12 of 12.

## Rebase check (note 1)

The implementer's 55 cells on this base: 44 STRICT_EQUAL in both modes,
the 11 residues unchanged (as reported). The 12 suite rows by their own
command lines: Surelog AnsiPortNoDirection, PortInitVal, PortInitVal2,
TfPortSignedImplicit; uhdm2rtlil func_port_implied_dir, sat_asserts_seq,
each STRICT_EQUAL in both modes, exit 0; the final binary writes the same
bytes as the implementer's on all 16 rows (the 12 and the two rows not
taken). sat_asserts_seq: § topPortInitNoHighConn664 fires on its non-ANSI
`output reg a_old = 0; output reg b = 1;` of each top (9 firings),
§ portInitAssignRhsLiteral664 on the same ports (unsized `0`/`1`: the
base's UINT). It is the law's rule (PortInitVal's form), not a coincidence.

Rows not taken (note 8): PortRepeatedEmpty, the implementer's two causes
hold (R r01-r09 unchanged, the row's dump unchanged by this pass);
genvar_shadows_child_port, pass 623's ground, unchanged by this pass.

## Predicted movers (written before the gate)

- probe: CONVERSION of the 17 old cases named above (146 pi p1 p2 p3; 420
  AP ap01 ap02 ap05; 514 GA g02_after_wire; 550 F f01_port_init_call;
  v11u420 VP vp02 vp03 vp06 vp11 vp12 vp13 vp15; v11u550 F fa01 fa15). New
  rows: the 44 of r11u664repro and this pass's cases, all EQUAL. No
  regression.
- surelog: CONVERSION AnsiPortNoDirection, PortInitVal, PortInitVal2,
  TfPortSignedImplicit, both modes (8).
- uhdm2rtlil: CONVERSION func_port_implied_dir, sat_asserts_seq, both
  modes (4).
- svtests: CONVERSION generated/hdlconv_std2017/hdlconvertor_std2017_p488
  (`module m(wire [31:0] bus, logic clk)`: STRICT_EQUAL by hand). The
  sv-tests sources (and the files the generated tests include) hold no
  other direction-less net header, no output initializer, no input default
  and no signing-only formal by grep; p705 holds direction-less `wire`
  ports but slang rejects it (SURELOG_ONLY). No other mover.

## Gate (probe, surelog, uhdm2rtlil, svtests; the verified binary; exit 0)

    probe:      regressions=0 conversions=17 changes=0 only-fresh=158 only-committed=0
    surelog:    regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    sv-tests:   regressions=0 conversions=1 changes=0
                CONVERSION generated/hdlconv_std2017/hdlconvertor_std2017_p488.sv: DIFFERENT -> EQUAL

Every mover is the predicted one: the 17 probe cases named above, the
Surelog rows AnsiPortNoDirection, PortInitVal, PortInitVal2,
TfPortSignedImplicit, and the uhdm2rtlil rows func_port_implied_dir and
sat_asserts_seq (each in both modes), and p488. The 158 new probe cases
(r11u664repro, v11u664repro) are all EQUAL.

Content scan against the control sweep of the base: 389 rows moved. They
are the 18 probe cases (the 17 conversions, plus v11u420 VP vp04, which
moves toward golden: the `wire logic` residue), the 12 suite conversions,
and 201 rows whose paths differ from the control's tree (the UVM rows of
Surelog, ibex and prim_lfsr_perm of uhdm2rtlil, and 156 UVM rows of
sv-tests). Each of the 201 was rerun with the base binary in this tree and
compared with the gate's database: 45 are byte-identical and 156 read
STRICT_EQUAL under `--canon-fullname 2`. So the content of none of them
moved. The 158 ONLY_SWEEP rows are the new probe cases.

A probe sweep with `R11U664_OFF=1`, scanned against the control: 0 rows
moved apart from the 158 new cases (49204 STRICT_EQUAL, 1 RAW_STRICT_EQUAL).

## Round 2: the landing check's send-back (unreached references under --elabuhdm)

The master's landing check found that § tfSigningOnlyFormalTyped664 raised
the count of unreached objects under --elabuhdm in three cells: F h25 (138
to 150), F h28 (5 to 6), and the master's x06 (34 to 36,
tools/probe/v11u664repro/cases/M/x06_package_task_and_function_signed_formals).
The new objects are `ref_typespec ^io_decl` on io_decl copies the base
already leaves unreached. The rule for a landing is that a pass adds no
unreached object, so this round adds the fix.

**Fix:** § tfSigningUnreachedCopyRefErased664v (`R11V664_UNREACHTS_OFF`),
the save-time step (the master's option 2), in TaskFuncEmit.cpp. It runs in
uhdm_main.cpp after paramTsStretchDrain650 and before aliasBitsLeftoverGc657v,
which stays last before the save.

Why option 2: the io_decl copies are made by the --elabuhdm elaborator,
after the emitter has written the definition's io_decls. At the law's site
the emitter cannot know which copy the elaborated view keeps, so a sweep
after the designs are complete is the only place that sees reached and
unreached alike.

What the step does:
- It takes the logic_typespecs the law minted (`tfSigningTs664()` in
  LawState.h).
- It erases a ref_typespec only when all of these hold: no listener walk
  from the designs reaches it, its parent is an io_decl whose typespec it
  is, and its actual is a minted typespec. It clears that io_decl's
  typespec field.
- It erases a minted logic_typespec only when no walk reaches it, it has no
  parent, and no surviving reference names it. In every cell the minted
  typespecs are reached, so none is erased.
- It abstains whole when a kept object names an erased one (parent,
  actual), or when a walk from the kept unreached objects meets one.

It fires only under --elabuhdm, and only in h25 (12 references), h28 (1)
and x06 (2): 15 `ref_typespec` objects (8 on `b`, 7 on `c`). It never
abstains in the 64 F, s, X and x06 cells.

**Proof that nothing surviving refers to an erased object:**
- the in-code check (no abstention traced);
- `uhdm-dump` exits 0 on all three databases;
- uhdm-cmp and uhdm-strictcmp read the fixed database equal to the
  round-1 verified one: STRICT_EQUAL 208 (h25), 24 (h28) and 186 (x06)
  objects;
- against golden, h25 and h28 are still STRICT_EQUAL; x06 is CMP_FAIL as on
  the base (other rules).

**Unreached objects, base / round-1 verified / fixed:**

| Cell | default | --elabuhdm |
|---|---|---|
| F h25 | 0/0/0 | 138/150/138 |
| F h28 | 0/0/0 | 5/6/5 |
| M x06 | 0/0/0 | 34/36/34 |
| sum of all 64 cells (r11u664 F f01-f12, v11u664 F h01-h39, M s01-s09, X x12 x25 x28, x06) | 22/22/22 | 832/847/832 |

Every other cell is equal on all three binaries in both modes, and no cell
holds more unreached objects than the base.

**The reached side is unchanged:**
- Default mode: all 64 databases are byte-identical to the round-1
  verified binary.
- --elabuhdm: every database is byte-identical except the three cells. In
  those three, the reached objects counted by key are identical, and the
  difference is exactly the erased unreached references.

**Switch-off identity** (239 cells, both modes, 478 runs each):
- `R11V664_UNREACHTS_OFF=1` against the round-1 verified binary: 478 of 478;
- `R11U664_OFF=1` against the base: 478 of 478;
- `R11V664_OFF=1` against the implementer's binary: 478 of 478.

**Predicted movers of the round-2 gate** (probe, surelog, uhdm2rtlil):
- the same 17 probe conversions; the new probe cases all EQUAL;
- the 8 Surelog conversions (TfPortSignedImplicit among them);
- the 4 uhdm2rtlil conversions (func_port_implied_dir among them);
- no other mover.

### Round-2 gate (probe, surelog, uhdm2rtlil; the round-2 binary; exit 0)

    probe:      regressions=0 conversions=17 changes=0 only-fresh=158 only-committed=0
    surelog:    regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0

The movers are the predicted ones. All 53789 databases of the three stages
are byte-identical to the round-1 gate's, TfPortSignedImplicit and
func_port_implied_dir included. sv-tests is left to the landing gate, where
hdlconvertor_std2017_p488 is the one predicted conversion.

## Landing check (master, land-change 1a)

First on the round-1 patch (head after pass 662): 41 held-out cells in
both modes (`landing/<cell>/dut.sv`: q01 to q15 port initializers, s01
to s09 signing-only formals, n01 to n07 direction-less net ports, x01
to x11 crosses with pass 662's port headers, instance arrays, chains of
three instances, package tasks, a function in a generate block and in
an interface, two tops). Every run exits 0, 21 from not equal to
STRICT_EQUAL per mode, 15 nearer, none further. In the elaborated view
the signing-only formal law left one unreached reference per copy of an
io_decl that nothing reaches (x06 34 to 36 unreached objects; the
verifier's h25 138 to 150, h28 5 to 6): sent back, fixed in round 2 by
the erase step under its reference proof.

On the landing binary of the round-2 patch the same cells and the
verifier's h25, h28, n12 and their typed controls, both modes: every
run exits 0, the verdicts as above, and in no cell is the number of
unreached objects above the base's (h25 138, h28 5, x06 34 again; the
net-port cells hold fewer than the base: n12 56 to 27, x10 159 to 57).
The first clause pair of every law of both clause tables rerun (24
cells, both modes): every run exits 0, 14 convert per mode, none
further, no cell with more unreached objects. Named residue: n04
(`wire logic`, `wire signed`): the base's typespecs are attached under
a logic_net where golden has a logic_var, so two objects that were
unreached are reached beyond golden (totals equal in default mode).

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. Surelog suite: AnsiPortNoDirection, PortInitVal, PortInitVal2
and TfPortSignedImplicit equal in both modes. uhdm2rtlil:
func_port_implied_dir and sat_asserts_seq equal in both modes; the
downstream verdicts unchanged. sv-tests:
generated/hdlconv_std2017/hdlconvertor_std2017_p488.sv from DIFFERENT
to EQUAL. Probe: 17 older cases from not equal to equal (passes 146,
420, 514 and 550), 158 new cases, all equal. Content scan against the
control sweep: these 30 rows and one open probe case, v11u420repro VP
vp04 (`wire logic`), moved toward golden as predicted; no other row
moved.
