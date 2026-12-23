# Pass 652, verifier (v11u652repro)

Verifier of r11u652repro. Base 1faf39aff (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4); the implementer's patch applied with `git apply -3`.
Direction everywhere: golden (Surelog) first / `<`, ours second / `>`.

## Verdict per law

| law | verdict | what broke | fix |
|---|---|---|---|
| § pathOperandInvalidWidth652 | ACCEPT-WITH-FIX | a bound that is a bare reference (`[W:0]`, `[L:0]`, `[Z7:0]`) was read as 0: size 1 where golden and the base write 8 (A a36, a37 were STRICT_EQUAL on the base and CMP_FAIL patched; a15 moved away in both modes) | § pathOpRefBoundValue652v (`R11V652_REFBOUND_OFF`): only an operation bound reads 0; a bound that is neither a constant nor an operation bails and the declared width stands |
| § lvIpsAnyBoundSplit652 | ACCEPT | nothing: 30 held-out cells, 22 converted in both modes, no object beyond golden | none |
| § modTdParamBitsKeepsCall652 | ACCEPT-WITH-FIX | a parameter read only by an enum constant's VALUE (`enum logic [7:0] {EA = AW}`) kept `$bits` as a call where golden folds (T t01: a sys_func_call and a ref_obj golden lacks) | § tdBitsInitNotWidth652v (`R11V652_TDINIT_OFF`): the syntax walk skips an initializer (`EqualsValueClause`) |
| § caOpOverParamPartSelKeeps652 | ACCEPT-WITH-FIX | under --elabuhdm a selected parameter with an operation bound (`A[W-1:0] + 1`, `A[L-1:0]`, `A[4-1:0]`) is written in our elaborated copy with the folded bound AND the unfolded `W-1` operation and its `ref_obj W` left unreachable: objects golden's file lacks (P p11, p29, p31; the base does the same for a variable's select, X x03) | § caOpParamPsOpBoundElab652v (`R11V652_PSOPBOUND_OFF`): the law abstains in --elabuhdm when a selected parameter's bound is not a literal or a bare name; the default mode keeps it |

`R11V652_OFF` turns the three fixes off (the implementer's bytes); `R11U652_OFF`
turns everything off (the base's bytes).

## Reproduction (base 1faf39aff)

- Binaries: the base's (pristine), the implementer's patch on the base (the
  build at hand-over), the verified tree's.
- Targets through `verify_golden.py` + `compare_results.py`, both modes, on
  the implementer's binary and again in the gate on the verified one:
  TypeParamPortBits (surelog) d, t; struct_array_elem_field_partsel_write,
  typedef_bits_child_port_actual, typeparam_port_bits_localparam (uhdm2rtlil)
  d, t: 8 CONVERSION lines, regressions=0.
- The implementer's 136 cells, both modes, reproduced exactly:

| mode | equal on base, equal | converted | moved, still open | open, unmoved | broken |
|---|---|---|---|---|---|
| default | 58 | 61 | 3 (l20, l21, b05) | 14 | 0 |
| --elabuhdm | 58 | 55 | 3 | 20 | 0 |

  The verified binary writes the implementer's bytes on all 136 cells (no fix
  switch moves an implementer cell).

## Held-out grid (143 cells, both modes, verified binary)

Built from the constructs' axes before reading the implementer's cases
(cells/ A, L, T, P) plus the pairs of the fixes (RB, TI, PB) and base
evidence (X). Two cells slang rejects were dropped (an unconnected top-level
interface port; a `force` on a variable's select).

| grid | law | cells | equal both | converted d / e | moved, open d / e | open, unmoved d / e |
|---|---|---|---|---|---|---|
| A | pathOperandInvalidWidth652 | 40 | 14 | 17 / 17 | 3 / 3 | 6 / 6 |
| RB | pathOpRefBoundValue652v | 6 | 2 | 2 / 3 | 1 / 0 | 1 / 0 |
| L | lvIpsAnyBoundSplit652 | 30 | 2 | 22 / 22 | 2 / 2 | 4 / 4 |
| T | modTdParamBitsKeepsCall652 | 23 | 6 | 7 / 0 | 3 / 0 | 7 / 10 |
| TI | tdBitsInitNotWidth652v | 2 | 0 | 0 / 0 | 1 / 0 | 1 / 2 |
| P | caOpOverParamPartSelKeeps652 | 33 | 8 | 17 / 14 | 0 / 0 | 8 / 11 |
| PB | caOpParamPsOpBoundElab652v | 6 | 0 | 6 / 2 | 0 / 0 | 0 / 4 |
| X | (base evidence) | 3 | 3 | 0 | 0 | 0 |

Axes varied (cells): A: pattern by name / position (a01) / `default` (a02);
target member an enum (a03), a struct of a parameter-width member (a04), a
byte (a06), `bit` (a07), a typedef (a16), signed (a17), a union (a23), wider
than 64 bits (a24), a package typedef (a25), a 2-d typedef with `W/2` (a30),
longint (a33); bound `$clog2` (a05), genvar (a14), enum constant (a15, a40),
hex literal (a34), `$bits(var)` (a35), bare parameter / localparam /
package parameter / `$bits` / low bound (a36..a39, a41); path root an array
element (a08), a wire (a09), a port (a10), a generate scope (a11), a nested
struct (a32), an interface port (a42), a struct localparam (a29); operand a
bit-select (a18), a replication (a19), a cast (a27), a part-select with a
parameter bound (a28), a nested pattern (a22); statement a net declaration
assignment (a12), a port connection (a13), always_comb (a31); two instances
with other overrides (a20).
L: member 2-d packed selected once (c01), nested struct member (c02); index
a variable (c03), an operation (c04), a parameter (c28); base a call (c05),
`$clog2` (c06), a cast (c07), a ternary (c08), a concatenation (c09), a
struct member read (c17), another element's member (c18); `-:` with a
variable (c10); `|=` (c11), `+=` (c12), `++` (c13), a for loop (c14), a
function local (c15), a task output argument (c16), blocking in `always`
(c23), width `2*W` (c24); a package function (c19), a generate block (c20),
a class method (c25), a packed array of structs (c26), a dynamic array
(c27), a read (c29), an interface instance (c30); an unpacked struct member
array (c21), a 2-d element (c22).
T: enum value / enum base reads the parameter (t01, t02), typedef of
typedef (t03), type parameter argument (t04), typedef of a type parameter
(t05), `$clog2(AW)` (t06), `$bits` in a localparam (t07) and an expression
(t08), two instances (t09), an interface (t10), a generate block (t11,
t12), an unpacked dimension (t13), the top module (t14), an imported
package parameter (t15), a member named like the parameter (t16), `$size`
(t17), `$bits` alone as a bound (t18), an untyped parameter (t19), a body
`parameter` (t20), a parenthesized argument (t21), no override (t22), a
variable argument (t23).
P: reduction (p01), `&&` chain (p02), ternary arm (p03), concatenation /
cast / call / replication inside the operation (p04, p05, p06, p25), a
package parameter (p07), an imported one (p08), a struct parameter's
member (p09), a part-select of a struct parameter (p10), parameter bounds
(p11), depth 2 (p12), a net initializer (p13), always_comb (p14), a port
connection (p15), a localparam default (p16), an unpacked parameter
element (p17), a generate block (p18), a variable beside it (p19), the top
module (p20), an overridden parameter (p21), two instances (p22), a logic
vector parameter (p23), `-:` (p24), `==` in a condition (p26), a genvar
loop (p27), ips with a parameter base (p28), localparam / bare / literal
operation / sized literal bounds (p29..p33).
What every cell shares, and the cell that flips it: one source file (not
flipped: the laws read no file boundary); module `dut` as top (P p20, T t14
flip the wrapper); one instance (A a20, T t09, P p22 flip it); default
parameter values (A a20, P p21 override).

## Objects beyond golden (idlist195, both modes, every cell)

Measure: per cell, the sum over keys (kind, name, line, parent kind) of the
count above golden's; base against patched. After the fixes it rises in no
cell but these, each read:
- PS q19, P p24 (both modes): the indexed part-select's two bound
  constants are written without a parent in the elaborated copy (golden
  parents them at the select). The base writes the same for an indexed
  part-select of a VARIABLE in an operation (X x01: STRICT_EQUAL on base and
  patched, the same unparented constants): the base's emission, exposed by
  the law keeping the operation. Strict comparator equal; residue by parent.
- LI l21 (--elabuhdm, an open residue): the base's unreached operation under
  the ips, renamed by the split (2 on the base, 2 patched); golden spells the
  path's width `W * 1`, so no key matches.
No other new key: every key idnew prints elsewhere is a base object
renamed by the split with golden's count (LI, L).
Parent comparator (`--parent 3`) on every moved cell: no record falls on an
object the laws write except the ips bounds above; the rest are unparented
select bounds and typespec parents elsewhere in the cells (the base's,
visible once a cell is structurally equal).

## Switch-off identity

All grid cells (this grid, the implementer's, every r/v11u634repro case: 618
cells) in both modes, 1236 runs: `R11U652_OFF=1` writes the pristine bytes
in 1236; `R11V652_OFF=1` writes the implementer's bytes in 1236. Each switch
alone moves its own grids only: PATHOPWIDTH SB SZ A RB; LVIPSSPLIT LI L and
pass 634's H h12, h16, h41, h42 (all four now STRICT_EQUAL in both modes);
TDPARAMBITS TB T TI; OPPARAMPS PS P PB; REFBOUND A RB; TDINIT T TI;
PSOPBOUND P PB. Whole probe set: below.

## Residues (ranked by rows they could reach)

| cell | first difference | cause |
|---|---|---|
| P p04, p05, p06, p25 | golden keeps the operation over `A[3:0]` inside a concatenation, cast, call or replication operand | the law's walk stops there (abstention) |
| P p17, p18, p26 | golden keeps it for an unpacked parameter's element, in a generate block, in a condition | abstention |
| PB b01, b02, b03, b06 (--elabuhdm) | golden keeps the operation | our elaborated copy would leave the bound's operation behind; the law abstains |
| T t04, t05, t13, t23 | golden keeps `$bits` of a type parameter, a typedef of one, an unpacked-dimension typedef, a variable | the law reads typedef width syntax only |
| L c04 | golden's element is a bit_select `bb[i + 1]` | base cause (member and select now golden's) |
| L c13 | `++`: golden writes another form | base cause |
| L c21, c22 | an element select inside the path | base form stands |
| L c24 | width spelled `2*W` against `2 * W` | base cause (as LI l20, l21) |
| A a03, a09, a11 (e), a40 (d), RB r06 (d) | size now golden's; another first difference | other causes |
| A a12 | golden stamps the same size in a net declaration assignment | the law acts in continuous assignments only |
| T t18 | `$bits` now golden's; a constant's file | another cause |
| TI i01, i02 | `$bits` object golden's; other first differences | other causes |

## Prediction (written before the gate)

- probe: regressions=0, conversions=0, only-fresh=202 (113 r11u652repro + 89
  v11u652repro cases).
- surelog: CONVERSION TypeParamPortBits default, testflags; nothing else.
- uhdm2rtlil: CONVERSION struct_array_elem_field_partsel_write,
  typedef_bits_child_port_actual, typeparam_port_bits_localparam (default,
  testflags); nothing else.
- svtests: no mover.
- Content scan: the 202 new probe cases, the 8 conversions, and rows whose
  bytes differ by the checkout path only.

## Whole probe set, switches off (before the gate)

`R11U652_OFF=1` on the verified binary, `tests/sweep.sh --corpus probe`,
then `scripts/content_scan.sh` against the control of 1faf39aff: of 47,307
databases, 47,104 STRICT_EQUAL and 1 RAW_STRICT_EQUAL (the r11u123canon
case read by the raw walk, as for the implementer) in content, 202
ONLY_SWEEP (the new cases); no content moved. The probe compare: the only
not-equal lines are ONLY-FRESH new cases (121: 61 r11u652repro, 60
v11u652repro), which need the laws.

## Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`)

Exit 0.
- probe: regressions=0 conversions=0 changes=0 only-fresh=202 only-committed=0
- surelog: regressions=0 conversions=2 (TypeParamPortBits default, testflags)
- uhdm2rtlil: regressions=0 conversions=6 (struct_array_elem_field_partsel_write,
  typedef_bits_child_port_actual, typeparam_port_bits_localparam; default, testflags)
- svtests: regressions=0 conversions=0 changes=0
Every mover is predicted; no other.

## Content scan (gate against the control of 1faf39aff)

51,905 databases: 51,490 STRICT_EQUAL, 202 ONLY_SWEEP (the new cases), 213
listed:

| listed | rows | read |
|---|---|---|
| the 8 conversions | TypeParamPortBits, struct_array_elem_field_partsel_write, typedef_bits_child_port_actual, typeparam_port_bits_localparam (d, t) | gate CONVERSION |
| suite rows, 47 | surelog SimpleUVM, MiniAmiq, SeqDriver, Scoreboard (NOT_EQUAL), ApbSlave (STRICT_NOTEQUAL col), Tnoc (RAW_STRICT_EQUAL), each d and t; uhdm2rtlil ibex_* (17 tests) and prim_lfsr_perm, d and t | the pristine binary rerun through `verify_golden.py` on each row in this worktree writes the verified binary's database BYTE FOR BYTE (47 of 47; 61 databases compared with the other ibex rows): checkout-path noise, no content moved |
| sv-tests, 157 + tnoc | bundled-UVM, chapter-16 `-uvm`, chapter-18 constraint, generated uvm rows | a spread sample of 23 (every seventh) rerun with the pristine binary through `check_svtests.py`: 23 of 23 STRICT_EQUAL under `--canon-fullname 2` |
| probe, 1 | r11u123canon t07 (RAW_STRICT_EQUAL) | the same with `R11U652_OFF=1` (above): path |

No open row moved in content; no uhdm2rtlil row moved its database bytes
while staying not equal (the downstream stage can move only on the 6
conversion rows).

## Landing check (master, land-change 1a)

On the head after pass 648, landing binary against the control binary of
that head, both modes, every cell read by the list of all objects
(`idlist`, `idnew.py`).

Held-out grid: 26 cells under `landing/` on what the verifier's grid
holds fixed, the number and combination of the things a law acts on:
- w01 to w10 (the width of a path operand): an ascending member range,
  a low bound that is not zero, both bounds operations, two
  parameter-width members read by two paths, the struct in a package
  over a package parameter, a type-parameter member, a path with a
  part-select, a path two levels deep, two pattern assignments, a bound
  `2*W-1`;
- i01 to i06 (the split of a written indexed part-select): loop
  variables as index and base, `-:` with an operation base, two writes
  in one block, a parameter base with a localparam width, a genvar base
  in a generate loop, always_comb after a default assignment;
- b01 to b05 (`$bits` of a module typedef kept): a typedef of the
  typedef, two calls in one bound, two instances with two overrides, a
  typedef range and a variable range, a width through a localparam;
- s01 to s05 (an operation over a parameter's part-select kept): two
  parameters' selects multiplied, two selects of one parameter, a select
  plus a variable, two instances, an overridden parameter.

25 of 26 read STRICT_EQUAL in both modes on the landing binary (20 of
them not equal on the base in default mode); b01 (a typedef of the
typedef) moves nearer and stays open (beyond golden 2 to 1, golden's
missing 5 to 3; elaborated the base's bytes). No cell has more objects
beyond golden than the base; none equal before and not equal after.
`idnew.py` prints keys in five elaborated readings (i02 to i06) and in
LI l03: the base's leftover copies of the written select in the
elaborated view (`indexed_part_select 'data'` with its operation,
beyond golden's count on the base), fewer after and carrying the
split's form (the operation under an unnamed indexed_part_select):
beyond golden 20 to 17, 23 to 17, 21 to 16, 54 to 52, 19 to 16.
Residues of the base, not objects of the law.

First clause pair of every law, rerun in both modes: each pair differs
in its one property, and golden differs across it as stated (o02/o01,
l01/l03, t01/t02, q05/q06, r01/r02; i01/i02 both open, the pair shows
golden folding one and keeping the call in the other). The elaborated
abstention of caOpParamPsOpBoundElab652v keeps the base's bytes on its
four cells (PB b01, b02, b03, b06), which convert in default mode.

### The landing gate

Full gate on the landing binary (five stages), exit 0, regressions=0 on
every stage. Movers, all predicted: Surelog TypeParamPortBits (default
and testflags) and uhdm2rtlil struct_array_elem_field_partsel_write,
typedef_bits_child_port_actual, typeparam_port_bits_localparam (both
modes) to CMP_EQUAL; downstream typedef_bits_child_port_actual and
typeparam_port_bits_localparam from EQUIVALENT to IDENTICAL; probe 202
new cases, all equal, no conversion and no change among the existing
ones. Content scan against the control sweep of the head: the eight
converted rows and the 202 new cases, nothing else; no open row moved.
Database bytes moved in those rows and their three downstream rows
only; none has an object key above golden's and the base's count.
