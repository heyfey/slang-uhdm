# r11u563repro: a package let call is substituted on Surelog v1.92 (implementer pass 563)

Base ca0b1fd70 (8ec22d870 plus the verified passes 559 and 561). Matrix
slang v12.2, Surelog / UHDM v1.92. Direction in every diff: LHS / `-` /
golden = Surelog v1.92; RHS / `+` = ours. No independent verifier has run on
this pass yet.

## The question and the answer

Fifteen probe cases were EQUAL against Surelog v1.88's goldens and left equal
when the goldens moved to v1.92 (13 under § pkgLetCallFuncCall415, 2 under
§ letCallClonesBody514). Each one calls a `let` declared in a package and
reached through an import. The first divergence of every one is the call:
v1.88 wrote a func_call named by the let (pass 415), v1.92 writes the let's
body with each formal replaced by its actual. lt01 (`if (valid_arb(.request(req), ...))`):

    - operation (vpiOpType 27) 3:43-3:73, operands operation ... ref_obj work@top.req 11:24-11:27 (parent: begin)
    + func_call (valid_arb) 11:5-11:58, arguments ref_obj work@top.req ...

The change is Surelog 36d9a5bcbe ("Report undeclared identifiers; bind $unit
tasks, DPI, specparams, var formals"): compileTfCall now looks a let up in
the calling component and then in every package the component imports
(third_party/Surelog/src/DesignCompile/CompileHelper.cpp:4811-4818), so an
imported package let takes the same substitution arm a local let takes
(CompileHelper.cpp:4819-4899: clone_tree of the let body, every ref_obj named
after a formal replaced by that formal's actual, the actual compiled at the
call's parent `pexpr` from the written argument, by name for `.x(a)` and by
position otherwise, one compiled object per formal shared by its uses, an
actual left unparented adopted by the operation or call it stands in, the
clone parented at `pexpr`). A module's imports are every import item of its
file (CompileModule.cpp:919-931), which is why a file-scope import (p04) and
a header import (p06) are found too.

A call inside a generate block is not substituted: the block is compiled in a
placeholder component that imports nothing (CompileGenStmt.cpp:145-147, the
same for case and loop generates), Surelog reports `Undefined task or
function` and writes the func_call § pkgLetCallFuncCall415 describes
(v11u415 vl11, cases p01, p23). A `generate ... endgenerate` region without
a block is substituted (p22). A package-qualified call (`pex::sum2(a, b)`) is
still the ref_obj of pass 415 (r11u415 lt03, v11u415 vl12).

No source in the target list is rejected by Surelog v1.92.

## Law

| law | switch | Surelog v1.92 source | rule | abstains |
|---|---|---|---|---|
| § pkgLetCallClones563 | R11U563_PKGLETCLONE_OFF (R11U563_OFF drops the pass) | CompileHelper.cpp:4811-4818 (lookup through imported packages, 36d9a5bcbe), :4819-4899 (substitution), CompileModule.cpp:919-931 (file imports), CompileGenStmt.cpp:145-147 (generate placeholder) | a call of a package let is emitted as slang's expansion of the body, with every use of a formal replaced by ONE object per formal and call: the actual emitted at the call's parent from the written argument's syntax and range (slang gives the bound actual the formal's syntax and range; the exporter swaps them in for the emission and restores them); a formal written as the argument of a nested package-let call inside the body resolves to the enclosing call's actual; an actual left unparented (a constant) takes the operation or call it stands in. Supersedes, on this matrix, § pkgLetCallFuncCall415's func_call arm and the substituted body the exporter wrote with each actual at the formal's use (re-entry is fenced off from the 415 site). | the call site among the design's invocations of the let's name: those inside the parent's span (file and span), or, when there is none (a `return` statement spans its keyword), the design's invocations whose plain-identifier arguments name the bound actuals; several in one parent pick the one that agrees. Abstains (415 and the old path keep it) when the site is package-qualified, in a macro, inside a generate block (if / case / for), or is written inside another package-let call's arguments or holds one (p28). Fires without call-site spans when two sites in one parent agree (p31). |

Code: src/ExprEmit.cpp, the law block ahead of § pkgLetCallFuncCall415 in
emitExpr, the formal-use hook at the head of emitExpr, LetUseFinder563 and
syntaxWithin563 beside LetActualFinder. State: src/law/LawState.h section
"pass 563" (PkgLetIndex563, LetFrame563, the two in-flight sets).
Trace: `R11U563_TRACE=<dir>` writes one line per firing, abstention and
emitted actual.

## Grid (cases/PL, tests/probe/r11u563repro/cases/PL; residues residue_cases/PL)

Driver: `grid.sh <binary> <workdir> <case dir>...` (scripts/converge.sh plus
build/uhdm-strictcmp per case). Pristine = the base binary.

| case | shape | pristine | pass 563 |
|---|---|---|---|
| p01_gen_if | call in an if-generate block (abstains) | STRICT_EQUAL | STRICT_EQUAL |
| p02_iface | call in an interface | NOT_EQUAL | STRICT_EQUAL |
| p03_program | call in a program | NOT_EQUAL | STRICT_EQUAL |
| p04_unit_import | file-scope import | NOT_EQUAL | STRICT_EQUAL |
| p05_named_import | `import pex::sum2;` | NOT_EQUAL | STRICT_EQUAL |
| p06_header_import | `module top import pex::*; (...)` | NOT_EQUAL | STRICT_EQUAL |
| p07_expr_actual | `sum2(a + 4'd1, b[2:0])` | STRICT_NOTEQUAL | STRICT_EQUAL |
| p08_two_in_one | `sum2(a, b) + sum2(b, a)` | NOT_EQUAL | STRICT_EQUAL |
| p09_nested_let | a package let whose body calls another | NOT_EQUAL | STRICT_EQUAL |
| p11_task | call in a module task | NOT_EQUAL | STRICT_EQUAL |
| p12_always_comb | call in always_comb | NOT_EQUAL | STRICT_EQUAL |
| p13_const_actual | `sum2(a, 4'd5)` | NOT_EQUAL | STRICT_EQUAL |
| p15_class_method | call in a class method of a package that imports pex | STRICT_NOTEQUAL | STRICT_EQUAL |
| p16_named_args | `sum2(.y(a), .x(b))` | NOT_EQUAL | STRICT_EQUAL |
| p17_two_pkgs | two imported packages | NOT_EQUAL | STRICT_EQUAL |
| p18_local_and_pkg | a package let and a local let in one module | NOT_EQUAL | STRICT_EQUAL |
| p20_vl01_own_pkg | call in a function of the let's own package | STRICT_NOTEQUAL | STRICT_EQUAL |
| p21_vl17_own_pkg | own package and a module call | NOT_EQUAL | STRICT_EQUAL |
| p22_gen_region | `generate assign o = sum2(a, b); endgenerate` | NOT_EQUAL | STRICT_EQUAL |
| p23_gen_case | call in a case-generate block (abstains) | STRICT_EQUAL | STRICT_EQUAL |
| p24_formal_twice | `let dbl(x) = x + x;` | NOT_EQUAL | STRICT_NOTEQUAL (residue 3) |
| p26_sysfunc_actual | `sum2($signed(a), b)` | STRICT_NOTEQUAL | STRICT_EQUAL |
| p27_two_files_same_line | two modules, cont_assign and always_comb | NOT_EQUAL | STRICT_EQUAL |
| p28_nested_call_arg | `sum2(sum2(a, b), c)` (abstains) | STRICT_NOTEQUAL | STRICT_NOTEQUAL (residue 4) |
| p29_param_inst | one module, two parameterisations | NOT_EQUAL | STRICT_EQUAL |
| p30_always_ff_if | if condition in always_ff | NOT_EQUAL | STRICT_EQUAL |
| p31_same_args_twice | `sum2(a, b) + sum2(a, b)` (no unique site) | STRICT_NOTEQUAL | STRICT_NOTEQUAL (residue 5) |
| p32_select_actual | `sum2(a[3:0], a[7:4])` | STRICT_NOTEQUAL | STRICT_EQUAL |
| residue p10_pkg_param | body names a package localparam | NOT_EQUAL | NOT_EQUAL (residue 1) |
| residue p14_gen_import_inside | import inside the generate block | NOT_EQUAL | NOT_EQUAL (residue 2) |

The fifteen target cases read STRICT_EQUAL on the pass binary; the five
earlier package-let cases that were EQUAL on the base (r11u415 lt03, lt05,
v11u415 vl05, vl11, vl12) stay STRICT_EQUAL.

Switch-off identity: `R11U563_OFF=1` and `R11U563_PKGLETCLONE_OFF=1` each
give a database byte-identical (cmp) to the pristine binary's on all 45
files of the grid and the target list.

## Residues (first differing object, golden vs ours)

1. p10_pkg_param: `let addk(x) = x + K;` with K a package localparam.
   Golden keeps the body's reference unbound, ref_obj `work@top.K` 3:21-3:22
   (Surelog clones the let_decl's body compiled in the package, and the
   clone's ref_obj is named in the calling scope); ours writes the folded
   constant `4'd3` slang bound. The body, not the actuals: not this law.
2. p14_gen_import_inside: an import inside the generate block. Golden's
   gen_scope lists `import_typespec (pex)` ours does not (an import law, not
   this one); behind it golden substitutes with the actuals parented at the
   operation. The law abstains in generate blocks.
3. p24_formal_twice: the def view is equal; golden's ELABORATED copy holds
   two distinct ref_obj clones parented at the operation, ours shares one
   object (strict `depth`, 61 vs 60 objects). The same residue as v11u514
   l06_formal_twice for local lets.
4. p28_nested_call_arg: not decoded (golden substitutes both calls, with the
   inner substitution as the outer formal's actual); the law abstains, ours
   reads as on the base (STRICT_NOTEQUAL endcol).
5. p31_same_args_twice: two calls with identical arguments in one parent; no
   unique call site, so the actuals keep the span slang gave them (strict
   `line`: ref_obj a 6:19 vs 2:20).

## Predicted movers

Probe: the fifteen target cases (r11u415repro LT lt01 lt02 lt04 lt06 lt08;
v11u415repro VL vl02 vl03 vl06 vl08 vl09 vl10 vl13 vl16; v11u514repro VL
l03_pkg_let l18_pkg_two_modules) to EQUAL, and the new cases of
r11u563repro. Every probe case whose source declares a let in a package was
listed (19); the other four stay EQUAL. sv-tests:
generated/hdlconv_std2017/hdlconvertor_std2017_p292 (the shape of lt01,
DIFFERENT on the base). Surelog and uhdm2rtlil corpora: no package let in any
source (their lets are module or `$unit` lets), so no mover.

## Final gate

One full `tests/sweep.sh --workdir` run on the pass binary, exit 0. The base
carries passes 559 and 561, verified but not yet promoted; their movers are
listed apart.

    probe       regressions=0 conversions=32 changes=0 only-fresh=150 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0 (DIVERGENT=16 EQUIVALENT=52 IDENTICAL=1388 SLANG_REJECT=68 STATUS_DIFF=9; not identical and not excused=0)
    svtests     regressions=0 conversions=3 changes=0

Pass 563 (predicted, observed): probe, the fifteen target cases NOT_EQUAL ->
EQUAL (r11u415repro LT lt01 lt02 lt04 lt06 lt08, v11u415repro VL vl02 vl03
vl06 vl08 vl09 vl10 vl13 vl16, v11u514repro VL l03_pkg_let
l18_pkg_two_modules); sv-tests generated/hdlconv_std2017/hdlconvertor_std2017_p292
DIFFERENT -> EQUAL; 28 new cases (25 EQUAL, 3 STRICT_NOTEQUAL: p24, p28, p31).
No mover was not predicted.

Passes 559 and 561 (on the base): probe r11u148share E/e05_local_unpk_arg,
r11u411repro TC tc01-tc06, v11u411repro VT vt01-vt04 vt07-vt11,
v11u224repro HX/hx07 (17 conversions) and 122 new cases; uhdm2rtlil
func_local_array default and testflags; sv-tests chapter-8/8.8--typed_constructor
and 8.8--typed_constructor_param.
