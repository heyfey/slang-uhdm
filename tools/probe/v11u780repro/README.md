# Pass 780 verifier (v11u780repro)

Verifier of tools/probe/r11u780repro on the base that holds passes 777 and
778 as verified (the pushed head 6c761c7929 plus 777 and 778). The master cut
the implementer's law 2 (a duplicate of 778's genTernArmKeptParamRead778)
before this pass; two laws are left.

| Law | Switch | Verdict |
|---|---|---|
| § tpDimPkdArrWraps780 | R11U780_TPPKDWRAP_OFF | ACCEPT-WITH-FIX (five verifier fixes below) |
| § genXorFolds780 | R11U780_GENXOR_OFF | ACCEPT |

Equal cases of this verifier: tests/probe/v11u780repro/cases (A, S, N for law
1; X for law 3), each equal in both views (`-parse` and `-elabuhdm`, uhdm-cmp
and the strict comparator). Residue cells: tools/probe/v11u780repro/cases.
Clauses: CLAUSES.

## Merge and cut

The cut is clean: no hunk, switch or trace of law 2 is left in `src/`; the
implementer's CLAUSES has no line of it; its T cells are gone. The
implementer's README still named two removed T cells under its residues;
that paragraph now points at the cut.

## Reproduction (rebased binary = implementer's patch on this base, against the base)

- The 12 conversions read STRICT_EQUAL in both views: r11u108 f5a10,
  r11u110 i11, r11u281 n03 n11 n12, v11u108 b25, v11u110 d01 d02, r11u22 e04
  e07, r11u23 f22, r11u27 Ua07. e07 converts in the parse view (its elab view
  was already equal), f22 and Ua07 elab were already equal or strict-file.
- Moved but not equal: r11u108 f5a21, v11u281 vn03 (STRICT_NOTEQUAL fullname),
  v11u281 vr15 (STRICT_NOTEQUAL line), as the implementer wrote.
- Further movers the implementer did not list: r11u23 c14_xor_arm, v11u626
  u30_xor and v11u281 vn14 convert (STRICT_EQUAL); r11u108 f5a22, v11u510 v14
  (STRICT_NOTEQUAL fullname), a11, a13, a17 move toward golden.
- Switch-off identity of the rebased binary: 3486 neighbour cells x 2 views
  (passes 22 23 27 108 110 137 144 146 275 281 299 433 503 510 520 626 627
  777 778 780 with verifiers): R11U780_OFF=1 writes the base's bytes on all;
  the 78 differing cells are restored by one law switch each (58 TPPKDWRAP,
  20 GENXOR).
- Object identity: NOT reproduced. The implementer's "no cell holds an object
  neither golden nor the base has" fails on four shapes (breaks 1-4 below).

## Breaks found and fixed (law 1)

Each fix is a `fixOn(780, "R11V780_<X>_OFF")` site with a `§ <name>780v`
comment. Every switch acts on its case (switched off, the case's bytes differ
from the verified binary in both views). R11V780_OFF=1 on the verified binary
writes the rebased binary's bytes on every neighbour cell and grid cell.

1. § tpDimPkdArrAggElemAbstains780v (R11V780_AGGELEM_OFF, ModuleEmit
   tpDimVecWrap510). An instance whose array is an array of a struct, union
   or enum TYPEDEF named directly (`pk::s_t [1:0]`, ordered override): golden
   writes the aggregate struct_typespec on the instance variable, the
   elaborated half minted a located packed_array wrapper. Held-out y01
   (`st_t [2:0] c`) broke this way. Now base bytes. Pair: S/s08 (the struct
   through a type-parameter element, golden wraps, equal) against S/s04.
2. § tpDimPkdArrOwnAtDef780v (R11V780_OWNPARENT_OFF, ModuleEmit). The
   instance's own array object read by the elaborated wrapper is parented at
   the definition's type parameter when the instance does not override it:
   the wrapper pulled in an instance-level type_parameter and its
   ref_typespec that golden never writes (S/s01 s02 s03 s06, probe f5a24,
   vn05). The cells stay not equal on other objects; f5a24 gn 228 -> 213.
3. § tpDimPkdArrCloneElemUnparented780v (R11V780_CLONEELEM_OFF,
   UhdmExporter unname780). The per-instance clone's element typespec is
   parentless in golden; the deep copy parented it at its ref_typespec
   (A/g14 g16 g21 g23).
4. § tpDimPkdArrDefWrapShared780v (R11V780_DEFWRAPSHARE_OFF, ModuleEmit,
   state pkdDefWrap780v in LawState.h). Two declarators of one declaration
   read ONE definition wrapper (golden 3 wrappers for n12 and d01, the patch
   wrote 4). Pair: N/n10 (two declarators) against N/n11 (two declarations).
5. § tpDimPkdArrFromInstReadsDefObj780v (R11V780_FROMINST_OFF, UhdmExporter).
   The instance whose array the definition net copied through law 281's
   nested route (no wrapper recorded) reads that object: v11u281 vn03 had
   one packed_array_typespec more than golden and the base (tot 206 vs 196).

## Grid (verified binary; both views unless said)

Law 1 (A, S, N):
- STRICT_EQUAL, converted from CMP_FAIL: A g06 g14 g15 g16 g18-g24, S s08,
  N n08 n09 n10 n11.
- Unchanged and equal: A g05, N n04 (no dims), N n07 (generate-if decl).
- Base bytes, not equal: package LOGIC typedef defaults A g01 g02 g07 g08
  g10-g13 (law 510's ground; golden logic_typespec), S s04 s05 s07, N n03
  n05 n06.
- Moved, not equal: N n02 port (STRICT_NOTEQUAL line), A g17 2-state, S s01
  s02 s03 s06 (nearer golden).
- N n01 (net with a named element override): Surelog v1.96 dies of a
  segmentation fault in both views; not a cell. Recorded as a Surelog bug
  candidate (not LRM-decided here).

Law 3 (X):
- STRICT_EQUAL, converted: h03-h08, h10, h16, h20, h23, h24.
- Unchanged and equal: h09, h11-h15, h19 (`~^` keeps the operation), h21,
  h22 (module scope, pass 779's ground).
- Residues: h17 signed (folds, def view keeps an int_typespec difference),
  h18 wider than 64 bits (no fold, base bytes), h01, h02 (other first
  divergences, base bytes).
- Held-out y02: base bytes; its first divergence is a `~^` in a generate
  localparam's param_assign (golden keeps the operation), not this law.
- Held-out y01: base bytes in both views after fix 1.

## Residues (law 1, verified binary)

- Ports and an initialised variable (r11u110 e12, r11u108 f5a21 f5a22 f5a24,
  v11u281 vn05 vr15, v11u299 vn12, v11u510 v14, A a11, N n02): golden parents
  the elaborated variable's wrapper at the packed_array_var; ours is
  parentless (one more parentless wrapper, the same count overall). Not
  fixed here: the elab variable's typespec is written by the port route
  outside this law's sites.
- A g14 g21 g23, a21 a22: the instance element logic_typespec is parented at
  ref_typespec where golden has a type_parameter; the base has the same
  difference.
- vn03: STRICT_NOTEQUAL fullname (27 parent fields differ, all inherited
  from the base's instance chain).
- e07 elab: law 22's arm writes parent cont_assign where golden's arm is
  the weak ternary copy; equal on the base and after.

## Law 3 parent check

Strict comparator with `--parent 3` on every cell uhdm-cmp reads equal on
the base: no cell gains a parent difference; h10, c14, e07, u30 lose one.
The folded constant of the generate-scope mint has no parent (law 27's,
as the base's `&` twin x01).

## Gate

Prediction (probe stage, statuses): conversions to EQUAL: the 12 above plus
r11u23 c14_xor_arm, v11u626 u30_xor, v11u281 vn14; NOT_EQUAL to
STRICT_NOTEQUAL: f5a21, vn03, vr15, v14; the new cases of r11u780 and
v11u780 read EQUAL; regressions 0. Suite stages surelog, uhdm2rtlil,
svtests: no status change.

Gate (verified binary, stages probe surelog uhdm2rtlil svtests, exit 0;
the baselines are the pushed head's, so the conversions of 777 and 778 are
counted too):
- probe: regressions=0 conversions=50 changes=3 only-fresh=158. This
  pass's conversions are the 12 above. The other 38 are passes 777 and 778
  (hb08 g7, r11u22 b07 b08 d18 d20 f04, r11v22 v02 v03 v10 v13, gr13 vw18,
  r11u312 ms02, r11u314 and v11u314 cases). Changes: f5a21, vn03 (fullname),
  vr15 (line), as predicted. The 55 new cases of r11u780 and v11u780 read
  EQUAL.
- Against the prediction: c14_xor_arm, u30_xor, vn14 and v11u510 v14 are
  not gate rows (tools/probe grids), so they do not show; v14's change is
  measured above only.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=3. The three UVM examples
  (messaging, priority arbitration, grab lock) go from STRICT_NOTEQUAL
  actual(3) to type(1). The control sweep of the base (777 and 778) already
  reads type(1) on all three: a base effect, not this pass.

Content scan against the control sweep of the base (777 and 778 landed):
61069 pairs, 60992 STRICT_EQUAL, 55 ONLY_SWEEP (the new cases of r11u780 and
v11u780), 2 RAW_STRICT_EQUAL (probe r11u123canon t07 and sv-tests tnoc:
bytes differ, the strict comparator reads the content equal), 20 NOT_EQUAL,
all probe rows: the 12 conversions, the 3 changes, and r11u22 e01, r11u108
f5a24, r11u110 e12, v11u281 vn05, v11u299 vn12 (moved, still not equal;
the residues above). No surelog, uhdm2rtlil or sv-tests row moved in
content. The uhdm2rtlil row typeparam_default_twin_inst writes the base's
bytes with the verified binary (checked by hand, `--single-unit`).

## Landing check (master, land-change 1a)

The verifier's base was the head plus passes 777 and 778 as they
landed; pass 779 landed after it (src/ParamEmit.cpp only, not a
source of this pass). The verified patch applies on the head
without conflict; the line counts of the four sources equal the
patch's and each file's change equals the verifier's tree line
for line. On the landing binary, against the landing binary of
the head, both modes, every run of our binary exits 0:

- The 55 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`: the
  head's bytes in both modes. z01 (type parameters defaulting to
  packed arrays of a package vector typedef, of a packed struct
  and of a built-in vector, declarations with one written
  dimension, a parameter dimension and none, a net; four
  instances, two at the default, one overridden by name, one by
  order): on the implementer's binary it got a located wrapper
  golden lacks on the struct array; the verifier's abstention for
  an array of a directly named struct, union or enum typedef
  gives the head's bytes back; the cell stays not equal at other
  objects, as on the head. z02 (generate-for and generate-if
  localparams folded from XOR with parameters, genvars and sized
  operands): its first difference is an XNOR in a generate
  localparam that golden keeps as an operation and ours folds:
  the head's, not this pass's fold.
- 92 further held-out cells of passes 745 to 779 and seven pair
  cells of pass 750: the control's bytes in both modes. No cell
  holds an object neither golden nor the head has.

### The landing gate

One full gate for passes 780 and 781 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers, as the verifier's gate predicted: 12 probe cases from
NOT_EQUAL to EQUAL (r11u108repro f5a10; r11u110repro i11;
r11u281repro n03, n11, n12; v11u108repro b25; v11u110repro d01,
d02; r11u22repro e04, e07; r11u23repro f22; r11u27repro Ua07),
three open probe cases whose status changes (r11u108repro f5a21
and v11u281repro vn03 from NOT_EQUAL to STRICT_NOTEQUAL at a
fullname, v11u281repro vr15 to STRICT_NOTEQUAL at a line) and its
55 cases fresh and EQUAL; no row of the Surelog, uhdm2rtlil,
downstream and sv-tests stages moves by this pass (the sv-tests
conversions and a thirteenth probe conversion are pass 781's).
Content scan against the head's sweep: beside both passes' cases,
these 15 cases and pass 781's rows, content moved in five open
probe cases of this pass's ground (r11u108repro f5a24,
r11u110repro e12, r11u22repro e01, v11u281repro vn05, v11u299repro
vn12: the verifier's residues, nearer golden or the wrapper golden
has with its parent left to the port route); nowhere else.
