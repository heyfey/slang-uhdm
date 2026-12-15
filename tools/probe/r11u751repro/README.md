# r11u751repro: seven laws on the bundled-UVM chain

Pass 751 continues the bundled-UVM chain after pass 747 (base: pass 747 round
two over da0f33232). Each law is one rule of Surelog v1.96's output. Each is
proven on golden pairs in both modes (`-parse` and `-elabuhdm`), and in both
builtin modes for the builtin class law. Every cell gives the base binary's
bytes with `R11U751_OFF=1` (276 cell and mode runs, all byte-identical).

| Law | Switch | Probe cases |
|---|---|---|
| § builtinClassOutsideClassIsUnsup751 | `R11U751_BUILTINCLSUNSUP_OFF` | `tests/probe/r11u751repro/cases/B` |
| § macroDeclSortsAtExpansion751 | `R11U751_MACROEXPKEY_OFF` | `tests/probe/r11u751repro/cases/M` |
| § droppedCallThisArg751 | `R11U751_DROPTHISARG_OFF` | `tests/probe/r11u751repro/cases/T` |
| § scopedTypeParamIsUnsup751 | `R11U751_SCOPEDTPUNSUP_OFF` | `tests/probe/r11u751repro/cases/S` |
| § clsTdRefFormalRetNoStamp751 | `R11U751_CLSKEYREFSTAMP_OFF` | `tests/probe/r11u751repro/cases/G` |
| § shadowFormalClsElemMemberDrill751 | `R11U751_SHADOWDRILL_OFF` | `tests/probe/r11u751repro/cases/F` |
| § clsTdImpVarIsBareLogic751 | `R11U751_CLSTDIMPVAR_OFF` | `tools/probe/r11u751repro/cases/Q` |

The clauses and their cases are in `CLAUSES`. Cases under
`tools/probe/r11u751repro/cases` are the evidence that is not a probe case:
- the builtin-on cells, which need Surelog without `-nobuiltin`;
- the abstentions;
- the cells that differ for another cause.

## § builtinClassOutsideClassIsUnsup751

A subroutine compiled outside a class body may name a class of the builtin
package (`process`, `semaphore`, `mailbox`, `mailbox #(T)`) as its return
type or as a formal's type. Such a subroutine is:
- a package function or task;
- a module function;
- a `$unit` function;
- an out-of-body method definition.

Surelog does not find the class from there.
- **Return.** The Return is a `ref_var` over an unparented
  `unsupported_typespec`. The placeholder is named as written (the class name
  alone) and spans the name token. Its vpiInstance is the package in a
  package, and none in a module or `$unit`.
- **Formal.** The io_decl's typespec is the same placeholder.
- **Return-name copy.** A reference to the return name (`clear =
  m_target_process;`) binds a `ref_var` copy over a placeholder of its own.
  That placeholder is parented by the copy's ref_typespec and stamped with the
  package.

Inside a class body the name resolves, and golden equals the base there:
members, static members, queues, body locals and formals, the extern
prototype, and module variables.

This is the UVM `function process uvm_process_guard_base::get_process();`
(cause 11 of pass 747), and `clear` in the same class.

With `-nobuiltin` Surelog resolves the name nowhere. The class-body cells
then differ for that other reason, so they are evidence only
(`tools/probe/.../cases/B`, run without `-nobuiltin`).

## § macroDeclSortsAtExpansion751

`includeExpandedKey` (the source-order key of § oobCtorHoistSourceOrder403
and § hoistPoolSourceOrder240) used to give a declaration that a macro
expands the macro buffer's key. A macro buffer has no includer, so that key
sorted after every file.

Surelog orders by the flattened (preprocessed) text, so the declaration sits
at the macro's use. The key is now the expansion point's, with the place
inside the expansion as the last step.

Golden lists the `_local_report_object_` that `uvm_info / `uvm_fatal declare
in `uvm_component::new` between that constructor's own locals. This was the
first divergence of 27 sv-tests UVM rows (easyUVM, uvm-examples,
uvm_classes_0..3, two testbenches).

## § droppedCallThisArg751

§ droppedCall14 is a method call on a receiver typed by an unspecialized
type parameter. When its actual is `this`, the call is kept, and the actual
is an unbound `ref_obj` named `this`. Its full name sits under the argument
prefix, and it is the same in statement and expression position.

Before this law, the whole call fell back to the bare receiver reference.
UVM: `m_context.process_guard_triggered(this);` in
`uvm_process_guard::do_trigger`.

Abstains (named residues, base bytes): a literal or `null` actual, and an
assignment of the call (`t05`, `t06`, `t08`).

## § scopedTypeParamIsUnsup751

A type written `C::T`, where T is a type parameter of class C, is never
resolved by Surelog. Its class-scope lookup and the repair map of
bindTypedefs_ know typedefs only.

- **Formal.** In every listing, the io_decl is typed by an unparented
  `unsupported_typespec`:
  - it is named `C::T`;
  - it spans `C::`;
  - its vpiInstance is the home package on an out-of-body definition in a
    package, and none elsewhere.
- **Return.** The Return is a `class_var` over the same placeholder, in the
  extern listing too. § tpProtoRetDefaultTs432 now stands aside for that
  spelling.

UVM: `function uvm_process_guard::new(string name, uvm_process_guard::T
ctxt);` and `get_context`.

Abstains (residues):
- **Locals** written `C::T` (`s05`, `s09`). The typespec is the placeholder
  as well, but golden keeps the resolved variable kind out of body and writes
  a class_var in body. No row needs these yet.
- **A string or class default, a module class and a specialized class**
  (`s07`, `s08`, `s10`, `s11`). These carry other differences that are older
  than this pass.

## § clsTdRefFormalRetNoStamp751 (round two)

The package stamp on `uvm_reg_frontdoor::m_guard_t` (129 rows and both
target rows in round one). A bisect of every law switch (`R11U1_OFF` to
`R11U760_OFF`) on BuildUVMPkg still wrote it, so no law writes it: it is the
reference-site stamp of § sharedTdRefNoRestamp9's formal site (site 3), which
keeps the stamp for the `ClassKeyTs` cell (a class-scope typedef whose object
is a class_typespec). The reduction found why round one's cells did not show
it: § classKeyTsScopeOwner35 resets the stamp on the class's representative
typedef, and in those cells `g_t` was the representative because the user
class's name sorted before the generic class's (`fd` < `pg`). With the user
class renamed (`zfd`), `g_t` is a clone in the generic class's typedef group
(as `uvm_reg_frontdoor` > `uvm_process_guard`), and the stamp shows.

Golden, by the pairs (cases G):
- bare: an out-of-body formal typed by the own typedef (g01), a task formal
  (g03), an inherited typedef (g04), a second typedef of a plain class (g06),
  the return written `zfd::g_t` (g05, tools);
- stamped: when a package-level typedef names the same class or its generic
  class (g07 a specialization, g09 a plain class: Surelog shares the object
  with the package listing), and an out-of-body constructor local written
  `D::g_t` (g08, site 4, not this law's).

The law removes the stamp at the formal and the return site for `ClassKeyTs`
and abstains where a package typedef names the class. Ours already wrote the
bare object for the representative (g10) and for the self-scoped formal
(g02, tools; other differences).

## § shadowFormalClsElemMemberDrill751 (round two)

`foreach (this.blks[blk_])` in out-of-body `uvm_reg_block::get_blocks(ref
uvm_reg_block blks[$])`. § foreachShadowFormalWins22 binds the loop variable
through the shadowing formal; golden then drills the formal's CLASS element by
the same name, as § formalClsElemMemberDrill449 measured for the import
clone: a property of that name in the element class wins (f01 the own class,
int_var by the property's `int unsigned` index; f07 a string index; f05
another class with that property, tools). An element class without it keeps
the formal (f06, t33d's shape). The in-body method has no package copy (f03,
tools). The drill starts at the formal, so a compilation-unit import of the
home package does not withhold it (§ classPropUnitImport21's gate is for the
bare and `this.` property routes): f08 and f09 (tools; the import leaves an
older class_defn difference) bind the property's index typespec with the
import, f10 without it, and f11 (the unshadowed `this.` spelling) keeps the
int_var fallback. This half was found by the first gate of round two:
SimpleUVM (both modes) and Scoreboard (default), which import uvm-1.2's
uvm_pkg at $unit, left CMP_EQUAL because the drill took the fallback; uvm-1.2
declares `int unsigned blks[uvm_reg_block]`, and golden binds the class_var
to the index's class_typespec. The gate was stopped, the half added, and the
three rows read STRICT_EQUAL again before the gate was run anew.

## § clsTdImpVarIsBareLogic751 (round two)

`uvm_resource_types::rsrc_q_t rq;`, a local of the out-of-body
`uvm_component::new`, listed in the class that imports uvm_pkg (31 rows: the
$unit or module class deriving from a UVM component). The class's copy of an
imported package variable (§ classInheritsContainerImports23) is a logic_var
with no typespec when the declared type is a class-scope typedef: a package
variable or a constructor local, of a class, an int or a specialization,
written scoped, bare (own class) or inherited, in a module class, a $unit
class or a class deriving from none (cases Q, all in tools: the cells carry
other, older differences). A package typedef keeps the typed copy (q01, q06).
An unpacked array of such a typedef abstains: golden keeps the array_var and
re-kinds its element (q04 `l_scoped_arr`). Residue: q01's `rt::it
pv_scoped_int` (a package variable of a class int typedef) is missing from
ours' class copy altogether (golden a logic_var); the package listing does not
hold it, so this law cannot reach it.

## Parent comparison

The strict comparator was run with `--parent` on every cell. No object these
laws write lacks the parent golden gives it. The parent residues that remain
were all there in the base (the type parameter's default typespec, the
out-of-body constructor locals' typespecs, a queue member's class typespec,
an import typespec), and the base read them too wherever it reached them.

## Chain

Key distance, parent-free, golden-only + ours-only:

| step | uvm_files | BuildUVMPkg |
|---|---|---|
| base (747 round two) | 278+304 = 582 | 212+238 = 450 |
| + builtin class Return and formal, + macro expansion key | 270+296 = 566 | 204+230 = 434 |
| + return-name copy | 268+294 = 562 | 202+228 = 430 |
| + this actual | 264+294 = 558 | 198+228 = 426 |
| + scoped type parameter | 252+282 = 534 | 186+216 = 402 |

Round one ended at a package stamp that only ours writes, on the class
typedef listing `uvm_reg_frontdoor::m_guard_t`. Round two (over 2220eacb1,
which holds pass 747 as verified and pass 749) took it and the next two
causes. The measure is the comparators' first divergence on the 156 sv-tests
UVM rows (all of them build uvm_pkg) and on BuildUVMPkg:

| step | 156 UVM rows by first divergence | BuildUVMPkg (both modes) |
|---|---|---|
| round one, on the head | 128 decompile (`m_guard_t` stamp), 27 `logic_var (rq)`, 1 `package uvm_pkg` | `m_guard_t` stamp |
| + § clsTdRefFormalRetNoStamp751 | 124 `int_var (blk_)`, 31 `logic_var (rq)`, 1 | `int_var (blk_)` |
| + § shadowFormalClsElemMemberDrill751, + § clsTdImpVarIsBareLogic751 | 124 `array_var (find_blocks_cache)`, 31 `class_typespec (uvm_resource)`, 1 | `array_var (find_blocks_cache)` |

The 1 is `generated/uvm-examples/uvm_param_vif_config_db`, which has headed
at the uvm_pkg package object since round one.

The next causes, named and not taken:
- **find_blocks_cache** (124 rows, both target rows, uvm_files): a
  subroutine-local array of two unpacked dynamic dimensions (`static
  uvm_reg_block find_blocks_cache[string][$];` in `uvm_reg_block::find_blocks`).
  Golden writes an array_var of array_var with the element variable; ours a
  logic_var. Minimal cell: a package function's `int cache[string][$];`
  (golden array_var plus int_var, ours logic_var). In-body and out-of-body
  methods, automatic and static are alike. `int cache[$][$]` already gives the
  array_var and differs only in the element kind (golden int_var, ours
  logic_var). A class property `int cache[string][$]` is missing from ours
  altogether.
- **uvm_resource** (31 rows, after rq): golden has a parentless
  `class_typespec uvm_resource` (with `T` bound to `uvm_integral_t`) that ours
  lacks. It types the hoisted macro local `__tmp_rsrc__` (a uvm_resource
  macro expanded in an out-of-body constructor), class_vars that golden lists
  under uvm_pkg.

No independent verifier has run on this pass yet.
