# v11u563repro: verification of pass 563 (§ pkgLetCallClones563)

Verdict: **ACCEPT-WITH-FIX**.

Matrix slang v12.2, Surelog / UHDM v1.92. Direction in every diff: LHS / `-`
/ golden = Surelog v1.92; RHS / `+` = ours. The implementer's patch applied
to the verification base (the branch head with pass 561's verified patch)
builds to the implementer's binary byte for byte.

## Reproduced

- The implementer's grid (tests/probe/r11u563repro/cases/PL, 28 cases, and
  the two residue cases): every verdict of its README, on the implementer's
  binary and on the verified one (25 STRICT_EQUAL; p24 depth, p28 endcol,
  p31 line STRICT_NOTEQUAL; p10, p14 NOT_EQUAL).
- The fifteen target cases (r11u415repro LT lt01 lt02 lt04 lt06 lt08;
  v11u415repro VL vl02 vl03 vl06 vl08 vl09 vl10 vl13 vl16; v11u514repro VL
  l03_pkg_let l18_pkg_two_modules) STRICT_EQUAL; the five earlier
  package-let cases (lt03 lt05 vl05 vl11 vl12) stay STRICT_EQUAL.
- Switch-off identity: with `R11U563_OFF=1` and with
  `R11U563_PKGLETCLONE_OFF=1`, the pass binary's database is byte-identical
  (cmp) to the pristine binary's on 84 files (the 15 targets, the
  implementer's 30 cases, this pass's 39 attack cases); the pristine binary
  against itself is byte-identical on the same files (determinism control).
  With `R11V563_PKGIMPORT_OFF=1` the verified binary is byte-identical to
  the implementer's binary on the same 84 files, and so is the verified
  binary on every file but the four `export` cases (a18, a37, a38, a40): the
  scope guard below changes no byte.

## What broke and the fix

**Break: a let reached through another package's `export`** (cases/VP
a18_export: `package q; import pex::sum2; export pex::sum2; endpackage`,
the module imports `q::*` only). Pristine STRICT_EQUAL (§ pkgLetCallFuncCall415's
func_call), pass 563 NOT_EQUAL (it substituted). Surelog v1.92 looks a let
up in the calling component and then in `component->getAccessPackages()`
(CompileHelper.cpp:4811-4818), which `importPackage` fills with the packages
named by the component's own import items and those of the file scope
(CompileHelper.cpp:126-147, CompileModule.cpp:919-931; an import inside
another design element of the same file does not count: a38, a41), and
`Package::getLetStmt` sees the package's own lets only
(DesignComponent.cpp:276-283): an exported let is not found, the call stays
a func_call. Fix (switch `R11V563_PKGIMPORT_OFF`, in `keeps563`): a call
site abstains unless an import declaration naming the let's package stands
at the file scope or in an enclosing module / interface / program / package
/ class (header imports included), or the site is inside the let's own
package. Abstaining returns the site to the pristine path. a18 and a41
(distinct arguments, so § pkgLetCallFuncCall415 finds its one site) read
STRICT_EQUAL on the verified binary; a36 (export plus a direct import) and
a39 (named import in the header) stay substituted and EQUAL.

**Hardening, no byte changed: the restore of the shared slang expression.**
The actual is emitted with the slang expression's `syntax` and `sourceRange`
swapped for the written argument's. The implementer restored them with
statements after the recursive `emitExpr`; an exception leaving that call
would have left the shared node rewritten (and the in-flight mark set). The
restore and the in-flight erase are now the destructor of a scope guard
(`Restore563`). The exporter has no catch that swallows an exception from
inside `emitExpr` (the only one, § 433, rethrows; main exits), so this
changes no database: no switch. The emission path between swap and restore
has no early return (one call), and the frame stack / expansion mark are
pushed and popped around one call each. Designs that emit the same slang
expression more than once all read EQUAL: a01 (one module instantiated
twice), a19 (two specializations, the larger first, plus a third
instance), a27 / a03 / a34 (a call in a function called from several
places; a03, a27 are STRICT_NOTEQUAL on a function return typespec endcol
that pristine shares, not the call), a28 (a constant actual, two
instances), a33 (nested let, two instances), a35 (an interface twice), a29
(`$signed` actual, two calls), a31 (two modules, three instances).
Not proven: no sanitizer build or valgrind is on this machine.

## Attack grid (cases/VP; residues residue_cases/VP)

pristine / pass 563 / verified. E = STRICT_EQUAL, SN = STRICT_NOTEQUAL, N = NOT_EQUAL.

| case | axis | pristine | 563 | verified |
|---|---|---|---|---|
| a01_two_inst | module instantiated twice | N | E | E |
| a02_same_actual_two_calls | same actual in two calls | N | E | E |
| a03_func_called_twice | call in a function called twice | SN endcol | SN | SN (function typespec, not the call) |
| a04_local_shadows | local let shadows the package let | E | E | E |
| a05_local_func_shadows | local function of the same name | SN endcol | SN | SN (same) |
| a08_typed_formals | typed formals | N | E | E |
| a11_assert | concurrent assertion | E | E | E |
| a12_gen_for | loop generate (abstains) | E | E | E |
| a13_gen_unnamed | unnamed if-generate block (abstains) | E | E | E |
| a14_macro_whole | whole call in a macro (abstains) | SN line | SN | SN |
| a15_macro_arg | an argument from a macro | N | E | E |
| a16_body_calls_func | body calls a package function | N | E | E |
| a18_export | let reached through `export` | **E** | **N** | E (fix) |
| a19_two_inst_paramswap | two specializations, three instances | N | E | E |
| a20_display | `$display` argument | N | E | E |
| a21_case | case condition | N | E | E |
| a22_qualified_and_import | qualified and unqualified call | N | E | E |
| a23_nested_gen | nested generate blocks (abstains) | E | E | E |
| a24_unit_func | `$unit` function with file import | SN endcol | SN | SN (function typespec) |
| a26_cond_ternary | ternary body | N | E | E |
| a27_two_inst_func_order | function called twice, two instances | SN endcol | SN | SN (function typespec) |
| a28_const_two_inst | constant actual, two instances | N | E | E |
| a29_signed_two_calls | `$signed` actual, two calls | SN line | E | E |
| a30_task_body_two_calls | task called from two processes | N | E | E |
| a31_two_modules_same_actual_name | two modules, three instances | N | E | E |
| a32_let_formal_name_is_signal | signals named like the formals | N | E | E |
| a33_nested_let_two_inst | nested let, two instances | N | E | E |
| a34_call_in_func_twice_const | function with constant actual, twice | N | E | E |
| a35_iface_two_inst | interface instantiated twice | N | E | E |
| a36_export_and_direct | export plus direct import | N | E | E |
| a39_header_named_other_item | header `import pex::sum2;` | N | E | E |
| a41_other_module_imports_distinct | export; another module of the file imports | N | N | E (fix) |

Residues (pristine and verified both wrong; first differing object, golden vs ours):

| case | first difference |
|---|---|
| a06_default_arg | golden leaves the defaulted formal `ref_obj y` unsubstituted (Surelog's rewrite knows no defaults); ours writes slang's default `4'd1` |
| a09_param_init | a call in a localparam initializer: golden keeps `func_call sum2` (the parameter path does not take compileTfCall's let arm); ours substitutes |
| a10_port_conn | the module_inst of `top` differs before the call (port connection of an expression) |
| a17_concat_cast_call | a function call as actual: golden has no `ref_typespec (work@top.a)` where ours writes one |
| a25_formal_in_select | `let pick(v, i) = v[i];`: Surelog's rewrite descends into operations and tf_calls only, so golden keeps `ref_obj i`; ours substitutes |
| a37_export_star | `export *::*` with a let call in the exporting package's localparam: constant value differs |
| a38_other_module_imports | two sites `sum2(a, b)` in one file: § pkgLetCallFuncCall415 finds no unique site (pre-existing; a41 is the same design with distinct arguments, EQUAL) |
| a40_iface_export | interface port `ref_typespec` differs first (not the call); the call itself is now the func_call |

a07 (a let with no formals) is not in the grid: Surelog v1.92 crashes on it.

## Final gate

One full `tests/sweep.sh --workdir` run on the verified binary, exit 0. The
verification base carries pass 561's verified patch, not yet promoted; its
movers are listed apart.

    probe       regressions=0 conversions=31 changes=0 only-fresh=92 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0 (DIVERGENT=16 EQUIVALENT=52 IDENTICAL=1388 SLANG_REJECT=68 STATUS_DIFF=9; not identical and not excused=0)
    svtests     regressions=0 conversions=3 changes=0

Pass 563: probe, the fifteen target cases NOT_EQUAL -> EQUAL (r11u415repro
LT lt01 lt02 lt04 lt06 lt08; v11u415repro VL vl02 vl03 vl06 vl08 vl09 vl10
vl13 vl16; v11u514repro VL l03_pkg_let l18_pkg_two_modules); sv-tests
generated/hdlconv_std2017/hdlconvertor_std2017_p292 DIFFERENT -> EQUAL; new
cases: 28 of r11u563repro and 32 of v11u563repro.

Pass 561: probe r11u411repro TC tc01-tc06, v11u411repro VT vt01-vt04
vt07-vt11, v11u224repro HX/hx07 (16 conversions) and its 32 new cases;
sv-tests chapter-8/8.8--typed_constructor and 8.8--typed_constructor_param.

No other mover.
