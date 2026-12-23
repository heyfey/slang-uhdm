# r11u566repro: two heads Surelog v1.92 moved: a leading empty argument, a config in a design source

Implementer pass 566. Matrix slang v12.2, Surelog/UHDM v1.92, uhdm2rtlil v0.71.
Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Verdict

Both heads proven on golden grids and landed as switched laws.

| law | switch | Surelog site | rows |
|---|---|---|---|
| § leadEmptyArgKept566 | `R11U566_LEADEMPTYARG_OFF` | src/DesignCompile/CompileHelper.cpp:4981-4999 (commit 0a9a839f28) | probe r10v103repro/v103_c5_slots, r10vbuvm24repro/gv24i, r11u401repro/cases/EA/ea03_lead, v11u401repro/cases/EA/vs04_two_lead, v11u441repro/cases/VA/va05 |
| § cfgRefModWrittenDef566 | `R11U566_CFGREFMOD_OFF` | src/DesignCompile/CompileHelper.cpp:2860-2862, 2906-2908; UhdmWriter.cpp:5245-5253 | surelog ConfigInDesignSource testflags (with the next law not needed there) |
| § cfgUnboundDefListed566 | `R11U566_CFGUNBOUNDDEF_OFF` | src/DesignCompile/UhdmWriter.cpp:5176-5220 | grid CF cf03, cf08 (no corpus row) |

`R11U566_OFF` drops the pass.

## Head A: § leadEmptyArgKept566

The question: what does v1.92 write for an empty argument slot? Measured: the
only change is the LEADING slot. Surelog's grammar
(grammar/SV3_1aParser.g4:3207, `list_of_arguments : expression? (COMMA
argument)* ...`) records no node for an empty first slot, so v1.88 shifted the
list left: the old laws § emptyArgSlotIntZero24 ("the LEADING slot vanishes")
and § sysCallEmptyArgIsIntZero401 ("a LEADING empty argument keeps no object")
transcribe that. Commit 0a9a839f28 (#4306) adds to the head of
`CompileHelper::compileTfCallArguments`: when the list's first child is a
`paArgument` that does not start where the list starts, push

    constant INT:0, vpiDecompile 0, vpiSize 64, vpiConstType 7 (vpiIntConst)
    populateCoreMembers(Arg_list_node, Arg_list_node) then end = start
    VpiParent(call)

i.e. zero-width at the list's first token (the first comma), PARENTED at the
call, where a placeholder after a comma (§ emptyArgSlotIntZero24,
§ sysCallEmptyArgIsIntZero401) stays unparented and sits at the next token.
Empty slots after the first are unchanged in v1.92 (grid ea18 equal on the
pristine binary). A list with a named argument after the leading comma starts
with the name token, not a `paArgument`: no slot (grid ea19, golden shows no
located constant); `emptyArgSlots24` refuses every named list, so the law
abstains there.

On this matrix the law supersedes the leading-slot clauses of
§ emptyArgSlotIntZero24 (src/ExprEmit.cpp `emptySlotArg24`, slot 0) and
§ sysCallEmptyArgIsIntZero401 (the system-call loop); both keep their switches
and every other clause. Sites: the shared `emptySlotArg24` helper (now told
the call object by each of its 14 callers) and the system-call argument loop;
the helper `leadEmptyArg566` mints the object.

### Grid EA (probe flags, Surelog v1.92)

| case | shape | pristine | law |
|---|---|---|---|
| ea01_sys_lead | `$display(,a)` | NOT_EQUAL | EQUAL |
| ea02_sys_lead_space | `$display(  , a)` | NOT_EQUAL | EQUAL |
| ea03_sys_two | `$display(,)` | NOT_EQUAL | EQUAL |
| ea04_sys_newline | comment and newline before the comma | NOT_EQUAL | EQUAL |
| ea06_func_lead | `f(, 5)` | NOT_EQUAL | EQUAL |
| ea07_func_two | `f(,)` | NOT_EQUAL | EQUAL |
| ea08_task_lead | task `t(, 5)` | NOT_EQUAL | EQUAL |
| ea09_pkg_func | `p::f(, 5)` | NOT_EQUAL | EQUAL |
| ea10_method | `o.m(, 5)`, `o.g(, 3)` | NOT_EQUAL | EQUAL |
| ea11_this_super | `this.m`, `super.m`, `m` | NOT_EQUAL | EQUAL |
| ea12_ctor | `new(, 5)` | NOT_EQUAL | EQUAL |
| ea13_super_new | `super.new(, 5)` (golden drops the call) | EQUAL | EQUAL |
| ea14_static_scope | `C::g(, 3)` | NOT_EQUAL | EQUAL |
| ea17_void_cast | `void'(f(, 5))` | NOT_EQUAL | EQUAL |
| ea18_nonlead_only | `f(1, , 3)`, `$display(r, , r)` | EQUAL | EQUAL |
| ea20_nested | `$display(, f(, 2))` | NOT_EQUAL | EQUAL |
| ea21_block_comment | `$display(/* c */ , a)` | NOT_EQUAL | EQUAL |
| ea22_task_in_class_method | `fork t(, 2); join_none` | NOT_EQUAL | EQUAL |
| ea23_gen_scope | in a generate loop (def and elab views) | NOT_EQUAL | EQUAL |
| ea24_lead_three | `f(,,)` | NOT_EQUAL | EQUAL |
| ea15_cont_assign | `assign w = f(, 5)` | NOT_EQUAL | NOT_EQUAL (residue R1) |
| ea16_param | `localparam P = f(, 5)` | NOT_EQUAL | NOT_EQUAL (residue R1) |
| ea25_param_trail | `localparam P = f(5, )` | NOT_EQUAL | NOT_EQUAL (residue R1, control) |
| ea26_cont_assign_trail | `assign w = f(5, )` | NOT_EQUAL | NOT_EQUAL (residue R1, control) |
| ea19_lead_named | `f(, .c(4))` | NOT_EQUAL | NOT_EQUAL (residue R2) |

The EQUAL cases are under tests/probe/r11u566repro/cases/EA; the residues stay
in cases/EA here. `$sformatf(,a)` was tried and is a slang reject ("empty
argument not allowed"): out of scope.

## Head B: a config declared in a design source

Surelog suite ConfigInDesignSource, testflags mode (`-cfg cfg -elabuhdm`;
slang-uhdm `--cfg cfg --elabuhdm`). Commit d1dedf1f1d registers a `config`
written in a design source (DesignElaboration::setupConfigurations_), so v1.92
now applies `instance dut.u_op use work.op_xor` in the ELABORATED tree. The
first divergence was in the DEFINITION view (uhdmallModules): golden's
`work@dut` lists `ref_module work@op_add (u_op)` with vpiActual the `op_add`
definition, ours `work@op_xor`. Surelog compiles the def view from the parse
tree (CompileHelper::compileInstantiation: VpiDefName = `<lib>@<written
name>`) and binds the stub's actual by that name (UhdmWriter.cpp:5245-5253);
the config never reaches it.

- § cfgRefModWrittenDef566 (src/ModuleEmit.cpp, the def-view ref_module): when
  the written module name differs from slang's bound definition (a config
  rebind is the only cause), the stub takes the written name and the written
  module's definition as actual.
- § cfgUnboundDefListed566 (src/UhdmExporter.cpp, the def-view producers):
  under a config top (`InstanceSymbol::resolvedConfig` set on a top), every
  module definition no producer listed is listed as a def-only view. Surelog
  lists every module definition in uhdmallModules (UhdmWriter.cpp:5176-5220,
  skipping unused library cells only). Two shapes reach it: a module rebound
  away from every instance (cf08), and a module reached only through the
  instance of a shared parent that the def view is not built from (cf03:
  `instance dut.m1.u_op use ...` with `mid m1, m2`).

### Grid CF (`-cfg cfg -elabuhdm`; cases need flags, so they stay here)

| case | shape | pristine | law |
|---|---|---|---|
| cf01_instance | the suite test's shape | NOT_EQUAL | EQUAL |
| cf02_cell | `cell op_add use op_xor;` | NOT_EQUAL | NOT_EQUAL (residue R3) |
| cf03_nested | `instance dut.m1.u_op use ...`, mid m1, m2 | NOT_EQUAL (uhdm-cmp 5366 lines) | NOT_EQUAL (17 lines, residue R4) |
| cf04_ordered | positional connections (no def-view ref_module) | EQUAL | EQUAL |
| cf05_no_rebind | config with no rule | EQUAL | EQUAL |
| cf06_gen | instance rule into a generate block | EQUAL | EQUAL |
| cf07_params | parameterized modules | NOT_EQUAL | EQUAL |
| cf08_both_rebound | every instance of op_add rebound | NOT_EQUAL | EQUAL |

The probe stage has no per-case flags, so no CF case can live under
tests/probe; the law is held by the Surelog row ConfigInDesignSource testflags.

## Residues

- R1 (ea15, ea16, ea25, ea26): a call with an empty slot that Surelog
  EVALUATES (a parameter, a continuous assignment of a constant function) folds
  Surelog's INT:0 placeholder (`f(, 5)` = 0 + 5 = 5) where slang folds the
  formal's default (1 + 5 = 6); first differing object: the folded `constant`
  (vpiDecompile 5 vs 6) and, in the elaborated cont_assign, the placeholder's
  typespec. The same with a trailing slot on the pristine binary: an
  evaluation rule independent of this pass.
- R2 (ea19): `f(, .c(4))`: golden fills the two unwritten formals with
  location-less INT:0 fillers (§ namedTfArgsFormalSlots4's shape); ours binds
  the defaults (`constant 1` at the declaration). The named-list decoder
  refuses a list with an empty slot. Not moved by this pass.
- R3 (cf02): `cell op_add use op_xor;` is not applied by Surelog's elaboration
  (golden keeps `module_inst work@op_add (work@dut.u_op)` without its body);
  slang applies it. First differing object: that module_inst's vpiDefName.
- R4 (cf03): with § cfgUnboundDefListed566 the `op_add` definition is listed
  (golden's whole def view, missing before), but its ports' low-conn
  `ref_obj (work@op_add.a.a)` carry no vpiActual (golden: the def's
  `logic_net work@op_add.a`), and the def view of `op_add` then also lacks a
  tail typespec; first differing object: `logic_net (work@op_add.a)` as the
  low conn's actual. A def-only view admitted while the definition HAS
  instances is not port-bound by the write phase; not decoded in this pass.

## Independent verifier

None ran inside this pass (the verifier pass follows).

## Drivers

- drivers/grid.sh: `WR=<work root> BINS="p=<pristine> a=<law>" grid.sh
  <out.tsv> <case dirs>`; for grid CF add `SLX="-cfg cfg -elabuhdm"
  SUX="--cfg cfg --elabuhdm"`.
