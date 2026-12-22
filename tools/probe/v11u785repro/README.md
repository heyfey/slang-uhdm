# Pass 785, verifier (v11u785repro)

Adversarial verifier of pass 785 (tools/probe/r11u785repro). Direction everywhere: LHS, `-`, golden = Surelog v1.96;
RHS, `+` = ours. Base: the pushed head dff4473fb5 (passes 769, 771 to 781). Base binary: the landing build of that head.
The implementer's binary was the worktree's build (same md5 as its final binary).

## Verdict

**§ ternArmOwnEnc785: ACCEPT-WITH-FIX.** The law is a general rule of golden: at all three sites (generate-scope
bound Lhs, module-scope bound Lhs, select Lhs of an instance), a constant-conditioned ternary's taken arm keeps its own
reduce encoding. Three places were wider than golden; each one gave a constant that neither golden nor the base writes.
Each is fixed under a switch of its own:

| fix | switch | what broke (golden / base / implementer) |
|---|---|---|
| § ternArmSelLhsTop785v | R11V785_SELLHSTOP_OFF | A select Lhs of a top module (the implementer's m16, all 57 cells of grid ET, the `mem[1]` arms of the master's cells) reaches the module-scope bound site. Golden: the reduce's size, parented at the cont_assign. Base: INT at the element width, no parent. Implementer: golden's encoding with the base's size and no parent (e.g. `UINT:7` at 32), a mix golden never writes. Fix: at that site a Lhs that is not a whole-signal reference takes the select rule (w = 0, parent = cont_assign). |
| § ternArmInsideRange785v | R11V785_INSIDERANGE_OFF | An `inside` arm whose set holds a value range (`5 inside {[1:9]}`, `{5, [1:9]}`, `{[6:9], 5}`, 54 cells of grids EG/EM/LG/LM). Golden keeps the `inside` operation: every set element sits under a list operation that `get_value` cannot read. Base: `INT:1`. Implementer: `UINT:1`. Fix: the law abstains, giving the base's bytes. |
| § ternArmBitNegVal785v | R11V785_BITNEGVAL_OFF | A `~` arm, which the int64 machine does not value. The law fell back on slang's value at the context width: `~5` at a select Lhs gave `UINT:4294967290`/64, where golden has `UINT:18446744073709551610`/64 and the base `INT:4294967290`. The same fallback gave x_shiftbig `1 << 100` `UINT:0` (golden `UINT:68719476736`, base `INT:0`). Fix: the value of a top-level `~` is the complement of the operand's int64 value, masked at the reduce's size. Where there is still no int64 value, and slang's value is narrower than the reduce's size at a target that does not mask it, the law abstains. |

With all three fixes, no cell of the 1,262 held-out cells (both views) and none of the 2,085 neighbour cells holds a
constant tuple (location, parent, decompile, size, value, type) that neither golden nor the base has. The one exception
is the `$bits`/`$high` arm residue below, whose only difference is a location the base also lacks.

## 1. Reproduction (verifier's grid runner, base = land781.bin, implementer = its final binary)

- The implementer's 39 cases under tests/probe/r11u785repro/cases/U are STRICT_EQUAL in both views. 13 of them already
  read equal on the base: g03, g09, g10, g13, m03, plus their elab copies. Its residues g05, g12, g15, g16 and s06 give
  the base's bytes. m16 moved (see the fix).
- The 13 conversions: a_clog2, a_concat, v9_nest, v_takn_negsz, x_bitsparam, x_size, y_clogparam, b17, d05, d09, e01,
  e06 and v20. Each is CMP_FAIL on the base and STRICT_EQUAL in both views on the implementer's binary and on the
  verified binary. Being strictly equal, each also has golden's object keys.
- R11U785_OFF=1: the verified binary gives the base's bytes on 2,863 of 2,863 cells that compile (my 781 grid cells,
  the U cases, y01/y02 and the 2,085 neighbour cells), in both views. The other three cells are slang errors, with exit
  status 3 on both binaries.
- R11V785_OFF=1: the verified binary gives the implementer's bytes on the same 2,863 cells in both views.

## 2. The master's held-out cells y01, y02 (both views)

| cell | base | implementer | verified | the `file` field |
|---|---|---|---|---|
| y01 | CMP_FAIL, 67 dump lines | STRICT_NOTEQUAL file, 2 | STRICT_NOTEQUAL file, 2 | the `$bits(t12)` false arm of `o8c` (14:34). Golden's Rhs is the constant Surelog's compile already folded (UINT:12, located). Ours is a fresh location-less constant. The base wrote it location-less too (INT:12), so this is a base residue; the law moved its encoding to golden's. |
| y02 | CMP_FAIL, 124 / 1001 (elab) | STRICT_NOTEQUAL file, 58 / 935 | STRICT_NOTEQUAL file, same | the `$bits(pair_t)` arm of `arr[3]` (9:33). Golden's elaborated cont_assigns of u_a and u_c point at the definition's operand constant itself (one object, shared, located, parented at the definition's cont_assign). Ours mints a fresh `UINT:8`/64 per instance, parented at the instance's cont_assign. The base minted the same fresh object (`INT:8`). Base residue (object identity); the encoding is now golden's. Every other arm of y01 and y02 is golden's. |

## 3. Held-out grids (scratch scripts gen.py and gen2.py; cells in both views)

| grid | site / axis | cells | base equal | verified equal | conversions | moved away |
|---|---|---|---|---|---|---|
| EG | generate-if scope, 32-bit output, 57 arm forms | 57 | 16 | 41 | 25 | 0 |
| EM | module scope, 32-bit output | 57 | 12 | 41 | 29 | 0 |
| ES | instance, array-element Lhs | 57 | 10 | 42 | 32 | 0 |
| ET | top module, array-element Lhs | 57 | 1 | 41 | 40 (implementer: 8) | 0 |
| LT / LS | top / instance; Lhs bit, part, indexed part, member, concatenation, 2-D element × 11 arms | 66 + 66 | 18 + 18 | 53 + 53 (elab 60 + 60) | 35 + 35 | 0 |
| LM / LG | whole-signal Lhs of 1, 8, 16, 32, 40, 64 and 128 bits, signed, net; module scope / generate-for | 99 + 99 | 9 + 18 | 67 + 59 | 58 + 41 | 0 |
| AM / AS / AG | what takes the arm: false arm, localparam, enum, `$bits` and literal conditions, non-constant condition, both arms foldable, nested in an operator | 36 × 3 | 8 / 8 / 32 | 36 / 36 / 32 | 28 / 28 / 0 | 0 |
| AP | other places: `assign #1`, net declaration assignment, always_comb, localparam value, generate-for genvar condition, port actual, parameter override, concatenation operand | 32 | 18 | 22 | 4 (`assign #1`) | 0 |

The 57 arm forms are: `+ - * / % ** << >> <<< >>> & | ^ ~^ ~` (sized and unsized), `!`, unary `-`, `&& || == != <
<= > >= === !==`, two concatenations, a replication, a cast, `$clog2` (literal and parameter operand), `$bits`,
`$size`, `$high`, `$signed`, `$unsigned`, `inside`, a nested conditional, a localparam reference, a string literal, a
40-bit and a 70-bit shift, the three reductions, a sum wider than its operands, and an x digit.

Checks:

- No cell regressed in either view: no base STRICT_EQUAL cell left STRICT_EQUAL.
- Every binary exited 0, except the slang errors, which give the same status on both binaries.
- Abstentions with the base's bytes: replication, cast, string, localparam reference, `$signed`, `$unsigned`, the three
  reductions, a 70-bit shift, a non-constant condition (base equal), a port actual, a concatenation operand, and the
  generate-for local of AG.
- What the template fixes everywhere: one file; a parameter named K or P whose default selects the arm; an `int`
  parameter; the cont_assign as the first item. Flipped: the false arm (AM false), a localparam, enum, `$bits` or
  literal condition (A*), instances and generate scopes (ES, LS, AG, LG), an explicit `assign #1` (AP), signed, net and
  wide targets (LM/LG).

## 4. Neighbours

The landed probe directories of passes 22, 23, 27, 193, 301, 545, 626, 629, 778 and 780, the rgg9 and v92 passes, and
their verifiers: 2,085 cells, both views. 29 cells move against the base (the implementer counted 33 with m16 and its
own). Each moved cell:

- converts: a_clog2, a_concat, v9_nest, v_takn_negsz, x_bitsparam, x_size, y_clogparam, b17, d05, d09, e01, e06, v20,
  tools e20_expr_arm_op, tools x03, tools x04, tools n04_mod_tern_logor; or
- moves toward golden: v4_arm 174 to 165 dump lines, x_strconcat 7 to 4, tools v30 13 to 9; and
  x_bitsstruct, x_high, x_left, y_low, y_right, v_takn_syscall, t05, t07, tools t04, which keep only the `$bits`-arm
  location residue (strict fields: value, consttype and parent gone, location left, as on the base).

Against the implementer's binary only m16 (fixed) and tools x_shiftbig (now the base's bytes) differ.

## 5. Residues (ranked)

1. A `$bits`, `$high`, `$left`, `$low` or `$right` arm (vr01_bits_top_sel, y01, y02, x_bitsstruct and others). Golden's
   Rhs is the constant Surelog's compile already folded: the definition's own operand object, shared, located. Ours
   is a fresh location-less constant. The base wrote one too. The `file`/`line` fields and the sharing remain.
2. An `inside` with a value range (vi02, vi04): golden keeps the operation; ours stays at the base's `INT:1`.
3. The implementer's g05, g12, g15, g16 and s06 (vi05), unchanged.
4. tools x_shiftbig (`1 << 100`): the law abstains; golden `UINT:68719476736` (the count wraps), ours the base's `INT:0`.
5. Places the base keeps unfolded (port actual, concatenation operand, generate-for local, an arm inside an operator in a
   generate-for): the base's bytes.

## 6. Surelog bugs

`1 << 100` reduces to `UINT:68719476736`, i.e. `1 << 36`: the shift count wraps at 64 (C++ shift of a uint64 by 100 on
x86). IEEE 1800-2017 11.4.10: a shift by more than the width gives 0. Already recorded by pass 9's rgg9 cells (x_shiftbig);
nothing new.

## 7. Gate (every stage but downstream, on verified.bin)

Prediction, written before the gate:

- probe: regressions=0. conversions = the implementer's 13 (named in section 1). only-fresh = the implementer's 39 plus
  this pass's 18 (tests/probe/v11u785repro/cases/V). Open probe rows with a constant-conditioned arm at a select Lhs of
  a top module may move toward golden (content scan).
- surelog, uhdm2rtlil, svtests: regressions=0 conversions=0. No suite row moves in content.

Result (exit 0, golden cache 7673 of 7675 runs served):

| stage | regressions= line |
|---|---|
| probe | `regressions=0 conversions=13 changes=0 only-fresh=57 only-committed=0` |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

The movers are exactly as predicted: the 13 conversions named in section 1, plus 57 only-fresh cases (39 + 18).

Content scan against the base's control sweep, with the strict comparator built against UHDM v1.96. 61,252 pairs
differ in bytes:

- 61,170 are STRICT_EQUAL (bytes only).
- 2 are RAW_STRICT_EQUAL: the known noise of probe t07 and the sv-tests tnoc row.
- 57 are ONLY_SWEEP: the new cases of both passes.
- 23 are NOT_EQUAL, all probe rows: the 13 conversions plus 10 open rows. Each open row moved toward golden (section 4):
  v4_arm, v_takn_syscall, x_bitsstruct, x_high, x_left, x_strconcat, y_low, y_right, t05 and t07.

No Surelog, uhdm2rtlil or sv-tests row moves in content. The sv-tests rggen row and the uhdm2rtlil row
typeparam_default_twin_inst are STRICT_EQUAL (bytes only). No uhdm2rtlil row's database moved in content, so no
downstream verdict can move.

## Landing check (master, land-change 1a)

The verifier's base was the head before passes 784 and 782
landed; the verified patch applies on the pushed head without
conflict (pass 784 changed other functions of
src/ModuleEmit.cpp) and the diff of that file is the verifier's
line for line. On the landing binary, against the landing binary
of the head, both modes, every run of our binary exits 0:

- The 57 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02` (the
  verifier's y01 and y02): both go from failing `uhdm-cmp` to
  STRICT_NOTEQUAL at one `file` field in both modes, with no key
  above golden's and the head's count and none of golden's
  objects lost: z01 (arms of many operators at whole-signal Lhs
  of several widths, module and generate scopes): key distance
  67 to 2 in both modes; z02 (arms at select Lhs in instances
  with overridden parameters): 116 to 50 parse, 209 to 143
  elaborated. What is left in both is the verifier's first
  residue, the `$bits` arm: golden shares the constant its
  compile already folded, with its location; ours is fresh and
  has none, as on the head.
- 99 further held-out cells of passes 745 to 784 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate on the landing binary: exit 0, no regression in any
stage. The movers, as the verifier's gate predicted: 13 probe
cases from NOT_EQUAL to EQUAL (r10rgg9repro a_clog2, a_concat;
r10v92repro v9_nest; r10vrgg9repro v_takn_negsz, x_bitsparam,
x_size, y_clogparam; r11u22repro b17, d05, d09, e01, e06;
r11v22repro v20) and the pass's 57 cases fresh and EQUAL; no row
of the Surelog, uhdm2rtlil, downstream and sv-tests stages moves.
Content scan against the head's sweep: beside those, content
moved in ten open probe cases, the ten the verifier names
(r10v92repro v4_arm; r10vrgg9repro v_takn_syscall, x_bitsstruct,
x_high, x_left, x_strconcat, y_low, y_right; r11u301repro TF t05,
t07: golden's encoding on the arm, nearer golden); no suite row's
content moved.
