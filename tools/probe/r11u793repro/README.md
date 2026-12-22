# r11u793repro: a guard for the elaborator's propagation cycle; three laws of a constant's size and decompile

Base: the pushed head de3c9e35f0 plus passes 790 and 787 as verified (a
local commit). Implementer pass, with no independent verifier yet. The
master assigns one.

## Step 0

- `tools/probe/v11u769repro/cases/D/d16_selfref_module_var` with
  `--elabuhdm` segfaults in our binary (exit 139). The backtrace is UHDM's
  `ElaboratorListener::propagateParamAssign`, about 65,000 frames deep,
  under `enterVariables` (UHDM templates/ElaboratorListener.cpp:34-127).
  Surelog dies there too (`-elabuhdm`, exit 139). There is no golden in the
  elaborated view. Parse view: STRICT_EQUAL on the base.
- Census heads 2 and 5 (68 cases) have one first divergence in both views,
  a constant's vpiDecompile or vpiSize. They fall into these shapes:

  | Shape | Cases | Owner |
  |---|---|---|
  | B1: an x/z binary parameter widened to the left side of a cont_assign | 11 | this pass |
  | B2: `$unsigned` of a negative override | 5 | this pass |
  | B3: an unsized size of 32 against 64 | about 8 | this pass |
  | B4: size from the parameter's width | about 8 | not reached |
  | B5: BIN-form folds | about 17 | not reached |
  | B6: different folded values, calls and range queries | about 16 | pass 789 |

  B3 decoded as a `$unit` parameter in a generate-block dimension (below).
- Head 1 (61 cases), grouped by the constant's parent: operation 21,
  tagged_pattern 17, constant 19, range 1, cont_assign 1. The three-law
  budget ran out before head 1, so it is not reached.

## § elabPropCycleGuard793 (a guard, not a law)

uhdm_main.cpp, just before `listenDesigns`. Switch `R11U793_ELABCYCLE_OFF`.

UHDM's elaborator (`enterVariables`, in the hierarchy only) DeepClones a
class_var's ref_typespec. For each param_assign of the class_typespec it
calls `propagateParamAssign`. That function walks:

- class_defn to the extends' class_typespec and to the variables;
- a class_var to its typespec's actual;
- a class_typespec to its class_defn.

There is no visited set. A generic class that reaches itself on that walk
(`q#(T) next` inside `q`) overflows the stack.

The guard runs the same walk, a DFS with a visited state. It starts from
the same objects: every class_var whose parent chain reaches a named
module_inst, interface_inst or program before a class_defn, package or
design, and whose class_typespec has param_assigns. For each typespec on a
cycle it detaches the param_assigns before listenDesigns and puts back the
same vector on the same object afterwards. 77 lines of code (106 with
the comment). No UHDM source is touched.

What a guarded elaborated database lacks: only the param_assigns that
propagateParamAssign would have appended. On class_defn `q` these are the
copies of `T = int`, and also on the class_typespecs reached from the
module's class_var. It is no claim: Surelog has no golden there.

Grid, `tools/probe/r11u793repro/cases/X`, with exit statuses of ours as
base and guarded:

| Cell | Parse view (both binaries, against golden) | Elaborated, base | Elaborated, guarded | Golden |
|---|---|---|---|---|
| v11u769 D/d16_selfref_module_var | STRICT_EQUAL | 139 | 0 | no golden: Surelog exits 139 |
| x01_selfref_other_params | STRICT_EQUAL | 139 | 0 | no golden: Surelog exits 139 |
| x02_selfref_typedef | CMP_FAIL, as base | 139 | 0 | no golden: Surelog exits 139 |
| x03_two_class_cycle | STRICT_EQUAL | 139 | 0 | no golden: Surelog exits 139 |
| x05_selfref_interface | STRICT_EQUAL | 139 | 0 | no golden: Surelog exits 139 |
| x07_selfref_base_class | STRICT_EQUAL | 139 | 0 | no golden: Surelog exits 139 |
| x08_selfref_package_var | CMP_FAIL | 0, base bytes | 0, base bytes | Surelog exits 139 |
| x09_selfref_genblock | CMP_FAIL | 0, base bytes | 0, base bytes | Surelog exits 139 |

The cells x04, x06, x10, x11, x12, x13, x14, x15, x16 and v11u769
D/d15_selfref_generic are not cyclic or not in the hierarchy. They give
the base's bytes in both views.

- Switch off: x01, x02, x03, x05, x07 and d16 crash again (139), and every
  other cell gives the base's bytes.
- Cost: wall time of `--elabuhdm` on the three largest elaborated Surelog
  rows, base against guarded, three runs each:

  | Row | Base (s) | Guarded (s) |
  |---|---|---|
  | BlackBePipeInt | 3.09, 3.51, 3.14 | 3.23, 3.43, 3.42 |
  | Rggen | 6.34, 6.07, 5.97 | 5.39, 5.37, 6.18 |
  | Earlgrey_0_1 | 30.4, 28.4, 27.0 | 24.8, 25.7, 25.4 |

  Within noise.

## § caXzParamWidenClone793 (B1)

The site is in src/ModuleEmit.cpp, emitContAssigns, before the reuse of
§ elabCaReusesParamValueConst. The drain `xzWidenCloneDrain793` is
design-final, called from UhdmExporter.cpp after `castRhsCloneDrain176`.
State lives in LawState.h `xzWiden793`. Switch `R11U793_XZWIDEN_OFF`.

**What golden does.** A cont_assign whose whole right side is a bare
reference to a parameter is compiled by Surelog with the parameter's value
constant. When that value is a binary constant with an x or z digit and the
left side is wider, Surelog v1.96's `CompileHelper::adjustSize` takes its
x/z BIN arm (CompileHelper.cpp:4518+). It pads the value in two steps:

1. up to the constant's own size with its most significant digit when that
   digit is x, z or ?, otherwise with 0;
2. then up to the left side's width with 0.

The result is a clone with decompile `<w>'b<digits>`, size w, BIN form.

**What ours did.** Ours shared the param_assign's 4-bit constant.

**What the law does.** It records the reader and, design-final, writes the
padded clone onto the cont_assign. The clone takes the value and size the
constant had when the assignment read it, because a later narrower reader
truncates the shared constant in place (b16).

Pairs (tests/probe/r11u793repro/cases/B; all STRICT_EQUAL in both views):

| Clause | Fires | Does not fire |
|---|---|---|
| an x or z digit | b01 | b05 (known digits) |
| z like x | b04 | |
| the left side wider | b01 | b02 (equal), b03 (narrower) |
| a whole named left side | b01 | b14 (a select) |
| a cont_assign | b01 | b09 (procedural) |
| msd extension | b13 `4'bx01` gives `8'b0000xx01` | |
| a parameter type no wider than the constant | b22, b21 | |

The law also fires on b07 (typed logic), b12 (an override), b15 (an int
left side), b16 (two readers), b17 (a localparam), b18 (a generate-for of
instances) and b19 (logic signed with an unsigned literal).

Abstentions (tools/probe/r11u793repro/cases/B unless named):

- b06: a signed literal `4'sb1x0x`. Golden pads with the sign digit, and
  ours has lost the `s` in the constant's decompile. The law reads the
  written initializer and abstains. Base bytes.
- tests/probe/v11u427repro/cases/VX/vx21: an override narrower than a
  ranged parameter type. Golden widens the param_assign's own constant;
  ours keeps it at 4 bits. The law abstains. Base bytes.
- b20 (an unsized literal), b08 (a net declaration assignment), b10
  (generate block) and b11 (interface): ours writes another shape there (a
  ref_obj or another path). Base bytes, not equal.

## § ovUintAbove63Keeps64_793 (B2)

src/ParamEmit.cpp, in the untyped-override branch, and a skip in
§ untypedOvValueSize615's fits-32 step. Switch `R11U793_UINT64_OFF`.

**What golden does.** The actual `$unsigned(-n)` or `unsigned'(-n)` of an
untyped parameter is a UINT of 2^64 - n, size 64, with decompile digits.
This holds over every default (32, `8'hff`, `4 * 8`, `65'h1`, `32'h0`,
`64'h0`).

UHDM's ExprEval folds the cast's operand at 64 bits. Law 615 (v1.95)
keeps the override's own size, and a value above 32 bits keeps size 64.
Ours wrote the 32-bit value with size 32.

Pairs (tests/probe/r11u793repro/cases/U; STRICT_EQUAL in both views):

| Clause | Fires | Does not fire |
|---|---|---|
| a negative operand | u01 | u02 (positive) |
| unsigned cast | u05 | u06 |
| a size cast is no sign cast | u05 | u07 `8'(-1)` |
| an untyped parameter | u01 | u12 (`int unsigned`) |

The law also fires on u03, u04 (`~5`), u08, u09, u10 (a generate-for),
u11 (`1 - 4`) and u13.

Abstentions (tools/probe/r11u793repro/cases/U):

- u15: a shift that reaches bit 63 with no sign cast of its own.
- u14: the copy a continuous assignment in the child reads. Golden masks
  it to the default's width (253), ours writes 4294967293. Same as base.

**Surelog bug (internal record, not filed).** Minimal source u01:

```systemverilog
module child #(parameter P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o);
  child #(.P($unsigned(-3))) u (.o(o));
endmodule
```

Surelog v1.96 (`-parse`) writes the param_assign's actual as follows:

```
|vpiDecompile:18446744073709551613
|vpiSize:64
|UINT:18446744073709551613
```

IEEE 1800-2017 11.4.3 and 20.5 say `$unsigned` keeps its operand's width:
32 bits, value 4294967293.

## § unitBoundGenScope793 (B3)

src/TypeEmit.cpp: the scope test of the two § unitParamBoundKeepsTs520
sites (packed and unpacked). Switch `R11U793_UNITGEN_OFF`.

**What golden does.** A net or variable declared in a generate block of a
module or interface (if, for, nested) whose dimension bound is a bare
`$unit` parameter gets the clone of the parameter's Rhs constant. The clone
has size 32 and a ref_typespec onto the parameter's int_typespec. Golden
treats this the same as a declaration in the module body (law 520).

**What ours did.** Ours kept the 64-bit fold with no typespec, because
law 520 tested for an InstanceBody parent only. The packed site takes the
name from the parent chain (§ unitBoundRefNameFromChain671) and does not
act for a generate block when that law is switched off.

Pairs (tests/probe/r11u793repro/cases/N; STRICT_EQUAL in both views):

| Clause | Fires | Does not fire |
|---|---|---|
| a generate block, `$unit` bound | n06 | n15 (a module localparam) |
| packed | n14 | n15 |
| an interface's generate block | n18 | n15 |

The law also fires on n11 (for), n12 (nested), n13 (`[0:D]`), n16 (a net)
and n19 (two dims). n01, n03 and n17 are law 520's ground, unchanged.

Abstention: tools/probe/r11u793repro/cases/N/n05 (a class member), base
bytes.

Residue: tools/probe/r11u671repro/cases/ax/f04_chain_genblock and f05. The
generate-block variable is driven by a continuous assignment. The clone
lands (CMP_FAIL becomes STRICT_NOTEQUAL fullname). Golden also stores the
reference's name `work@dut.g.v`, and ours leaves it unnamed.

## Gate (final binary, stages probe surelog uhdm2rtlil svtests, exit 0)

| Stage | Regressions | Conversions | Notes |
|---|---|---|---|
| probe | 0 | 15 (the head cases below) | only-fresh=122: 42 of this pass and the base's 80 |
| surelog | 0 | 0 | |
| uhdm2rtlil | 0 | 0 | |
| svtests | 0 | 5 | the base's UVM rows |

Content scan against the base's control sweep: 57 rows moved in content.
These are the 15 conversions and the 42 fresh cases. No suite row moved;
the Tnoc sv-tests row reads RAW_STRICT_EQUAL (bytes only).

## Measurements

- Head cases (heads 1, 2 and 5; both views) converted to STRICT_EQUAL:
  - tests/probe/v11u427repro/cases/VX vx01, vx07, vx09, vx10, vx16, vx17
    and tests/probe/v11u407repro/cases/VX/vx02 (B1);
  - tests/probe/v11u487repro/cases/VV/vv08 and
    tests/probe/r11u491repro/cases/OB/ob22 (B1);
  - tests/probe/r11u432repro/cases/UD/ud06 (B3);
  - tests/probe/v11u586repro/cases/AO b13_unsigned_not_d32 and
    o08_unsigned_neg_d32, tests/probe/v11u532repro/cases/CA/c04_unsigned_m1,
    tests/probe/r11u586repro/cases/OV v46_unsigned_neg and
    v71_unsigned_neg_def8 (B2).
- vx21 moved away on an earlier iteration; the law now abstains there and
  it has the base's bytes.
- Neighbours: 1059 cells under the tools/probe directories of the laws at
  these sites. They hold base bytes except three cells, all toward golden:
  - tools/probe/v11u427repro/cases/VE/ve17 converts;
  - r11u671 ax/f04 and f05 (above).
- The first gate (binary it4) read four probe regressions,
  tests/probe/v11u533repro/cases/UPB/b10z_bit33, b10z_l40, b10z_sl40 and
  b10z_w40. These are unsized `'b10z` parameters, where golden adjusts the
  size -1 constant in place and shares it; it4 cloned. The unsized-literal
  clause (b01 against UPB/b10z_l40) now abstains there. Those cells, and
  v11u533 UPB/b1z_* and UP/p_w*, give the base's bytes in both views.
- Objects neither golden nor the base has, on every cell measured: 0.
- Every switch off gives the base's bytes on every cell (the crash cells
  crash again).
