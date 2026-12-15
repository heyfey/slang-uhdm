# Pass 741 (r11u741repro): the ten small open rows of the sv-tests stage

Implementer pass, base fc372bdca (branch
`dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`, Surelog and
UHDM v1.96).  Direction in every diff: LHS, `<`, golden = Surelog; RHS, `>` =
ours.

Verdict: two laws, three sv-tests rows converted
(`8.26.6.2--parameter_type_conflict`, `hdlconvertor_std2012_p58`,
`hdlconvertor_std2017_p94`).  The other seven targets are named and left:
three end at a Surelog binding or value that contradicts IEEE 1800-2017
(recorded below with minimal sources), two at a typedef copy in a class
(pass 739's ground), one at slang finding no top module, one at a binding
that contradicts the LRM after three takeable causes.

## Table by cause (census on the control sweep of fc372bdca)

Key distance: object keys (kind, name, line, parent kind) golden and ours
do not share (idlist195, both files, `comm -3`).  `g` = golden-only keys,
`o` = ours-only keys.

| Row | kd (g/o) | First difference (uhdm-cmp / strict) | Cause, chain | Taken |
|---|---|---|---|---|
| hdlconv_std2012 p58 | 3 (2/1) | `$unit` class_typespec MyBaseType: golden at the first typedef's span with a vpiTypedefAlias onto MyBaseT, ours at its own span, no alias | A: a later `$unit` typedef of one class aliases the first (§ unitClsTdAliasFirst741). Chain ends: EQUAL | yes, converts |
| hdlconv_std2017 p94 | 3 (2/1) | the same (same source) | A. EQUAL | yes, converts |
| 8.26.6.2--parameter_type_conflict | 11 (0/11) | ours lists three type_parameters (`work@class_tb.T` twice, `.TYPE`) at the module, golden none | B: Surelog v1.96 no longer leaks an interface class's type parameters into its module (§ ifaceClsTpNoLeak741, takes over pass 514's law). EQUAL | yes, converts |
| 8.26.3--type_access_extends | 2 (2/0) | the formal `val` of the interface class's own method binds a per-formal alias copy `int_typespec (int_t)` 18:36 with vpiTypedefAlias onto the class typedef; ours binds the typedef | a typedef copy in a class: pass 739's ground | no (739) |
| 8.26.3--type_access_implements | 3 (2/1) | (1) the same per-formal copy in `ihello`; (2) `ihello::int_t` as a method formal type: golden binds the typedef `int_typespec (int_t)` 19:11, ours `unsupported_typespec (ihello::int_t)` | (1) is 739's; (2) a class-scoped type name resolution, takeable but converts nothing while (1) stands | no |
| hdlconv_std2017 p190 | 2 (1/1) | the out-of-body return type `C::T` of `function C::T C::f()`: golden binds the `$unit` `typedef real T` (its anonymous real_typespec 1:9), ours `unsupported_typespec (C::T)` | golden contradicts the LRM (below, L1) | no, named |
| hdlconv_std2012 p154_1 | 2 (1/1) | the same (same source) | L1 | no, named |
| hdlconv_std2017 p733 | 0 (148 dump lines) | values only: `top.m1.size` and the ranges sized by it read 1 / [0:0] in golden, 5 / [0:4] in ours | golden ignores the `defparam`s of the separate top module `annotate`; contradicts the LRM (L2) | no, named |
| hdlconv_std2017 p482 | 30 (21/9) | (1) properties declared in clocking blocks listed as module property_decls (work@A.p1 twice); (2) `cb.a` in a property is a hier_path; (3) `assert property (cb.p1)` is a hier_path, ours a property_inst; (4) `assert property (p1)` binds the CLOCKING block's p1 (5:14), not the module's | (4) contradicts the LRM (L3); (1)-(3) are takeable but cannot convert the row | no, named |
| hdlconv_std2017 p737 | 39 (27/12) | design `work@M` vs `unnamed`: slang finds no top module (`type T2` has no default: slang's -Wmissing-top) | slang does not elaborate M; golden elaborates it with T2 unresolved and an `int` value for a class-typed parameter `T p = 4` (T = class C) | no |

Shared causes: A (p58, p94); L1 (p190, p154_1); the class typedef copy
(extends, implements, both 739's).

## Laws

### § unitClsTdAliasFirst741 (switch R11U741_UNITCLSTDALIAS_OFF)

Site: src/UhdmExporter.cpp, the `$unit` typedef loop of exportDesign (the
ClassType branch records each listing's first span and the aliases; the
resolution runs after the loop).

Golden's rule: of the `$unit` typedefs that name one class declaration (any
specialization of it, or the class through another such typedef), only the
first in Surelog's order keeps its own object.  Every other is listed at the
first one's span (file, start, end; its end still moved by its own
declarators by pass 202's end rule) with a vpiTypedefAlias reference, named
by the typedef, whose actual is the first one's class_typespec.  Surelog's
order is ElaborationStep::bindTypedefs_ (ElaborationStep.cpp:116-190): the
file scope's typedef map in NAME order, a typedef whose type is the plain
name of another typedef of the scope moved after that one; a later typedef
of the class clones the class typespec the first set and points a
Typedef_alias at it (ElaborationStep.cpp:247-256).

Clauses (tools/probe/r11u741repro/CLAUSES):

| Clause | Evidence |
|---|---|
| a later `$unit` typedef of a class an earlier one names aliases it at its span | B: A/a4_single (one typedef) / A/a3_param_diff (two) |
| the same class declaration, not another class | B: A/a9_two_classes / A/a25_two_classes_same_y |
| first by NAME, not source line | B: A/a3_param_diff / A/a20_name_order (lines swapped: X is first in both) |
| a typedef naming another typedef of the class comes after it | B: A/a26_no_alias_reversed / A/a23_alias_reversed |
| the later one's own declarators move its end; the first one's moved end is not taken | B: A/a13_init_on_first / A/a12_init_on_second |
| abstains: a class with a TYPE parameter (golden's clone carries the first one's specialization arguments, a `Y.T` type_parameter list with X's actual) | A: tools/probe/r11u741repro/cases/A/a16_type_param |
| not modelled: a package typedef of the class after a `$unit` one (golden aliases the package typedef onto the `$unit` one, named `p::p::pc_t`) | A: tools/probe/r11u741repro/cases/A/a11_pkg_first |

Grid A (tests/probe/r11u741repro/cases/A, 27 cells, both modes): cells
where golden differs from the base: 21 per mode; reproduced by the law: 21
of 21 (STRICT_EQUAL); cells equal on the base that stay equal: a4, a6
(module typedefs, pass 442's), a7 (package), a9, a15; abstentions a11, a16
(unchanged bytes).  Axes: plain class (a1), same and different value
arguments (a2, a3), three typedefs (a8), explicit alias (a5), a forward
`typedef class` (a22, a24 with the class after the typedefs), scoped
`p::C#(8)` (a17), an included header holding the first (a27: the file is
the header's), uses in a module, two instances (a10, a18), a generate-for
of three, a generate-if and three instances (a28), name order (a20, a21),
the dependency reorder (a23, a26), end moves (a12, a13, a21), two classes
interleaved (a19, a25).

### § ifaceClsTpNoLeak741 (switch R11U741_IFACECLSTPNOLEAK_OFF)

Site: src/ParamEmit.cpp, the guard of pass 514's ifaceClassTypeParamLeaks514
(this law takes that cell over; pass 514's code is unchanged).

Golden's rule: an `interface class` declared in a module keeps its type
parameters; the module lists none of them, in the definition and the
elaborated view.  Surelog v1.88 to v1.95 walked into an interface class when
collecting the module's objects and leaked its parameter port list; v1.96
(commit bfefcc6116, "Interface classes (LRM 8.26) become real classes")
stops the walk there as at a class (CompileModule.cpp:1104-1105,
1422-1423, 1662-1663).

| Clause | Evidence |
|---|---|
| an interface class's type parameter is not a module parameter (a type parameter of the module is) | B: B/b6_iface_cls_no_method / B/b8_module_type_param |

Grid B (tests/probe/r11u741repro/cases/B, 8 cells, both modes): golden
differs from the base in b1, b4 (an extending interface class), b6, b7 (two
interface classes): 4 of 4 reproduced; b2 (a virtual class), b3 (a value
parameter), b5 (at `$unit`), b8 stay equal.  Pass 514's open probe cells
BT/b10, b12 and its verifier's VQ cells are predicted to convert.

## Checks

- Both modes, every cell: our binary exits 0; idnew (lcobjects.sh) 0 in
  every cell, no FLAG (no object beyond golden and the base, none of
  golden's lost, no new unreached object).
- Switch-off identity: with R11U741_OFF set, the binary's databases are
  byte-identical to the base binary's on every cell of the pass in both
  modes.

## Surelog behaviour that contradicts IEEE 1800-2017 (rows left)

L1 (hdlconv p190, p154_1).  tools/probe/r11u741repro/cases/L/l1 / l2:

    typedef real T;
    class C; typedef int T; extern function T f(); endclass
    function C::T C::f(); return 1; endfunction

Golden: the out-of-body return variable `class_var (C::f)` has a
ref_typespec whose actual is the `$unit` typedef's `real_typespec` (1:9).
With the `$unit` typedef renamed (`typedef real U;`, l2) golden writes
`unsupported_typespec (C::T)`: Surelog resolves `C::T` by its last name in
the compilation unit.  IEEE 1800-2017 8.24: in an out-of-block declaration
the return type is resolved with the class scope (`C::T` is the class's
`int`).  Ours writes the unsupported_typespec of l2 in both cells.

L2 (hdlconv p733).  cases/L/l3 / l4: a `defparam top.m1.size = 5;` inside a
separate uninstantiated module `annotate` is ignored by golden (`size` 1,
`q` [0:0]); the same defparam inside `top` (l4) is applied.  IEEE
1800-2017 23.10.1: a defparam's hierarchical name may reach any instance,
from any module, including another top-level module; `size` is 5.

L3 (hdlconv p482).  cases/L/l5 / l6: with a property `p1` declared both in a
clocking block and in the module, the module's `assert property (p1)` binds
the clocking block's property_decl (4:14) in golden.  IEEE 1800-2017 14.3
and 16.12: a property declared in a clocking block is an item of that
clocking block's scope; `p1` in the module names the module's own
property.  (l6, without the clash, still shows cause (1), the clocking
properties listed at the module.)

## Residues

- tools/probe/r11u741repro/cases/A/a16_type_param: abstention (type
  parameter), first difference `class_typespec (Y)` span and alias, and
  the clone's type_parameter list.
- tools/probe/r11u741repro/cases/A/a11_pkg_first: the package typedef's
  alias onto the `$unit` one (`class_typespec (p::pc_t)` 7:9).
- tools/probe/r11u741repro/cases/A/a29_wildcard_import: the law's part is
  right (Y at X's span, aliasing it; 33 dump lines from golden on the
  base, 20 on this binary, idnew 0); what is left is golden listing the
  `$unit` typedef X at the module too when the class comes through a
  `$unit` wildcard import (a unit import: pass 739's ground).
- Pass 514's verifier cells VQ/q03, q08, q10 convert in the default mode;
  in the elaborated mode they keep one difference that is not this law's:
  the instance's class_defn full name (`work@m::A` in golden,
  `work@top::u1::A` in ours).
- tools/probe/r11u741repro/cases/L/*: the LRM records above.

## Predicted movers (written before the gate)

- sv-tests stage: CONVERSION 8.26.6.2--parameter_type_conflict,
  hdlconvertor_std2012_p58, hdlconvertor_std2017_p94; nothing else (no
  other row's own sources hold a parameterized interface class in a
  module or two `$unit` typedefs of one class; scanned through the fence).
- surelog stage: none (ClassAliasScopeType's second typedef names a struct
  through the class scope; no interface class in a module).
- probe stage: CONVERSION of pass 514's r11u514repro BT/b10_iface_class,
  BT/b12_iface_param_kw and of v11u514repro VQ cells (q01, q02, q03, q06,
  q07, q08, q09, q10) where the leak is their only difference; the 35 new
  cases of this pass.
- uhdm2rtlil stage (not run by this pass): none predicted.

## Gate

`tests/sweep.sh --corpus "probe surelog svtests"` on the final binary
(no independent verifier has run yet; the uhdm2rtlil and downstream stages
were not run by this pass), exit 0:

    probe:    regressions=0 conversions=10 changes=0 only-fresh=34 only-committed=0
    surelog:  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    sv-tests: regressions=0 conversions=3 changes=0

Movers: exactly the predicted ones.  Probe: r11u514repro BT/b10, b12;
v11u514repro VQ q01, q02, q03, q06, q07, q08, q09, q10 (NOT_EQUAL to
EQUAL).  sv-tests: 8.26.6.2--parameter_type_conflict,
hdlconvertor_std2012_p58, hdlconvertor_std2017_p94 (DIFFERENT to EQUAL).
The two TIMEOUT rows of the gate (Google with the test's flags, sv-tests
uvm_tb_build_ss_tb) are TIMEOUT in the baseline and in the control sweep;
Earlgrey_0_1 did not time out.

Key distance of the targets, before and after: parameter_type_conflict 11
to 2 (the two left are our unreached, unparented logic_typespec copies of
the weakly referenced tail; STRICT_EQUAL), p58 3 to 0, p94 3 to 0; the
other seven rows unchanged (their keys and bytes are the base's).

Content scan (scripts/content_scan.sh, the gate against the control sweep
of fc372bdca): 56312 pairs STRICT_EQUAL, 2 RAW_STRICT_EQUAL (the large
pairs r11u123canon arms/t07_nested_struct_dag16 and sv-tests tnoc, read by
the raw walk: equal), 10 NOT_EQUAL (exactly the ten probe conversions
above), 34 ONLY_SWEEP (this pass's new cases).  No open row moved.  The
three converted sv-tests rows keep no database in the gate (equal rows);
rerun on their own command lines they read STRICT_EQUAL.

Neighbour passes' probe cases (r11u442, v11u442, r11u202, v11u202,
r11u206, r11u514, v11u514, r11u595, r11u692, r11u698; 512 cells, both
modes): only the ten 514 cells above move, all toward golden.
