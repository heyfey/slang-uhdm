# r11u638: the fold of a vector typedef's packed-array element and its port dims (thirteen fold-boundary targets)

Base `0392a493e` (branch `dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`). Implementer, slot F.
No independent verifier has run yet (the campaign's verifier follows).

Direction everywhere: `<` / LHS golden = Surelog v1.95, `>` / RHS ours.

## 1. Census of the thirteen targets by cause (both modes, pristine binary on each row's own command line)

Every target's v1.95 golden was compared with its v1.96 golden (the bump sweep): no target's golden
changes in v1.96 (dump diffs are checkout paths only), so nothing below is a v1.96-moved behaviour.

| test | what is folded / kept, where, which view | cause | after this pass |
|---|---|---|---|
| packed_typedef_elem_leaf_width (u) | `Idx [DW-1:0][SR-1:0] ptr`, `Idx` a $unit `logic [IW-1:0]`: (1) the definition port's per-use clone of `Idx` keeps `IW-1` in ours, golden folds it (INT:3 at `IW`); (2) the ELABORATED port's typespec keeps `DW-1`/`SR-1` in ours, golden folds (INT:1 at `DW` / `SR`); (3) the elaborated net of the 2-dim port: golden binds the shared `Idx`, ours minted an anonymous typespec and a second clone | **C + P + M** (taken) | **converted, both modes** |
| struct_member_typeparam_array (u) | a `localparam type` struct member `entry_t [N-1:0] arr` (golden keeps `N-1`, ours folds) and the port `entry_t [N-1:0] arr_i` of a struct type parameter (golden folds INT:3 at `N`), member ref_typespec full names | not taken (struct/type-parameter element path; grid b19 is equal, the difference needs the `localparam type`) | unchanged |
| packed_array_enum_alias_width, packed_array_enum_alias_elem_read (u) | a package enum-alias element `lc_pkg::lc_tx_t [N:0]`: golden's elaborated signal is a packed_array_var (v1.94 move), ours a logic_net; golden's fold INT at the left operand, ours UINT over the whole bound | not taken (package-typedef element, residue cell A/a4) | unchanged |
| struct_member_elem_writes_update_range (u) | a struct member `pkg::racl_role_t [N-1:0]` (a typedef of another package): one copy folded at `N`, one kept, and the member's name qualification | not taken (struct member of a package typedef element) | unchanged |
| bits_pkg_typedef_alias (u) | `$bits(pk::alias_t)-1` (an alias of a package typedef): golden keeps the operation over an unresolved `$bits`, ours folds 48; also `pk::pk::` member names and ref_obj spans | not taken (three causes) | unchanged |
| DivisionOfSize (u) | a package parameter `3'({3'({3'h1})})`: golden folds the nested size casts to UINT:1 (size 3, declared typespec), ours keeps them; `$bits(PartInvDefault)`: golden substitutes the parameter's constant as the argument | not taken (two causes) | unchanged |
| OverriddenTableSelect (s), param_genscope_localparam_elem_override (u) | a multi-dim packed parameter whose value is a concatenation of concatenations: golden keeps the (reordered) concatenation operation in the override / param_assign, ours folds it to one constant | not taken (concatenation cause, long tails) | unchanged |
| genvar_param_slice_by_struct_array_member (u) | thousands of lines: package struct-array parameter member selects and casts | not taken | unchanged |
| ibex_dummy_instr, ibex_if_stage, prim_lfsr_perm (u) | large; their first differences are not this pass's laws | not taken | unchanged (bytes identical to the pristine binary's) |

Taken: C, P and M together (1 test, both modes).  The other twelve targets' databases are byte
identical to the pristine binary's.

## 2. The laws

`R11U638_OFF` drops the pass.  With the switch set the bytes are the pristine binary's on every grid
cell (130 runs, default and `--elabuhdm`, 0 differ).

### § unitElemCloneRangeFolds638 (R11U638_ELEMCLONEFOLD_OFF) — cause C

Sites: `src/TypeEmit.cpp` (the per-use named clone of a $unit element typedef in the
typedef-element packed-array arm of makeTypespec) and `src/ModuleEmit.cpp` (the definition net
drain's element clone).  Surelog compiles the clone from the typedef's own declaration
(compileTypespec, the typedef arm, Reduce::Yes), so its range is the $unit typedef's own form in
every copy: `logic [W-1:0]` folds to INT:3 at `W`'s span.  Ours built the clone under the write
phase's `tfContext` (the definition port's recompile, the definition net drain) or under
`defPortDim` (a non-top definition's ports) and kept `W-1`.  The law builds the clone with both
flags cleared; a bound the $unit typedef itself keeps (`q::W-1`) stays an operation because the
factory decides it, and a MODULE typedef's clone is not touched (golden keeps it unfolded there).

### § tdElemPortDimFolds638 (R11U638_TDPORTDIMFOLD_OFF) — cause P

Site: `src/TypeEmit.cpp`, the bound writer `mk9` of the same arm.  A port's typespec built outside
the write-phase recompile and outside a definition view (the object the elaborated port keeps: a top
definition's own, the child instance's elaborated port, the deferred elaborated mint of an
overridden instance) carries a binary array bound FOLDED, reduceExpr's encoding
(`boundReduceEnc33`: INT ct 7 for `-`,`*`,`/`, UINT ct 9 for `+`, 64 bits) at the left operand's
span (`dimFoldSpan79`) with the instance's value.  Ours wrote the operation in every context (the
arm's old comment measured a body variable, which keeps it: e03).  Abstains on a bare parameter
bound and on a system call (b08, b16: golden's shapes differ, the bound is not binary).

### § unitVecArrayElabNetAnyDims638 (R11U638_ELABNETMULTIDIM_OFF) — cause M

Site: `src/ModuleEmit.cpp`, the elaborated net of a packed array over a file-level vector typedef
(arrays03's collapse to the shared element typedef).  The collapse now reads the INNERMOST element
under every packed dim: golden's elaborated net of `T [1:0][1:0] x` binds the shared design `T` as
`T [1:0] x`'s does; ours stopped at the first dim and minted an anonymous typespec plus a named
clone for the net.  The shared `T` then takes the net as its vpiParent, exactly as in the 1-dim form
(pre-existing, read only with `--parent`; parent=4 in a1 and a2 alike).

Clauses and their pairs: `CLAUSES` in this directory.

## 3. Grid

Cases `tests/probe/r11u638repro/cases/{A,B,C,D,E}` (41, every one STRICT_EQUAL on the final binary
through `scripts/check_probe.py`), residues `tools/probe/r11u638repro/cases` (11).  Axes varied: the
element typedef's home ($unit, module, package, type parameter), its bound form (`W-1`, `W`,
`$clog2(W)+..`, `$bits(byte)-1`, `q::W-1`, literal), its kind (logic vector, bit vector, struct, enum,
2-dim vector), the array bound form (`N-1`, `N+1`, `2*N-1`, `N/2-1`, bare `N`, `$clog2(N)`,
`q::N-1`, imported `N-1`, reversed `[0:N-1]`, localparam `N`), the dims (1, 2), the declaration
(ANSI input/output port, non-ANSI port, body variable, wire, function argument, interface port),
the place (top, child once, child twice, overridden child, child in a for-generate, top plus child).

Default mode: 65 cells, 48 not equal on the base; 37 converted, 0 regressions; 5 of the 48 are
other causes (a4 package element, c10 bit vector, d01 / d08 / e06), so the laws' coverage is 37 of
43 cells where golden shows the behaviour; nearer, not equal: c06, d05 (the clone's vpiInstance),
e11 (interface extra net typespec); unreproduced abstentions: b08, b16.  The `--elabuhdm` mode reads
the same (37 converted, 0 regressions).  idnew (objects neither golden nor the base has): only the
folded constants replacing an operation (`constant '' 2:16 ^range ''`, a key golden holds) and the
shared `T` with the net as parent (the 1-dim form's own, above).

## 4. Residues

- C/c06_sub, D/d05_port2_sub, D/d01_var2: golden's definition-port / variable clone of the $unit
  typedef carries vpiInstance (the design), ours none.
- E/e11_iface_port: an interface port lists one typespec in golden, two in ours, and an extra clone.
- B/b08_bare, B/b16_clog2: bare-parameter and system-call array bounds (abstentions).
- A/a4 (a package-typedef element port is a packed_array_var in golden: the enum-alias targets'
  cause), C/c10 (bit vector typedef element), D/d07, D/d08 (wire), E/e06 (a module typedef non-ANSI
  2-dim port): not this pass's causes.

## 5. Movers and gate

Pre-gate scan: every surelog and uhdm2rtlil row of the control (5209 row-modes, fenced) run with
the pristine and the final binary on the row's own command line.  One test's databases change:
packed_typedef_elem_leaf_width, both modes.  Every other row is byte identical (843 rows that slang
rejects give no database with either binary; two rows whose quoted arguments the scan mangled,
LowMemPkg/default and DecValue/testflags, were rerun by hand: identical).

Predicted movers: `uhdm2rtlil packed_typedef_elem_leaf_width` default and testflags, CMP_NOTEQUAL to
EQUAL (strict equal, 439 and 349 objects).  No other row moves; no regression.

Gate: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary; its numbers are in the
final report of the pass.
