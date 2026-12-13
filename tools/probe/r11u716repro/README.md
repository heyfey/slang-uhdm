# Pass 716 (r11u716repro): a parameter typed by a package enum-array typedef binds a deep copy of the listing, its pattern folds to a typed BIN constant

Implementer pass. No independent verifier has run on this pass yet.
Base bd8356e18 (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause

Every row was read on the base in both modes with `uhdm-cmp`, the strict
comparator and the dumps. Distances are `all/vis`: the object keys golden
and ours do not share, with and without the parent in the key. Both modes
read the same distances on every row.

| Row | Divergences in order (object, both sides) | Cause | Taken |
|---|---|---|---|
| PackedEnumArrayPattern (s) | 1. The elaborated parameters Def, Idx, Pos, Desc: golden binds a `packed_array_typespec (fp_pkg::fmt_unit_types_t)` copy, ours an empty `logic_typespec` (law 646's `q646`). 2. The value: golden `BIN:010101`, const type 3, a reference named `work@dut`; ours `UINT:21`, no typespec. 3. After 1 and 2 (scratch build): the value's reference is bound to golden's package LISTING, not to the parameter's copy (strict `fullname` on the listing's unnamed element reference). | 1: Surelog's elaborated parameter binds clone_tree of the listing (uniquifyTypespec). 2 and 3: CompileHelper::expandPatternAssignment, packed_array arm. | **Yes: § enumArrParamClone716, § enumArrPatBin716.** STRICT_EQUAL in both modes. |
| pattern_index_key_struct_array (u) | 1. `localparam pair_t [1:0] PKD` (module-local packed struct, one packed dimension): golden types the parameter by an unnamed `packed_array_typespec` (definition and elaborated views), ours by an `int_typespec` (cell B/b01). 2. `TBL`, `TBD` (`'{0: .., 1: ..}` over an unpacked array): golden keeps the index keys as `tagged_pattern (0)` / `(1)` with references named `<scope>.0`, `.1`, and types the outer operation by a reference to the `array_typespec`; ours writes plain operations. 3. The elaborated PKD value: golden keeps the pattern operation (`vpiReordered:1`, operands reversed, inner operations `vpiSize:8`, member keys typed by `string_typespec`), ours folds to `UINT:39612`. | 1: the int fallback of makeParamTs for `T [r]` with T a module typedef (B/b01, b03, b05 too). 2: index-keyed unpacked patterns. 3: expandPatternAssignment keeps a pattern over a packed array of STRUCTS (its packed_array arm folds only enum elements). | No. Three independent causes, none removed in a scratch build. Cause 3 is the struct side of the boundary this pass measured (A/a17, the struct grid B). |
| struct_alias_array_pattern (u) | 1. `localparam rule_t [1:0] AddrMap` with `typedef pkg::xbar_rule_32_t rule_t`: golden binds the bare `struct_typespec (rule_t)` (the packed dimension dropped), ours an `int_typespec` (cell B/b04). 2. Golden keeps the value as the pattern operation, ours folds it. 3. The child's port `rule_t [Cfg.NoAddrRules-1:0]` through the type parameter. | 1 shares row 2's int fallback; golden's dropped dimension is its own choice of object (B/b04 against B/b02, the qualified struct, where golden keeps a packed_array). 2 as row 2's cause 3. | No. |
| iface_port_elab_array_count (u) | 1. The interface typedef `req_t` ends at 14:34 in golden, 13:45 in ours (strict first: `struct_typespec(req_t)` under the interface instance against ours `p::hsk_t`). 2. The order of the package typedef listing inside the interface. 3. A port view's `req` is a logic_var in golden, a logic_net in ours. 4. The range of `req_dly` in a port view is the `req_s_dly` range object (14:19) in golden. 5. Range constants typed by `int_typespec` in golden. | Five causes (pass 711's read, confirmed at the first). 1 and 4 are spans and object shares. | No. |
| func_unpacked_table_param (u) | 1. `parameter perm_lists_t PERM` (unpacked typedef): golden an anonymous `array_typespec` with an extra `vpiSize:1` (strict first at `parameter(PERM)`). 2. The typedef ends at 8:57 in ours, 8:47 in golden. 3. The line of a loop variable's int_typespec. 4. Golden keeps `PERM[0][i]` as a var_select, ours folds it. | Four causes; 4 is a fold golden does not do. | No. |
| pkg_param_cast_width (u) | 1. Strict first inside `package(kmac_pkg) > param_assign > operation > operation`: the owning package of a copy is `sha3_pkg` in golden, `kmac_pkg` in ours. 2. `vpiSize 256` on the pattern operation. 3. Golden keeps a ref_obj to `kmac_pkg::AppCfgLcCtrl`, ours writes the operation. | Several causes. | No. |
| default_pattern_enum_elem_rows (u) | 1. Strict first at the package's 2-D `packed_array_typespec` of `fmt_unit_types_t` (`unit_type_t [0:4][0:1]`). 2. Golden folds the enum constants inside the patterns to `INT:<n>` of size 2, ours writes `ref_obj (pack::PARALLEL)`, at every element. | 1: the 2-D listing, pass 646's abstention (ea07, ea22). 2: a value fold of golden's evaluator; no rule on pairs. | No. This pass's laws do not reach it (a struct member, not a parameter). |

Shared causes: rows 2 and 3 share the int fallback of a parameter
declared `T [r]` with T a module typedef (cells B/b01, b03, b04, b05; the
package-qualified B/b02 already binds a packed_array). Rows 2 and 3 also
share the kept pattern over a packed array of structs, which is the
struct side of Surelog's packed_array arm whose enum side § enumArrPatBin716
writes.

Lead for the int fallback (read in the source, not removed in a build):
makeParamTs's PackedArrayType arm takes a parameter written `T [r]` over
an aggregate typedef (`namedPackedDimParamAlias`, the arm of
PackageType and BlackBePipeInt) only when it finds T's listing object in
`pkgTopTypedefTs` or `typedefTs`; for a module-local typedef it finds
none in these cells and the parameter falls through to the int
typespec. A vector element (B/b03) is outside that arm by its own
measured rule; golden binds a logic_typespec there.

Not ours: u:param_dyn_elem_select (pass 713's list) has the same two
causes as PackedEnumArrayPattern (`pdes_pkg::fmt_ut_t`, an enum-array
package typedef): it reads STRICT_EQUAL in both modes on this pass's
binary. Nothing of this pass is keyed to it; the master decides at the
rebase.

## The laws

### § enumArrParamClone716 (ParamEmit.cpp makeParamTs, the pkgEnumArrayTdAgg646 `q646` site; R11U716_ENUMARRCLONE_OFF)

Golden's rule: Surelog elaborates a module parameter typed by a package
typedef with clone_tree of the declared typespec under uniquifyTypespec:
every object under it is copied, the typedef alias's actual and the
element's enum (with its base vector and enumerators) included. For an
enum-array package typedef that typespec is pass 646's packed_array
listing, so the elaborated parameter binds a deep copy of it: a named
packed_array (`p::arr_t`) whose alias references an unnamed packed_array
copy, both with their range copied and an element reference to an enum
copy. Every reference inside is named by the parameter:
`<param path>.<pkg>::<td>` on the arrays' alias and element references,
`<that>.<pkg>::<enum>` on an enum copy's base reference.

The law replaces the empty `logic_typespec` law 646 wrote at that site
(its residue EA/ea03_enum_param, which now reads STRICT_EQUAL:
tests/probe/r11u716repro/cases/A/a02_localparam_concat). One copy per
parameter: makeParamTs is asked twice for an elaborated parameter, and a
second call takes the first copy (the first draft left a parentless,
still bound second copy in every cell; `lcobjects.sh` caught it).

### § enumArrPatBin716 (ParamEmit.cpp, the elaborated parameter's drain; R11U716_ENUMARRBIN_OFF)

Golden's rule (CompileHelper::expandPatternAssignment, the packed_array
arm): an assignment pattern (`vpiAssignmentPatternOp`) over a
packed_array_typespec whose element is an ENUM, more than one bit wide,
folds to one constant: `BIN:<bits>`, `vpiBinaryConst`, decompile
`<size>'b<bits>`, typed by a reference to the DECLARED typespec, the
package listing (not the parameter's copy). The reference is named by
the instance. The bits are the LRM's value in every cell the law writes
(compared bit by bit with slang's value).

Abstentions: an overridden parameter, a replication pattern, a type key
or a member key, an index key that is not a plain decimal literal, a
generate-block parameter (see CLAUSES).

## Clauses

`CLAUSES` holds them with their cases:

- Clone, (B) enum element against logic-vector element: a21_concat
  against a33_logicvec_elem_concat (golden: the packed_array copy against
  law 111's logic copy).
- Clone, (A) a bare name through a wildcard import (a04), an interface
  parameter (a18), a module-local typedef (a05), a package parameter (a40).
- Value, (B) enum against logic-vector element: a01 against a03 (golden
  BIN typed by the listing against `UINT:4161`, Surelog's whole-array
  element size).
- Value, (B) pattern against concatenation: a06 against a21 (golden's
  concatenation is typed by an anonymous logic_typespec, the pattern by
  the listing).
- Value, (B) pattern against replication: a24 against a17 (golden keeps
  the `vpiMultiAssignmentPatternOp` operation).
- Value, (B) wider than one bit: a29 against a28 (golden keeps the
  operation of a one-bit array).
- Value, (A) keys golden lays down at another place than the LRM:
  a30 (`2'd1:`), a32 (`0+1:`), a26 (`p::K:`), a25 (`p::e_t:`). Golden's
  bits there are not the LRM's value (Surelog bugs; minimal sources in
  the cases): `'{default: p::A, 2'd1: p::B}` gives `010000` (LRM
  `000100`), `0+1:` gives `000001`, `p::K:` gives `000000`, a type key
  `'{p::e_t: p::B}` gives `000000` (LRM `010101`). IEEE 1800-2017 10.9.1.
- Value, (A) an override (a23, a20) and a generate-block localparam
  (a35, a34).

## Grid coverage (cases A, 39 cells, both modes)

- **Cells where golden differs from the base:** 38 (a07, a struct
  control, is equal before and after).
- **STRICT_EQUAL in both modes on the final binary:** 18, all under
  tests/probe/r11u716repro/cases/A with LAW files: a01, a02, a06, a10,
  a11, a12, a13, a15, a16, a19, a21, a22, a24, a29, a31, a36, a37, a38.
  They cover one, two and three instances, instances in a generate-for of
  three and a generate-if, a localparam, two parameters in one header,
  default, positional, index-keyed, ascending and descending arrays, a
  wildcard import with qualified type, a function reading the parameter,
  a one-bit enum array of two elements.
- **Residues** (tools/probe/r11u716repro/cases/A), all not equal on the
  base too: a03, a33 (logic element, law 111's ground); a04, a05, a18,
  a40 (abstentions); a14, a20, a23 (override); a17 (replication); a25,
  a26, a30, a32 (Surelog's key fold); a27 (`P[0]` of value 0: the base
  shares the definition's continuous assignment); a28 (one-bit array);
  a34, a35 (generate-block localparam: the clone fires and binds golden's
  object, the value and the definition view differ on the base causes);
  a39 (2-D: both laws fire, golden's BIN and reference agree, the copy
  inherits the 2-D listing difference of pass 646's ea07).
- **Objects neither golden nor the base has:** `lcobjects.sh` over every
  cell in both modes: idnew 0, no new unreached object, no rise of
  reached objects beyond golden (first draft: idnew up to 17 from the
  duplicated copy; fixed).
- **Parents** (`strictcmp.parent.bin --parent 3`): the base reads none of
  the cells past stage 1. On the final binary the records that differ in
  parent are the package LISTING's (pass 646's ground): golden's listing
  element reference binds an enum copy parented by that reference, ours
  the package's own enum (6 records in a01, 8 in a22, 10 in a12, 12 in
  a13 and a19); none is an object of this pass.
- **Switch-off identity:** with `R11U716_OFF=1`, 70 runs (grids A and B,
  both modes) give the base's bytes.
- **Exit status:** 0 for our binary on every cell and row in both modes.

## Distances of the targets (all/vis, default and testflags alike)

| Row | Base | Final binary |
|---|---|---|
| PackedEnumArrayPattern | 142/142 | 18/18, **STRICT_EQUAL** in both modes (927 and 837 objects); the 18 keys are golden's listing-level enum copies no walk reaches |
| pattern_index_key_struct_array | 198/158 | unchanged |
| struct_alias_array_pattern | 196/194 | unchanged |
| iface_port_elab_array_count | 136/128 | unchanged |
| func_unpacked_table_param | 198/142 | unchanged |
| pkg_param_cast_width | 282/212 | unchanged |
| default_pattern_enum_elem_rows | 357/349 | unchanged |
| param_dyn_elem_select (pass 713's) | 49/39 | 19/9, STRICT_EQUAL in both modes |

## Predicted movers (written before the gate)

- **surelog:** PackedEnumArrayPattern, default and testflags, CMP_NOTEQUAL
  to EQUAL. No regression.
- **uhdm2rtlil:** param_dyn_elem_select, default and testflags, to EQUAL
  (pass 713's target; same causes). Other open rows with a parameter typed
  by a qualified package enum-array typedef may change content toward
  golden. No regression.
- **probe:** the 18 new cases, only-fresh. No other probe case holds a
  parameter typed by a qualified package enum-array typedef.
- **svtests (not run):** no row predicted; the laws need a package
  typedef of a packed array of an enum typedef typing a module parameter.

## Gate (final binary, stages probe, surelog and uhdm2rtlil)

| Stage | regressions= line | Movers |
|---|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=18 only-committed=0` | the 18 new cases, as predicted |
| surelog | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0` | PackedEnumArrayPattern default and testflags, CMP_NOTEQUAL to CMP_EQUAL, as predicted |
| uhdm2rtlil | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0` | param_dyn_elem_select default and testflags, CMP_NOTEQUAL to CMP_EQUAL, as predicted (pass 713's row) |

The run's exit status is 1: its first step, `law_index.py --check`,
read tests/LAWS.md stale (this README was edited after the index was
written; the index differed in one switch line of § enumArrPatBin716).
Every stage read `regressions=0`; the index was regenerated after and
reads current. The svtests and downstream stages were not run (an
implementer's gate does not); no sv-tests row is predicted to move.

## Content scan against control/bd8356e18

`content moved: 22` of 54013 pairs:

- 4 conversions: PackedEnumArrayPattern (default, testflags) and
  param_dyn_elem_select (default, testflags).
- 18 new probe cases (ONLY_SWEEP).
- 1 RAW_STRICT_EQUAL pair, the probe case r11u123canon t07 (equal on the
  raw walk, as in pass 711's scan; not a move).

No open row moved. The gate ran after the checkout-path change of
heavy.sh, so no `__FILE__` row shows.
