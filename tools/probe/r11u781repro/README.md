# r11u781repro: the 21 open UVM rows of sv-tests, from B2 and `rsrc_q_t` onward

Base: the pushed head 6c761c7929 plus pass 777 as delivered (a local
commit). Implementer pass; the master assigns the verifier. Pass 777's
verifier cut the law cloneHomeShadowLoopVar777 of pass 777: the laws here do not read it, and
with `R11U777_SHADOWLV_OFF=1` every B cell (four modes) and every row cited
(the 21 rows, the 12 sampled EQUAL UVM rows, the 8 packet rows, the suite
rows) gives the same bytes as without it.

## Step 0: the rows on the base

- 6 rows (B2) stop at `depth` in the importer copies of
  uvm_phase_hopper::finish_phase (`uvm_phase succ; foreach (edges[succ])`,
  uvm_phase_hopper.svh 756-758); 3 of them read STRICT_NOTEQUAL.
- 8 rows stop at the leftover net `rq` of uvm_component::new
  (`uvm_resource_types::rsrc_q_t rq;`, uvm_component.svh 1694): golden
  unsupported_typespec, ours the class's typedef object.
- 3 rows at the full name of the net `uvm_resource_base` (work@hdl_top
  against work@hvl_top), 2 rows at cause C (uvm_phase.svh 443/917
  `edges_t`), 1 row at uvm_reg_map.svh 2245, 1 row at uvm_misc.svh 162.

## § cloneHomeIsListingRefVar781

src/UhdmExporter.cpp, a function run after cloneHomeLoopVarBind774 (both
calls in oobPropLoopVarBind753). Switch `R11U781_HOMELISTINGRV_OFF`.

The home object every importer's copy binds its loop variable to is the
class listing's own compile of that loop variable. Golden object ids on
the cells:

- b01 (a local of the loop variable's name shadows it): the listing still
  lists its ref_var `succ`; both views of the importer and the elaborated
  listing bind that listed object (golden ref_var#48). Ours minted a second
  ref_var under the first copy's foreach (§ cloneLoopVarHomeObject183) and
  bound every copy to it.
- b02 (no shadowing local): lateTypedefBinding swapped the listing's loop
  variable for an array_var; the original ref_var stays unlisted under the
  listing's foreach (golden ref_var#43) and every copy binds it. Ours binds
  the minted object under the first copy's foreach; the two parents are
  foreach_stmts of one span, which neither comparator tells apart: an
  abstention, bytes unchanged.

The law erases the minted object (its ref_typespec and its own
placeholder) when the class listing lists exactly one unbound ref_var of
that name at that foreach's position, and rebinds every ref_var and ref_obj
bound to it. A trace pass names any object still pointing at an erased one
(parent, ref_obj, ref_var or bit_select actual, ref_typespec actual): none
on any B cell in four modes.

Cases (tests/probe/r11u781repro/cases/B, all four modes STRICT_EQUAL, from
STRICT_NOTEQUAL on the base): b01, b04 (two importers), b05 (a dotted list),
b06 (an int local over `vals[i]`), b09 (two loops over one name in one
method), b11 (one name in two methods), b12 (two specializations of a
parameterized class), b13 and b14 (a local shadowing a fixed-size array's
loop variable, the 777 verifier's l06 and l13 shapes). Residues
(tools/probe/r11u781repro/cases/B): b08 (`foreach (m[i, j])`: both loop
variables bind the listing's objects as in golden; uhdm-cmp fails earlier
on `int m[4][4]`), b10 (a nested foreach reusing the name: our copy lists
the outer loop variable in the inner foreach, a defect of the base before
the home object).

## § leftNetClsScopedTdPlaceholder781

src/ParamEmit.cpp, emitOne9's leftover-net branch (§ pkgDupSignalLeftoverNet451).
Switch `R11U781_LEFTNETCLSTD_OFF`.

A leftover net whose type is written as a scoped name of a typedef of a
class (`C::td` or `pkg::td`) is typed by an unsupported_typespec named with
the written text, spanned from the type's start to the end of the `::`
(`types::` 11:5-11:12; UVM `uvm_resource_types::` 1694:3-1694:23), the
importing package its instance, unparented. It is the package-net form of
§ impNetClsScopedTdUnsupported768 (the importing module's copy).

Pairs: R/r01 (a class-scoped typedef of a specialization) and r04 (of a
plain class), STRICT_EQUAL in four modes, against r09 (a scoped class name,
no typedef: golden class_typespec `up::res` over `up::`, equal and
unchanged), r06 (the typedef unscoped: golden the typedef's
class_typespec), r10 (a scoped typedef of int: golden the int typedef) and
r07 (one import path, no leftover net: equal, unchanged). r05 (a
package-scoped typedef of a class) shows the placeholder in golden too;
the cell differs earlier (golden lists `up::rq` as a logic_var, residue).

Key count above golden and the base: r08 (the local inside a begin block).
The key `unsupported_typespec 'types::rq_t' 12:7 ^-` reads golden 4, base 6,
ours 8 (whoref on the four-mode cells, nd ids):
- golden's 4: the two leftover nets cp::rq (#110, #113) and the module's
  two copies work@top.rq (#117, #120);
- the base's 6: the module's two copies and the four in-begin class_var
  copies bp/cp::comp::new::rq, which golden parents at their ref_typespec
  and ends at `::` (12:14) where the base leaves them unparented and ends
  at 12:18: the base's surplus, a residue of the base;
- the law's 2 (#24, #88): the leftover nets cp::rq, golden's #110 and #113.
No boundary lets the law abstain there: golden types those two nets with
the placeholder. Named residue.

## § leftNetArgFoldedRange781

src/ParamEmit.cpp, inside § leftNetArgInImporter771v. Switch
`R11U781_LEFTNETARGRANGE_OFF`.

The next head of the 8 rows once `rq` was typed: the leftover net
`__tmp_rsrc__` of `uvm_resource#(uvm_bitstream_t)` (uvm_resource_defines.svh
53), its type argument's typedef copy `uvm_pkg::uvm_bitstream_t` with
`[UVM_STREAMBITS-1:0]` (uvm_object_globals.svh 61): golden constant 4095 at
61:23-61:37, ours the operation. The copy now takes the ranges of the
importer's clone it aliases (771v's), which ours already folds, when a
bound's kind differs. Golden folds every bound form measured (F/f01
`[W-1:0]`, f07 `[W*2-1:0]`, f08 a localparam on a bit typedef, f06
`$bits`); f02 `[4095:0]` has nothing to fold: bytes unchanged. The F cells
differ later (the importing module's implicit net of the type argument,
cause N, or a type_parameter full name in f04 to f08): residues under
tools/probe/r11u781repro/cases/F.

## The rows after the laws (final.bin)

9 of the 21 read CMP_EQUAL STRICT_EQUAL: uvm_messaging_example,
uvm_priority_arbitration, uvm_priority_grab_lock (cloneHomeIsListingRefVar781);
uvm_generation_seq_persistence, uvm_generation_seq_poly,
uvm_generation_seq_randomization, uvm_overriding, uvm_test_init,
uvm_vif_config_db (leftNetClsScopedTdPlaceholder781 and
leftNetArgFoldedRange781). Open:

- cause N (5 rows: ef_vif_config_db, id_register, use_models_bidir_get_put,
  bidir_item_done, unidirectional): golden lists an implicit logic_net
  `uvm_integral_t` (53:17, vpiNetType 1, no typespec) in the interface or
  module importing the package. On the cells (scratch, for pass 783): it is
  the name of the one type argument of a LEFTOVER net `G#(x) n` (the
  two-path import chain), read as a delay; a single import path gives none
  (cells with one import of up, an interface importer, a package variable,
  a keyword argument, an in-body method: none in golden).
- the net's full name (3 rows): golden's hdl_top (`import
  uvm_pkg::uvm_config_db` inside an initial block) lists about 188 package
  nets the references bind; ours lists 2 there and binds hvl_top's copies.
  Not reproduced on a cell yet.
- cause C (2 rows): CMP_EQUAL, STRICT_NOTEQUAL type at `edges_t` 443:23.
- uvm_ac_config_db: CMP_EQUAL, STRICT_NOTEQUAL actual at uvm_reg_map.svh 2245.
- uvm_param_vif_config_db: uvm_misc.svh 162 `len`.
