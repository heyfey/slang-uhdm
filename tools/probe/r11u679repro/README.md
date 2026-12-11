# Pass 679 (r11u679repro): gate terminals bound late, module typedefs that own their typespec

Implementer pass. No independent verifier has run on this pass yet (the
campaign's verifier follows). Base bc693d8d9 (Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `-` / golden = Surelog;
RHS / `+` = ours.

## Table by cause

Every target was read in both modes on the base (control sweep of
bc693d8d9): golden against ours with `uhdm-strictcmp`, with the parent
field (`--parent 3`) and with `uhdm-cmp`. The two modes have the same cause
in every row.

| Test | What differs | Cause | Golden pairs? | Taken |
|---|---|---|---|---|
| lrm_tristate_gates (u) | binding identity: the right operand inside a gate terminal (`en_b & ~en_a`) binds the instance's `logic_net` in ours, the definition's in golden | Surelog compiles a gate terminal that is not a bare identifier with no parent expression; only the leftmost leaf chain resolves in the instance, every other reference goes to the definition's late binding | yes, GT | **yes**, § gateTermLateBindDef679 |
| typaram_pav_dims (u) | the definition signal's typespec: golden binds the module typedef over a type parameter itself, ours an unparented per-use alias clone (wrapper Elem in the `pair_t [1:0] e` form) | compileDatastructureTypespec returns a typedef that owns its typespec as is; only one without a typespec is cloned with a Typedef_alias | yes, TD | **yes**, § modTdOwnTsNoClone679 |
| typaram_typedef_2d (u) | the same in the definition view; in the elaborated view the variable of a two-dim typedef over a named type (`pair_t [1:0][1:0] entry_t`) bound a bare named shell (no range, no Elem) | the elaborated variable's shared-typedef arm read only one packed dim | yes, TD | **yes**, § modTdOwnTsNoClone679, § elabVarMultiDimTdShared679 |
| struct_member_typeparam_array (u) | CMP: the range `N-1` of a struct member inside a `localparam type` struct (golden keeps the operation with `work@dut.bundle_t.arr.N`); strict: the member ref_typespec full names (`work@dut.bundle_t.hdr` golden, `hdr` ours) | a type-parameter struct's members, not decoded | no | no |
| typeparam_relay_member_range (u) | the operands of `2 - 1` inside a hier_path part select (`r_i.b.id[2-1:0]`) carry no parent in ours | not decoded | no | no |
| instance_array_port_slice (u) | golden lists an implicit definition `logic_net NUMWAYS` and keeps `NUMWAYS` as a ref_obj in the instance array's port actuals, ours folds it to the constant 4 | a parameter name read in a port expression of an instance array, not decoded | no | no |
| MultiDimParamFuncCall (s) | the bit_typespec of a function's return (16:44 golden, 28:14 ours) and the func_call's typespec reference | a function call folded in a multi-dim parameter, not decoded | no | no |
| FuncStruct (s) | a package function's constant `32'h11111111` carries a cloned bare `sha_word_t` with an alias to `hmac_pkg::sha_word_t` parented at the module; several parents | package typedef clones per import, as pass 675 named it | no | no |
| ClassScopedClassTypedef, ClassScopedTypedefMember (s) | class-scoped typedef names in three forms and the default int's parent | pass 672's grid ca, not decoded further | no | no |

## Laws

### § gateTermLateBindDef679 (R11U679_GATETERMDEF_OFF)

Site: `src/ModuleEmit.cpp`, `emitGates`, per terminal, after the
bit-select span block. Surelog: NetlistElaboration.cpp:1413 compiles a
terminal that is not a bare identifier with `pexpr = nullptr` and the
instance; CompileExpression.cpp:3988 binds a reference compiled with no
parent expression in the instance's netlist, every other one goes to the
definition's late binding (UhdmWriter::lateBinding); the binary arm
(:2821) compiles its left operand with the caller's parent expression.
Rule (default view only): in a terminal of an elaborated gate or switch
that is not a bare reference, the references reached from the terminal's
root through left operands of binary operations, conditions of ternaries,
the index of a select on a plain name, and (starting a new chain) the
operand of any cast stay bound to the instance; every other reference whose
target is a net or variable of the instance is rebound to the
corresponding object of the definition view (the existing `defView139`
map). Under `--elabuhdm` golden binds every leaf to the instance (every GT
cell is equal on the base in that mode).

### § modTdOwnTsNoClone679 (R11U679_MODTDOWNTS_OFF)

Site: `src/ModuleEmit.cpp`, `materializeDefNetTs` (the bare-name arm before
the typedef-clone arm, and the element arm of the vector-typedef array
wrapper). Surelog: compileDatastructureTypespec (CompileType.cpp:912-955):
a TypeDef that owns a typespec is returned as is; a TypeDef without one
falls to the SimpleType arm that clone_trees it and hangs a Typedef_alias.
A module (or interface) typedef written over a named element type (a type
parameter or another typedef: the named logic_typespec with an Elem, law
510's form) owns its typespec. Rule: a definition signal written with the
bare name of such a typedef binds the typedef's object; the wrapper of
`pair_t [1:0] e` takes it as its Elem. A keyword-vector typedef (no Elem,
d02) and a `$unit` typedef (d27) keep the clone.

### § elabVarMultiDimTdShared679 (R11U679_ELABMULTIDIM_OFF)

Site: `src/ModuleEmit.cpp`, the elaborated-signal arm that binds a typedef
over a named element directly (`typedefTs` of a TypeAlias whose target is a
packed array of a TypeAlias). Rule: the same arm for two or more packed
dims whose leaf element is a named type (`typedef pair_t [1:0][1:0]
entry_t`). Before, the clone arm minted a bare named shell for it. Not for
a package typedef (golden binds an unlocated `p::e_t`, d23 against d25).

## Grid (both modes, base = bc693d8d9, new = the final binary)

GT (gate terminals; D = definition net, I = instance net, golden):
g01 `en` I; g02 `b & en` b I, en D; g03 `~en` D; g04 `(b&c)&en` b I, c D,
en D; g05 `b&(c&en)` b I, c D, en D; g06 `c?b:en` c I, b D, en D;
g07 `|{b,en}` D, D; g08 `1'(b&en)` b I, en D; g09 `$unsigned(b&en)` D, D;
g10 data terminal `b&a` b I, a D; g11 notif0; g12 `~b&en` D, D; g13
`v[i&j]` i I, j D; g14 two instances; g17 `en&1'b1` en I; g18 `en&en` I, D;
g19 body wire; g20 non-ANSI; g21 tranif1; g22 nmos; g23 `en & 1'(b)` b I;
g24 `~(b&en)` D, D; g25 body variables (golden binds the definition's
logic_net); g27 `(c?b:en)&a` c I, rest D; g29 parameterized instance.

| Cell | default base | default new | -elabuhdm base | -elabuhdm new |
|---|---|---|---|---|
| g01, g17, g23 | EQUAL | EQUAL | EQUAL | EQUAL |
| g02-g08, g10-g14, g18-g22, g24, g25, g27, g29 | STRICT_NOTEQUAL (count, depth, actual) | EQUAL | EQUAL | EQUAL |
| g09 | STRICT_NOTEQUAL endcol | STRICT_NOTEQUAL endcol (binding now equal) | endcol | endcol |
| g15 (gen-for, 3 iterations) | CMP_FAIL | CMP_FAIL, bytes unchanged | CMP_FAIL | CMP_FAIL |
| g16 (gen-if) | CMP_FAIL | CMP_FAIL, bytes unchanged | EQUAL | EQUAL |
| g28, g30 | CMP_FAIL | CMP_FAIL (bytes change, no new key) | CMP_FAIL | CMP_FAIL, unchanged |

Coverage: 24 default-mode cells outside a generate block have a terminal
reference golden late-binds; 21 read EQUAL, g09 has the binding equal and
keeps a system call's end column, g28 and g30 change bytes and stay
CMP_FAIL for their other causes. The two generate cells (g15 gen-for with
three iterations, g16 gen-if) are byte-identical in both modes.

TD (module typedefs over named types):

| Cell | Shape | default base | default new | -elabuhdm base / new |
|---|---|---|---|---|
| d01 | `typedef word_t [1:0] pair_t; pair_t e;` (type parameter) | fullname | EQUAL | fullname / EQUAL |
| d02 | `typedef logic [7:0][1:0] pair_t;` (keyword) | EQUAL | EQUAL | EQUAL / EQUAL |
| d06, d11, d12, d13 | chain, used, two declarators, `pair_t [1:0] e` | fullname | EQUAL | fullname / EQUAL |
| d07, d17 | two- and three-dim typedef over a typedef | fullname | EQUAL | fullname / EQUAL |
| d08, d19 | override, two instances | fullname | EQUAL | fullname / EQUAL |
| d27 | the chain in `$unit` | EQUAL | EQUAL | EQUAL / EQUAL |
| d03, d05, d10 | net, initializer, interface | CMP_FAIL | CMP_FAIL (closer) | same |
| d04, d14, d20 | unpacked dims, alias without dims, keyword in gen-for | CMP_FAIL | CMP_FAIL, unchanged | same |
| d09, d15, d18 | gen-if, gen-for (3 iterations) | STRICT_NOTEQUAL line | unchanged | same |
| d16, d22, d25 | keyword-typedef chains (module) | CMP_FAIL (unreached tail only) | reached objects equal (key distance 0 in d25) | same |
| d21 | package chain, one dim | STRICT_NOTEQUAL file | unchanged | same |
| d23 | package chain, two dims | CMP_FAIL | unchanged (law abstains) | same |
| d26 | `$unit` chain, two dims | CMP_FAIL | CMP_FAIL (key distance 35 to 33) | same |

## Predicted movers (written before the gate)

- uhdm2rtlil lrm_tristate_gates, typaram_typedef_2d, typaram_pav_dims,
  default and testflags: STRICT_NOTEQUAL to EQUAL (measured on the rows'
  own command lines).
- uhdm2rtlil typedef_chain_dims, both modes: content moves, stays open
  (key distance 41 to 39; § modTdOwnTsNoClone679 fires once).
- Surelog corpus: no row (traced over every row whose sources hold a gate
  or a typedef over a named type with dims: no firing).
- Probe: only this pass's cases.

## Residues

Gate terminals: g15 (gen-for: genvar fold), g16 (gen-if: golden leaves the
outer names unbound), g09 (system call end column), g28 (parameter fold),
g30 (and-gate expression input). Typedefs: d03/d10 (a definition net's
type), d04 (unpacked dims: another path), d05 (initializer), d14 (alias
without dims), d09/d15/d18 (generate block: per-use clone at the use's
span), d20 (keyword typedef in gen-for), d21/d23 (package chains), d26
(`$unit` two-dim chain, other differences).

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

- probe: `regressions=0 conversions=14 changes=1 only-fresh=35` (the 35
  fresh rows are this pass's cases, all EQUAL). The 14 conversions and the
  one change are earlier passes' cases of the same two shapes, all toward
  golden, NOT predicted by name (the prediction said "only this pass's
  cases"): r11u402repro GP gt02_or_concat, r11u574repro gt gt11/gt12/gt13
  (gate terminals); r11u510repro B b7, r11u525repro T t01/t02/t04/t05/t06/
  t08, v11u510repro v37, v11u525repro E e10/e18 (typedefs over a type
  parameter); v11u418repro VN vn02 STRICT_NOTEQUAL endcol(2) to endcol(1).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=6 changes=0`: lrm_tristate_gates,
  typaram_pav_dims, typaram_typedef_2d, both modes (as predicted).

## Content scan (against the control sweep of bc693d8d9)

105 pairs moved in content. Besides the conversions above and this pass's
35 fresh cases:

| Row | Verdict | Reading |
|---|---|---|
| uhdm2rtlil typedef_chain_dims, both modes | open, NOT_EQUAL | a law mover (§ modTdOwnTsNoClone679 fires once): key distance to golden 41 to 39, no new key; predicted |
| probe v11u510repro v40, v42 | open, NOT_EQUAL | toward golden: key distance 6 to 4, dump lines against golden 32 to 21 and 36 to 25 |
| probe r11u123canon t07_nested_struct_dag16; surelog Tnoc, both modes | RAW_STRICT_EQUAL | no content change (raw walk equal) |
| uhdm2rtlil ibex_* (17 rows), prim_lfsr_perm, both modes; surelog ApbSlave, SimpleUVM, MiniAmiq, SeqDriver, Scoreboard | scan noise | the pristine binary rerun on each row's own command line from this worktree reads STRICT_EQUAL to the gate's database: the checkout path, not the law |

## Slips (implementer)

- A scratch bisect script held an `rm -f` of its own temporary outputs
  (scratch only); rewritten to truncate instead.
- One removal of a slang-rejected grid cell (g26) was chained after other
  commands in one call (a literal absolute path under this pass's
  directory).
- An unpacked-dimension end move was first written into
  § modTdOwnTsNoClone679 and never fired (d04 takes another path); removed
  before the gate.
