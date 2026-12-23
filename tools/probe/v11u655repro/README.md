# Pass 655, verifier (v11u655repro)

Base feccfdfdd (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4); the
implementer's patch (r11u655repro, written on 07cff54e4) applied with
`git apply -3`, built; verified binary built from this tree.

## Verdict

§ patMemberBoundCopy655: **ACCEPT-WITH-FIX** (five fixes, each switched under
`fixOn(655, ...)`; `R11V655_OFF=1` gives the implementer's bytes,
`R11U655_OFF=1` the base's).

## 1. Reproduction (implementer's binary on this base)

- CastStructMemberSize, default and testflags: CONVERSION CMP_NOTEQUAL to
  CMP_EQUAL (reproduced).
- iface_member_packed_elem_select, default and testflags: CHANGE CMP_NOTEQUAL
  to STRICT_NOTEQUAL fullname(1) (reproduced). The field left: the
  ref_typespec of the pattern operation of the import copy of `DEF` in
  `work@dut.iccm.iccm_mem_export` (golden named, ours unnamed): not this law.
  By objects (idlist, per key): beyond golden base 32, patched 27; golden's
  missing base 109, patched 103; the keys the law moved: constants of the
  three bounds (`16:69 ^range` 0 to 3 as golden; base's `21:48`, `34:48`,
  `60:56` folds gone) and `ref_typespec ^constant` 0 to 3 (golden 7). Parents
  (`--parent 3`): 34 objects differ, none written by the law (import,
  string, struct typespecs as before; the member's logic_typespec has golden
  parent `ref_typespec`, ours `typespec_member`: a golden quirk of the
  member typespec, not an object the law adds).
- The implementer's grid (37 cells, both modes): every verdict reproduced,
  0 objects beyond golden and base per key.

## 2. Attack grid (held out, 130 cells, both modes)

Built from the construct's axes before reading the implementer's cases;
template `pk::cfg_t {hi, lo}`, parameter `C`, member `lo` (names other than
the implementer's), then varied. Cells under
tests/probe/v11u655repro/cases/A (83, STRICT_EQUAL in both modes) and
tools/probe/v11u655repro/cases/A (44, not equal; 3 cells Surelog or slang
rejects: dropped).

| axis | cells |
|---|---|
| member value form | f01 to f31: 4'H2, binary, octal, unsized 'h/'b, decimal, signed 4'sd2, underscores, wider 8'h02, 1+1, cast, int, bit, byte, signed member, int 'd2, shift, 4'd2, int unsigned, '1, another parameter (logic, int), enum constant, function call, concatenation, default:, type key, positional, ternary, nested struct member, whole nested; c01 to c03 |
| bound form | b01 to b10: both bounds, ascending, two dimensions, the same member twice, index `C.lo[1]`, `pk::CFG.lo`, `C.lo-1`, parenthesised, two declarations same / other member |
| where it stands | p01 to p28, n01 to n07: net, net with init, ANSI in/out, non-ANSI port with net, typedef with three uses, struct member, function return and argument, task argument, function local, always local, parameter type, unpacked dimension, interface variable, interface port (modport and plain), named and conditional generate block, package variable, class property, declarators with init and unpacked dims, three declarators, type parameter, `var`, `bit`, `reg`, implicit `var` |
| parameter | q01 to q14: module localparam, parameter default a pattern, two instances two overrides (variable and port), two instances default, defparam, literal override, override by a parameter, type parameter struct, interface localparam, a chain `L = C`, anonymous struct, pattern override, other names and order |
| sharing | h02 to h12, s01 to s17: two declarations of one member in every order and kind (variables, ports, port and variable, net and variable, `var` and plain, typedef before and after a variable, typedef with three uses, generate block beside a module variable, interface with two variables, two instances) |

What every cell still has in common: one package typedef `cfg_t` with a
4-bit member, value 2; single file; module named `dut`. Flipped: member width
(int, byte, 8-bit `hi`), names (q14 renames every identifier and orders the
members the other way), parameter source (q01 to q11).

### What broke on the implementer's binary (per key: an object neither golden nor the base has)

| cells | break | fix |
|---|---|---|
| b09 b04 p04 h02 h03 h08 h09 h10 h11 (h11 read STRICT_EQUAL) | a second copy per declaration: golden keeps ONE copy per member in a scope, shared by every declaration (and both dimensions of one), owned by the LAST declaration's range and named by it; the implementer keyed the copy by the bound's syntax, leaving the first declaration's copy unreachable | § patMemberBoundShare655v (R11V655_SHARE_OFF): key the shared copy by (scope, parameter, member); a later declaration reparents and renames it |
| p05 h06 h07 | a typedef used by several declarations: the copy moved from the pattern operation to a range | § patMemberBoundShare655v: a typedef's copy stays under the pattern; h04: a typedef never takes a variable's copy, a variable takes a typedef's |
| p09 h12 | the packed type of a parameter: golden keeps the hier_path | § patMemberBoundUnreduced655v (R11V655_UNREDUCED_OFF): abstain |
| p14 | a class property: golden keeps the hier_path | § patMemberBoundUnreduced655v: abstain |
| f24 | a member written as a function call: golden keeps the call (and the hier_path); our listing folded it | § patMemberBoundCall655v (R11V655_CALL_OFF): abstain (default chain read) |
| p23 | an interface variable whose member is also selected through an interface port (`p.C.lo`): golden has ONE object, stamped at the select, owned and named by the select's variable | § patMemberBoundPortSel655v (R11V655_PORTSEL_OFF): the select takes the interface instance's copy |
| p26 h10 (name) | a `var` or `reg` declaration: golden leaves the reference unnamed | § patMemberBoundName655v (R11V655_NAME_OFF) |

### Counts on the verified binary (default / --elabuhdm, the same in both)

| | implementer's 37 | held-out 127 |
|---|---|---|
| base not equal, verified STRICT_EQUAL | 24 | 77 |
| equal on the base, untouched | 1 | 6 |
| touched, not equal (residues) | 5 | 26 |
| untouched, not equal (abstentions, other causes) | 7 | 18 |
| cells with an object beyond golden and the base (per key) | 0 | 0 |
| cells whose sum beyond golden rose over the base's | 0 | 0 |

Coverage: of the held-out cells where golden writes the copy at a range,
the verified law writes golden's object in every one I read (the copied
constant's position, text, size, kind and reference); the cells left not
equal differ first at another object or at the reference's name only.
Probe harness (`check_probe.py`, the gate's flags) on the 108 new cases
(25 implementer, 83 verifier): EQUAL 108, strict equal 108.

## 3. Residues (ranked by how close)

1. p04 (non-ANSI port with net), m33: the copy right, the reference's name.
2. p28 (`reg` written in an initial block), p01 (net with initializer: golden
   two copies, ours one): the reference named by another path.
3. p23 h01 h13 (interface port): the law's object right; one ref_typespec
   name of the interface's import copy (the iface_member row's cause (2)).
4. m20 (typedef single use with a localparam): the reference's name.
5. m05 b06 h05 p13 (package parameter read directly or by `pk::`):
   the copy right, a ref_typespec depth or the name.
6. c03 (`$bits` member): the listing's end column carried into the copy.
7. Cells whose first difference is before the law's object (f09 f17 f21 f22
   f28 f29 f31 p12 p24 s13 q05 q08 q11 n07 m18 m24): the law's object is
   golden's there.

## 4. Switch-off identity

Every case of the worktree's probe set (47,477 dut.sv, the probe stage's
flags `--single-unit --nobuiltin`): the verified binary with `R11U655_OFF=1`
against the pristine binary, 47,477 of 47,477 byte-identical; with
`R11V655_OFF=1` against the implementer's binary, 47,477 of 47,477
byte-identical. On every abstention cell of the grid (f24, c01, p09, u01,
p14, k01) the verified binary writes the base's bytes.

## 5. Predicted movers (written before the gate)

- surelog: CastStructMemberSize default and testflags convert.
- uhdm2rtlil: iface_member_packed_elem_select default and testflags change
  CMP_NOTEQUAL to STRICT_NOTEQUAL fullname(1); its database bytes move with
  the verdict not equal (the one row whose downstream verdict can move).
- probe: 108 new cases (25 r11u655repro, 83 v11u655repro), all EQUAL; no
  baseline row moves.
- svtests: no row moves.

## 6. Gate and content scan

Gate: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary, exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=108 (the 25
  implementer and 83 verifier cases, all EQUAL).
- surelog: regressions=0 conversions=2: CastStructMemberSize default and
  testflags, CMP_NOTEQUAL to CMP_EQUAL (predicted).
- uhdm2rtlil: regressions=0 conversions=0 changes=2:
  iface_member_packed_elem_select default and testflags, CMP_NOTEQUAL to
  STRICT_NOTEQUAL fullname(1) (predicted; its bytes moved, verdict not
  equal: the one row whose downstream verdict can move).
- svtests: regressions=0 conversions=0 changes=0 (predicted).

Content scan against the control sweep of feccfdfdd: 313 pairs moved in
content: 108 ONLY_SWEEP (the new cases), 4 RAW_STRICT_EQUAL (Tnoc in both
suites and sv-tests, a probe case: content equal), the 4 gate movers, and
199 NOT_EQUAL or STRICT_NOTEQUAL rows of the checkout path (the ibex and
prim_lfsr_perm rows in both modes, SimpleUVM, MiniAmiq, SeqDriver,
Scoreboard, ApbSlave's column, 157 sv-tests UVM and constraint rows). The
pristine binary rerun on each row's own command line in this worktree
against the gate's database (`--canon-fullname 2`): every suite row (36
uhdm2rtlil, 9 surelog) and a spread of 12 sv-tests rows: STRICT_EQUAL each
(tnoc too large for the re-expanded walk; RAW_STRICT_EQUAL in the scan). No
open row moved beyond the predicted ones.

## Second round (sent back at the landing check)

The landing check found, in a generate-for block, three copies per member
where golden holds one (k06, k23: beyond golden 11 to 13 default, 17 to 19
elaborated). Reproduced on the first round's binary with the same counts.

### What golden's sharing is keyed by (pairs under tools/probe/v11u655repro/cases/G, golden copies per member)

| cells | golden | reading |
|---|---|---|
| g01 / g02 / k06 (1, 2, 3 iterations), g04 (nested 2x2) | 1 | every iteration and nesting level shares one copy |
| g07 (two named if blocks), g25 (a loop and an if block), g06 (case), g21 (if/else) | 1 | every generate block of the instance shares it |
| g08, g09, g22, g24 (a variable outside and one inside, either order, sized and unsized) | 2 | the instance's own scope keeps its own copy beside the generate blocks' |
| g13 (two instances of the module holding the loop) | 2 | one per instance |
| g27 (struct member beside a variable), g29 (struct alone), g26 / g28 (struct in a loop) | 1 | a struct member's bound shares the copy of the scope the struct is declared in |
| g11, g14 (a module instantiated in the loop: variable, port) | 1 per child instance | the child's own scope (equal before and after the fix) |
| g12 (an interface instantiated in the loop) | 1 per interface instance (3) | ours 1 for all three (slang's one body): fewer than golden, residue |
| g10 (parameter inside the block), g15 (typedef in the loop) | 0 | the law does not fire there |

### The fix: § patMemberBoundGenShare655v (R11V655_GENSHARE_OFF)

The shared copy's scope key (§ patMemberBoundShare655v) is lifted: from a
struct type's scope to the scope that declares the struct, and from a
generate block (through every enclosing block and array) to a key of the
instance that holds it (the instance symbol, apart from its body, which
keys the instance's own scope).

### The landing table on the new binary (objects golden / base / verified, beyond golden base to verified)

| cell | default | beyond | elaborated | beyond |
|---|---|---|---|---|
| k06_generate_for_three | 133/139/137 | 11 to 5 | 150/162/160 | 17 to 11 |
| k23_unsized_in_generate_for | 133/139/137 | 11 to 5 | 150/162/160 | 17 to 11 |
| k07_generate_if | 102/102/104 | 5 to 3 | 111/114/116 | 8 to 6 |
| k01_both_bounds | 96/93/95 | 2 to 0 | 99/99/101 | 5 to 3 |

k07's ten more dump lines: in a generate-if block golden's two bound
constants are the elaborated pattern's own operands (their parent reset to
the range), so its dump prints them once at the pattern; ours are copies
beside the operands and print in full at the range (2 x 13 lines) while the
operands print under the operation. Objects: ours two more than golden
(the operands) where the base had two folded constants of its own; beyond
golden 5 to 3. All four cells keep the range golden lists under the
iteration's variable (`range ^logic_var`), which neither base nor ours
writes.

### Cross (32 generate cells, both modes)

Every cell: no key above both golden's and the base's count, beyond golden
never above the base's (tables in the scratch run). Golden's copies per
member are reproduced in 31 of 32 cells (g12 the residue above). Five
cells read STRICT_EQUAL (g11, g14, g27, g29, k01); the others differ first
at the generate block's range or reference, as on the base.

### Whole grid on the new binary

196 cells, both modes: 0 cells with a key above golden's and the base's, 0
where beyond golden rose; no verdict changed against the first round's
binary on its 164 cells. Probe harness on the 113 new cases: EQUAL 113,
strict equal 113.

### Switch identities, gate and content scan (second round binary)

Switch identities on the whole probe set (47,565 cases): `R11U655_OFF=1`
gives the base's bytes on 47,565, `R11V655_OFF=1` the implementer's on
47,565.

Gate `--corpus "probe surelog uhdm2rtlil svtests"`, exit 0:
probe regressions=0 only-fresh=113; surelog conversions=2
(CastStructMemberSize, default and testflags); uhdm2rtlil changes=2
(iface_member_packed_elem_select CMP_NOTEQUAL to STRICT_NOTEQUAL
fullname(1), both modes); sv-tests regressions=0 changes=0 (EQUAL 1787 of
2346).

Content scan against the control of the base: 318 moved = 113 ONLY_SWEEP
(the new probe cases) + 4 RAW_STRICT_EQUAL + 2 STRICT_NOTEQUAL (col) + 203
NOT_EQUAL by bytes against the control (path noise and the movers of the
first round). The suite rows moved are the first round's set, none added
or gone, and every suite database is byte-identical to the first round's
gate or strictly equal to it (157 sv-tests rows differ by bytes only:
156 STRICT_EQUAL, the largest STRICT_EQUAL by the raw walk). The second
round's fix moves no suite row.

## Landing check (master, land-change 1a)

The first landing check sent the pass back (the second round above:
one copy per generate iteration where golden shares one per
instance). This one ran on the head after passes 650 and 656, the
landing binary against the binary of that head, both modes.

36 held-out cells under `landing/`: 28 on what one source combines
and on where the declaration stands (`k01` to `k28`: both bounds, one
bound, two variables, two members, two parameters, a generate-for of
three, a generate-if, a child's port, two instances one overridden,
the value's form sized, unsized, signed and from a localparam, a
package parameter, ANSI ports, a typedef with two variables, an
unpacked dimension, a function argument) and 8 in generate scopes
(`h01` to `h08`: two declarators in a loop, an if inside a loop with a
body variable after it, two struct parameters in one loop, a net and a
variable with unsized values, the holding module instantiated
overridden and by default, a generate-case beside a loop, a package
parameter bounding a child's port in a loop, a struct member's bound
in a loop and in the body).

| | default | elaborated |
|---|---|---|
| cells with a golden (k27 is rejected by Surelog) | 35 | 35 |
| STRICT_EQUAL on the base | 0 | 0 |
| STRICT_EQUAL on the landing binary | 16 | 16 |
| from CMP_FAIL to STRICT_NOTEQUAL (k20, k21, k22, k25) | 4 | 4 |
| nearer golden by objects, verdict unchanged (h01 to h08, k06, k07, k10, k19, k23) | 13 | 13 |
| the base's bytes (k16 signed sized values, k28 unpacked dimension) | 2 | 2 |
| further from golden than the base by objects | 0 | 0 |

Objects, all of them, split into reached and unreached (100 cell runs
with the clause pairs): no new unreached object in any cell; the
reached objects beyond golden fall wherever the law acts and rise
nowhere; golden's objects that ours lack fall. In k06 and k23, the
cells of the send-back, the totals read 133 / 139 / 137 (golden /
base / landing) by default and 150 / 162 / 160 elaborated.

Named residues of this check:
- `h05` elaborated: the key `ref_typespec ^constant` stands 2 above
  golden's and the base's count. The two are the references golden
  holds on the default instance's member constants (4:52, 4:64); the
  base writes four references under the same key elsewhere, two of
  them unreached, and the overridden instance keeps the base's folded
  bounds (the law abstains on an override). Total 319 before and
  after; reached beyond golden 22 to 18.
- `k07`, `k20` and the pair cell g01 (one generate block; a package
  parameter): nearer by objects (and k20 by verdict), further by dump
  lines (41 to 51, 78 to 88): golden moves the pattern's own operands
  under the range where ours writes copies beside the operands, which
  the dump prints in full at the range.

The first clause pair of every law of both tables rerun in both modes
(14 cells): every pair reads as its line says.

### The landing gate

Full gate on the landing binary, exit 0, regressions=0 on all five
stages. Surelog suite: CastStructMemberSize from CMP_NOTEQUAL to
CMP_EQUAL in both modes. uhdm2rtlil: iface_member_packed_elem_select
from CMP_NOTEQUAL to STRICT_NOTEQUAL, `fullname(1)`, in both modes. No
other suite row, no sv-tests row and no downstream verdict moved;
probe: the 113 new cases, no existing case moved.

Content scan against the control sweep of the head: 117 pairs moved,
the 113 new cases and the four rows above. No other open row moved in
content; the sv-tests rows that differ in bytes read STRICT_EQUAL
(171) and tnoc RAW_STRICT_EQUAL.
