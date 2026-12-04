# v11u566repro: verifier of pass 566 (a leading empty argument; a config in a design source)

Verifier pass 566. Matrix slang v12.2, Surelog/UHDM v1.92, uhdm2rtlil v0.71.
Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Verdict: ACCEPT

No pristine-right, patched-wrong cell was found on 24 new head A cases and 13
new head B cases; no fix was needed. The implementer's patch is shipped
unchanged, with this README and the cases below.

## Reproduction

- The patched binary built from the implementer's patch on the base is
  byte-identical (md5) to the implementer's frozen binary.
- Grid EA (implementer's 25 cases) and grid CF (8 cases, `-cfg cfg -elabuhdm`
  / `--cfg cfg --elabuhdm`): every verdict of the implementer's tables
  reproduced, pristine and patched.
- Surelog ConfigInDesignSource testflags and uhdm2rtlil lrm_config_block
  testflags: CONVERSION CMP_NOTEQUAL -> CMP_EQUAL through the harness
  (`verify_golden.py` + `compare_results.py`, filtered), default modes equal.

## The Surelog source read

`CompileHelper::compileTfCallArguments` (src/DesignCompile/CompileHelper.cpp,
the block before the argument loop): the leading INT:0 is pushed only when
the list's first child is a `paArgument` (a slot after a comma; grammar
`list_of_arguments : expression? (COMMA argument)* (COMMA DOT ...)*`,
`argument : expression?`) located elsewhere than the list; it is located at
the list's first token, narrowed to zero width, and parented at the call.
The loop below is unchanged from v1.88: an empty `paArgument` (no child)
yields the unparented INT:0 at that node. So the claim "only the leading slot
changed" holds for every combination of empty slots: the grid below varies
them all (`f(,,c)`, `f(a,)`, `f(a,,c)`, `f(,b,)`, `f()`, `f(, ,)`, one to three
formals) and every cell is equal.

`UhdmWriter::writeDesign` (src/DesignCompile/UhdmWriter.cpp, the Modules loop)
lists every module definition with file contents (skipping unused library
cells only), and the Interfaces loop every interface the same way, whatever
the config; the def view of an instantiation keeps the written name.

## Attack grid, head A (probe flags; pristine / patched)

| case | shape | pristine | patched |
|---|---|---|---|
| xa01_combos | `f(, ,7)`, `f(4, )`, `f(4, ,6)`, `f(,5,)`, `f()`, `f(, ,)` | NOT_EQUAL | EQUAL |
| xa02_multiline | leading comma on its own line, after a `//` comment; `$display(` over 5 lines | NOT_EQUAL | EQUAL |
| xa03_macro | `$display(\`ARGS)` with ARGS = `, q`; `f(\`NOTHING, 4)` | NOT_EQUAL | EQUAL |
| xa04_hier_iface | interface method `i.g(, 3)`, hierarchical `u.h(, 4)` | NOT_EQUAL | EQUAL |
| xa05_dpi | DPI import with defaults `cf(, 3)` | NOT_EQUAL | EQUAL |
| xa07_covergroup | `c.sample(, 2)` | NOT_EQUAL | EQUAL |
| xa09_operand_nested | operand, `f(, g(, 1))`, if/for/case conditions, inside `$display` | NOT_EQUAL | EQUAL |
| xa10_sys_kinds | `$write`, `$display(, , a)`, `$strobe`, `$info`, `$warning`, final, `$monitor` | NOT_EQUAL | EQUAL |
| xa11_class_chain | `new(, 7)`, `d.m`, `this.d.m`, `C::sf`, `c.d.m` | NOT_EQUAL | EQUAL |
| xa13_task_ctx | task in always: `t(,2,3)`, `t(, ,3)`, `t(1, , )` | NOT_EQUAL | EQUAL |
| xa14_one_formal | `f3(,)`, `f3(,1,2)` | NOT_EQUAL | EQUAL |
| xa17_always_comb | always_comb | NOT_EQUAL | EQUAL |
| xa20_mod_func_lead | in a module function body | NOT_EQUAL | EQUAL |
| xa21_two_inst | two instances of a module calling `f(, x)`, `$display(, x)` | NOT_EQUAL | EQUAL |
| xa22_fdisplay | `$fdisplay(fd, , a)`; `$display(, v)` in a function | NOT_EQUAL | EQUAL |
| xa23_assert_action | assertion action block, nonblocking assignment | NOT_EQUAL | EQUAL |
| xa06_unit | `$unit::uf(, 3)` | NOT_EQUAL | STRICT_NOTEQUAL (residue V1) |
| xa12_func_body | package function calling `f(, x)` | NOT_EQUAL | NOT_EQUAL (residue V2) |
| xa19_pkg_lead | the same, reduced | NOT_EQUAL | NOT_EQUAL (residue V2) |
| xa18_pkg_trail | control: `f(x, )` in a package function | NOT_EQUAL | NOT_EQUAL, bytes = pristine (V2) |
| xa16_r1_ports | `f(, 5)` in a parameter override and a port connection | NOT_EQUAL | NOT_EQUAL, closer (R1, V2) |
| xa08_let_seq | let `l(, 3)`, sequence `s(, b)` | NOT_EQUAL | NOT_EQUAL, bytes = pristine (golden: no slot; first difference is the let/sequence declaration) |
| xa24_lead_mixed_named | `f(, 5, .c(6))` | NOT_EQUAL | NOT_EQUAL, bytes = pristine (R2 family; Surelog rc 4) |
| xa15_urandom | `$urandom_range(, 5)`, `$fatal(, "x")` | slang reject | slang reject (out of scope) |

The 16 equal cases are under tests/probe/v11u566repro/cases/XA; the rest stay
under cases/XA here. Controls without a leading slot (ea18, xa18) are byte
identical to pristine.

## Attack grid, head B (`-cfg cfg -elabuhdm` / `--cfg cfg --elabuhdm`)

| case | shape | pristine | patched |
|---|---|---|---|
| xc01_extra_unref | two unbound modules declared out of name order, an unbound module instantiating another | NOT_EQUAL | EQUAL |
| xc02_norule_extra | config without rule, one unbound module | EQUAL | EQUAL (bytes = pristine) |
| xc03_leaf_under_rebound | the rebound-away module instantiates a leaf | NOT_EQUAL | EQUAL |
| xc04_unbound_iface | an unbound interface and program | NOT_EQUAL | NOT_EQUAL (residue V3) |
| xc05_array | rebind of an instance array | NOT_EQUAL | NOT_EQUAL, closer (residue V4) |
| xc06_two_level | `instance dut.u_m.u_op use ...` | NOT_EQUAL | EQUAL |
| xc07_param_override | rebind of an instance with parameter overrides | NOT_EQUAL | EQUAL |
| xc08_order | unbound modules `mm`, `bb`, `aa` around the top | NOT_EQUAL | EQUAL |
| xc09_nested_def | a nested module definition beside the rebind | NOT_EQUAL | EQUAL |
| xc10_two_configs | two configs, the second selected | NOT_EQUAL | EQUAL |
| xc11_ordered_rebind_mixed | a positional instance plus a rebound named one | NOT_EQUAL | EQUAL |
| xc12_gen_rebind | rebind into a generate block | EQUAL | EQUAL |
| xc13_param_unbound | an unbound parameterized module | NOT_EQUAL | EQUAL |

These need flags the probe stage cannot pass per case, so they stay under
cases/XC here (driver: tools/probe/r11u566repro/drivers/grid.sh with
`SLX="-cfg cfg -elabuhdm" SUX="--cfg cfg --elabuhdm"`).

Default mode (no `--cfg`) on every XC and CF case: patched = pristine byte
for byte (21/21).

## Switch-off identity

drivers/switch_identity.sh (`<workdir> <pristine> <patched> <flags> <cases>`):

- `R11U566_OFF=1`: byte-identical to pristine on all 45 head A cases
  (implementer's 25 and these 24, less the slang reject) and on all 21 head B
  cases in config mode.
- `R11U566_LEADEMPTYARG_OFF=1`: identical to pristine on every head A case.
- `R11U566_CFGREFMOD_OFF=1 R11U566_CFGUNBOUNDDEF_OFF=1`: identical to
  pristine on all 21 head B cases; the three switches together likewise.

## Residues (none caused by the pass; all pristine-wrong)

- V1 (xa06): `$unit::uf(, 3)`: function_call full names and the call's end
  column (`$unit::` references, pass 565's subject); the placeholder itself
  matches.
- V2 (xa12, xa16, xa18, xa19): an empty-slot placeholder of a call compiled in
  a package function (and in an elaborated port connection) carries in the
  golden a `ref_typespec` to the formal's type (named `p::g` for the leading
  slot, unnamed for a later slot); ours carries none. The same for a later
  slot on the pristine binary (xa18 bytes = pristine), so a placeholder-typing
  rule independent of this pass.
- V3 (xc04): under a config, an unbound interface and program are not listed
  in uhdmallInterfaces / uhdmallPrograms; § cfgUnboundDefListed566 lists
  modules only. First differing object: `interface_inst work@bus_if` in
  uhdmallInterfaces.
- V4 (xc05): a rebound instance array keeps the written name in the
  `module_array` (`work@op_add`) and its `module_typespec` in both views;
  ours names the bound module (`work@op_xor`), and the design-level typespec
  list differs after it.
- The implementer's R1-R4 reproduced as stated.

## Independent verifier

This pass is the independent verifier of r11u566repro.
