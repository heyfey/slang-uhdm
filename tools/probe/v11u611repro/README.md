# v11u611 — adversarial verifier of r11u611, on Surelog / UHDM v1.95

Verdict per law:

| law | verdict |
|---|---|
| § tpMemberReparentsDefault611 | ACCEPT-WITH-FIX (four too-wide shapes, two too-narrow; six bounds added, each its own switch; round two (section 7): the first-copy bound re-keyed on the definition's member, and an override bound added) |
| § vsIpsWidthNamesByIps611 | ACCEPT |
| § elabCaGenArrIdxAtElem611 | ACCEPT (the law also covers instance and interface arrays; golden agrees) |

The implementer measured on Surelog v1.94. Everything below is measured again
on v1.95 golden (Surelog run on each case in this pass), with the base
(pristine) binary of the v1.95 branch and the rebased patch. Direction: A,
LHS, `-` = golden; B, RHS, `+` = ours.

## 1. The implementer's cases on v1.95

All 50 cases under `tests/probe/r11u611repro` read STRICT_EQUAL on the
rebased binary and on the verified one; the 8 residues under
`tools/probe/r11u611repro` stay residues (a17 `#28 fullname`, a22 `#64 line`,
e01 `#106 fullname`, a12 c09 c10 c11 s05 not uhdm-cmp equal). Every pair of
the implementer's CLAUSES reads on v1.95 golden as it did on v1.94:
a01/a02, a04/a03, a20/a24, b01/b13, b15/b16, c05/c02, c01/c04 (left moves
from wrong to STRICT_EQUAL, right is STRICT_EQUAL at both binaries; each pair
differs in the one line its clause names). No clause came out.

## 2. Switch-off identity

`R11U611_OFF=1` on the verified binary writes the pristine binary's bytes on
all 165 cells of this pass (the implementer's 58 cases, the verifier's 105,
v11u225repro FA/f01 f02). Each law switch (`R11U611_TPMEMBERPARENT_OFF`,
`_VSIPSWIDTH_OFF`, `_ELABCAGENIDX_OFF`) moves only the cells of its own law,
and each verifier switch (`R11V611_TPCASCOPE_OFF`, `_TPNET_OFF`,
`_TPGENSTRUCT_OFF`, `_TPRELAY_OFF`, `_TPFIRSTCOPY_OFF`) only the cells of its
bound (x03 x03d x15 x15i; x02 x02b x02w; g01 g02 g05; t03; a04 t05-t08 —
a04 t05 t06 read STRICT_EQUAL with or without the last).

## 3. Attack grid (held out; cases under tests/probe/v11u611repro/cases, residues under tools/probe/v11u611repro/cases)

Classification against golden, P = pristine, R = rebased (before the fixes),
F = verified. "toward" = the objects the law adds or changes are golden's
(checked line by line on the dumps).

### VC — § elabCaGenArrIdxAtElem611 (31 cells)

Axes: the array the path selects (generate array, instance array v04 v05,
interface array v01 v02 v03 v26 v27 v28, 2-D interface array v31, nested
generate v12 v13); the index form (parameter v01, expression `N-1` v02,
`K-1+1` v19, enum constant v22, package constant `p::K` v23); the right-hand
side form (unary, binary, `+ 4'd1` v30, cast `4'(...)` v11, `$unsigned` v10,
function call v09, operation over a call v20, concatenation with a part
select v21, bare path v03); the left-hand side (output variable, output wire
v25, internal variable v29, part select v06, concatenation v24, interface
member v17); the statement (module CA, CA with a delay v07 v08, generate-scope
CA v26, port actual v18 v27); the instance (top, below the top with override
v15, two instances v16); a struct member path v14.

| cells | result |
|---|---|
| v04 v05 v08 v11 v15 v16 v19 v20 v22 v25 v29 v30 | wrong -> STRICT_EQUAL |
| v06 v09 v10 v24 | right, law silent, right |
| v01 v02 v23 v28 v31 (interface arrays), v12 (nested generate) | not equal for other reasons; every moved object toward golden (`work@dut.b[K].v.K` under the bit_select, `...b[N - 1].v.b.N`) |
| v03 v13 v14 v17 v18 v21 v26 v27 | not equal / strict-different for other reasons, law silent |
| v07 | residue (A): `assign #D y = g[K].r` — the delay makes Surelog clone without an operation; golden names the index through the path, the law stays out |

No pristine-right, patched-wrong cell. The master's interface-array question:
v1.95 writes the same re-parented index on an interface-array path as on a
generate-array path (f01 f02 v01 v02 v28 v31), so the probe moves of
v11u225repro FA/f01 f02 are toward golden (they are not equal on v1.95 for the
interface_array object the pin added).

### VB — § vsIpsWidthNamesByIps611 (25 cells)

Axes: the width form (paren `(W)` w01, literal expression `4/2` w02,
localparam w03, package constant w04, cast w05, function call w06, `$bits`
w07, shift w15, ternary w16, modulo w17, enum constant w18 / bare enum w19,
second parameter w24, genvar w25); the base (port, local variable w08, struct
member w09, function argument w10, block-local automatic w23, generate-scope
path w12, interface port member w14, packed 2-D w20); the index (literal,
variable w13, three selects w21); the instance (below the top with override
w11); two selects in one concatenation w22.

| cells | result |
|---|---|
| w03 w05 w07 w08 w10 w11 w13 w15 w16 w17 w18 w20 w21 w22 w23 w24 w25 | wrong -> STRICT_EQUAL |
| w01 w02 w04 w19 | right, law silent, right |
| w06 | `endcol` before and after; the width's reference moved to golden's `work@dut.q.q.W` |
| w09 w12 w14 | not equal for other reasons, law silent |

### VA — § tpMemberReparentsDefault611 (36 cells)

Axes: what writes a variable of the parameter's type (output port x01, net
declaration assignment x02, `wire d_t` x02w x02b, variable initializer x02v,
generate-block CA x03 x03b x03c x03d, concatenation LHS x05, bit select x06,
unpacked array of the type x11, delay x12, `+` RHS x34, a second type
parameter x09, a struct default's member type x16); the scope (interface x15
x15i x15n against module x15m, generate-block struct g01 g02 g05 against
g03 g04, localparam type in the body x23, localparam type in the header x33,
two instances x32); nested union member x17; the default form (literal range
x24, `int` x28, `$clog2` x25, 2-D packed x26, `bit` x27, package constant
x29); how the struct is used (`always_comb` x30, function return x31).

Breaks found on the rebased binary (both cells wrong at the base, the law
added an object golden lacks):

- **a12 / g01 g02 g05: a struct declared inside a generate block.** Golden
  keeps the default under the type_parameter (`work@dut.d_t.W`); the law
  re-parented it at the member (`work@dut.g[0].s_t.a.W`). Fix
  `structInGenBlock611`, `fixOn(611, "R11V611_TPGENSTRUCT_OFF")`. Pair g03
  (typedef in the body, variable in the block: golden re-parents) against g02.
- **x02w x02b: a net of the parameter's type.** Golden parents the default at
  the `logic_net` (either declaration order); the law moved it to the member.
  A net declaration assignment (x02) unparents it like a CA. Fix
  `tpDefaultNetDecl611`, `fixOn(611, "R11V611_TPNET_OFF")`: the law abstains
  (pristine bytes). Pair x02n (`d_t q;`: golden re-parents) against x02w
  (`wire d_t q;`). A PORT's net is not counted: `input d_t x` (the
  implementer's a18) and `input wire d_t z` (p3, p4) keep the member in
  golden. (A first version of the fix counted port nets and undid a18's
  conversion; the probe stage of the first gate showed it, that gate was
  stopped, and the fix now skips every port's internal net.)

Found by the content scan of the first full gate (open uhdm2rtlil rows
whose names moved away from golden's), with minimal cells:

- **t03 (uhdm2rtlil relayed_typeparam_dependent_default): a type parameter's
  DEFAULT struct relayed as an instance's override** (`gc #(.b_t(b_t))`).
  Golden writes a copy per instance and names the default's references its
  own way per copy; the law moved `work@sub.d_t.W` to `a.W` and
  `work@child.idx_t.IdxWidth` to `idx.IdxWidth` (golden
  `work@child.rule_t.idx.IdxWidth`). Fix `tpStructRelayed611`,
  `fixOn(611, "R11V611_TPRELAY_OFF")`: abstain when the struct stands in a
  type parameter's type assignment and the definition passes that parameter
  in an instance's parameter list. Pair t04 (no relay: golden re-parents,
  STRICT_EQUAL) against t03 (`.b_t(b_t)` added). A TYPEDEF relayed the same
  way keeps the law (typeparam_relay_name_capture converts).
- **t07 t08 (uhdm2rtlil typeparam_genscope_struct): a typedef relayed to an
  instance from a generate block is built a second time**, and the last build
  took the default; golden's owner is the first copy (names
  `work@mid.comp_t.data.DW`, ours had `...gen_outs[1].u_tap.c_t.comp_t.data.DW`).
  Fix: the first build of a member keeps it (`tpReparented611v` in
  LawState.h, `fixOn(611, "R11V611_TPFIRSTCOPY_OFF")`). t07 t08 read
  STRICT_EQUAL only with it; t05 t06 (the relay outside a generate block) and
  every other cell read the same with or without it.

Too narrow (pristine-wrong, rebased-wrong, golden re-parents), fixed because
the same predicate covers them (`R11V611_TPCASCOPE_OFF`):

- **x15 x15i: an interface.** The abstention (a CA writing a variable of the
  type) does not hold in an interface: golden re-parents at the member. Pair
  x15m (`module`) against x15i (`interface`), the one keyword.
- **x03 x03d: a variable declared in a generate block and written there.**
  Golden re-parents; a module-level variable written from a generate block
  unparents (x03c). Pair x03c against x03d (where `d_t q;` stands).

| cells (verified binary) | result |
|---|---|
| g03 g04 p3 p4 t01 t02 t04 t05 t06 t07 t08 x02n x03 x03d x05 x06 x09 x11 x15 x15i x15n x25 x26 x27 x30 x31 x32 x33 | wrong -> STRICT_EQUAL |
| x01 x03c x12 x15m x16 x34 (abstention) and x24 x28 (parent moved toward golden, strict reads equal either way) | right -> right |
| x02v x17 x29 | not equal for other reasons; moved objects toward golden |
| g01 g02 g05 x02 x02a x02b x02w x03b | law abstains: pristine bytes |
| x23 | residue (A): `localparam type` in the body, outside § tpMemberBindsDefDefault524 |

Coverage (the verifier's 105 cells): 70 cells where golden shows what a law
writes and pristine does not; the verified binary reproduces it in 57 (now
STRICT_EQUAL), moves every changed object toward golden in 11 that stay
different for other reasons (v01 v02 v12 v23 v28 v31 w06 x02v x17 x29, t03's
gc copy), and
abstains in 2 (v07, x23: residues). 16 cells right at both binaries, 21 cells
the laws leave alone (pristine bytes). No cell moves away from golden.

What every cell of the grid has in common, and the cell that flips it: one
file; `dut` is the top (flipped: a10 a11 v15 v16 w11 w14 x15* x32); a
continuous assignment at module level (v07 v08 delay, v26 generate scope,
v18 port actual, b12 always_comb); the parameter names `W`, `N`, `K`, `d_t`
(flipped: v22 enum, v23 package, w18 enum, w24 `H`, x09 `e_t`, a27 `e_t`
`b_t`).

## 4. Movers predicted before the gate

- surelog: CONVERSION TypeParamRelayNameCapture (default, testflags).
- uhdm2rtlil: CONVERSION genloop_two_ff_halves_unpacked_elem,
  genscope_memory_dyn_index, typeparam_relay_name_capture (both modes each).
- probe: only-fresh the 50 + 73 new cases (all EQUAL); CONVERSION
  r11u149verify/cases/scv/n01_2d_elem_ips_width,
  r11v140repro/sca/a19_elem_ips_width, v11u246repro/cases/PE/e15_ips_width,
  v11u308repro/cases/VA/va14_rdcat if v1.95 left them strict-different by
  the width name only; v11u225repro FA/f01 f02 move bytes and stay
  NOT_EQUAL.
- svtests: no conversion predicted; byte moves only toward golden.

## 5. Gate (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`): exit 0

| stage | result |
|---|---|
| probe | `regressions=0 conversions=3 changes=0 only-fresh=123 only-committed=0`; the 123 fresh cases (50 + 73) all EQUAL; CONVERSION r11u149verify/cases/scv/n01_2d_elem_ips_width, r11v140repro/sca/a19_elem_ips_width, v11u246repro/cases/PE/e15_ips_width (§ vsIpsWidthNamesByIps611) |
| surelog | `regressions=0 conversions=2 changes=0`; CONVERSION TypeParamRelayNameCapture default, testflags |
| uhdm2rtlil | `regressions=0 conversions=6 changes=0`; CONVERSION genloop_two_ff_halves_unpacked_elem, genscope_memory_dyn_index, typeparam_relay_name_capture (both modes each) |
| svtests | `regressions=0 conversions=0 changes=0` (EQUAL=1785 DIFFERENT=174 of 2346, as the baseline) |

Against the prediction: every predicted conversion came; v11u308repro VA/va14_rdcat
did not convert (v1.95 leaves it NOT_EQUAL on `decompile`, a difference the
pin added). No mover the pass does not name.

## 6. Content scan (gate against the base's control sweep)

`contentscan.sh <gate> controlsweep`: 47217 pairs with different bytes — STRICT_EQUAL 46871, RAW_STRICT_EQUAL 4, ONLY_SWEEP 123 (this pass's new cases), NOT_EQUAL 199 (156 sv-tests, 43 suite rows), STRICT_NOTEQUAL 20. Every pair but the ones
below differs in bytes only (STRICT_EQUAL) or is a new case of this pass
(ONLYA). The NOT_EQUAL / STRICT_NOTEQUAL pairs were read on dumps with the
two checkouts' and two sweeps' paths normalised and spans and `vpiSize`
dropped (the control sweep ran in the main checkout, the gate in a worktree:
`__FILE__` strings change length and shift columns): all of sv-tests, the
UVM rows of the Surelog suite (SimpleUVM, MiniAmiq, SeqDriver, Scoreboard),
ApbSlave and the ibex rows of uhdm2rtlil are path noise only. What remains:

| row | status | moved objects | against golden |
|---|---|---|---|
| probe r11u149verify/cases/scv/n01_2d_elem_ips_width, r11v140repro/sca/a19_elem_ips_width, v11u246repro/cases/PE/e15_ips_width | CONVERSION | width names (§ vsIpsWidthNamesByIps611) | equal |
| surelog TypeParamRelayNameCapture (2 modes) | CONVERSION | § tpMemberReparentsDefault611 | equal |
| uhdm2rtlil genloop_two_ff_halves_unpacked_elem, genscope_memory_dyn_index, typeparam_relay_name_capture (2 modes each) | CONVERSION | the three laws | equal |
| probe v11u225repro/cases/FA/f01, f02 (NOT_EQUAL) | open | the index of `b[K].w` / `b[N-1]` re-parented at the bit_select, names `work@dut.b[K].w.K` | toward (golden's objects, line by line) |
| probe v11u308repro/cases/VA/va14_rdcat (NOT_EQUAL) | open | `work@dut.b[K - 1].w.b.K`, `work@dut.b[K].w.K` under the bit_select | toward |
| uhdm2rtlil typeparam_default_twin_inst (2 modes, NOT_EQUAL) | open | default under member `addr`, `work@intf.ar_t.addr.AXI_ADDR_WIDTH` | toward (golden's name) |
| uhdm2rtlil typeparam_genscope_struct (2 modes, NOT_EQUAL) | open | defaults under members `data`, `idx`, `work@mid.comp_t.data.DW`, `work@mid.comp_t.idx.IW` | toward (golden's names; with the first gate's binary these read `...gen_outs[1].u_tap.c_t.comp_t.data.DW`, away: fixed by R11V611_TPFIRSTCOPY_OFF) |
| uhdm2rtlil relayed_typeparam_dependent_default (2 modes; the scan reads it STRICT_EQUAL base against patched) | open | grandchild's `addr_t` default (`logic`) under member `start_addr` | toward (golden's parent); the `IdxWidth` name the first gate's binary moved away (`idx.IdxWidth`) stays pristine now (R11V611_TPRELAY_OFF) |

No object moved away from golden in an open row. uhdm2rtlil rows whose bytes
moved while they stay not equal (where a downstream verdict could move):
typeparam_default_twin_inst, typeparam_genscope_struct,
relayed_typeparam_dependent_default.

The first full gate (binary before the relay and first-copy bounds) was also
exit 0 with the same conversions; its scan showed the two away-moves above,
which the bounds remove.

## 7. Round two (sent back from the landing check)

Rebased on 566f12eed (passes 608 and 610 in the base; `git apply -3`, both
tails of LawState.h kept). Base binary: the control binary of 566f12eed.
The landing check found § tpMemberReparentsDefault611 writing a name neither
golden nor the base has when the declaring module has two or three
instances and the struct typedef is relayed from a generate block
(`work@dut.w.g.u.c_t.s_t.a.W` where golden has `work@mid.s_t.a.W` and the
base `work@mid.d_t.W`; t08 u02 u05 u06 u07 u08 of the check's 52 cells).

**Golden's rule.** The type parameter's default has ONE owner per
definition: the member of the struct copy that is built first for the
definition. That is the definition's own member (`work@mid.s_t.a.W`) unless
a variable of the struct type is declared in the module body, in which case
it is that variable's copy (`s_t.a.W`, the copy has no parent). It does not
depend on how many instances there are, on which instance overrides `W` or
`d_t`, on the order of the instances or of the modules in the file, on the
depth of the hierarchy, or on where the relaying instance stands (body,
generate-if, generate-for of 1 or 2 iterations, nested generate, two relays
in one block); a variable declared in a generate block never takes it
(f01 against f06: `s_t v` in a generate block against in the body).
The bound of round one keyed "first build" on the member SYMBOL of one
instance body, and every instance body has its own, so the second instance
took the default again. **Fix:** the key is the member's declarator
(`fm.getSyntax()`), the definition's member, shared by every instance body
(`R11V611_TPFIRSTCOPY_OFF`, the same switch: off, the bytes are the law
without the bound, identical to round one's binary with the switch off on
all 537 cells).

**A second break found by the name check** (the strict comparator
canonicalises full names, so a STRICT_EQUAL cell can still carry a wrong
name: every cell below was also judged by `vpiFullName` of the default's
references, golden against base against ours). A struct that is a type
parameter's DEFAULT in a module whose every instance overrides that
parameter (`gc #(.b_t(logic [5:0])) g`, round one's t03 at its `gc`) is
built only as the definition's default, which the base hangs under the
type_parameter `work@gc.b_t` where golden leaves it unparented; the law
named the default `work@gc.b_t.a.W` (golden `a.W`, base `work@gc.d_t.W`).
**Fix:** abstain when no instance of the definition keeps that parameter
and the default holds references (`tpDefaultStructOverridden611`,
`refNames611`, `R11V611_TPOVERRIDDEN_OFF`). This is an abstention (an A
clause), not golden's boundary: golden re-parents the default at the member
there too, but hangs the overridden default struct under the type_parameter
in uhdm2rtlil relayed_typeparam_dependent_default (`rule_t`) and leaves it
unparented in o2 and t03, a rule this pass did not decode; only the names
of references inside the default follow that parent, so a default without
references (that row's `addr_t = logic`) keeps the law and its move toward
golden's parent (`start_addr`). A first version without the reference
clause put that row back to base bytes (seen in the content scan; the gate
was rerun on the final binary). Pair o1 (no
override: `a.W`, STRICT_EQUAL) against o2 (`#(.b_t(logic [5:0]))`: base
bytes). With one instance that keeps the default (o4, o5: before or after
the overriding one; o11 in a generate block; o12 one level down) the law
holds and writes `a.W`; every instance overriding (o2 o3 o8 o9 t03, o10 an
instance array, o13 in a generate block) gives the base's bytes. Keying on
"this instance overrides" alone (tried first) left the default under the
orphan copy of the second instance in o5 (two extra weakly referenced
objects golden does not have).

Also fixed by the declarator key: round one's VA/t04 read STRICT_EQUAL but
named sub's default `a.W` (neither golden nor base: the comparator
canonicalised it); it now reads golden's `work@dut.u.y.a.W`.

### 7.1 The coordinator's 52 cells, final binary

| cells | base | final |
|---|---|---|
| a01-a09 a12 a13, b01-b03 b05-b09, c01-c04 c07 c10 c11, t01-t07 t09, u01 u03 | not equal | STRICT_EQUAL (36) |
| b04 c06 c08 | STRICT_EQUAL | STRICT_EQUAL, base bytes |
| c05 c09 | not equal (structural) | base bytes |
| a10 a11 a15 u04 (structural), a14 (#10 -> #98) | not equal | not equal, toward golden; a15 the older residue (enum default written as logic_typespec) |
| t08 (#36 -> #378), u06 (#36 -> #393), u08 (#44 -> #406) | not equal | default named `work@mid.s_t.a.W` (golden's); the first difference left is the base's name of the relay copy's member ref_typespec (`work@dut.w.g.u.c_t.s_t.a`, golden `s_t.a`) |
| u02 u05 u07 (structural) | not equal | default named `work@mid.s_t.a.W` (golden's); the structural difference left is the base's decompile of a `[W:0]` port bound |

Every one of the 52: no reference name that neither golden nor the base has;
no strict difference the base does not have (difference sets compared, index
stripped), a15 aside.

### 7.2 Axis grid (311 + 13 cells, scratch generator; kept cases under VD)

Axes: instances of `mid` 1/2/3 x (same parameters, the last overrides `W`,
the last overrides `d_t`, the first overrides `W`) x variable of `s_t` in
{body, generate-if, generate-for 1, generate-for 2, nested generate, none}
x relay `tap #(.c_t(s_t))` in the same six places; plus mid declared after
dut, depth dut->top2->mid (1 and 2 instances), two relays in one block,
relay target `tap2` whose own type parameter defaults to a struct, typedef
in a generate block (law abstains, golden keeps `work@mid.d_t.W`), struct
from a package (no type parameter: untouched). The 13 `gc` cells (o1-o13)
cover the override axis.

| binary | cells with a name neither golden nor base has | STRICT_EQUAL |
|---|---|---|
| base | 0 | 0 of 311 |
| round one's key, rebased | 166 | 115 |
| final | 0 (of 311 + 13 + 52 + 165) | 115 (+3 of 13) |

The 166 cells of round one's key: every cell with two or three instances
and a relay, except where a body variable takes the default first. The
final binary adds no strict difference the base does not have in any of the
541 cells (a15 aside); the non-equal cells keep base residues only (the
relay copy's member ref_typespec name, a `[W:0]` port bound decompile, the
tap2 default struct, the gc override cells' struct parent).

Kept: tests/probe/v11u611repro/cases/VD f01 f02 f03 f05 f06 o1 o6 o7
(STRICT_EQUAL); tools/probe/v11u611repro/cases/VD f04 f07 f08 f09 f10 o2-o5
o8-o13 (not equal for base residues; the default reads golden's name or the
base's bytes).

### 7.3 Switch-off identity (final binary, 537 cells: this pass's 165, the 311 + 13 grid, the 52)

`R11U611_OFF=1` = base bytes on all 537. `R11V611_TPOVERRIDDEN_OFF=1` = the
binary before that bound on all 537. `R11V611_TPFIRSTCOPY_OFF=1` (with
`_TPOVERRIDDEN_OFF`) = round one's rebased binary with
`R11V611_TPFIRSTCOPY_OFF=1` on all 537.

### 7.4 Gate and content scan (final binary, base 566f12eed)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`: exit 0.
probe regressions=0 conversions=3 only-fresh=131 (this pass's new cases);
surelog conversions=2 (TypeParamRelayNameCapture, both modes); uhdm2rtlil
conversions=6 (genloop_two_ff_halves_unpacked_elem,
genscope_memory_dyn_index, typeparam_relay_name_capture, both modes);
svtests 0. The same conversions as round one's gate on the old base: the
predicted movers did not change with passes 608 and 610 in the base.

`contentscan.sh <gate> control/566f12eed`: 47329 pairs with different
bytes — STRICT_EQUAL 46975, RAW_STRICT_EQUAL 4, ONLY_SWEEP 131, NOT_EQUAL
199, STRICT_NOTEQUAL 20: the same rows as round one's scan, the conversions
above and the open rows of section 6 (sv-tests, the UVM rows, ApbSlave and
the ibex rows are path noise: the control ran in the main checkout). The
three uhdm2rtlil rows read again against golden, by name (both modes):

| row | moved | against golden |
|---|---|---|
| typeparam_genscope_struct | `work@mid.pl_t.DW` -> `work@mid.comp_t.data.DW`, `work@mid.idx_t.IW` -> `work@mid.comp_t.idx.IW` | golden's names |
| typeparam_default_twin_inst | `work@intf.addr_t.AXI_ADDR_WIDTH` -> `work@intf.ar_t.addr.AXI_ADDR_WIDTH` | golden's name |
| relayed_typeparam_dependent_default | grandchild's `addr_t` default (`logic`, no reference) from the type_parameter to member `start_addr` | golden's parent; `work@grandchild.idx_t.IdxWidth` stays the base's (the continuous-assignment abstention; golden `work@grandchild.rule_t.idx.IdxWidth`) |

No name that neither golden nor the base has, in any of the three.

## Landing check (master, land-change 1a)

Two checks. The first, on the first verified patch, sent it back: with
the declaring module instantiated two or three times and the typedef
relayed from a generate block, the default's reference took the name of
the last instance's relay (`work@dut.w.g.u.c_t.s_t.a.W`; golden
`work@mid.s_t.a.W`, the base `work@mid.d_t.W`) in six of 52 held-out
cells. Section 7 is the verifier's second round on that.

The second, on the second-round patch applied on the head that holds
passes 608, 614, 613 and 615: 86 held-out cells (sources under
`landing/`; goldens of Surelog v1.95; judged by the lines the patched
dump adds to or removes from the base's against golden's, by the list
of all objects of the database, and by the full names of the
references in the default).

- The 52 of the first check (a, b, c: the struct's shape, the width's
  form, the right-hand side's form; t, u: the variable and the relay in
  the body or a generate block, one to three instances, with and
  without overrides).
- 34 new: every single-instance cell of the first check with its module
  renamed and instantiated twice (x_: the second instance overrides `W`;
  y_: two instances without overrides), the axis the first check broke
  on, crossed with every form the first check had only once.

61 from a strict difference of a full name to STRICT_EQUAL, 6 equal
before and after, 19 not equal before and after (15 structural at the
base, 4 on another full name of the base). A line the patched dump has
more often than golden and the base both: 0 in the 86. The six cells of
the first check read golden's `work@mid.s_t.a.W` and no name of an
instance's relay. One object key the patched database has that neither
golden nor the base has: in a15 and x_a15 (an enum as the default) the
`logic_typespec` the base writes for the enum stands under the member
instead of under the type parameter: the base's object at golden's
parent, the older residue (golden writes an enum_typespec).

Pairs rerun: f01 / f04 differ in one added instance line (`mid w
(.x(x));`); b01 / b13 in the width (`W/2` against `W`); c05 / c02 in the
operator of the right-hand side.

### The landing gate

Exit 0, `regressions=0` in the five stages. Movers: TypeParamRelayNameCapture
(Surelog suite) and genloop_two_ff_halves_unpacked_elem,
genscope_memory_dyn_index, typeparam_relay_name_capture (uhdm2rtlil) to
equal in both modes; six probe cases to EQUAL (three more than the
verifier's gate on the older base: v11u225repro FA/f01 and FA/f02 and
v11u308repro VA/va14_rdcat carried a second difference there that pass
613 removed); 131 new probe cases, all EQUAL. No sv-tests and no
downstream verdict moves.

Bytes against the control sweep: 8 of 1242 Surelog-suite databases, 26 of
3132 uhdm2rtlil, 13 of 1570 downstream: the conversions, the open rows
below, and rows that read equal before and after
(TypeParamBitsBoundType, typaram_internal_struct_binding,
typaram_reimport_func_local, typeparam_bits_ancestor_member,
typeparam_struct_sibling_member_offset), where the law moves the
default's `vpiParent` to the member, a field neither comparator reads.
Read against golden with the comparator extended by the parent of every
object: the objects whose parent differs from golden's go from 45 to 34,
27 to 18, 20 to 9, and to 0 in typaram_reimport_func_local; in no row
does the count rise.

Content against the control sweep (`scripts/content_scan.sh`): moved in
the six probe conversions, the four converted tests, and two open
uhdm2rtlil rows in both modes: typeparam_default_twin_inst
(`work@intf.addr_t.AXI_ADDR_WIDTH` becomes golden's
`work@intf.ar_t.addr.AXI_ADDR_WIDTH`) and typeparam_genscope_struct
(`work@mid.pl_t.DW` and `work@mid.idx_t.IW` become golden's
`work@mid.comp_t.data.DW` and `work@mid.comp_t.idx.IW`). No other pair
moved content.
