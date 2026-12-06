# Pass 606, verifier (v11u606repro)

Verdict: **§ patStoreBinFold606 ACCEPT-WITH-FIX** (fixes 1 and 4), **§ portBoundFoldsConnected606
ACCEPT-WITH-FIX**. Direction in every diff: LHS / `-` golden (Surelog v1.94),
RHS / `+` ours. Base 786180a91 plus the implementer's patch r11u606.

Binaries: P = pristine base, N = the implementer's (the tree as handed over:
`git apply -R --check` of its patch passed, the build had nothing to do, md5
equal to its final binary), F = verified (N plus the fixes below).

## Reproduction

The implementer's 45 grid cells (SF, IP, BT) on P and N give its verdicts
cell for cell (16 SF cases STRICT_EQUAL on N; IP cells STRICT_NOTEQUAL `line`
on N; ip04, ip06, ip08 and the BT cells unchanged). Switch identity: with
`R11U606_OFF` the bytes are P's in all 45; `R11U606_PATBIN_OFF` gives P's
bytes on every SF cell, `R11U606_PBCONN_OFF` on every IP cell. The probe
CHANGE r11u164repro PV/a06_mp_ordered_two: the one moved object is the
receiver's `din` bound, golden 4 (connected W 5), P 2 (default 3), N and F 4;
what remains is the interface param_assign Rhs span shared with the bound
(the same residue as the IP cells).

## Attack grids (cases under tools/probe/v11u606repro/cases, the STRICT_EQUAL
ones under tests/probe/v11u606repro/cases)

Every cell is judged by the constant itself (param_assign / cont_assign Rhs:
kind, decompile, value form, size, const type, span; for law 2 every range
bound of every typespec copy, golden against P, N, F), not by the verdict.

### Law 1 (A: lifetime, consumers, pattern forms, widths; T: typed patterns)

Axes: the lifetime of the mark (pattern then concat / literal / call / local,
literal or concat then pattern, local to f, if / case branches both ways,
loop, member read, member write of the same value, member write then whole
store, slice write, nested calls both ways, recursion, two calls in one
expression); the consumer (operand `f()+1`, package localparam, generate
localparam, typed and untyped override with the call, variable initializer,
port actual, concat element, member of the call, generate condition, initial,
module parameter, parameter read by an assign, index, two instances); the
pattern form (nested struct, enum member, 1-bit members, 65 bits, signed
members and a signed packed struct, x/z digits, a member reading a package
parameter, a cast `cfg_t'(...)`, member + default, packed array of structs,
replication into a packed array, vector `'{default:1'b1}`, 32-bit, single
64-bit member, `bit` members); the type (typed pattern `cfg_t'{}` stored,
returned, into a wider / narrower return, through a local; a narrower LHS of
a continuous assignment; an int and a wider vector parameter of a struct
call).

| | cells |
|---|---|
| cells | 64 (one, the type key `'{int unsigned: x}`, has no golden: Surelog rejects it) |
| golden folds to the BIN constant where P does not | 27: a03 a04 a05 a08 a17 a18 k01 k02 k03 k05 k07 k13 k14 k15 k16 k21 k24 k25 k26 k27 w02 w03 w08 w11 w12 w14 w15 |
| F writes golden's constant there | 21 (a03 a04 a05 a17 a18 k01 k02 k05 k07 k13 k14 k15 k16 k24 k25 k26 k27 w03 w11 w12 w14) |
| F writes the BIN form, another value or size (pre-existing) | 3: a08 (loop: golden a=7, ours 6), k03 (golden `3'b100`, ours 101), k21 (golden keeps 64 bits on a 32-bit LHS, ours truncates) |
| golden BIN that ours does not write (coverage gaps, named) | 3: w02 (package localparam: ours UINT size 32), w08 (`f(..).a`: golden the whole call's BIN), w15 (untyped parameter overridden with the call: ours INT size -1) |
| constants N moved away from golden | 0 right-to-wrong; 13 wrong-to-wrong cells where golden does not fold and N changed P's UINT fold into a BIN fold: k17 k18 k19 k20 k23 t01 t02 t03 (a TYPED pattern: golden returns the operation), a09 a11 a20 (a member of the variable is read or written in the body), k11 (packed array of structs), k22 (struct local read into a vector), plus the committed probe v11u544repro A/a20_func_ret (packed array of bytes) |
| after the fixes | all 13 and a20_func_ret are P's bytes again (fixes 1 and 4) |

### Law 2 (B: the bound's shape, the signal, the connection)

Axes: the bound (`2*c.W-1`, `c.W+c.D-1`, `$clog2(c.W)`, `(c.W)`, a ternary,
right bound, both bounds, a derived interface localparam, `$bits(c.q)-1`);
the signal (output port, net, body variable, typedef, a parameter's type, a
function return, an unpacked dimension, a struct member, a generate block's
signal, a part select in an assign); the connection (two instances of one
value, one overridden and one default, two receivers on one instance, `.*`,
implicit `.c`, `.c(ch.snd)` into a plain typed port, an interface array, a
pass-through two and three levels deep, positional and named at each hop, a
receiver instance array, a receiver or a pass-through in a generate block,
the interface in a generate block, a generic port beside a typed one in both
orders, the override from the parent's parameter). Names: `chan`, `W`, `D`,
`c`, `sink`, `leaf`, `mid` (not the implementer's).

| | cells |
|---|---|
| cells | 44 |
| golden folds the bound at the connected value | 23: b01 b02 b06 b07 b08 c01 c02 c03 c04i c04n c05 c06p c07 c08 c10t c11 c14 c16 c20 c21n c23 s01 s08 |
| F writes golden's bound in every copy there | 23 (N 23) |
| golden keeps the interface DEFAULT | 11: c04 c06 c06s c12 c13 c15 c17 c18 c19 c21 c22 |
| constants N moved away from golden there | 11 cells: every one; P had golden's bound in all copies in c04 c12 c15 c17 c18 c19 c22 and in one of two copies in c06 c06s c13 c21 |
| after the fixes | 0: F is P's bytes in all 11 (fix 2) |
| golden keeps the OPERATION | c09 c10 (a generic port among the ports: fix 3 brings c10 back to P), c24 (interface in a generate block), s02 (a typedef): wrong on P, N and F |
| untouched by the law | b03 b05 (`$clog2`, ternary: P = N), b10 s03 s04 s05 s06 s07 s09 (bound already golden's or another difference) |
| b04 `(c.W)` | golden writes it as the bare name (the shared, valueless constant); the law folds it (8; P 16): wrong both, residue |

Pass 600's objects (the port view members' bounds, `logic [W-1:0] q` in each
view): golden's in every cell where the receiver's bound is (two instances
two values c08, same value c01, overridden and default c02, two receivers
c03, modport connection c05): F changes none of them against N.

The other readers of the cleared flag: the older block clears
`ifacePortBound` itself whenever it runs (elaborated view), and the law
fires only in the elaborated view; the four later readers (TypeEmit.cpp
the `!ifacePortBound` guards after the block) see false either way. The law
switches off nothing but the default substitution.

`pat606` is a field of Emu497::Frame like `bin553` (per call replay state,
created and dropped with the frame): accepted outside LawState.h.

## Fixes (all in the implementer's laws' sites, switched; `R11V606_OFF` drops all)

1. `R11V606_TYPEDPAT_OFF` (TaskFuncEmit.cpp): a typed pattern `cfg_t'{...}`
   (AssignmentPatternExpressionSyntax with a type) does not set the mark.
   Pairs sf01 / T t01 (store), sf09 / t02 (return), sf15 / t03 (cont assign).
2. `R11V606_PBWILD_OFF` (TypeEmit.cpp): law 2 abstains (the older default
   block runs) when, walking from the receiver's port up through
   pass-through interface ports, a hop is a `.*` connection (c04 / c04n;
   c12, c18 a level up), the connected instance is an interface-array
   element (c06s / c06p; c13 a level up), an instance on the way stands in a
   generate block (c21 / c21n; c17, c22), or a hop above the receiver's own
   is positional (c19 / c14; c15). The receiver's own positional
   connection folds connected (c20, ip01).
3. `R11V606_PBMIXGEN_OFF` (TypeEmit.cpp): law 2 abstains when ANY interface
   port the bound names is generic, not only the first one met
   (c10 / c10t).

4. `R11V606_NOFOLD_OFF` (TaskFuncEmit.cpp, asked by the master after the
   first gate: an abstention must leave the base's bytes): no mark when
   (1) the body reads or writes a member of the stored variable anywhere
   (sf01 / A a09; a11, a20), (2) the pattern's type is a packed array of
   multi-bit elements (L1 k13 `logic [7:0]` / A k13b `logic [1:0][3:0]`,
   golden keeps the call; k11, v11u544repro A/a20_func_ret), (3) a marked
   local is read into a variable of another type (L1 a05 / A k22m, golden
   keeps the pattern operation; k22); the carried BIN width is dropped there.

Cells where the verified binary's bytes differ from pristine's and the
constant is not golden's (after fix 4):

| cell | golden | pristine | verified | |
|---|---|---|---|---|
| a08_loop_pat | BIN `64'b`, a = 7 | UINT 25769803808 (a = 6) | BIN, a = 6 | golden's form; the value is Surelog's (residue) |
| k03_one_bit_members | `3'b100` | UINT 5 | `3'b101` | golden's form; value residue |
| k21_cont_assign_narrow_lhs | bare BIN, 64 bits, size 64 | UINT 32, size 32 | bare BIN, 32 bits, size 32 | golden's form; size residue (truncation to the left side, older) |
| a09, a11, a20, k11, k22, k22m, v11u544repro A/a20_func_ret | func_call / the pattern operation / no folded constant | UINT fold | = pristine bytes | fix 4 |

The other cells where the bytes move (a17 k07 k24 k27 w03 w12) carry
golden's constant; their remaining difference is elsewhere.

Switch identity on all 164 cells (implementer's 45, mine 118, the committed
v11u544repro A/a20_func_ret): `R11U606_OFF` gives P's bytes in all 164;
`R11V606_OFF` gives N's bytes in all 164; each of the four fix switches gives
N's bytes exactly on its own cells and F's elsewhere.

## Residues (first differing object)

- Law 2, every folded cell: the interface instance's param_assign Rhs,
  which golden shares with the receiver's reduced bound (its span and a
  ref_typespec without full name); also the pristine control ip04. A new
  rule on another object, not one condition: left to the next pass.
- c24, s02, b04, c09, c10: golden keeps the operation / the shared constant.
- Law 1: w02, w08, w15 (coverage gaps above); a08 k03 (Surelog's value);
  k21 (truncation to the LHS); a09 a11 a20 k11 k22 (golden keeps the call or
  writes another object).

## Gate prediction (written before the gate ran)

- probe: the 16 SF cases of r11u606repro and the 21 cases of v11u606repro
  as only-fresh EQUAL; CHANGE r11u164repro/cases/PV/a06_mp_ordered_two
  NOT_EQUAL -> STRICT_NOTEQUAL. No regression.
- surelog: no status change (TypeParamPortBits moves bytes, stays not equal).
- uhdm2rtlil: CHANGE iface_param_port_width CMP_NOTEQUAL -> STRICT_NOTEQUAL
  in both modes; typeparam_port_bits_localparam moves bytes. No regression.
- svtests: no mover.

## Gate (verified binary, every stage but downstream; exit 0)

    probe       regressions=0 conversions=0 changes=1 only-fresh=37 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=2 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Movers, all predicted: CHANGE r11u164repro/cases/PV/a06_mp_ordered_two
NOT_EQUAL -> STRICT_NOTEQUAL; CHANGE iface_param_port_width (default,
testflags) CMP_NOTEQUAL -> STRICT_NOTEQUAL; the 37 new cases EQUAL.

Scan (R11U606_TRACE over the whole gate; databases of every row where a
law fired, verified against pristine):
- sv-tests: neither law fires on any row.
- suites: 10 tests x 2 modes fire; bytes move in TypeParamPortBits,
  typeparam_port_bits_localparam (law 1; next difference the definition
  view's hier_path size, the implementer's cluster C) and
  iface_param_port_width (law 2), all modes; StructParamConstFunction,
  func_struct_pattern_return_comb, iface_cfg_mem, iface_scalar_localparam,
  iface_struct_field_partsel, pkg_struct_param_const_function,
  pkg_struct_param_default_const_function are byte-identical (law 1 marks a
  store whose call was already BIN by § evalFuncSelBinForm553 / 575 or is
  not read; law 2 meets a connected value equal to the default). The fixes
  abstain on no suite row: every fired row's bytes equal the implementer's.
- committed probe cases: 26 fire outside pass 606; two move bytes:
  r11u164repro PV/a06_mp_ordered_two (the bound, golden's, above) and
  v11u544repro A/a20_func_ret (STRICT_NOTEQUAL both: a packed-array pattern
  `'{P, 8'd1, 8'd2, 8'd3}` into `logic [3:0][7:0]`, golden keeps no folded
  constant; P's UINT becomes a BIN, wrong both; the A clause with k11 /
  k13b). The other 24 are byte-identical.

## Second run after fix 4 (prediction written before it ran)

Prediction: the same movers as the first gate (a06 CHANGE, iface_param_port_width
CHANGE in both modes, the new cases EQUAL), minus the byte move of
v11u544repro A/a20_func_ret, which is now the pristine binary's bytes. No
suite row changes against the first gate: fix 4 abstains on no suite row
where law 1 fires (TypeParamPortBits, typeparam_port_bits_localparam keep
their move). This run replaces the probe, surelog and uhdm2rtlil stages of
the first gate; the sv-tests stage stands from the first gate (neither law
fires on any sv-tests row, traced).

Observed (frozen binary md5 4b86fb8bf8fb5dda085dc2cff4296d03; the first
gate's binary e82c2eae73d597c223716c68f2f773f1), exit 0:

    probe       regressions=0 conversions=0 changes=1 only-fresh=37 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=2 only-fresh=0 only-committed=0

Movers as predicted: CHANGE r11u164repro/cases/PV/a06_mp_ordered_two
NOT_EQUAL -> STRICT_NOTEQUAL; CHANGE iface_param_port_width (default,
testflags) CMP_NOTEQUAL -> STRICT_NOTEQUAL. All 4308 suite databases are
byte-identical to the first gate's. Of 41578 probe databases five differ in
bytes from the first gate: v11u544repro A/a20_func_ret (now the pristine
binary's bytes, checked against the pristine binary in one directory) and
four whose uhdm-dump is identical to the first gate's (the serialization
differs, neither law fires there, and each case gives the same bytes on
both binaries in one directory): r11u159verify ps/s02_gen_scope_typedef,
v11u307repro VR/vr10_inner_outer_array, v11u297repro VN/vn02_outer_twice_param,
r11u297repro NM/m10_inner_internal_net. The "no fold" trace line of fix 4
is written on every store that meets one of its conditions, also where the
law would not have marked (no byte effect there).

## Third round: the master's landing cells (x01..x14, y01..y10)

Two cells were not golden's on the second verified binary (md5
4b86fb8bf8fb5dda085dc2cff4296d03):

- y10_through_parent_named (a break of law 2): `mid (chan c)` passes the
  interface to `sink (chan c, [c.W*2-1:0] z)`. Golden writes the default
  (31) in both copies; the base 31 and 15; the law 15 in both. Cells one
  step apart (cases/Y), golden's bound of z:
  ya (the top instance named `c` like every port): 31, the default. So the
  rule is not a name lookup; the direct cells y01..y09 (instance `ch`) fold
  connected as well.
  yb (`c.W-1`): the default; yc (z connected): the default;
  yg (modport on the sink's port only): the default;
  yh (modport on mid's pass-through port only): CONNECTED (15);
  yf (both): connected; yi (the modport declared, unused): the default.
  The boundary is the pass-through port of the module above: a
  modport-qualified port (`chan.snd c`) carries the connected value, a
  plain typed port (`chan c`) gives the default. Pair Y/yh_mid_modport /
  Y/yi_modport_declared_unused (one line). Fix 5, `R11V606_PBPLAINPASS_OFF`:
  law 2 abstains (the base's bytes) when a hop above the receiver passes
  through a port without a modport. My earlier pass-through cells all
  used `chan.snd` ports (c07 c14 c20 c23 fold, unchanged); the `.*`,
  array, generate and positional abstentions stand on their own pairs
  (each pair keeps modport ports and the same names).
- x14_union_member_struct (law 1 where golden does not fold): golden
  writes the pattern operation; the base UINT 81; the law `8'b01010001`.
  The type-changing read of fix 4 compared types by EQUIVALENCE, and a
  packed union of the local's struct is equivalent. Fix 6,
  `R11V606_NOFOLDMATCH_OFF`: the test is MATCHING types. Pair
  L1/x14m_struct_return (the struct return, golden BIN, STRICT_EQUAL) /
  Y/x14_union_member_struct.

Notes on the other landing cells: x09_signed_member writes golden's BIN
constant (another object differs); y03 (`$clog2(c.W)`) and y04 (a
conditional over c.W): golden keeps the sys_func_call / the operation
unfolded in all three copies; the base folds them (3 and 7) and the law
does not change a byte there (older rule, residue, not a gap of the law).

Cells whose bytes changed against the second verified binary (195 cells:
my 118, the implementer's 45, a20_func_ret, the 23 landing cells with a
golden, x14m and the Y cells): x14_union_member_struct (fix 6) and
y10_through_parent_named, ya, yb, yc, yg, yi (fix 5); each is now the
pristine binary's bytes. Switch identity over the 195: `R11U606_OFF` gives
P's bytes and `R11V606_OFF` the implementer's in all; each fix switch gives
the previous bytes only on its own cells.

Prediction for the stages probe, surelog, uhdm2rtlil on the new binary:
the same movers as before (a06 CHANGE, iface_param_port_width CHANGE in
both modes, the new cases EQUAL: 38), no suite row's bytes change against
the second run.

Third run (probe, surelog, uhdm2rtlil; the sv-tests stage stands from the
first gate, where neither law fires): exit 0, as predicted.
probe `regressions=0 conversions=0 changes=1 only-fresh=38 only-committed=0`
(CHANGE r11u164repro/cases/PV/a06_mp_ordered_two NOT_EQUAL -> STRICT_NOTEQUAL);
surelog `regressions=0 conversions=0 changes=0`; uhdm2rtlil
`regressions=0 conversions=0 changes=2` (iface_param_port_width default and
testflags CMP_NOTEQUAL -> STRICT_NOTEQUAL). All 4308 suite databases are
byte-identical to the second run; the probe databases are identical except
the one new case (x14m_struct_return).

## Landing check (master, land-change 1a)

Two rounds. The first, on the verifier's second binary, sent the pass
back: two of these 24 cells moved away from golden (y10: an interface
passed on through a plain port of the module above, the law wrote the
connected value where golden keeps the default; x14: a union return
whose member is the local's struct, the law folded the pattern where
golden keeps it). The verifier's third round found both boundaries
(R11V606_PBPLAINPASS_OFF, R11V606_NOFOLDMATCH_OFF, above).

This round: the third verified patch rebased on passes 605, 604 and
601 and on the comparator that also reads the object a reference is
bound to (no conflict). Judge: the strict comparator of the head, the
line comparison of the three dumps (golden v1.94, the head's binary,
the landing binary) and every range bound of each cell compared by
position.

Pairs rerun: the 28 cells of the B lines of
`tools/probe/r11u606repro/CLAUSES`: 10 go to STRICT_EQUAL, 2 leave
uhdm-cmp's difference and keep a line field, 16 keep the head's bytes
(the abstaining sides). 16 range bounds move, all to golden's value;
none away.

Held-out cells (cases/landing, 24; x03 gives no golden: Surelog
rejects a type key in the pattern):

| result | cells |
|---|---|
| head not equal, landing binary STRICT_EQUAL | 17 |
| STRICT_EQUAL before and after (y06) | 1 |
| nearer to golden, another object still differs (x09: the BIN constant is golden's) | 1 |
| the head's bytes, not equal before and after (x14, y03, y04, y10) | 4 |
| a bound or a constant moved away from golden | 0 |

y10 and x14 are the two cells of the first round: both keep the
head's bytes now. y10 stays open (golden writes the default in both
copies of the range, the head writes the connected value in one):
a residue, not this law's.

### The landing gate

Exit 0, `regressions=0` in the five stages. uhdm2rtlil:
iface_param_port_width to EQUAL in both modes (the verifier's gates
read it STRICT_NOTEQUAL on a line field: pass 604, landed since, wrote
that field). Probe: `r11u164repro/cases/PV/a06_mp_ordered_two` to
EQUAL for the same reason, 38 new cases, all EQUAL. No verdict moves in
the Surelog suite, sv-tests or the downstream stage.

Bytes against the control sweep with the verdict unchanged:
TypeParamPortBits (Surelog suite, both modes) and
typeparam_port_bits_localparam (uhdm2rtlil, both modes), law 1's BIN
constant; the downstream stage's copies of iface_param_port_width and
typeparam_port_bits_localparam, and ibex_top_tracing, whose database
in the uhdm2rtlil stage is byte-identical to the control's (the
run-to-run byte difference pass 608 is looking into).
