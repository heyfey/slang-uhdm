# Pass 679, verifier (v11u679repro)

Base bc693d8d9 (Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). The
implementer's patch was applied in place; its binary (md5 34a17016...)
reproduced every grid verdict of tools/probe/r11u679repro/README.md in
both modes (55 cells). Direction: LHS / `-` / golden = Surelog; RHS / `+` = ours.

## Verdicts

| Law | Verdict | Why |
|---|---|---|
| § gateTermLateBindDef679 | ACCEPT-WITH-FIX | every position on the master's list, each on a split single-gate cell: the patched binding is golden's for every reference except in three named abstentions (instance array, `m[a][b]` on a right operand, generate blocks). One gap, the indexed part select, is extended by § gateTermIpselBase679v |
| § modTdOwnTsNoClone679 | ACCEPT | 41 held-out cells, both modes: no cell further from golden, no key above golden's and the base's, no golden object lost |
| § elabVarMultiDimTdShared679 | ACCEPT-WITH-FIX | one break: a NET typed by a two-dim typedef over a typedef (`wire b22_t s`) became a logic_var and lost golden's logic_net; fixed by § elabMultiDimVarOnly679v |

## Fixes

- **§ elabMultiDimVarOnly679v** (`R11V679_ELABNET_OFF`, src/ModuleEmit.cpp,
  the elab-signal arm of § elabVarMultiDimTdShared679). Before the fix, cell
  T/t32_2d_net (`typedef n_t [1:0][1:0] b22_t; wire b22_t s;`) was
  go_p=1 go_n=3, idnew=2 (a new `logic_var s`, golden's `logic_net s`
  lost) in both modes. The arm writes a logic_var, so it now takes a
  Variable only. After the fix: go 1/1, oo 4/2, dump lines against golden
  27 to 16 in both modes. The pair is T/t31_kw_2d_over_td (variable,
  fires) against T/t32_2d_net (net, abstains). The one-dim arm before it
  writes a logic_var for a net too (T/t11k_kw_net, base and patched
  alike). That is an older residue and stays as it was.
- **§ gateTermIpselBase679v** (`R11V679_IPSEL_OFF`, `emitGates`, the
  late-binding walker). Golden binds the base of an indexed part select
  to the definition's net wherever the select stands: at the chain's head
  (`d[i +: 2] == i`), on a right operand, and as the whole terminal
  (`d[i +: 1]`). The implementer's walker did not descend into
  `indexed_part_select`, so the base stayed on the instance. Cells
  V/v16, v46 and v48 now read EQUAL (STRICT_NOTEQUAL depth before). v47
  keeps the select's own span, another cause; its binding is now golden's.

## Gate-terminal law: the master's dense cells split

h01 to h04 are split into one gate per cell on one module header
(`cases/V`). Every reference's binding was read with `bin/bindread.cpp`,
a UHDM reader written for this pass. For every ref_obj in a terminal of
an elaborated primitive, it prints I when the actual's module_inst is
elaborated and D when it is one of uhdmallModules. It was read on golden,
base and patched, in cells that are not equal for other causes too.
Positions (golden):

| Position | Cell | Golden | Patched |
|---|---|---|---|
| bare / unary | v00 `en` / v06 `-en` | I / D | = |
| left of left (`b & c & en`) | v02 | b I, c D, en D | = |
| parenthesized right `b & (c & en)`, `b & (en)` | v03, v04 | b I, rest D | = |
| `(en)` | v01 | I | = (paren column: other cause) |
| logical `!en \|\| rst`, reduction `&d` | v05, v07 | D | = |
| concat `{b & en}` / `(b & en)` / `~(b & en)` | v08 / v43 / v44 | D,D / I,D / D,D | = |
| ternary arm, condition ternary, condition binary | v09, v10, v11, v42 | cond chain I, arms D | = |
| ternary under a right operand `b & (c ? en : e)` | v37 | b I, rest D | = |
| select `d[i]`, `d[i + 2'd1]`, `d[{b,c}]` | v12, v13, v14 | i I, i I, b,c D | = |
| part select `d[3:2] == i` | v15 | i D | = |
| indexed part select (head, right, bare, `-:`) | v16, v46, v47, v48 | i D | = after § gateTermIpselBase679v (before: I) |
| select on a right / left operand | v17 / v18 | i D / i I | = |
| `m[a][b]` head / `m[a][0]` / `en & m[a][b]` / `m[a][b] & en` | w01 / w02 / w07 / w08 | a,b I / a I / a,b D / a,b I | = / = / **I (gap, = base)** / = |
| member `s.x & s.z`, `a & s.z` | w03, w04 | member refs unbound (U) | = |
| hierarchical `f.w \| a` / `a \| f.w` | w05 / w06 | a D / a I | = |
| cast `logic'(b & en)`, `1'(en)`, `~(b & 1'(en))`, `$unsigned(1'(b) & en)` | v19, v20, v22, v23 | b I / en I / en I / b I | = |
| system call `$unsigned(en)` | v21 | D | = (end column: other cause) |
| same name in two terminals / bare and expression | v24 / v25 | first I, D / I | = |
| output terminal `o[K]`, `o[1]` | v26, v27 | a I, b D | = |
| delay `#(P)`, `#(P + 1)`, strength | v28, v29, v30 | b D | = (golden writes the delay, ours none: other cause) |
| cmos, tranif1, rtranif0, pullup | v32-v35 | per the chain | = |
| constant left / right | v36 / v41 | en D / en I | = |
| child twice with different parameters, plain and with `#(P)` | x01, x02 | z I, en D per instance | = |
| UDP with expression terminals | x04 | x I, z D, en D | = |
| instance array `and g[1:0](...)` | v31 | `{b, c}` D | I, law abstains (bytes unchanged): residue |
| gen-for (3 iterations, with and without genvar), gen-if | z01, z03, z02 | outer names unbound (no actual) | I, law abstains (bytes unchanged): residue |

Coverage, measured with bindread on the verified binary: golden
late-binds 83 references (binds them to the definition) in 49 of the 67
V cells. The verified binary reproduces 79. The 4 it misses are
v31 `b`, `c` (instance array) and w07 `a`, `b` (`m[a][b]` on a right
operand); both are abstentions with residue cases. The generate cells
z01 to z03 leave 17 references unbound in golden; the law abstains there
too. Across all V and GT cells, no reference that golden binds to the
instance is bound to the definition by ours. The only other binding
difference is a parameter (`K`, `P`) that golden folds to a constant,
which is the same on the base. Under `--elabuhdm` all 67 V cells and all
29 GT cells are byte-identical to the base (96/96 pn=SAME).

## Typedef laws: the master's h05 to h07 split (cases/T, 41 cells, both modes)

| Signal | Before → after | Cause of what is left |
|---|---|---|
| over a type parameter: 1 dim, 3 steps, use dims, 2-dim, child once and twice (t06, t08, t09, t28, t28b, u01, u05) | fullname → EQUAL | none. In golden and in ours the typedef is shared by both instances (u01 EQUAL) |
| struct, 2-dim (t30) | CMP_FAIL → EQUAL | none |
| enum, 2-dim (t29) | 62 → 3 dump lines, go 1 → 0 | another cause |
| keyword-leaf chains, module (t02, t03, t14, t31) | CMP_FAIL, closer (oo 2 → 0, 3 → 0) | golden objects missing in base and patched alike (go 5/5) |
| nets (t11, t11k, t32) | closer | the net's type (older residue) |
| interface with a type parameter, twice (u02) | 26 → 4 lines | another cause |
| child twice, 2-dim (u04) | 23 → 10 | another cause |
| `$unit` 2-dim (t23) | oo 5 → 3 | another cause, go 30/30 |
| unpacked (t10, t33), generate (t20, t21, t21i, t35), package import (t22), cast (t18), `$bits` (t19), member (t16), function formal, local and return (t17, t34), non-ANSI port (u03), alias without dims (t07), union (t13) | bytes unchanged | the laws abstain; other causes |
| keyword and enum aliases, enum 1-dim, struct 1-dim (t01, t04, t05, t12) | EQUAL both | control |

Where golden writes a per-use clone (a keyword-vector typedef, d02;
`$unit`, d27; a generate block), ours keeps it.

## Object identity (lcobjects.sh)

Of 326 cells (implementer's 55 and these 108, in both modes) on the
verified binary, none is flagged. No cell holds fewer of golden's objects
than the base, no key is above golden's and the base's count, and no
unreached object is new. The older probe cases the pass converts or moves
(r11u402 gt02, r11u574 gt11 to gt13, r11u510 b7, r11u525 t01, t02, t04,
t05, t06, t08, v11u510 v37, v40, v42, v11u525 e10, e18, v11u418 vn02),
in both modes: go_n = go_p everywhere, oo_n <= oo_p, idnew 0.

## Older passes' clauses

r11u574's README names lrm_tristate_gates and gt11 to gt13 as a residue
("a logic_net parented at the reference", not decoded). This law decodes
that residue: the reference binds the definition's net. r11u402 names
gt02's concat terminal actual as later work. Neither pass has a CLAUSES
file, so no written clause is contradicted. The typedef conversions
(r11u510 b7, r11u525 t*, v11u525 e10/e18) are the d01/d06 shape over a
type parameter, which those passes left at `name` / `fullname`.

## Switch-off identity

On all 163 cells × 2 modes:

- `R11U679_OFF=1` gives the pristine bytes: 163/163 and 163/163.
- The three law switches set together also give the pristine bytes:
  163/163 and 163/163.
- `R11V679_OFF=1` gives the implementer's binary bytes: 163/163 and
  163/163.
- `R11V679_IPSEL_OFF` moves only v16, v46, v47 and v48 (default mode).
- `R11V679_ELABNET_OFF` moves only t32 (both modes).

## Prediction of the gate's movers (written before the gate)

- probe: the implementer's 14 conversions and the vn02 change. Fresh
  rows: the implementer's 35 cases and these 49
  (tests/probe/v11u679repro). Content only: v11u510 v40 and v42.
- surelog: none.
- uhdm2rtlil: lrm_tristate_gates, typaram_typedef_2d and
  typaram_pav_dims, both modes, convert. typedef_chain_dims moves in
  content only.
- svtests: none. No open sv-tests row holds a gate primitive. The three
  EQUAL rows with a typedef over a dimensioned type (generic/typedef
  typedef_test_1, 3 and 23) have identical bytes on the base and on the
  verified binary.

## Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

- probe: `regressions=0 conversions=14 changes=1 only-fresh=84`. The 14
  conversions and the vn02 change are the implementer's; the 84 fresh rows
  are its 35 cases plus these 49. This is as predicted.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=6 changes=0`
  (lrm_tristate_gates, typaram_pav_dims, typaram_typedef_2d, both modes).
- svtests: `regressions=0 conversions=0 changes=0` (EQUAL=1791).

Object identity on the gate's databases of the four law rows, both
modes, golden against control against verified:

- lrm_tristate_gates: 0/0.
- typaram_typedef_2d: oo 3 → 0, go 0/0.
- typaram_pav_dims: oo 3 → 1, go 1/1.
- typedef_chain_dims: oo 27 → 25, go 14/14.

None of the four is flagged.

## Content scan (against control/bc693d8d9)

310 pairs moved in content. They break down as follows:

- 84 ONLY_SWEEP: this pass's fresh cases.
- The 14 probe conversions and vn02.
- The 6 uhdm2rtlil conversions.
- typedef_chain_dims, both modes (open): oo 27 → 25, go 14/14, no new key. This moves toward golden and was predicted.
- Probe v11u510 v40 and v42 (open), both modes: oo 3 → 1, go 3/3. Toward golden.
- RAW_STRICT_EQUAL (no content change): r11u123canon t07_nested_struct_dag16, Tnoc (both modes), sv-tests generated/tnoc.
- Checkout-path noise: the 17 ibex rows and prim_lfsr_perm in both modes; ApbSlave, SimpleUVM, MiniAmiq and SeqDriver in both modes, Scoreboard in default; and 181 sv-tests UVM and constraint rows. To prove it, the pristine binary was rerun from this worktree on each row's own command line and compared with the gate's database under `uhdm-strictcmp --canon-fullname 2`:
  - all 47 suite rows: STRICT_EQUAL (the Tnoc rows overflow the canonical walk and read STRICT_EQUAL under `--no-canon`);
  - a spread sample of 14 sv-tests rows (every twelfth): STRICT_EQUAL.

The only uhdm2rtlil row whose bytes the pass moves while it stays not
equal is typedef_chain_dims, in both modes.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 671, landing binary against
the control binary of that head: 7 held-out cells (`landing/`) and
the first pair of every clause table, 17 cells, both modes. Every run
exits 0 and no cell is further from golden. Default mode: 6 convert
to STRICT_EQUAL, 2 stay equal and 9 stay open. Elaborated mode: 3
convert, 5 stay equal and 9 stay open (the gate cells are
byte-identical to the base there). No cell holds a key above
golden's and the base's count, none fewer of golden's objects than
the base, none a new object without a parent that golden does not
have the same way; reached objects beyond golden over all cells 384
to 316. The held-out cells are dense and none converts; the
verifier's one-gate and one-typedef cells (`cases/V`, `cases/T`)
carry the verdict on the bindings.

### The landing gate

Full gate on the landing binary of this pass and pass 678 together
(one gate for the two passes), exit 0, regressions=0 on all five
stages. Of this pass: uhdm2rtlil 6 conversions (lrm_tristate_gates,
typaram_pav_dims and typaram_typedef_2d in both modes); downstream:
typaram_pav_dims and typaram_typedef_2d from DIVERGENT to IDENTICAL.
Surelog and sv-tests: no row changed. Probe: 84 new cases, all
equal; 14 older cases convert (r11u402 gt02, r11u574 gt11 to gt13,
r11u510 b7, r11u525 t01, t02, t04, t05, t06, t08, v11u510 v37,
v11u525 e10, e18) and v11u418 vn02 moves nearer. Content scan
against the control sweep: the converted rows and one open row,
typedef_chain_dims, nearer in both modes (41 to 39 keys).
