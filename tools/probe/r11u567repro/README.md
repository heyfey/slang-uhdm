# r11u567repro: the block of a shared assertion's action takes the last instance's path (implementer pass 567)

Base 89c5f67af (66ac91ee9 plus the verified passes 562 and 564). Matrix
slang v12.2, Surelog / UHDM v1.92, uhdm2rtlil v0.71. Direction in every
diff: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours. No independent
verifier has run on this pass yet.

## The question

Census head 1 of the open rows: strict comparison, first differing field
`fullname` (uhdm-cmp equal), 37 rows of 19 tests. A shared first differing
field is not a shared rule. The first strict difference of every target
test (default mode; testflags reads the same) was read with
`uhdm-strictcmp --dump-a/--dump-b` and the ancestor chain of the first
differing record; the tests fall into the clusters below. One cluster is
decoded, proven and landed here (AB); the others are named with their first
differing object and the Surelog source that decides them.

## Cluster AB (landed): the action block of a concurrent assertion (4 rows)

ibex_ex_block and ibex_prefetch_buffer, both modes. The first difference
(ibex_prefetch_buffer, definition view of ibex_fetch_fifo, and the same
object again under the elaborated instance):

    - begin  work@ibex_prefetch_buffer.fifo_i.IbexFetchFifoPushFull   (prim_assert_standard_macros.svh 79:10)
    + begin  work@ibex_fetch_fifo.IbexFetchFifoPushFull

The `begin` is the else action of `` `ASSERT ``'s `assert property (...)
else begin `ASSERT_ERROR(name) end`. The assertion object is shared by the
definition and every instance (§ propAssertLastInstPath188: Surelog
compiles it once, UhdmWriter.cpp:4170-4174 lists the def's vector in each
elaborated instance and re-parents every assertion there, so the last
instance elaborated names and parents it). Pass 188 renames the full names
the assertion owns (ref_obj, hier_path, ref_typespec, property and
sequence declarations, the assertion itself) from the definition's prefix
to the instance path; the block of the action was left with the
definition's name.

Surelog: CompileStmt.cpp:291-336 (paSeq_block) makes a `begin`, or a
`named_begin` carrying only its label, and CompileStmt.cpp:382-431
(paPar_block) a `fork_stmt` / `named_fork` the same way: no full name is
stored. UHDM's generated getter (UHDM scripts/classes.py:72-79) synthesises
an empty full name from the parent chain (BaseClass.cpp:100
ComputeFullName) when it is first read, which is after the assertion was
re-parented at the last instance: the block reads the assertion's
instance-path name (`work@top.u_c.p_x`, `work@top.u_c` for an unlabelled
assertion), a labelled one `work@top.u_c.p_x.act`.

## Law

| law | switch | Surelog v1.92 source | rule | abstains |
|---|---|---|---|---|
| § assertActionScopeLastInst567 | R11U567_ASSERTACTIONSCOPE_OFF (R11U567_OFF drops the pass) | CompileStmt.cpp:291-336 (begin / named_begin, no full name), CompileStmt.cpp:382-431 (fork_stmt / named_fork, no full name), UHDM scripts/classes.py:72-79 and BaseClass.cpp:100 (full name synthesised from the parent chain), UhdmWriter.cpp:4170-4174 (the shared assertions re-parented at each elaborated instance) | § propAssertLastInstPath188's renamer (OwnedRename188) also renames the full name of a `begin`, `named_begin`, `fork_stmt` and `named_fork` the shared assertion owns, from the definition's prefix to the instance path; the last instance wins as for the other owned objects. The renamer serves the interface path of § ifcConcAssertListed424 too (a15). | a top-only definition (pass 188 does not run there: the def path is the instance path, a06); an action that is not a block (a10); a block not owned by a shared assertion (the renamer never descends into what the root does not own). |

Code: src/ModuleEmit.cpp, OwnedRename188::enterAny (four cases added to the
kind switch). No state, no trace of its own (pass 188's trace counts the
renames).

## Grid (tests/probe/r11u567repro/cases/AB, all moved there)

Driver: `grid.sh <binary> <workdir> <case dir>...` (scripts/converge.sh plus
build/uhdm-strictcmp per case). Pristine = the base binary.

| case | shape | pristine | pass 567 | 567 switched off |
|---|---|---|---|---|
| a01_else_begin_one_inst | `else begin` in a module instantiated once under the top | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine (bytes) |
| a02_else_named_begin | `else begin : act` | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a03_pass_begin | pass action `begin ... end else begin ... end` | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a04_two_inst | two instances: golden names the block after `u_two` (last) | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a05_gen_inst | the instance inside a generate block | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a06_top_only_control | the assertion in the top itself | STRICT_EQUAL | STRICT_EQUAL | = pristine |
| a07_cover_begin | `cover property (...) begin ... end` | STRICT_EQUAL | STRICT_EQUAL | = pristine |
| a08_unlabelled | unlabelled assertion: the block reads the instance path | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a09_nested_begin | a labelled block inside the action block, two levels below the top | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a10_no_action_control | `else $error(...)`, no block | STRICT_EQUAL | STRICT_EQUAL | = pristine |
| a11_iface_else_begin | the action block in an interface instantiated once | STRICT_EQUAL | STRICT_EQUAL | = pristine |
| a12_fork_action | `else fork ... join` | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a13_named_fork_action | `else fork : f_act ... join` | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a14_local_scope_var | a labelled action block that writes a module variable | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |
| a15_iface_two_inst | two interface instances (§ ifcConcAssertListed424's renamer): `u_b` wins | STRICT_NOTEQUAL fullname | STRICT_EQUAL | = pristine |

Every cell is uhdm-cmp equal on all three binaries. With
R11U567_ASSERTACTIONSCOPE_OFF=1 every cell's database is byte-identical to
the pristine binary's (md5 per cell).

## Predicted movers (before the gate)

Scan of every corpus source (fence-filtered) for a concurrent assertion
whose action holds a `begin` or `fork`: the ibex and OpenTitan
`prim_assert_standard_macros.svh`, cva6 sources, sv-tests uvm-examples
apb_monitor and hdlconvertor p724/p759/p773, and seven probe cases.

- uhdm2rtlil: ibex_ex_block and ibex_prefetch_buffer, default and testflags,
  STRICT_NOTEQUAL differ:fullname -> CMP_EQUAL (measured on the four rows:
  converted). Other ibex rows that use the macros are equal already (no
  instance below the top carries an action block) or not equal for an
  earlier difference.
- probe: r11u424repro/cases/UI/ui11 (a module's `assert property ... else
  begin` under one instance) STRICT_NOTEQUAL -> EQUAL; the 15 new cases of
  cases/AB as new EQUAL rows. ui06, ui09, v11u424 vc09, r11u160 MM m04/m05
  and r10uvm80 v5_edges80 stay EQUAL (measured).
- sv-tests: none (apb_protocol_monitor is EQUAL already, p759 rejected by both).
- Surelog suite, downstream: none.

## Clusters not closed (residues), with the first differing object

Each line: tests (both modes unless said), the first differing object
(golden / ours), the Surelog source that decides it, the next step.

1. **Type parameter relayed through an instance: ref_obj inside the
   overriding typespec.** ParamPortBareType, param_port_bare_type (4 rows):
   in `dut.u.u` (leaf, `addr_t` overridden with mid's `logic [W-1:0]`),
   `logic_var a -> ref_typespec -> logic_typespec -> range -> operation ->
   ref_obj W`: golden full name EMPTY (a stored empty string: the getter
   would otherwise synthesise `W`), ours `W` (synthesised). The copy of the
   overriding typespec is made during elaboration (clone of mid's
   type_parameter typespec); the empty name is what the clone carries.
   Next: find the clone site for a type-parameter override in
   DesignElaboration / NetlistElaboration (the `getFullPathName` binds,
   NetlistElaboration.cpp:1239-1990) and which binding writes "".
   TypeParamRelayNameCapture, typeparam_relay_name_capture (4 rows), same
   family: `ref_module u -> module_inst work@slave -> type_parameter data_t
   -> ref_typespec -> logic_typespec -> range -> operation -> ref_obj W`:
   golden `<in>r_t.data.W` (the chain names the struct `r_t` and member
   `data` the typespec was captured from), ours `<in>data_t.W`. Golden's
   type parameter shares the typespec object of the struct member it was
   relayed from, ours a typespec under the parameter.
2. **ref_typespec of a constant or operation: stored versus synthesised
   empty name.** AssignmentPatternInAssignmentPattern (2 rows): `top ->
   param_assign -> operation -> ref_typespec`: golden `work@top`
   (synthesised), ours EMPTY (stored ""). concat_folded_replication_port_actual
   (2): `dut.u_c -> port data_i -> operation -> constant -> ref_typespec`:
   golden EMPTY, ours `work@dut.u_c.data_i`. cond_pattern_packed_struct_array_elem
   (2): `dut -> param_assign -> operation -> constant -> ref_typespec`:
   golden EMPTY, ours `work@dut`. Three opposite directions: which
   producer site stores "" (CompileExpression's typespec attachment of a
   folded constant, ExprEval reduction) versus leaves it to the getter is
   the rule to decode per site.
3. **Select objects in generate scopes and port actuals.** inst_arr_dyn_read
   (2): `g[0].u -> port q_o -> var_select arr -> part_select arr`: golden
   `work@inst_arr_dyn_read.g[0].u.q_o.arr.arr` (synthesised from the chain;
   CompileExpression.cpp:5336-5340 stores a part_select name only with
   `::`), ours `work@inst_arr_dyn_read.g[0].arr.arr` (stored at emission).
   ff_whole_array_reset_varselect_elem_write (2): `g[0].gi[0] -> cont_assign
   -> operation -> indexed_part_select we_flat`: golden EMPTY, ours
   `work@...g[0].gi[0].we_flat`, and its index ref_objs golden `we_flat.s`,
   ours the full path. genscope_memory_dyn_index (2): `cont_assign ->
   operation -> hier_path g[N - 1].dout_reg -> bit_select g -> operation ->
   ref_obj N`: golden `work@genscope_memory_dyn_index.g[N - 1].dout_reg.g.N`,
   ours `...dout_reg.N` (golden keeps the bit_select's name: ComputeFullName
   skips a bit_select's name only for a ref_obj child, BaseClass.cpp:133-135,
   here the child is an operation). genscope_struct_array_elem_member_write
   (2): `named_begin g1 -> always -> begin -> assignment -> hier_path
   l.ops[2].ew8[1] -> bit_select ew8`: golden `work@dut.g1.l.ops[2].ew8[1].ew8`
   and span 17:84-17:90, ours `l.ops[2].ew8[1]` and 17:88-17:89
   (CompileExpression.cpp:1660-1662 / CompileHelper.cpp:2739-2740 build the
   select inside a hier_path; ours a different object shape at the leaf).
4. **ref_obj binding names (NetlistElaboration-style `instance.sig`).**
   BitsSelectedMember default (1 row): `$bits(app_i[app_id].strb) ->
   hier_path -> bit_select app_i -> ref_obj app_id`: golden `work@dut.app_id`
   (a stored bind name, parent path + "." + signal, the shape of
   NetlistElaboration.cpp:1239/1324/1651), ours the synthesised chain
   `work@dut.app_i[app_id].strb.app_id`. func_formal_struct_field_select_rmw
   (2): `function sel_id -> begin -> assignment -> hier_path
   req.mem_req_id[0+: - 1] -> indexed_part_select -> operation -> hier_path
   Cfg.u.memIdWidth -> ref_obj memIdWidth`: golden EMPTY, ours the chain.
   enum_array_unpacked_elem_write (2): `enum_typespec q_e -> ref_typespec
   -> logic_typespec -> range -> operation -> ref_obj W`: golden `<in>q_e.W`,
   ours EMPTY (ours stores "").
5. **Typespec owner of a struct member reached from another unit.**
   func_zero_arg_reads_signal (2): `interface work@types -> struct_typespec
   hdr_t -> typespec_member inv -> ref_typespec`: raw golden
   `work@child.hdr_t.inv`, ours `work@types.hdr_t.inv` (golden's member
   typespec was last named under the importing module `child`).
   struct_arrayfield_nested_read (2): `type_parameter bundle_t -> ... ->
   typespec_member arr -> ref_typespec -> packed_array_typespec ->
   ref_typespec`: golden `<in>arr`, ours `<in>bundle_t.arr`.
6. **Not a name rule.** typaram_typedef_2d (2): after the first full-name
   record the next record differs in NAME: golden's `entry_t` aliases a
   `logic_typespec pair_t` (12:11), ours resolves straight to `entry_t`
   (13:11): the typedef chain through a type parameter is kept one level
   deeper in golden. The full name follows from the object; this is a
   typespec-identity rule (census head "strict type"/typespec chain), not
   a naming one.

## Sweep

Full gate (`tests/sweep.sh`, all five stages) on the pass-567 binary at
base 89c5f67af. Movers of pass 567:

    probe       CONVERSION r11u424repro/cases/UI/ui11 STRICT_NOTEQUAL differ:fullname(2) -> EQUAL
                + the 15 new cases of cases/AB, all EQUAL (only-fresh)
    uhdm2rtlil  CONVERSION ibex_ex_block default / testflags STRICT_NOTEQUAL differ:fullname(8) -> CMP_EQUAL
                CONVERSION ibex_prefetch_buffer default / testflags STRICT_NOTEQUAL differ:fullname(4) -> CMP_EQUAL

Predicted movers = observed movers. The other lines of that gate belong to
the passes 562 and 564 on the base (probe vp02 and their 152 new cases,
TypeOperator, lrm_specparam_specify, lrm_type_operator, sv-tests
6.20.5--specparam and hdlconvertor p125/p844/p884), plus the known probe
line of pass 562's a24_line_macro (a golden that embeds the absolute path of
the checkout it was built in; fixed in 562's landing form) and one Surelog
suite CHANGE Earlgrey_0_1 testflags CMP_NOTEQUAL -> TIMEOUT (a row not equal
before, the largest design of the suite, timed out under three concurrent
sweeps; rerun alone on the same binary it reads CMP_NOTEQUAL, as its
baseline). Downstream: regressions=0, not
identical and not excused=0.

Switch-off identity: with R11U567_ASSERTACTIONSCOPE_OFF=1 every grid
cell's database, and those of ibex_prefetch_buffer and ibex_ex_block, are byte-identical to the pristine binary's.
