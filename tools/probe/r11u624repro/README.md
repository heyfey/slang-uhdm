# Pass 624 (r11u624repro): a type link golden writes on a constant and ours lacks

Implementer pass. Base 07cdd0197 (the head of
`dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`, pass 619
landed). No independent verifier has run yet (pass 624's verifier follows).
Direction in every diff: LHS / `-` / golden = Surelog; RHS / `+` = ours.

Cells are run with the campaign's cell runner (golden built once per cell,
pristine and patched binary, `uhdm-cmp` then `uhdm-strictcmp`), both modes
(default, and `-elabuhdm` / `--elabuhdm`), and every changed cell is read
with the all-objects check (`tools/probe/v11u608repro/bin/idnew.py`).
Strictly equal cases live under `tests/probe/r11u624repro/cases/{G,R,A,B}`,
the residues and the other cells under `cases/{G,R,A,B}` here. Clause table:
`CLAUSES`.

## 0. Second half: the suite targets (both modes, against the head ae1472f5f)

The master sent the pass back to the twelve suite tests of the brief.
Three laws were added; § genScopeConstReadInPlaceTs624 and
§ ifaceBoundLeafTs624 of the first half are unchanged.

| test (corpus) | head | after this pass | what stands between it and EQUAL |
|---|---|---|---|
| array2d_enum_struct_row_default (uhdm2rtlil) d/t | NOT_EQUAL | STRICT_EQUAL / STRICT_EQUAL | converted (§ defaultParamPatternClone624 + § localEnumMemberClone624) |
| array_default_struct_enum_member (uhdm2rtlil) d/t | NOT_EQUAL | STRICT_EQUAL / STRICT_EQUAL | converted (same two laws) |
| array_elem_field_write_whole_default (uhdm2rtlil) d/t | NOT_EQUAL | STRICT_EQUAL / STRICT_EQUAL | converted (same two laws) |
| genloop_inst_no_override_pkg_param_child (uhdm2rtlil) d/t | NOT_EQUAL | cmp-equal, STRICT_NOTEQUAL type / same | first difference gone (§ pkgMemberSelReadOperandTs624 stamps the operand). Next: the stamp's actual is the member typespec whose range `[N_CLASSES-1:0]` is still an operation (22:15); golden's binds the copy with the folded constant `INT:3`. Which struct copy golden's member walk reaches (the instance parameter's typespec) is not proven on pairs: not taken. |
| GenForStructParamBound (Surelog) d/t | STRICT_NOTEQUAL | unchanged | golden's interface bound leaf is the object it SHARES with the generate-for condition `i <= CFG.HSK.DLY` (its parent is that operation), stamped there with an unnamed ref; ours keeps a separate leaf with the declaration's named ref. A law that only dropped the name (tried, under the name ifaceBoundLeafGenCondTs624) did not reach the leaf ours writes (our named ref is another object than the one stamped) and left r02 / r10 unequal: withdrawn. Residue R r02 r10. |
| const_func_case_chain (uhdm2rtlil) d/t, Tnoc (Surelog) d/t | NOT_EQUAL | unchanged | not taken: the head still types `return` constants with the function's return typespec, against pass 497's d12 stop rule (a package parameter in a for condition); no pair settles it, and const_func_case_chain holds many more differences (typespec copies, range constants). Tnoc's golden is 278 MB and was not read. |
| BlackBePipeInt (Surelog) d/t | NOT_EQUAL | unchanged | not taken: 7508 differing key lines, many causes. |
| CastAssignmentPattern (Surelog) d/t | NOT_EQUAL | unchanged | not taken: the outer cast operation is missing (structural, 13 key lines). |
| GenForIfaceLocalparamNestedGen (Surelog) d/t | NOT_EQUAL | unchanged | not taken: an interface port view's pattern operation (63 key lines). |
| ParamNoSubst (Surelog) t | NOT_EQUAL | unchanged (d already STRICT_EQUAL) | not taken: the no-substitution package param_assign's pattern, many lines. |
| packed_param_ascending_inner_select (uhdm2rtlil) d/t | NOT_EQUAL | unchanged | not taken: a location-less logic_typespec (18 key lines). |

Gate of the whole pass on the final frozen binary (`tests/sweep.sh --corpus
"probe surelog uhdm2rtlil"`, exit 0): probe regressions=0 conversions=31
(the first half's 30 and r11u177verify S s05_left_bound_positional_default),
one change (r11v69repro w3_widthcross NOT_EQUAL -> STRICT_NOTEQUAL type),
65 only-fresh (this pass's cases); surelog regressions=0 conversions=0;
uhdm2rtlil regressions=0 conversions=6 (the three array tests, both modes:
promote them), changes=2 (genloop_inst_no_override_pkg_param_child both modes
CMP_NOTEQUAL -> STRICT_NOTEQUAL type). With every R11U624_* switch of the
second half off, the 40 cells of `cases/{A,B}` (both trees) are
byte-identical to the base binary.

Content scan against the base's control sweep: 55 non-probe pairs differ;
45 of them are byte-identical to the base binary rerun on the row's own
command line (control noise). The ten that moved: the six conversions;
genloop_inst_no_override_pkg_param_child d/t (now uhdm-cmp equal; its
idnew count of `ref_typespec ^constant` over golden is the 10 unreachable
refs the base already held, 46 = 36 reachable + 10 on the base, 50 = 40 +
10 here); array_var_elem_copy_field_write d/t (an open row: golden holds 6
`predec_t` copies each with its enum copy, the base 2 copies and no enum
copy, this pass gives one of them its enum copy: the object counts move
toward golden, the differing key lines 41 -> 43; the missing struct copies
are another cause).

### 0a. § defaultParamPatternClone624 (src/ModuleEmit.cpp, R11U624_DEFAULTPARAM_OFF)

`'{default: P}` in a process statement or a continuous assignment of a TOP
module with no parameter port, `P` the module's struct parameter given by a
named-key pattern: golden's default value is a clone of the top instance's
elaborated `P` value (parented at that param_assign, one per site), and the
definition's `P` value is flattened to the instance's constants in member
order, typed by an unparented ref to the struct. Cases
`tests/probe/r11u624repro/cases/A` (a02 a12 a15 a16 a19 a20 a21 converted,
a01 a03 a05 a06 a07 a10 a13 a17 equal on both binaries), residues
`cases/A` here (a04 a08 a09 a11 a14 a26).

### 0b. § localEnumMemberClone624 (src/TypeEmit.cpp + drain in src/ModuleEmit.cpp, R11U624_LOCALENUMCLONE_OFF)

The package-enum arm of the struct parameter clone (§ memberEnumCloneKeepsBase147's
neighbour) extended to an enum typedef of the MODULE: each struct parameter
copy owns its own enum copy (bare typedef name, the typedef's span, base
ref named `<member ref>.<enum>`), with the struct copy's instance. Cases
a18 a22 a23 a24 converted (a22, a24 without any default pattern: a cause
of its own that the three array tests also needed); a25 (no parameter copy)
unchanged.

### 0c. § pkgMemberSelReadOperandTs624 (src/ModuleEmit.cpp, R11U624_PKGMEMBERSEL_OFF)

A package struct parameter's member read that is an OPERAND of a
continuous assignment's right side (a select of it, an operand of an
operation) gets the member stamp § patMemberReadTs498 gives a whole right
side. Cases `cases/B` b02 b10 b12 converted, b01 b13 b14 equal; residues
b03 b04 b06 b07 b11 (moved, next difference another cause), b05 b09 (golden
folds to a shared operand), b08.

## 1. Census by cause

### 1a. The twelve suite tests of the brief (both modes, first difference on the base)

| row | constant / operation lacking the link | golden's link (bound to) | cause / place | this pass |
|---|---|---|---|---|
| GenForStructParamBound d/t | the interface array bound `[0:CFG.HSK.DLY]` folded to the pattern leaf `1` (10:39) | unnamed ref -> member `DLY`'s int_typespec (8:27); golden SHARES the leaf with the generate-for condition `i <= CFG.HSK.DLY` (its parent is that operation) | hierarchicalSelector's member stamp on a leaf shared by two reads | § ifaceBoundLeafTs624 abstains (two reads, pair R r01 / r02): residue |
| BlackBePipeInt d/t | a package member constant (2568:18) | ref `(bp_common_pkg)` -> the member's integer_typespec | a package pattern member read inside another package pattern (pass 498's residue 2) | not taken |
| genloop_inst_no_override_pkg_param_child d/t | the instance's import copy of `PKG_DEFAULT`'s operand | ref named the instance -> member's logic_typespec | a package parameter's member read inside an operation in a continuous assignment (§ patMemberReadTs498 law 1 reads a bare member read only) | not taken |
| const_func_case_chain d/t, Tnoc d/t | a constant function's evaluated return / an operation typed by a function's return bit_typespec | the function's return typespec | function evaluation (pass 618's R3) | not taken |
| CastAssignmentPattern d/t | the outer cast operation is missing | struct ent_t | structural (618's R5) | not taken |
| GenForIfaceLocalparamNestedGen d/t | an interface port view's pattern operation | `p::cfg_t` | 618's R5 | not taken |
| ParamNoSubst t | the no-substitution package param_assign's pattern | `aes_pkg::ctrl_reg_t` | 618's R5 | not taken |
| packed_param_ascending_inner_select d/t | a location-less logic_typespec | as left | 618's R5 | not taken |
| array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default d/t | the elaborated param_assign's pattern operation of a module struct localparam | an unparented ref to `d_t` (a span 44:11-60:13: UHDM's clone) and the tagged patterns stripped to constants | `'{default: P}` substitution (617's ground, 618's R4) | not taken |

None of the twelve is a single-link cause this pass could take with
pairs; the pass took the two causes that hold the most of the 124 open
probe cases with the same head (1b).

### 1b. The 124 open probe cases of the head (rank 1 of the master's census)

Grouped by the place golden's typed constant stands (its ancestors in
golden's dump) and the read that typed it:

| group | cases | golden | cause | this pass |
|---|---|---|---|---|
| A. the instance's elaborated param_assign operand (`constant <- operation <- param_assign <- module/interface_inst`) | 47 | ref named the INSTANCE -> the member's typespec, on the struct parameter's positional operand | a constant read `P.m` in a GENERATE block's continuous assignment (or a gen-scope declared range: unnamed ref) | § genScopeConstReadInPlaceTs624: 12 cases EQUAL, 1 moved toward (grid_w3_widthcross) |
| C. an interface array's folded bound (`constant <- range <- array_var <- interface_inst`) | 17 | ref named the ARRAY -> the member's typespec | § structParamBoundAtPatternLeaf168's leaf, hierarchicalSelector's stamp | § ifaceBoundLeafTs624: 18 cases EQUAL (17 + PV p16) |
| B. a package pattern's tagged member (`constant <- tagged_pattern <- operation <- param_assign <- package`) | 20 | ref named the package | a member read inside another package pattern (498's residue 2) | not taken |
| D. function bodies (io_decl, return_stmt, assignment in a function) | ~17 | the function's types | function evaluation (618's R3) | not taken |
| rest (cont_assign under gen scopes, ranges in logic_typespecs, ref_obj, typespec owners) | ~23 | scattered | | not taken |

The 30 converted cases (all STRICT_EQUAL on the final binary, both laws
together): r11u157hp g1/c04_genif_contrhs; r11u168repro R/h01 r01 r05 r11
r12; r11u177verify S/s05_left_bound_positional_default; r11u273repro
PV/p16_ancestor_namesake; r11u69repro grid g1_genkind g9_child;
r11u74repro grid b3_rhskind; r11v69repro grid v1_namesake v2_ancnamesake
v4_nestinst v5_deadarm v7_ifacemix w1_netlhs w5_ovr; v11u168repro R/x01
x02 x03 x04 x05 x09 x10 x11 x12 x13 x14; v11u275repro VG/vg05_namesake_typed.
Moved toward golden, still open: r11v69repro grid/w3_widthcross (cmp-equal
now, STRICT_NOTEQUAL type at a shared object: golden shares the sized
operands `8'hA5` / `64'd70000` with the gen-scope assignments).
The all-objects check prints one line for w3_widthcross (`ref_typespec ''
^constant` 13 against golden's 11): the base already has 12 (golden's
sharing of the sized operands), and the one added stands where golden has
it (the CFG param_assign operand `300`, ref `work@dut` -> member n32's
int_typespec). No other case of the 132 golden-only-ref cases moves; none
moves away.

## 2. The laws

### § genScopeConstReadInPlaceTs624 (R11U624_GENCONSTREAD_OFF)

Site: `src/ModuleEmit.cpp`, `stampInPlace498` (the scan beside
§ patMemberReadInPlaceTs498 / § patMemberReadGenCondTs530; its own want map
and stamp loop).

Surelog: a continuous assignment (or a net's declaration assignment) in a
generate block is reduced with the block's scope as `parent`; the block's
complex-value map is empty, so `ModuleInstance::getComplexValue`
(Design/ModuleInstance.cpp:74-114) hands `hierarchicalSelector` the module
netlist's param_assign Rhs, the database object, and its positional constant
for `m` is typed in place (UHDM templates/ExprEval.cpp:4021-4033), the ref
named after the instance. At module level the instance's own clone is
walked and the operand stays bare (the decoding pass 530's verifier wrote
for generate conditions, § patMemberReadGenCondTs530). Golden is the judge:

Rule: an instantiated generate block (if, for, case, unnamed, nested)
holds a continuous assignment or a net declaration assignment whose right
side is constant (every name a parameter or an enum value; system calls
allowed) and reads `P.m`, `P` the instance's own pattern-valued struct
parameter (module, interface, top, localparam, override, positional or
named value, unpacked struct, module-local typedef): the instance's
elaborated param_assign operand for `m`, when it is an unsized literal
constant without a typespec, gets a ref_typespec named after the instance
bound to the member's typespec.

Abstains: a member some declaration's dimension in a generate block reads
(golden's ref is then the declaration's: unnamed for a packed dimension,
the variable's name for an unpacked one: e01 e02 e07 e08 e09 e10 e11); an
enum value (f02: golden shares it with the assignment); a user function
call (d10); a nested read (f04); in an interface, two generate-block reads
of the member (g04 g08: golden shares the operand with a block's assignment,
which the base already writes); a generate-block instance override (d09:
golden types the operand, not taken); an operand a generate-scope
continuous assignment already took as its own right side
(§ genCaStructParamSharesPaOperand287 re-parents the instance's operand to
that assignment: a select or generate-local left side): golden's shared
object, typed by the generate scope's ref, which the base already writes
(r11u287repro GS s09 and 27 other equal cases; the stamp checks the
operand's parent is still the pattern operation).

### § ifaceBoundLeafTs624 (R11U624_IFACEBOUNDLEAFTS_OFF)

Site: `src/TypeEmit.cpp`, the § structParamBoundAtPatternLeaf168 arm of
`mkBound` (an elaborated interface array's unpacked bound that reads a
struct parameter field folds to the pattern's leaf); the member's typespec
is bound after emission by `drainIfaceBoundLeafTs624` (src/ModuleEmit.cpp,
called from src/UhdmExporter.cpp after `stampPatMemberReadTs498`; state
`ifaceBoundLeafTs624()` in src/law/LawState.h).

Rule: the folded leaf carries a ref_typespec named after the array
(`work@top.b.dly`) bound to the member's declared typespec (the emitted
typespec_member's, package, interface-local or `$unit`): golden on every
member type of the 168 grids (int, int unsigned, byte, shortint, longint,
integer, bit, logic), flat and nested, named and positional, default,
override, localparam, two instances. Abstains when the member path is read
more than once in the interface (golden shares the leaf with the other
read and names it after that read: r02 generate-for bound unnamed, r10
generate-if condition unnamed, r11 continuous assignment the instance, r12
a second array that array); a module's array (r09) and a sized leaf (r07)
are not folded by § 168 (residues).

## 3. Grid (tools/probe/r11u624repro/cases and tests/probe/r11u624repro/cases)

80 cells (G 67, R 13), default mode: pristine -> patched

| | cells |
|---|---|
| golden differs from the base at the law's object | 46 |
| the law reproduces it (STRICT_EQUAL) | 30 (G 24, R 6) |
| the law adds the link golden has, another difference remains | 15 (b11 c05 c06 c07 d02 d07 d11 d12 d13 d14 e05 f01 f03 f05; the cont_assign fold or sharing is next) |
| an object neither golden nor the base has (idnew) | 0 |
| an equal cell that moves | 0 (b00 b10 b16 b18 c03 c08 c09 d01 g04 g08 unchanged) |

`-elabuhdm` mode: the same cells move the same way (30 converted, 41
STRICT_EQUAL); idnew prints nothing in either mode. Parents
(`--parent 3`, every moved cell, both modes): no ref_typespec and no
typed operand differs in parent; the records that do (a package member
typespec golden parents to the last ref that reached it, the package's
string_typespecs, a gen_case item, the elab-mode d12 fold) are the same
records b00 carries on the base, where it reads equal without `--parent`.
Switch-off identity: both switches off, 143 cases x 2 modes byte-identical
to the base binary.

## 4. Predicted movers (written before the gate)

First gate (binary without the shared-operand abstention): probe
regressions=28 (equal cases of r11u69repro, r11v69repro, r11u71repro,
r11v71repro, r11u74repro, r11u75repro, r11u273repro, r11u275repro,
v11u275repro, r11u287repro: the ref on § 287's shared operand named after
the instance where golden names it after the generate scope), two open
cases one fullname further away (r11v71repro grid/x4_genarray,
v11u287repro VS/vs04_wide_part); surelog and uhdm2rtlil regressions=0
changes=0. The abstention returns all 30 to the base's bytes.
Prediction for the final gate:

- probe: the 30 cases of 1b become EQUAL; w3_widthcross stays NOT_EQUAL
  (content moved toward golden); the 40 new cases of
  tests/probe/r11u624repro read EQUAL. No other probe row moves.
- surelog, uhdm2rtlil: no conversion (none of the twelve targets is
  reached); no regression.
- svtests (not run): no row predicted.

## 5. Gate and residues

Final gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, frozen
final binary), exit 0:

    probe:      regressions=0 conversions=30 changes=1 only-fresh=40 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0

Every mover as predicted: the 30 conversions of 1b, the change
r11v69repro grid/w3_widthcross (NOT_EQUAL -> STRICT_NOTEQUAL type(1)), the
40 new cases EQUAL.

Content scan against the control sweep of the base: 116 pairs differ.
Probe: the 31 gate movers, and r11u123canon arms/t07_nested_struct_dag16
(RAW_STRICT_EQUAL; the base binary writes the same bytes as this pass's).
Surelog (SimpleUVM, MiniAmiq, SeqDriver, ApbSlave, Scoreboard; Tnoc
RAW_STRICT_EQUAL) and uhdm2rtlil (19 ibex / prim rows), both modes: the
base binary on each row's own command line writes this pass's bytes (the
checkout path in the sources' strings). No open row outside the probe
movers is moved; the one open probe row moved (w3_widthcross) moved toward
golden (1b).

Residues (rows of the twelve targets, both modes):

| cause | rows |
|---|---|
| a shared interface bound leaf (GenForStructParamBound; § ifaceBoundLeafTs624 abstains) | 2 |
| a package pattern member read inside another package pattern (BlackBePipeInt) | 2 |
| a package parameter member read inside an operation (genloop_inst_no_override_pkg_param_child) | 2 |
| constant function evaluation (const_func_case_chain, Tnoc) | 4 |
| a missing cast / port view / pattern operation / located typespec (CastAssignmentPattern, GenForIfaceLocalparamNestedGen, ParamNoSubst, packed_param_ascending_inner_select) | 7 |
| `'{default: P}` substitution (the three array tests) | 6 |

Probe residues of the head: group B (20 cases), D (~17), the rest (~23),
and in group A the cells where golden's ref belongs to a declaration's
dimension, an enum value, a user function, a nested read or a
generate-block override (cases under `cases/G` here).
