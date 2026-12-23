# Pass 613 (r11u613repro): the interface_array Surelog v1.95 keeps for a declared interface array

Implementer pass. Golden is Surelog v1.95's database; LHS / `A:` / `-` is
golden, RHS / `B:` / `+` is ours. No independent verifier has run yet (the
verifier of pass 613 follows).

## Census (the pin move to Surelog/UHDM v1.95)

Measured on the base binary (ffd2cebfa) against the v1.95 goldens; "IA" means
golden's elaborated tree (`uhdmtopModules`) holds more `vpiInterfaceArray`
entries than ours.

| set | rows | IA cause | other cause |
|---|---|---|---|
| census rank 1 + rank 11 tests (Surelog 5, uhdm2rtlil 24) | 29 tests, 58 rows | 27 tests | BlockPackageImport (`import_typespec` / `function` under a block), foreach_typeparam_packed_array_elems (a packed type-parameter variable: `packed_array_var` vs `logic_net`) |
| probe cases the move opened (`REGRESSION ...repro/` in results/moved_by_surelog-v1.95.txt, all 783 judged, not a sample) | 783 | 502 | 281 (other v1.95 changes; byte-identical under this pass) |

The IA cause is one Surelog commit, 6b91ecf3f5 "Elaborated tree: keep the
interface_array of `intf a[N]();`" (#4379). Everything below is that cause.

## The law

### § declIfaceArrayElab613 (switch R11U613_DECLIFACEARR_OFF; R11U613_OFF drops the pass)

Surelog source, read (v1.95):

- `DesignElaboration.cpp:2100-2129` (elaborateInstance_): for an arrayed
  `paInterface_instantiation` it builds an `interface_array` named by the
  instance, `VpiSize` = the element count, ranges from
  `compileRanges(..., Reduce::Yes, ...)` parented at the array, located at
  the instance identifier, and an `Elem_typespec` ref_typespec (parent the
  array) to a fresh `interface_typespec` named and located by the type
  identifier; it records the array with its element ModuleInstances.
- `UhdmWriter.cpp:4926-4972` (writeInstance): parents the array at the
  module_inst / gen_scope / interface_inst being written, appends it to that
  parent's `Interface_arrays()` after the netlist's own (port-view) arrays,
  and lists as `Instances()` the netlist instance-map entry of each element:
  the col-0 `interface_inst` `elab_interface_` minted for it
  (`NetlistElaboration.cpp:2002`, called for every interface instance at
  :830), not the element's own interface_inst under `vpiInterface`. That
  duplicate existed before v1.95 (our `makeIfaceRefDup`, minted only when a
  port binds it, unreachable otherwise); v1.95 makes it reachable for every
  element.
- `UhdmWriter.cpp:4609-4617`: a duplicate without `Param_assigns` is handed
  `writeElabParameters`, which lists the home view's parameter objects on it
  (an interface whose parameters are all type parameters).
- UHDM `ExprEval::reduceExpr` (templates/ExprEval.cpp): `+` folds to UINT
  unless an operand is a signed/decimal constant, size the larger operand's
  (:4654-4720); `-`, `*`, `/` fold to INT size 64 (:4889, :4925, :5249).

What the law writes (ModuleEmit.cpp, `makeDeclIfaceArray613`,
`declArrSizeFold613`, the two element loops and `makeIfaceRefDup`):

1. Each element of a one-dimensional declared interface array under a
   module_inst (the module element loop) or under an instantiated generate
   block (the § genScopeIfaceArrayElems311 loop) mints its col-0 duplicate
   (reusing the one a port binding already minted, `ifaceTailDup`; a fresh
   one is kept in `ifaceArrDup613()` so the binding consumers stay as they
   were), named by the element.
2. The `interface_array`: name, full name `<scope>.<name>`, parent the scope,
   size, location at the identifier, one range parented at the array, the
   elem ref_typespec (full name = the array's) to an interface_typespec
   located at the type identifier; appended after the scope's port-view
   arrays.
3. The range. Size form `[E]`: `0 : E-1`, located at `E` without brackets,
   the `1` left unparented; `E` reduces: a literal or a parameter through
   `fillSizeDimRange` as for port arrays; an operation to one constant
   (`declArrSizeFold613`) with ExprEval's encoding (`+` UINT/INT by its
   operands, `-` `*` `/` INT 64, `$clog2` / `$bits` UINT 64, a parameter its
   param_assign constant, an overridden one its override chain's terminal, a
   genvar of the enclosing loop an unsized UINT), located at the leftmost
   primary (the whole expression's parentheses stripped, an operand's kept;
   `$bits` at its system name); a parenthesised plain `int` parameter keeps
   its unlocated type link. Range form `[l:r]`: each bound reduced, a literal
   UINT, an operation INT, a parameter its param_assign value (plain `int`:
   UINT 32 and the unlocated int type link), an overridden one its override
   chain's terminal (no type link); located at the bound's first token.
4. A duplicate with no param_assigns lists the home view's parameters.

The clauses with their pairs are in `CLAUSES` (the gate reads it).

### Abstentions (residue cases under tools/probe/r11u613repro/cases)

| case | golden | ours | why |
|---|---|---|---|
| P/p05_in_iface, P/p09_in_iface_top | interface_array under interface_inst `x` | no element of the array is emitted under an interface at all | the elements are the older gap (an interface's own interface children); the array waits for them |
| S/s07_2d | one interface_array, two ranges, four elements `u[i][j]` | no element emitted for a 2-D interface array | older gap (the module element loop is one-dimensional) |
| S/s24_size_unit_param | `[UN]` with a `$unit` parameter: UINT 32 + type link | the reference | the parameter is not in the instance scope |
| S/s22_size_bits | (array right) the DEFINITION view's module_array range reduces `$bits(...)` | `sys_func_call` | definition view, another cause (pair member of the `$bits` clause) |
| M/m03_ifacearr_only | (array right) module_array port / HighConn of an interface with an output port | older difference | another cause (pair member) |
| P/p17_escaped_name | (array right) hier_path names of an escaped array name | `\arr$x [0]` | older escaped-name cause (v11u311 VT) |
| U/u05_modport_elem, U/u07_generic_port | (array right) `u[1].mp` actual, generic port view | older differences | other causes |

## Grid

69 cells (tests/probe/r11u613repro/cases 60, residues 9; `grid.py <cases dir> <work dir> base=<bin> new=<bin>` runs Surelog v1.95 on
each cell, then each binary, uhdm-cmp and uhdm-strictcmp): S sizes and range
forms (1, 2, 4, a parameter, a localparam, an overridden parameter, `[1:0]`,
`[0:1]`, `[3:2]`, `[N-1:0]`, `[N:0]`, `[N-1:N-2]`, `[N*2]`, `[1+1]`,
`[2*1]`, `[1+N]`, `[(2)]`, `[(N)]`, `[(N)+0]`, `[$clog2(4)]`,
`[$bits(...)]`, a `$unit` parameter, 2-D), I interface shapes (no ports, no
modport, two modports, empty, value parameter, overridden per array, type
parameter, type + value), P placements (below the top, the module twice, an
`if` block, an unnamed block, a disabled block, a `for` loop, a genvar size,
inside an interface, two arrays, a comma list, a single instance beside,
an escaped name), U uses (unused, an element to a port, through a modport,
the whole array to an array port, a slice, a positional connection, an
instance array taking slices, internal writes, a generic port, an array port
beside a declared array), M (a module array beside, a module array alone).

Coverage: golden differs from the base in 66 cells (m02, p15, s00 are equal
on both binaries: the boundary halves); the law reproduces golden's
interface_array, byte for byte in the dump, in 62 of them: 57 are EQUAL, 5
(m03, s22, p17, u05, u07) keep another cause after it. The 4 others are the
abstentions (p05, p09, s07, s24). Cells moved away from golden: 0. With R11U613_DECLIFACEARR_OFF or
R11U613_OFF the database is byte-identical to the pristine binary's on all 69
cells and on the 24 uhdm2rtlil target rows.

### Invariants of the template and the cell that flips each

| invariant of the template (`ifc u[2] (.clk(clk)); assign o = u[0].d;` in `top`) | flipped by |
|---|---|
| the interface has one input port | I/i01, I/i06 (none) |
| it has one modport | I/i02 (none), I/i05 (two) |
| it has no parameter | I/i03, I/i04, I/i07, I/i08, I/i10 |
| the connection is named | U/u10 (positional), I/i01 (empty) |
| the array is read | U/u01 (unused), U/u06 (written) |
| one array in the scope, its name `u` | P/p06, P/p12, P/p13, P/p17 (escaped) |
| the scope is the top module | P/p01, P/p02, P/p03, P/p04, P/p08, P/p14 |
| no port binds an element | U/u02, U/u03, U/u04, U/u05, U/u07, U/u08, U/u09, U/u11 |
| no module array beside | M/m01 |
| the dimension is a literal size | S/* |

## Movers

Predicted (written before the gate):

- probe: the 502 IA cases of the census: 464 return to EQUAL (CONVERSION);
  35 that were STRICT_NOTEQUAL on v1.94 return to STRICT_NOTEQUAL with
  their old strict head (CHANGE: binding `actual`, fullnames of a hier_path
  through an array element in a continuous assignment, endcol, file of an
  int typespec, escaped names: none of them this cause); 3 stay NOT_EQUAL
  (r11u303repro MA/m02_iface, MA/m14_ips_iface: a range bound that selects
  a parameter, `[X[1]:0]`; v11u531repro vm/vm09_unit_param: a `$unit`
  parameter). The 281 other moved cases are byte-identical. The 60 new
  r11u613repro cases are EQUAL.
- surelog: CONVERSION IfaceArrayPortParamSize, InstArraySizeExpr,
  InterfArrayBind, SVSwitch (both modes); bytes move, verdict stays:
  Rggen, Tnoc, InterfacePortMethodCall; BlockPackageImport unchanged.
- uhdm2rtlil: CONVERSION (both modes) genvar_iface_struct, iface_array_count,
  iface_array_elem_cfg_param, iface_array_elem_member_elem_write,
  iface_array_elem_member_select, iface_array_elem_struct_member_elem_field,
  iface_array_internal_assign, iface_array_modport_drive, iface_array_port,
  iface_array_port_param_size, iface_array_port_position,
  iface_array_slice_actual, iface_array_struct, iface_array_struct_field,
  iface_array_struct_whole, interface_array, interface_array_fanout,
  iface_inst_genscope_port_binding, iface_own_port_child_in_genscope;
  CHANGE to STRICT_NOTEQUAL `actual` (both modes): iface_array_actual_in_genscope,
  iface_array_of_one_port_passthrough, iface_array_port_elem_count_deep,
  iface_modport_omits_iface_port (a whole-array connection's HighConn binds
  element 0's duplicate: the reference pass 610 owns); foreach_typeparam_packed_array_elems
  unchanged.
- svtests (not run by the implementer): interface instance arrays in
  sv-tests rows (chapter-25 interface arrays) move toward equal; the
  verifier's gate attributes them.

Observed (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, once, on the
final binary):

- probe: `regressions=0 conversions=464 changes=35 only-fresh=61
  only-committed=0`: the 464 and the 35 predicted; only-fresh are the 61 new
  r11u613repro cases, all EQUAL.
- surelog: `regressions=0 conversions=8 changes=0`: the four predicted
  tests, both modes.
- uhdm2rtlil: `regressions=0 conversions=38 changes=8`: the 19 predicted
  tests and the 4 predicted CHANGEs (`actual`), both modes.
- The sweep exited 1 for one reason only: its first step, `law_index.py
  --check`, read tests/LAWS.md stale (the new pass directories were made
  visible to git with `git add -N` after the index was last regenerated).
  tests/LAWS.md is not part of this patch; the landing regenerates it.
  No stage failed.
