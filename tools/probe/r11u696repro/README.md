# Pass 696 (r11u696repro): what is left of the interface rows; arrays valued by patterns

Implementer pass on base 4988b614e (Surelog / UHDM v1.96, uhdm2rtlil v0.71.4).
No independent verifier had run when this README was written.

## Table by cause (golden against the base, both modes)

Distances: `all` = object keys golden and ours do not share, `vis` = the same
with the parent left out of the key (reached objects; default / testflags).

| target | before all/vis | after all/vis | verdict after | causes the comparators read | taken |
|---|---|---|---|---|---|
| u iface_array_port_elem_member_elem_read | 26/14, 26/14 | 13/5, 13/5 | **STRICT_EQUAL both modes** | (1) top's connection-site nets in formal-port order (receiver_if after sender_if); (2) `receiver_if[i].flit[0]`: the indexed non-trailing component a ref_obj `receiver_if[i]` (golden bit_select + index ref_obj); (3) the array-element port views of `fi` lack the interface's header port `t` and the module lacks the nested `t` views; (4) the element views fold `CH` and `flit [CH-1:0]` at the connected 1 (golden: the default 2) because the interface types `flit_t` through its port `t` (402's crash skip) and because the packed-struct-array member never folded at the default | all four: § connNetSourceOrder696, § hpIdentIdxElemBitSel696, § pvArrElemIfacePortNestedView696, § pvTdThroughPortFoldsDefault696 + § pvPackedAggDimsFoldDefault696 |
| | | | | parent-only, left: the parameter Lhs objects of the views (cause P of pass 690), the parentless `1` operand of the range `[2]`, the index ref_obj's parent; the weakly-referenced `module_typespec (fi)` order | no (parents / unreached) |
| u iface_array_member_logic_elem | 58/38 | 58/38 | NOT_EQUAL | uhdm-cmp: the port view's element `logic_var` of `T din [2]` has a typespec copy of `T` with a TypedefAlias and an instance (golden: a copy with neither); strict: the definition net's copies of `iamlp::T` end at the unpacked dimension (`9:24-10:42`, golden), ours keep the typedef's own end; parents of index ref_objs; module_inst parent | no: a typedef-copy family that fails in every cell of grid L (package and local typedef, scalar and array member, residues tools/probe/r11u696repro/cases/L); it is the ground of the struct/typedef copy passes (695) |
| s GenForIfaceLocalparamNestedGen | 76/54, 74/52 | same | NOT_EQUAL | first: `ref_typespec (work@top.c.sub)`, struct- and pattern-valued parameters | no (694/689 ground, as the brief's lead) |
| u iface_port_elab_array_count | 136/128 | same | NOT_EQUAL | first: `struct_typespec (req_t)` typedef listing | no (typedef listings per view, 695's ground) |
| u iface_member_packed_elem_select | 199/159 | same | STRICT_NOTEQUAL fullname | struct-parameter ref_typespec full names | no |
| s PackedEnumArrayPattern | 142/142 | same | NOT_EQUAL | first: `packed_array_typespec (fp_pkg::fmt_unit_types_t)` | no |
| u pattern_index_key_struct_array | 222/158 | same | NOT_EQUAL | first: `struct_typespec (pair_t)` listing order | no |
| u struct_alias_array_pattern | 196/194 | same | NOT_EQUAL | first: `struct_typespec (rule_t)` listing | no |

Shared cause: none of the five laws reaches another target (their bytes are
unchanged by the final binary in both modes).

## Laws (all switched; `R11U696_OFF` gives the pristine bytes, checked on 54 cells)

- **§ hpIdentIdxElemBitSel696** (`R11U696_HPIDENTIDXBITSEL_OFF`, ExprEmit.cpp,
  the dotted element-select hier_path builder). A non-trailing component
  indexed by a bare identifier (`r[i].flit[0]`, `r[P].flit[0]`) is a
  bit_select named by the base, full name `base[idx]`, index a ref_obj named
  by the scope, in every context; the arm wrote it so only in a gen-scope
  process.
- **§ connNetSourceOrder696** (`R11U696_CONNNETORDER_OFF`, ModuleEmit.cpp).
  The connection-site nets (scalar interface actual, whole interface-array
  actual) stand in source order of the anchoring connection, not scalars first
  in formal port order.
- **§ pvArrElemIfacePortNestedView696** (`R11U696_ARRELEMNESTED_OFF`,
  ModuleEmit.cpp). An interface-array modport port's element views take the
  pass 678 law (pvIfacePortNestedView678): each lists the interface's
  interface-typed header port and the receiving module lists its nested view
  after each element view. A plain array port abstains.
- **§ pvTdThroughPortFoldsDefault696** (`R11U696_PVTDTHROUGH_OFF`,
  ModuleEmit.cpp). A port view of an interface that declares a typedef through
  its own interface port folds at the default like any other: pass 402's
  uninstIfaceTdThroughPortSkip402 skipped the fold only because slang's
  default instance of such an interface had no parent scope and crashed on
  its first port lookup; the default instance now gets the root as parent
  (the port reads unconnected).
- **§ pvPackedAggDimsFoldDefault696** (`R11U696_PVPKAGGDEFAULT_OFF`,
  TypeEmit.cpp, emitPackedStructArrayVar). In a port view that folds at the
  default, the packed dimensions of a packed-aggregate-array member are
  re-bound in the default scope, as the range builder does for a vector.

Every clause with its pair or residue is in CLAUSES.

## Grid (tools/probe/r11u696repro and tests/probe/r11u696repro, both modes)

48 cells in grids A (hier_path index), N (net order), P (port views), T (default
fold), L (row 2's cause, residue). Cells where golden differs from the base on
the laws' objects: 33; cells the final binary reads STRICT_EQUAL in both modes:
33 of 33 (every probe case under tests/probe/r11u696repro). Cells with an
object neither golden nor the base has: 0 (`idnew` empty in every cell,
lcobjects: no rise of golden's missing objects, no new key). Two and three
instances: a09, a10 (gen-for 3), n07, n08 (gen-for 3), n09, p08, p09 (gen-for
3), t12 (gen-for 3). Generate-if: a11. Records differing in parent: unchanged
in every cell that read STRICT_EQUAL on the base.

Residues: A/b03_expr_idx (expression index), A/b01, b02 (struct arrays, another
arm, unchanged), P/p10_plain_arr_port_ifport (plain array port: one view in
golden), T/t05 (a packed array of a local vector typedef in an interface,
unrelated, unchanged), L/l1-l5 (typedef copies of row 2).

## Gate

Prediction (written before the gate): uhdm2rtlil
iface_array_port_elem_member_elem_read default and testflags convert
(CMP_NOTEQUAL -> EQUAL); no regression; the new probe cases appear as new rows;
open interface rows with interface-array ports, identifier-indexed paths or
interface-port typedefs may move bytes (content scan).

Gate (final binary, stages probe surelog uhdm2rtlil, exit 0):

    probe       regressions=0 conversions=0 changes=0 only-fresh=44 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    CONVERSION iface_array_port_elem_member_elem_read default CMP_NOTEQUAL -> CMP_EQUAL
    CONVERSION iface_array_port_elem_member_elem_read testflags CMP_NOTEQUAL -> CMP_EQUAL

The movers are the predicted ones; the 44 fresh probe rows are this pass's
cases. sv-tests and downstream were not run (implementer); predicted there:
sv-tests generated/tnoc moves its bytes (the hier_path index law, as Surelog's
Tnoc does), no verdict.

Content scan against the base's control sweep: 50 pairs not STRICT_EQUAL.
46 are the known `__FILE__`/column noise (ibex and prim rows, the UVM rows,
ApbSlave): the pristine binary rerun on each row's command line reads
STRICT_EQUAL (`--canon-fullname 2`) against the gate's database. The probe
row r11u123canon arms/t07 (RAW_STRICT_EQUAL) is byte-identical to pristine.
The conversion row (2 pairs). Tnoc, default and testflags, is the one open row
moved: two keys added (`bit_select receiver_if` and its index `ref_obj i` of
`receiver_if[i].flit[0]`), one removed (`ref_obj receiver_if[i]`), both added
keys present in golden; key distance 1098252 -> 1098249 (default),
1098223 -> 1098220 (testflags); golden's missing objects 758191 -> 758189.
