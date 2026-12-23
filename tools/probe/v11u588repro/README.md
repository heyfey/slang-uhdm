# v11u588repro: verifier of pass 588 (§ foreachLoopVarReadBindsListed588)

Base dfc66df37. Direction everywhere: LHS / `-` / golden = Surelog v1.94; RHS /
`+` = ours. Binaries: pristine (the base), patched (the implementer's patch,
md5 equal to its frozen binary), verified (patched plus the fix below).

## Verdict

§ foreachLoopVarReadBindsListed588: **ACCEPT-WITH-FIX**.

## Reproduced

- The implementer's grid (57 cases under tests/probe/r11u588repro and its
  residues): every verdict of its README reproduced on the patched binary;
  the 5 not-equal cells (C/c10, S/s04, s14, s18, s19) byte-identical to
  pristine.
- The verified binary writes the patched binary's bytes on all 1187
  fence-filtered probe cases that contain `foreach` (the fix changes none of
  them), and on the implementer's 57 grid cases.
- lvread.py over the goldens (Surelog v1.94) of the 1132 fence-filtered
  foreach probe cases and the verified binary's output: 910 loop-variable
  reads (LV 545, NONE 363, OTHER 2); the verified binary writes golden's
  binding on all 910 (modules 587, interfaces 105, programs 217, classes 1).
- Full gate on the verified binary: the final report of the pass (the gate runs after this README is final).

## What broke: the law bound an object golden lists as the placeholder

The law binds the object OUR foreach lists. Where our listing is wrong (an
older listing difference, not this pass's), the binding adds an actual golden
lacks. The implementer named one such place (a module port, its abstention);
the held-out grid finds the same for a loop variable named like a TYPEDEF or
a PARAMETER the foreach's scope can see:

| cell | golden | patched adds |
|---|---|---|
| N/n14_typedef_name (`typedef int k;` in the module) | ref_var listed, read unbound | `vpiActual int_var work@top.k` |
| N2/m02_unit_typedef ($unit typedef) | ref_var, unbound | `vpiActual int_var` |
| N2/m04_typedef_struct (module typedef struct) | ref_var, unbound | `vpiActual int_var` |
| N2/m08_pkg_typedef_import (wildcard-imported typedef) | ref_var, unbound | `vpiActual int_var` |
| N2/m12_prog_typedef (program typedef) | ref_var, unbound | `vpiActual int_var work@top.p.i` |
| N/n12_pkg_param_import (wildcard-imported parameter) | ref_var, the read folded to the parameter's constant | `vpiActual int_var` |
| N2/m03_explicit_import_param (`import p::i;`) | the same | `vpiActual int_var` |
| X/x02_typedef (pair of X/x01_genvar) | ref_var, unbound | `vpiActual int_var` |

Each cell was not equal before (pristine minted the `logic_net`); the law
replaced one wrong object with another golden lacks.

Fix (ExprEmit, `loopVarNamesTypeOrParam588v`, switch
`R11V588_LVTYPEPARAM_OFF`): the law abstains when our listing is resolved and
a lookup of the name from the foreach's scope (statement blocks skipped, as
declLoopVar's own lookup) finds a Parameter or a TypeAlias. The read keeps the
earlier arms: pristine's bytes in every cell above. With the switch set the
output is the implementer's, byte for byte.

The abstention is wider than golden in two measured cells, kept as residues:
a $unit parameter (N2/m07: golden lists and binds the int_var) and a
subroutine-local typedef (N2/m16: golden binds the int_var). The patched
binary converted both; the verified binary writes pristine's bytes there.
Narrowing the abstention to the scopes golden shows needs the listing fixed
(declLoopVar's shadow arms reach neither a module typedef nor an imported
parameter); that is the next step for the listing, together with the port
abstention.

Boundary of the abstention (minimal pair, one line differs): X/x01_genvar
(`genvar i;`: golden lists and binds the int_var; the law fires, EQUAL) vs
X/x02_typedef (`typedef int i;`: golden lists the placeholder; the law
abstains). Kinds golden treats like the genvar (the law fires, EQUAL on the
verified binary): an enum constant (N/n04, N2/m15), a function or task
(N/n05, N2/m09, m13), an instance (N/n11), a class (N2/m01), a let (N2/m05),
a generate block (N2/m10). Kinds our listing already lists as the placeholder
(the law leaves the read unbound, EQUAL): a module variable or net (N/n01), a
localparam or parameter of the module (N/n02, X/x03, N2/m14), a type
parameter (N2/m06), a block local (N/n13), a function formal (N/n18), a task
local (N/n07).

## Clause table (CLAUSES in this directory is the machine copy)

| clause | evidence | verdict |
|---|---|---|
| binds the listed resolved object, nothing for the placeholder, no net minted | (B) S/s00_base vs s01_mod_var; s02b vs s02; s09b vs s09; s12b vs s12; s17b vs s17 (r11u588 cases, each pair one line) | kept |
| interface-subroutine site: a listed placeholder leaves the read unbound | (B) C/c14b vs C/c14 | kept |
| definition listing of a module, interface or program | (B) C/c05_ifc_inst vs C/c06_ifc_uninst; (A) class methods C/c09, D/d16 (golden equal, unchanged) | kept |
| "the innermost declaring foreach" | not a clause of the code: slang resolves the read to one iterator symbol, and the law binds what that foreach lists. An inner foreach reusing the name re-lists the outer object: X/x04_nested_other vs X/x05_nested_same both bind the outer int_var in golden and ours | not a predicate |
| port abstention | (B) S/s04b_port_other vs S/s04_port; (A) S/s04, s18, s19, N/n06 (output port), N/n15 (inout port): verified writes pristine's bytes | kept |
| typedef / parameter abstention (verifier) | (B) X/x01_genvar vs X/x02_typedef; (A) x02, N/n12, n14, N2/m02-m04, m08, m12; wider than golden: N2/m07, m16 | added |

Every implementer pair was rerun with `diff` of the two dut.sv: each differs
in one line (S/s06 vs s07 differs in two and is not used as a pair).

## Attack grid (held out: written before reading the implementer's cases)

Axes: the PLACE and FORM of the read (P: select index, part-select bound,
function argument, nested call, system call, concatenation, replication,
assignment pattern, cast, ternary, `inside`, case item, case condition, delay,
event control, while and do-while conditions inside the foreach, `if`
condition, nonblocking write index, function return, unary and binary
operators, a hierarchical read beside it, a read after the foreach of a
module variable of the name, a sibling statement); the DECLARING foreach (D:
three nested levels, skipped dimension, associative arrays with string,
wildcard and class index, string, struct member array, interface-member
array, always_comb, final, automatic function, static task, a block with
declarations, generate for and if, package function, class method,
constraint, a module instantiated twice with different parameters and twice
alike, a program, an interface instantiated twice, an interface function, a
program task, packed 2-D, queue); the NAME (N, N2, X: see above, plus an
implicit net of the name from a continuous assignment, `default_nettype
none`, an interface variable of the name read in an interface task, two
processes reusing the name).

Pristine -> patched -> verified, golden's loop-variable reads (lvread.py of
r11u588repro: LV binds the listed object, NONE unbound):

| cell | pristine | patched | verified | golden reads |
|---|---|---|---|---|
| D/d01_three_levels | NOT_EQUAL | EQUAL | EQUAL | i LV j LV  |
| D/d02_skip_dim | NOT_EQUAL | EQUAL | EQUAL | j LV  |
| D/d03_assoc_string | NOT_EQUAL | EQUAL | EQUAL | k LV  |
| D/d04_assoc_wild | SLANG_REJECT | SLANG_REJECT | SLANG_REJECT | k LV  |
| D/d05_string | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| D/d06_struct_member | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i LV  |
| D/d07_ifc_member | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i LV  |
| D/d08_always_comb | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| D/d09_final | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| D/d10_auto_func | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| D/d11_static_task | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| D/d12_block_decls | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| D/d13_gen_for | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE i LV i LV  |
| D/d14_gen_if | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE i LV  |
| D/d15_pkg_func | EQUAL | EQUAL | EQUAL | - |
| D/d16_class_method | EQUAL | EQUAL | EQUAL | - |
| D/d17_constraint | EQUAL | EQUAL | EQUAL | - |
| D/d18_two_params | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| D/d19_program | EQUAL | EQUAL | EQUAL | i LV  |
| D/d20_ifc_initial_twice | EQUAL | EQUAL | EQUAL | i LV  |
| D/d21_packed2 | NOT_EQUAL | EQUAL | EQUAL | i LV j LV  |
| D/d22_queue_elem | NOT_EQUAL | EQUAL | EQUAL | i LV i LV  |
| D/d23_child_twice | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| D/d24_assoc_class | NOT_EQUAL | EQUAL | EQUAL | k LV  |
| D/d25_ifc_func | EQUAL | EQUAL | EQUAL | i LV  |
| D/d26_prog_task | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i LV  |
| N2/m01_class_name | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N2/m02_unit_typedef | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| N2/m03_explicit_import_param | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | - |
| N2/m04_typedef_struct | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| N2/m05_let | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N2/m06_type_param | NOT_EQUAL | EQUAL | EQUAL | i NONE  |
| N2/m07_unit_param | NOT_EQUAL | EQUAL | NOT_EQUAL | i LV  |
| N2/m08_pkg_typedef_import | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| N2/m09_unit_func | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N2/m10_gen_block_name | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N2/m11_ifc_typedef | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| N2/m12_prog_typedef | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| N2/m13_task_name | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N2/m14_param_port | EQUAL | EQUAL | EQUAL | i NONE  |
| N2/m15_enum_typedef_pkg | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N2/m16_func_typedef_local | NOT_EQUAL | EQUAL | NOT_EQUAL | i LV  |
| N/n01_mod_logic | NOT_EQUAL | EQUAL | EQUAL | i NONE  |
| N/n02_localparam | EQUAL | EQUAL | EQUAL | i NONE  |
| N/n03_genvar | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N/n04_enum_const | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N/n05_function | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N/n06_output_port | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| N/n07_task_local | NOT_EQUAL | EQUAL | EQUAL | i NONE  |
| N/n08_implicit_assign | STRICT_NE | EQUAL | EQUAL | i LV  |
| N/n09_implicit_other_read | SLANG_REJECT | SLANG_REJECT | SLANG_REJECT | i LV  |
| N/n10_two_procs | NOT_EQUAL | EQUAL | EQUAL | i LV i LV  |
| N/n11_instance_name | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N/n12_pkg_param_import | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | - |
| N/n13_outer_block_local | NOT_EQUAL | EQUAL | EQUAL | i NONE  |
| N/n14_typedef_name | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | k NONE  |
| N/n15_inout_port | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| N/n16_nettype_none | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| N/n17_ifc_var_task | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| N/n18_func_formal_same | NOT_EQUAL | EQUAL | EQUAL | i NONE  |
| N/n19_ifc_task_formal_other | EQUAL | EQUAL | EQUAL | i LV  |
| P/p01_sel_index | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p02_part_sel | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p03_func_arg | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p04_nested_call | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p05_syscall | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p06_concat | NOT_EQUAL | EQUAL | EQUAL | i LV i LV  |
| P/p07_repl | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p08_pattern | NOT_EQUAL | EQUAL | EQUAL | i LV i LV  |
| P/p09_cast | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p10_ternary | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p11_inside | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p12_case_item | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p13_delay | EQUAL | EQUAL | EQUAL | - |
| P/p14_while_in | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p15_do_while | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p16_case_cond | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p17_incr | SLANG_REJECT | SLANG_REJECT | SLANG_REJECT | i LV  |
| P/p18_nested_arr_idx | NOT_EQUAL | EQUAL | EQUAL | j LV  |
| P/p19_read_after_modvar | NOT_EQUAL | EQUAL | EQUAL | i NONE  |
| P/p20_if_cond | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p21_ff_nb | NOT_EQUAL | EQUAL | EQUAL | i LV i LV  |
| P/p22_func_return | NOT_EQUAL | EQUAL | EQUAL | i LV i LV  |
| P/p23_unary_binary | NOT_EQUAL | EQUAL | EQUAL | i LV i LV  |
| P/p24_comb_lhs_sel | NOT_EQUAL | EQUAL | EQUAL | i LV i LV  |
| P/p25_event | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| P/p26_hier_read | NOT_EQUAL | EQUAL | EQUAL | i NONE i LV  |
| P/p27_after_noothers | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| X/x01_genvar | NOT_EQUAL | EQUAL | EQUAL | i LV  |
| X/x02_typedef | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL | i NONE  |
| X/x03_localparam | EQUAL | EQUAL | EQUAL | i NONE  |
| X/x04_nested_other | NOT_EQUAL | EQUAL | EQUAL | i LV |
| X/x05_nested_same | NOT_EQUAL | EQUAL | EQUAL | i LV |

SLANG_REJECT cells (D/d04 `int aw[*]`, N/n09 an undeclared read, P/p17 `i++`
on a loop variable) are rejected by slang on every binary and are not kept.

Coverage on the held-out grid (slang-rejected cells out): golden LV reads 74,
reproduced 69 (missing: the generate blocks D/d13 (2), d14 (1), the
verifier's wider abstention N2/m07, m16); golden NONE reads 22, reproduced 10
(missing: the port abstention N/n06, n15; the typedef / parameter abstention
N/n14, N2/m02, m04, m08, m12, X/x02; generate blocks D/d13, d14; an interface
typedef N2/m11 and an interface variable read in an interface task N/n17,
where older laws bind the int_var and pristine writes the same bytes). In
every one of these cells the verified binary writes pristine's bytes.
Not-equal cells where the law fires and the reads equal golden's (an older
difference stays): D/d06_struct_member (array typespec), D/d07_ifc_member
(hier_path); D/d26_prog_task unchanged (program variable `s`).

No cell of the grid or of the foreach corpus shows an object golden has and
the verified binary lost (the law's removal of the minted net checked by the
golden-vs-ours dump diff: no line that golden has and pristine matched is
missing on the verified binary).

## Switch-off identity (final patch)

Over the 1187 fence-filtered probe cases containing `foreach` (the
implementer's 55 included), the 71 cases of this directory's
tests/probe/v11u588repro and the 24 residue cases:
- `R11U588_OFF=1` and `R11U588_LVLISTED_OFF=1`: byte-identical to pristine
  (1187/1187, 71/71, 24/24).
- `R11V588_OFF=1` and `R11V588_LVTYPEPARAM_OFF=1`: byte-identical to the
  implementer's patched binary (1187/1187, 71/71).
- The verified binary equals the patched binary on all 1187 corpus cases.

## Scripts

`gen.py <dir>` writes the P, D and N cells; `adds.py [oN] <grid work dir>...`
lists the golden-vs-ours dump lines a binary has that pristine has not
(run on a `grid.sh` work directory of r11u588repro); `runall.sh <bin> <out>
<list>` runs a binary over a case list (PROBE = the case root) for the
byte comparison.

## Landing check (master, land-change 1a)

The patch was rebased on passes 589 and 590 (the three passes append a
section at the end of src/law/LawState.h; all three are kept).

Pairs rerun on golden v1.94, reading what the foreach lists and what the
read of the loop variable binds, in golden, in the base binary and in the
landing binary:

| pair | golden | base | landing |
|---|---|---|---|
| S/s02b_block_nolocal / S/s02_block_local | lists int_var, read bound to it / lists ref_var, read unbound | read bound to a minted logic_net / to the block's int_var | golden's, both |
| S/s09b_task_formal_other / S/s09_task_formal | int_var, bound / ref_var, unbound | logic_net / the io_decl | golden's, both |
| S/s12b_pkg_wild_import_other / S/s12_pkg_wild_import | int_var, bound / ref_var, unbound | logic_net / logic_net | golden's, both |
| X/x01_genvar / X/x02_typedef (residue) | int_var, bound / ref_var, unbound | logic_net / lists int_var, logic_net | golden's / the base's bytes (the abstention) |

Held-out cells (cases/landing, 24): the statement around the read and the
array the foreach walks, which the verifier's grid varies least: fork, a
named block with a local, an inner `for` bound, an inner foreach whose
array is indexed by the outer variable, a hierarchical array, a class
property array, always_ff, `always @*`, repeat, an immediate assert, a
method argument, a `with` clause, a bit select and an indexed part select
of another vector, a compound assignment, a packed vector, two variables
in one expression, a task called twice, the name reused in the two
branches of an `if` and in two foreach in sequence, a case item, a named
argument, a dynamic array, an associative array with an enum index.

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 22 |
| not equal on both, closer (c05 hierarchical array, c06 class property array) | 2 |

In c05 the added line is golden's (the read's int_var); the foreach's
array is a ref_var where golden writes a hier_path, the base's residue. In
c06 the read is bound to the object our foreach lists, as the law says, and
that object is an array_var where golden lists an int_var: the kind is the
base's residue (the base lists the same array_var and binds a minted net
golden lacks); no new object is written. No cell gets an object golden
lacks.

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe 364 conversions, 12 changes NOT_EQUAL -> STRICT_NOTEQUAL and 126 new
cases, all EQUAL; Surelog suite ForeachArray, ForeachRealIndex,
ForeachSquare, LoopVar and SynthForeach EQUAL and ForeachNettypeNone
STRICT_NOTEQUAL `type(1)`, both modes; uhdm2rtlil the seven tests named
above, both modes; sv-tests the seven rows named above. Downstream:
foreach_typeparam_packed_array_elems goes from EQUIVALENT to IDENTICAL;
no verdict moved away.

Two uhdm2rtlil databases moved bytes against the control with the verdict
unchanged, read line by line on the dumps with ids removed:

| row (default mode) | lines that changed count | toward golden | away | distance to golden before -> after |
|---|---|---|---|---|
| foreach_comb | 10 | 9 | 1 | 145 -> 134 |
| foreach_typeparam_packed_array_elems | 9 | 8 | 1 | 515 -> 506 |

The line that moves away in both is the bare `|vpiParent:` label, one fewer
where ours already had fewer than golden: the law removes the minted net
(golden has none) and the label counts with it.
