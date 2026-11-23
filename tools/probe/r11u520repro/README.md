# r11u520repro: four laws for the last open v1.88 sv-tests rows (implementer pass 520)

Base 0543368e9 (v1.88 matrix; passes 494 to 515 landed). Direction in every
diff: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours. No independent
verifier has run on this pass yet.

## Verdict

sv-tests, the 7 target rows: **3 convert DIFFERENT -> EQUAL** (utd-sv
ctu_jtag_id, utd-sv ctu_mask_id, generic/typedef/typedef_test_18), 4 stay
DIFFERENT (fx68k, scr1, rggen, hdlconvertor p489). Against the committed
v1.87 baseline `check_svtests.py` reads the three as EQUAL -> EQUAL and the
other four as before (3 "regressions" fx68k, p489, scr1 and rggen's
SLANG_ONLY -> DIFFERENT change, all four present in the HEAD control).

Boundary, every number against the HEAD control rows of 0543368e9:

| set | size | moved | direction |
|---|---|---|---|
| probe: every control NOT_EQUAL case (1316) + 300 random (seed 520) + 18 cases with a § modParamSelFold520 shape | 1632 | 5 | all toward golden (4 NOT_EQUAL -> EQUAL, 1 NOT_EQUAL -> STRICT_NOTEQUAL), none away |
| uhdm2rtlil: 60 random CMP_EQUAL names, both modes (seed 520) | 120 rows | 0 | — |
| sv-tests: 40 random EQUAL/STRICT_NOTEQUAL rows (seed 520) | 40 | 0 | 40 EQUAL |

Probe movers (law from `R11U520_TRACE=1`): r11u48repro/h17, h18,
r11u432repro/cases/UP/up02 (§ unitParamBoundKeepsTs520, -> EQUAL),
r11u113repro/grid/b/b26_unit_ius (§ unitParamBoundKeepsTs520, -> STRICT_NOTEQUAL
differ:fullname), r11u414repro/cases/RM/rm01 (§ unitMemberDimRange520, -> EQUAL).
Predicted by name before measuring: the three target rows and the 18 shape
cases; the five probe movers were found by the NOT_EQUAL sweep, not predicted
by name.

Grid: 39 cases; 29 EQUAL on the patched binary and moved to
tests/probe/r11u520repro/cases (LAW files), 10 kept here (residues and
controls). `R11U520_OFF=1` gives dumps identical to the pristine binary on
PB b01, b03, UA u01, c01.

## Laws

| law | switch | Surelog v1.88 source | rule | abstains |
|---|---|---|---|---|
| § modParamSelFold520 | R11U520_MODPARAMSEL_OFF | UhdmWriter.cpp:2263 (writeCont_assign reduces the elaborated Rhs, a constant clones the assignment); CompileExpression.cpp:336 (getObject); UHDM templates/ExprEval.cpp reduceBitSelect (:2040-2120, `index_val < binary.size()` at :2095) | elaborated module-body cont_assign whose whole Rhs is `P[i]` / `P[a:b]` of the module's own vector parameter: a fresh cont_assign with Rhs `BIN:<bit>` size 1, decompile `1'b<bit>`, located at the DECLARATION's value first column (+1 end column), bit read from the value's LSB at the written index (BIN:0 past the value); a part-select is an unlocated BIN of its width through the declared range | struct, union, enum, unpacked, package or $unit parameter; init not an integer literal; x/z value; ascending declared range; generate scope (PB b18); interface |
| § modParamBitOpFold520 | R11U520_MODPARAMOP_OFF | same, plus UHDM #1158 (bitwise XOR reduce); CompileHelper.cpp:6260 setRange | select Lhs, Rhs a `^`/`&`/`|` tree over those bit-selects: Rhs `UINT:<v>` size 64, unlocated, parented at the clone; each parameter of the tree counts as read for the elaborated param_assign's bare logic_typespec (paramCaFoldRead harvest) | whole-name Lhs (PB b19, residue), any other operator or operand |
| § unitParamBoundKeepsTs520 | R11U520_UNITBOUND_OFF | CompileExpression.cpp:3774-3806 (commit 6db44ea204, #4213: a Reduce::Yes name lookup ends with every file's param_assigns, clone_tree of the Rhs at :3796-3799) | definition-view packed bound of a module net/variable that is a bare `$unit` parameter name: the clone of the parameter's Rhs constant (its size, ref_typespec named by the declaration's full name onto the parameter's typespec), located at the name | tfContext listing (keeps the bound ref_obj), elaborated child instances, other bound shapes, unpacked dimensions (c02, residue) |
| § unitMemberDimRange520 | R11U520_MEMBERDIM_OFF | CompileType.cpp:1920-1941 (struct member Variable_dimension: compileRanges, array_typespec with an Elem ref, both unparented) | `$unit` struct typedef member with one unpacked `[l:r]` dimension: range located at the dimension, literal bounds their own 64-bit constants, a `$unit` parameter bound the § unitParamBoundKeepsTs520 clone (unnamed ref); array_typespec, range and Elem ref parent-free and unnamed, element typespec parented at the typespec_member | module (u04), package (u08) and class homes; `[N]` dims (u03); expression bounds (u10) |

## Grid

Golden = Surelog v1.88 (pinned), pristine = 0543368e9, patched = this pass.

| case | pristine | patched |
|---|---|---|
| PB b01-b17, b20, b21 (bit/part-select, typed/untyped/localparam, override, wide Lhs, xor) | NOT_EQUAL | EQUAL (19) |
| PB b22 index past the value | NOT_EQUAL | EQUAL |
| PB b18 generate scope | NOT_EQUAL | NOT_EQUAL (residue) |
| PB b19 xor, whole-name Lhs | NOT_EQUAL | NOT_EQUAL (residue) |
| PB b23 ascending range | NOT_EQUAL | NOT_EQUAL (residue) |
| UA u01, u02, u06, u07, u09 ($unit struct member `[l:r]`) | NOT_EQUAL | EQUAL |
| UA c01 module var `logic [K:0]`, K $unit | NOT_EQUAL | EQUAL |
| UA c03, c04, c05 (controls) | EQUAL | EQUAL |
| UA c02 module var `integer b[K:0]` | NOT_EQUAL | NOT_EQUAL (residue) |
| UA c06 `logic [p::K:0]` | NOT_EQUAL | NOT_EQUAL (residue) |
| UA u03 `[K]`, u04 module home, u05 packed member, u08 package home, u10 `[K-1:0]` | NOT_EQUAL | NOT_EQUAL (residues) |

## Rows not converted (first differing object on the patched binary)

- generated/fx68k/fx68k: constant 2483:29-2483:39 UINT:336 size 32 with
  ref_typespec (work@fx68k.nanoRom.nRam) onto the $unit localparam's
  int_typespec (golden) vs size 64, none (ours): the C-style unpacked
  dimension `nRam[NANO_DEPTH]` of a module variable, the c02/u03 shape that
  § unitParamBoundKeepsTs520 does not cover (buildUnpackedRanges).
- generated/scr1/scr1: constant 36:16-36:35 INT:11 size 64 (golden) vs
  operation 36:16-36:37 (ours): a $unit parameter range `[SCR1_CSR_ADDR_WIDTH-1:0]`
  reading a $unit parameter of ANOTHER root file; v1.88's #4213 lookup now
  resolves it, where the v1.87 laws (§ elabUnitMisevalNoFold, the unitParamTs
  cross-file test in the packed bound builder) keep it dangling.
- generated/rggen/rggen: design-level order (327555 dump lines differ).
- hdlconvertor_std2017_p489: logic_typespec 12:42-12:52 vs array_typespec:
  the continuation port `in_array [20:0]` is a logic_net with the header
  typespec in golden, an array_net in ours (pass 514's decode,
  CompileHelper.cpp:2246-2262).

## Process notes

Two early grid loops (PB, 12 cases; UA, 10 cases) ran on the pristine binary
outside the heavy lock before the rule was noticed; every later loop ran
under `flock /tmp/slang-uhdm-heavy.lock`.
