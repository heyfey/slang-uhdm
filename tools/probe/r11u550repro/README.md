# r11u550 — four laws on folded constants and select spans (implementer pass 550)

Base 9fe8049a6 (v1.88 matrix, pass 547 landed). Census census549 ranks 1-5, 8,
10-20 (first divergences read on the pristine binary with the harness
`--filter`). No independent verifier ran yet.

LHS = golden (Surelog v1.88), RHS = ours, in every note below.

## Laws

| law | switch | Surelog source | rule | abstains |
|---|---|---|---|---|
| `§ sizeCastWideKeepsBits550` | `R11U550_CASTWIDE_OFF` | third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:5801-5806 (vpiCastOp, integer_typespec arm: `mask = (cast_to >= 64) ? ~0ULL : ...`) | v1.88 fixed the UB shift § srlgSizeCastUbShiftMask93 reproduced: in the elaborated parameter fold a size cast of 64 bits or more keeps every operand bit; only a narrower cast in the chain still masks. `localparam bit [63:0] C64 = 64'(BS)` with `BS = 512` reads UINT:512 (ours UINT:0). Site: src/ExprEmit.cpp (the § srlgSizeCastUbShiftMask93 decimal mint), helper src/EmitHelpers.h `srlgSizeCastUbMask93(e, wideKeeps550)` | the pattern-member sites of § patMemberSizeCastUbMask435 (their gate cases stay EQUAL on v1.88 with the wrap), the signed arm, operands wider than 64 bits |
| `§ lhsIdxIpsRvalueSpan550` | `R11U550_LHSIDXIPS_OFF` | an assignment target's bit selects are compiled as expressions (rvalues) | an indexed part-select that is the INDEX of an assignment target's select (`mem[wa[3*n +: 3]][i*8 +: 8] <= ..`, `v[i][sel[i*2 +: 2]] = 1'b1`), directly or under a non-concatenation operator in that index, spans its selector like a read (golden 29:24-29:32; ours spanned `wa[..]` whole, 29:21-29:33). Site: src/ExprEmit.cpp, the RangeSelect-of-NamedValue arm | a concatenation / pattern target's own element, the target select itself |
| `§ initCallFoldRetTs550` | `R11U550_INITCALLTS_OFF` | ExprEval.cpp:8533-8550 (evalFunc makes the function-name variable under the return typespec; setValueInInstance stamps the stored value) | a top port initialized by a user call (`output integer w = bar(4);`): the folded vpiHighConn constant carries a nameless ref_typespec, the port variable's folded vpiExpr one named after the variable, both to the function's return typespec (found on the instance's task_funcs after emission, src/UhdmExporter.cpp). Sites: src/ModuleEmit.cpp (the two existing call-fold mints) | a package function (no task_func on the instance), a system call |
| `§ caEnumFoldLhsWidth550` | `R11U550_ENUMFOLDW_OFF` | writeCont_assign reduces the Rhs and runs adjustSize against the Lhs | the elaborated fold of `assign o = <enum member>;` is sized at the target's width (32 into logic [31:0], 16 into [15:0], 64 into [63:0]), typedef'd or anonymous, ranged members included; ours copied the enum_const's size (64 for an int enum). Site: src/ModuleEmit.cpp, the enumRhs fold | a package member's shared fold (pkgEnumRhs), a non-integral target |

Per-pass state: src/law/LawState.h, section "r11u550" at the end (`initCallFolds550`).

## Grid (golden vs ours, cmp/strict, new pristine 9fe8049a6 -> this binary)

| grid | cases | moved | unchanged EQ (controls) | residues (both binaries) |
|---|---|---|---|---|
| W (r10earl93's g1-g7 re-measured on v1.88, w08 the CastSize64 shape) | 8 | g7, w08 NE/NE -> EQ/EQ | - | g1-g6 NE/NE (below) |
| I (LHS index ips) | 9 | i01 i02 i03 i04 i06 i08 EQ/NE -> EQ/EQ | i07 (read), i10 (target ips) EQ/EQ | i09 EQ/NE (concatenation target, unrelated span, identical diff on both) |
| F (call initializers) | 6 | f01 NE/NE -> EQ/EQ | f03 (module var) EQ/EQ | f02 f04 f05 f06 NE/NE, each closer or equal (dump-diff lines 23->22, 81->75, 15->8, 13->13) |
| E (enum member folds) | 7 | e01 e02 e03 e04 e06 e07 NE/NE -> EQ/EQ | - | e05 NE/NE (8 -> 8) |

Moved cases: tests/probe/r11u550repro/cases/{E,F,I,W} (LAW files). Residues and
the r10earl93 re-measurement: tools/probe/r11u550repro/cases. `grid.sh BIN OUT
CASE_DIR...` reruns them (under the heavy lock).

Switch-off identity: `R11U550_OFF=1` gives the pristine binary's .uhdm byte for
byte (md5) on 31 grid cases; each single switch changes only its own grid's cases.

## Residues

- W g1-g6: three more v1.88 cast faces: (1) the SIGNED arm: `W'(-1)` and
  `W'(SRCP)` read UINT (an operation operand has no signed typespec,
  ExprEval.cpp:5770-5799), ours INT:-1; (2) an operand wider than 64 bits
  (`32'(96'hFFFF...)`) is not folded: golden keeps the operand's HEX at its own
  width, ours folds; (3) a parameter width of 96 (`PW96'(x)`) folds to a BIN
  image at the full width, ours UINT.
- F f02: an ANSI port initializer keeps the func_call (golden) where we fold.
  f04, f05: the folded value's encoding (UINT at the return width for a logic
  return / `a + 1`), ours INT at 64. f06: a package function.
- E e05: an anonymous enum's based-decimal member (`a = 4'd1`) is UINT:1 on the
  enum_const and on its fold (third_party/Surelog/src/DesignCompile/CompileType.cpp:1468, Value from
  evalExpr), ours INT:1.
- Census rows read and not taken (one test per face, or a face of an earlier
  pass): ComplexExprSize (self-determined `$unsigned({..})` fold, size 1 no
  decompile), RealLiteralSeparators (a real parameter read keeps size 64),
  ParamUnsignedLiteralSignext, func_packed_enum_array_reverse and
  pkg_class_only (unreduced `N-1` bounds), negative_lsb_range_select and
  NestedFuncSameFormal (evalFunc result BIN at the return width, pass 546's n14),
  real_param_condition (real-valued conditions stay operations).

## Movers

Predicted by name before measuring: Surelog suite CastSize64 (W),
AnonEnumRanged (E); uhdm2rtlil packed_dim_index_is_part_select,
genscope_memory_byte_enable_write, genscope_memory_pipe_shift_sync (I),
func_port_implied_dir (F). A source scan (fence-filtered) for LHS selects
indexed by an indexed part-select found only those three uhdm2rtlil tests plus
Opentitan usb_fs_nb_pe and black-parrot bp_cce_reg sources.

Observed (binary at 9fe8049a6 + this patch; control /tmp/int547 = 9fe8049a6):

| set | rows | moved |
|---|---|---|
| Surelog suite, the census rows (28 tests x 2 modes) | 56 | 4: CastSize64 d/t, AnonEnumRanged d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| uhdm2rtlil, the census rows + 60 random CMP_EQUAL rows (x 2 modes) | 260 | 8: func_port_implied_dir d/t CMP_NOTEQUAL -> CMP_EQUAL; genscope_memory_byte_enable_write, genscope_memory_pipe_shift_sync, packed_dim_index_is_part_select d/t STRICT_NOTEQUAL -> CMP_EQUAL (strict equal) |
| probe, 300 random gate cases + this pass's 18 | 318 | 0 of the 300; the 18 new cases EQUAL |
| sv-tests, 40 random rows | 40 | 0 |

Every mover was predicted by name; no unpredicted mover.
