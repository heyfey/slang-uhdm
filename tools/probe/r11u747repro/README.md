# Pass 747 (implementer): the UVM chain of `uvm/uvm_files` and BuildUVMPkg

Base: head 8333cafb5 plus pass 744's implementer patch (local commit, the
sources pass 744 landed with). Round one held four laws (causes 6 and 5); the
master verified them on held-out cells and sent the pass on along the chain.
Round two adds causes 7 to 10 and names cause 11. No independent verifier had
run on round two when this README was written.

## The causes, in the order the two rows meet them

| # | cause | first met on | state after this pass | evidence |
|---|---|---|---|---|
| 6 | a hierarchical name built by a token paste whose LEFT operand is a macro actual (`` `define M__TABLE_Q(Q) Q``.value ``, uvm_resource_pool.svh) | uvm/uvm_files (macros) | fixed (round one), § argLedPasteRun747 | cases/P |
| 5 | a local `C::T all[int]` where `T` is a class typedef of a queue of class handles (`uvm_resource_types::rsrc_sv_q_t`), and the flat `C::T svq;` | both rows | fixed (round one), § clsTdUnpackedNoClaim747, § clsTdUnpackedElemAssocVar747, § clsTdUnpackedNoDimLocalFlat747 | cases/C |
| 7 | a class method formal whose default names a parameter of the enclosing package by its simple name (`report_summarize(UVM_FILE file = UVM_STDOUT)`) | both rows, 135 sv-tests rows | fixed, § pkgParamDefaultIsRef747 | cases/D |
| 8 | `design > package(uvm_pkg)` with nothing on golden's side (the 21 rows on Surelog's bundled UVM, then both rows): the return-name copy of `uvm_lru_cache::keys` (`function uvm_lru_cache::optional_keys uvm_lru_cache::keys();`, base/uvm_lru_cache.svh) stamped the package on the class's typedef listing; the Return placeholder of the out-of-body definition lacked the package; the class-body prototypes of `keys` (`extern virtual function optional_keys keys();` and uvm_cache's `pure virtual` one) were bound to the definition's placeholder | both rows, 21 sv-tests rows | fixed, § oobRetPlaceholderHomePkg747, § retNameCopyKeepsPlaceholder747, § externProtoBareTdRet747 | cases/R |
| 9 | the same signature again: `uvm_phase::edges_t` (`typedef bit edges_t[uvm_phase];`) stamped with the package by the locals of out-of-body methods (`edges_t visited;`) and by `uvm_phase::edges_t edges;` in uvm_phase_hopper's out-of-body tasks | both rows | fixed, § oobLocalClassArrTdIsRefVar747, § scopedClassArrTdLocalIsClassVar747 | cases/O |
| 10 | the listing of `edges_t` itself: a class typedef keyed by a class name | both rows | fixed, § clsTdAssocNameKeyIsSize747 | cases/K |
| 11 | `function process uvm_process_guard_base::get_process();`: golden's Return is a ref_var over `unsupported_typespec (process)`, ours a class_var over a class_typespec; the class member `process m;` is golden's logic_var, ours a class_var | both rows (next first divergence) | named, not fixed. Minimal source: a class with `process m; extern function process gp();` and `function process c::gp(); return this.m; endfunction` (out of body), against its in-body twin, both not equal in the base | below |

Cause 8 is ours, not the harness: the comparator stops where `typespec::Compare`
reaches the package through `Instance` on one side only (SafeCompare with a
null left sets only the right failure, so the head prints the package with
`LHS: <null>`). The reduction needs no UVM: tests/probe/r11u747repro/cases/R.

Key distance (parent-free idlist keys, golden-only + ours-only), default mode:

| row | base | round one (6, 5) | + cause 7 | + cause 8 (copy, placeholder) | + cause 9 | + cause 10 | + cause 8 prototypes (final) |
|---|---|---|---|---|---|---|---|
| uvm/uvm_files | 891 | 716 | 711 | 708 | 607 | 597 | 582 (278 + 304) |
| BuildUVMPkg | 596 | 584 | 579 | 576 | 475 | 465 | 450 (212 + 238) |

Neither row converts in this pass; both now stop at cause 11.

## The laws of round one

### § argLedPasteRun747 (R11U747_ARGPASTE_OFF layout, R11U747_ARGPASTETEXT_OFF text)

slang pastes `` Q``.value[I] `` by concatenating every following token with no
trivia into the paste, and gives each resulting token the LEFT token's location
plus a running offset. When the left token is a macro actual, the run's tokens
sit in the actual's MacroArg buffer at offsets past the actual's written text.
Surelog substitutes the actuals and drops each `` `` ``: golden lays the
expansion text at the call's columns. The law records, per argument buffer led
by such a run, the tokens slang placed (buildMacroExpansions), maps a run token
from the buffer's first token plus its offset, rebuilds the text from the
recorded tokens, and ends the formal's replacement at the run's end.
Abstains (the run is left to the base's reading): a single backtick (a macro
use) in the run, a quote, a backslash or a comment adjacent to it, and an
actual written with blanks (residues p10 p21 p22 p23, all with the base's
bytes, in both modes).

The master's held-out cell y02 line 16 is the residue p10: an actual with
blanks inside the run (`` `IDX(d, i + 2'd1) ``). Golden follows the same rule
there (the pasted text, blanks included, laid at the call's column; later
columns move by pasted length minus written call: p10 `rq.value[i + j]` at
5:14-5:29, `i` 5:23, `j` 5:27, the `&` operand 5:32-5:36). Ours abstains
because the second actual inside the run has an expansion record of its own
that the one replacement would have to absorb; the law does not yet do that,
so p10 and y02 line 16 keep the base's columns.

### § clsTdUnpackedNoClaim747, § clsTdUnpackedElemAssocVar747, § clsTdUnpackedNoDimLocalFlat747

Unchanged from round one (CLSTDUNPACKED, CLSTDASSOC, CLSTDFLAT): a class
typedef of a named type with an unpacked declarator dimension leaves the
`Owner::td` spelling unresolved and never claims its target's slot; an
associative local over it is an array_var with a class_var element; a local
with no declarator dimension over it is a flat class_var on the placeholder.
Residues c05 c14 c15 c19 c20 c21 c27.

The master's flag on y03: at round one the reached keys `constant '' 0:0
^range ''` (golden 7, base 7, round one 9) and `ref_typespec '' 0:0
^array_typespec ''` (golden 4, base 3, round one 5) stood above golden. On the
final binary the second reads 4, golden's count; the first reads 8. The one
constant above golden is the `0` of the 4:19 range of a copy of the `q_t`
listing that ours (and the base) parents under the class member `owner::mine`
(`q_t mine;`), the class-member family of residue c27; golden binds the
member to the listing itself. No object of this pass stands there.

## The laws of round two

### § pkgParamDefaultIsRef747 (R11U747_PKGPARAMDV_OFF)

A class method formal whose default names a parameter of the enclosing
package by its simple name: golden writes a ref_obj named as written (`SO`),
full name `<subroutine>::<formal>::SO`, parented at the io_decl (or at the
operation it stands in), spanned at the name. It is BARE (no vpiActual) in
every in-class listing (pure virtual, virtual with a body, static,
constructor, task, parameterized class, the importer's copy) and BOUND to the
parameter's value constant in a package function and an out-of-body
definition. Same for int, typedef, enum, vector and localparam parameters,
with or without a direction (a typedef or enum formal written without a
direction keeps its default), and inside `+`, `|`, `{}`, `?:`. Ours folded
it to a constant, or wrote nothing. The default is emitted before the
subroutine context is set; the law emits it under the body's context, so
§ pkgParamInClassMethodStaysRef47 and the package-subroutine arm decide the
binding, and a pure virtual prototype (no subroutine symbol) answers the same
question from the prototype's parent scope (LawState `pureDvScope747`).
Already equal and left alone: `p::SO`, an enum member, a class parameter or
constant, a null default, a string parameter, a class in a module. Abstains:
a cast (h20, another fold path), a parameter of an imported package (h24),
a real parameter (h08: what is left is the param_assign's decompile `1.5`
against `1.500000`, older than this pass).

### § oobRetPlaceholderHomePkg747 (R11U747_RETPLACEHOLDERINST_OFF)

§ scopedTdUnsupTsHomePkgInstance83's wall, at the RETURN variable: the
placeholder `unsupported_typespec (Owner::td)` of an out-of-body definition's
return type carries the home package as vpiInstance, the same pointer the
local's placeholder takes (`tsInst`, null in body). k01 k05 against k04.

### § retNameCopyKeepsPlaceholder747 (R11U747_RETCOPYUNSUP_OFF)

A reference to the return name binds a copy of the return variable; where
the function's Return is the class_var over the placeholder, golden's copy is
a class_var named and spanned like it over a placeholder of its own (same
name and span, home package as vpiInstance). Ours made a logic_var bound to
the class's typedef listing, re-parented the listing and stamped it with the
package (the cause 8 head). k07 k08 k09. Abstains: a resolved return
(k03 k06: golden clones the listing under the copy, element reference named
`<copy>::<td>`).

### § externProtoBareTdRet747 (R11U747_PROTOBARETDRET_OFF)

The class-body prototype of an extern function, and a pure virtual
prototype, returning a class typedef of an unpacked array by its BARE name is
compiled from the prototype's own spelling in the class: an inherited
typedef, or the class's own typedef over a named base (§ 166's split), is a
ref_var bound to the typedef's own listing (k02 k09 k11 k13 k15). Ours wrote
the definition's class_var over the placeholder (extern) or a logic_var
(pure). Abstains: the class's own typedef over a keyword base (k12 k14,
golden an array_var over a clone of the listing; k03 k06 also need the
resolved copy above), an inherited scalar typedef of a parameterized base
(k10, a span of the base, not this law's object).

### § oobLocalClassArrTdIsRefVar747 (R11U747_OOBLOCALREFVAR_OFF)

The body of an out-of-body class method is compiled in the package, where a
class typedef is not a data type of the scope: a local declared by the BARE
name of a class typedef of an unpacked array (queue, dynamic, associative
keyed by a type or a class, fixed; any base) is compileVariable's last arm, a
ref_var at the declarator bound to the typedef's listing, which carries no
instance. Subroutine-body and block-item locals, initialized, inherited, the
importer's copy (cases O n01 n03 n04 n05 n08 n09 m02 o01 o02 o04 o07).
Already equal: a scalar typedef (n06), a typedef over a type parameter (o05,
m06 after the law). Abstains: the in-body twin (n02 n10), a declarator
dimension (n07), a formal (n12), a foreach over such a local (o03, golden
types the loop variable with a placeholder named after the local), a string
element listing (o06).

### § scopedClassArrTdLocalIsClassVar747 (R11U747_SCOPEDLOCALCLSVAR_OFF)

The same local written `Owner::td`, over a class typedef that keeps its own
listing (§ clsTdUnpackedNoDimLocalFlat747 takes the others), in an
out-of-body method or in a class that is neither the owner nor derived from
it: a class_var at the declarator bound to the listing, no instance (UVM
`uvm_phase::edges_t edges;`; c20 of round one is this shape). Cases O n11
s01-s07 s11; s10 (scalar) was already equal. Abstains: the owner's own
in-body method (s08, golden keeps the array_var) and a three-part name in a
module function (s12).

### § clsTdAssocNameKeyIsSize747 (R11U747_CLSASSOCNAMEKEY_OFF)

A class typedef whose associative dimension is keyed by a NAME (its own
class, another class, a typedef, a type parameter, `p::k`) is listed by
Surelog as the sized dimension `[0 : name - 1]`: the range at the name, `0`
unlocated, and an operation vpiSubOp at the name over a ref_obj named as
written (full name `<class>::<td>::<name>`, no actual) and an unlocated
int constant 1; no associative marker, no index typespec. Cases K v01 v02
v05 v06 v07 m05; a class member written with the same key was already equal
(v04). Abstains: a package-homed typedef (v03, another shape).

The clause table is CLAUSES. Every case under tests/probe/r11u747repro is
STRICT_EQUAL in both modes (68 grid cells of round two, both modes, no cell
that was equal in the base changed); every residue under
tools/probe/r11u747repro/cases reads as its row in the table above. With
R11U747_OFF set, every grid cell of round two gives the base's bytes in both
modes.

## Predicted movers of the gate (written before it ran)

The gate's base is the committed baseline, so pass 744's probe cases and
Surelog rows read as conversions again; this list is what this pass moves.

- probe: only-fresh for the 112 cases under tests/probe/r11u747repro (44 of
  round one, 68 of round two); the 11 older conversions and the i01 change of
  round one again; possibly further older class-typedef or class-default
  cases converting under the round-two laws (not predicted by name).
  Regressions 0.
- surelog: BuildUVMPkg stays NOT_EQUAL in both modes (cause 11); no
  conversion of this pass; regressions 0.
- svtests: no conversion (every UVM row reaches cause 11 or another later
  cause); regressions 0.

## Measured (gate `probe surelog svtests` on the final binary, exit 0)

- probe: regressions=0 conversions=38 changes=3 only-fresh=233. The 233 are
  the 112 cases of this pass and pass 744's; the 38 conversions and 3 changes
  are those of round one (pass 744's 27 and 2, this pass's 11 and i01). No
  older case moved under the round-two laws.
- surelog: regressions=0 conversions=7 (pass 744's). BuildUVMPkg stays
  NOT_EQUAL in both modes (cause 11).
- svtests: regressions=0 conversions=0 changes=0.
- content scan against the control sweep of 8333cafb5: outside pass 744's
  308 rows, 136 rows moved: the 112 cases of this pass, the 12 older probe
  rows above, and 12 UVM rows that stay NOT_EQUAL (BuildUVMPkg in both modes,
  uvm/uvm_files, generated/uvm-examples/apb_protocol_monitor and the eight
  generated/uvm_classes_2 rows), as in round one.

## The UVM rows of the sv-tests stage

172 rows compile the UVM library: 6 BOTH_REJECT, 9 SURELOG_ONLY, 1 TIMEOUT
and 156 DIFFERENT. First divergence (uhdm-cmp) of the 156:

| first divergence | base (control) | round one | round two |
|---|---|---|---|
| cause 6, `hier_path (rq.value[iter])` | 155 | 0 | 0 |
| cause 7, `report_summarize::file::UVM_STDOUT` | 0 | 135 | 0 |
| cause 8, `design > package(uvm_pkg)` (Surelog's bundled UVM) | 1 | 21 | 1 (generated/uvm-examples/uvm_param_vif_config_db, another stamp, not decoded) |
| cause 11, `get_process` Return (ref_var in golden) | 0 | 0 | 128 |
| a class_var `<class>::_local_report_object_` in the user's classes (rows on Surelog's bundled UVM: 20 generated/uvm-examples, 4 generated/uvm_classes_0 to 3, 1 generated/easyUVM, 2 testbenches) | 0 | 0 | 27 |

None of the 172 rows reads EQUAL.
