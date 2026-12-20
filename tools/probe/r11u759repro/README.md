# Pass 759 (r11u759): the UVM chain after pass 758

Base: the pushed head a64f940fb plus pass 758 as delivered (a local base
commit, never pushed; base binary = that tree's build). It does not hold
the verifier's two fixes of pass 758 (`ctorLocalAbstain758v`,
`localShadowsPropBinder758v`). This pass does not touch those functions.
Every "base" below is that binary.

The measure is the comparators' chain on BuildUVMPkg (both gate modes) and
the 156 UVM sv-tests rows: first divergence, minimal cell, golden pairs,
scratch build, next. No Surelog run on a UVM row; every row's golden comes
from the cache.

Every cell ran in four modes (without and with the builtin package, parse
and elaborated listing), with `--parent` checks and every exit status read.
Surelog's logs are free of `ERR:` and `SNT:`. Every law has these cells:

- a cell with the class instantiated in a module (a handle and `new`);
- a constructor cell;
- a cell with a local, parameter or variable named like a class property
  (cases/L).

No independent verifier has run on this pass yet; the master assigns one.

Item 3 of the brief (the `class_typespec (uvm_resource)` group of 35 rows)
was moved to pass 760 during this pass. No law here touches the span of a
specialization's class_typespec. The span grid this pass measured before
the move is under tools/probe/r11u759repro/cases/SP, as evidence only:

- golden spans a named class_typespec of `res#(int) x` at the class name
  alone (start + name length, also through a macro: sp01, sp10, R r01,
  r02);
- an unnamed one (subroutine locals) spans the whole type (sp02, sp03,
  sp05, equal on the base).

§ pkgVarTsParent759 removed the base difference R r01 and r02 hit first.
They now read that span as their first divergence.

## The laws

| Law | Switch | Cases |
|---|---|---|
| § clsParamTdCopy759 | `R11U759_CLSPARAMTD_OFF` | tests/probe/r11u759repro/cases/G, P, L (l03, l12, l13) |
| § clsScalarTdDeclCopy759 | `R11U759_CLSTDDECL_OFF` | tests/probe/r11u759repro/cases/H, L (l04, l06, l14) |
| § scopedTdUnsupArrayElemInst759 | `R11U759_SCOPEDARRINST_OFF` | tests/probe/r11u759repro/cases/V, L (l09, l11) |
| § pkgVarTsParent759 | `R11U759_HOISTTSPARENT_OFF` (named after its first reach, the hoisted constructor locals) | tests/probe/r11u759repro/cases/S, L (l10) |

The clauses and their pairs are in CLAUSES.

`R11U759_OFF=1` gives the base binary's bytes on all 160 cells of the grids
and on the five probe cases of passes 432 and 474 named below, in all four
modes. None of the laws adds a step before the save.

### § clsParamTdCopy759 (src/UhdmExporter.cpp, emitClassParameters)

Cause 1 of the chain: BuildUVMPkg's head and the head of 120 rows,
`localparam config_mode_t CONFIG_DEFAULT = CONFIG_CHECK_NAMES;` in
uvm_component. Take a class value parameter typed by a bare typedef name
whose listing is a bit/logic/int-like typespec of the class itself, of a
package, of `$unit` or of a module. Golden binds a fresh copy of the
listing to it:

- named by the typedef, at the listing's span, parented at the parameter;
- with a Typedef_alias ref named `<parameter>::<typedef>` that binds the
  listing;
- for a literal, another parameter, an expression or an enum constant
  alike;
- the copy keeps the listing's vpiInstance only when that instance is a
  package (g08, g25, g40), and has none otherwise (g37, g38);
- a literal's fold constant binds the same copy.

A typedef of another class (base g07, outer class g39) binds the listing,
and so do a struct (g06), an enum typedef of the class (g15) and an alias of
an alias (g18). Not reached:

- the class-scoped spelling `c::m_t` (g16, golden's copy is unnamed);
- a listing not yet named when the parameter is written (g19, g30, g33:
  the law abstains);
- a module localparam (g09, the base's parent difference).

Enum-typed cells (g14, g15, g34, g35, p01, p03, p05) are equal only in the
builtin modes. The nobuiltin parse lists no class enum typedef (the
base's), so they stay under tools/probe.

### § clsScalarTdDeclCopy759 (src/TypeEmit.cpp, bareScalarTypedefVarTs)

Cause 2: after cause 1 the head was `ref_typespec (config_mode_t)`, the
alias of a method's declaration. A subroutine's return variable, formal or
local typed by an own-class bit or logic typedef binds a per-declaration,
parentless copy whose alias ref is named by the bare typedef (h02, h04,
h08, h09, h10, h17, h22, l06, l14). Boundaries:

- a class property, a base-class typedef and a struct typedef bind no copy
  (h07 and h12 fail elsewhere first; h14 is the base's);
- int and byte typedefs are already per declaration (h15, h18);
- out-of-body definitions bind no copy: an out-of-body local is a ref_var
  (h03), an out-of-body return is a class_var (h01), and an out-of-body
  formal binds nothing (h24);
- an in-body constructor local is the base's (l04).

### § scopedTdUnsupArrayElemInst759 (src/TaskFuncEmit.cpp four sites, src/TypeEmit.cpp)

Cause 3: after cause 2 BuildUVMPkg read `package uvm_pkg ... RHS: <null>`.
That is a pointer to the package that golden has and we lack. Here it was
the vpiInstance of the unsupported_typespec of
uvm_component::apply_config_settings'
`uvm_resource_types::rsrc_q_t all[string]`. Take an unpacked-array local
(associative, queue, fixed, dynamic) whose element is a class-scoped
typedef that degrades to the placeholder (`classScopedTdDeclTsUnsupported11`).
Its element placeholder carries the same instance as the scalar local's
(`scopedTdUnsupTsHomePkgInstance83`):

- the home package in an out-of-body method or task and in a package
  function (x_oob_*, x_oobtask_aa, x_pkgfn_aa, l09);
- nothing in an in-body one (x_inb_*, l11).

The four array sites substituted the placeholder after the stamp, and so
dropped it. Residues where the base fails first:

- x_modtask_aa, a module task with `p::rt::...`;
- x_oob_one_aa, a body of one declaration, where golden lists the element
  class_var among the function's variables;
- x_oob_imp_aa, the import copy's `this_type`;
- l08, an out-of-body constructor local that becomes a ref_var.

### § pkgVarTsParent759 (src/ParamEmit.cpp, emitPackageVar)

Cause 4, found as the base difference R r01 and r02 hit first (item 3),
and on BuildUVMPkg's path: `uvm_cmdline_proc` (50315) and the hoisted
`clp` (37794). In golden, the typespec compiled for a package listing
variable is parented at the variable, for both:

- the package's own variables: s16 class handle, s17 `bit`, s18
  initialized, s22 kinds, s27 named like a class property;
- the hoisted locals of an out-of-body constructor: s01, s02, s04, s05,
  s06, s10, s12, s14, s19, l10.

An out-of-body function or task hoists nothing (s03 and s07 are the
base's). A `$unit` variable is the base's (s25). In an importing module's
copy, golden parents a keyword typespec but leaves a class handle's
class_typespec parentless (s20, s26). The law follows that; those cells stop
first at the base's import_typespec parent. A typedef name binds a listing
object and is not reparented (s08, s23: golden writes a per-declaration copy
there, a residue). An unpacked array's element variable keeps the base
(s09, s24).

The law parents only keyword typespecs (bit, logic, int, integer, byte,
shortint, longint, string, real, shortreal, time, chandle; s22, s31) and
the package listing's class handles. The first gate on a build without that
restriction read three probe regressions on pass 432's cases (r11u432repro
EB eb07 and eb10, v11u432repro VE ve05; EQUAL to STRICT_NOTEQUAL on
fullname, 4). There an anonymous enum typespec shared by the declarators
`X, Y` was parented at the first declarator. Golden parents it at an
enum_var too (s29), but the comparator's fullname then moves, so the law
abstains on enums (s29 and s30 stay as evidence). That gate also converted
v11u432repro VE ve08, an enum package variable, which keeps the base's
verdict with the abstention. It moved v11u474repro VR vr03 (`logic
[S::w-1:0] pv`, a package vector) from fullname 3 to 2 (a change, still
STRICT_NOTEQUAL on fullname). The law still reaches vr03.
shortreal and chandle variables differ first at a typespec golden does not
write, which is the base's (s28).

## The chain

| Step | BuildUVMPkg first divergence (both modes) | 156 UVM rows |
|---|---|---|
| base | `ref_typespec (uvm_component::CONFIG_DEFAULT)` 44210:28 | 120 there, 35 at `class_typespec (uvm_resource)` 53:3, 1 at `package uvm_pkg` |
| + clsParamTdCopy759 | `ref_typespec (config_mode_t)` | 120 / 35 / 1 |
| + clsScalarTdDeclCopy759 | `package uvm_pkg` RHS null | 119 at `package uvm_pkg`, 35, 2 at a design net (16.2 assert/assume) |
| + scopedTdUnsupArrayElemInst759 | `constant` 47752:48 (uvm_component::get_recording_enabled) | 118 at `constant` 3426:48, 35, 2, 1 |
| + pkgVarTsParent759 (final) | `constant` 47752:48 | see the report table |

## The next cause (named, not taken)

`return (uvm_verbosity'(recording_detail) != UVM_NONE);` in an out-of-body
method. Golden folds the enum constant operand of a comparison to a 64-bit
`UINT` constant of its value (vpiConstType 9, decompile the value). Ours
keeps the ref_obj to the enum_const. Cells (tools/probe/r11u759repro/cases/N):

- n01: with a cast;
- n03 and n04: without a cast, values 0 and 100;
- n02: in-body, equal on the base;
- n06: an assignment right-hand side, equal;
- n05: a package function, which fails at a parent first.

## Surelog bugs

None new in this pass.
