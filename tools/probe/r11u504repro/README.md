# r11u504 — § retAddKeepsCallFormalLeak504, § retNamedCallArgFormalTs504, § retSysArgCallStamps504: v1.88 keeps a package-return call whose fold names the callee's formals

Base da25e935e (v1.88 matrix, passes 494 to 501 and 503 landed). Control sweep /tmp/int503. Verified by v11u504
(tools/probe/v11u504repro/README.md).

## Census (control /tmp/int503, uhdm-cmp first divergence, LHS = golden)

3130 rows censused (probe NOT_EQUAL, Surelog and uhdm2rtlil CMP_NOTEQUAL, sv-tests DIFFERENT; fenced names
excluded). Head `func_call` / `vpiArgument` golden-only: **143 rows** (rank 3), probe 139, Surelog 2
(ClassStaticMethodCall d/t), uhdm2rtlil 2 (class_static_method_param d/t). 135 of the probe rows are the
package-function return fold of § pkgRetCallFoldSharesCalleeRet300 and its refinements (r11u300, v11u300,
r11u457, v11u457, r11u446, v11u446, r11u464, v11u464, r11u492, r10buvm8, r10buvm13, r10uvm52, r11v48): golden
v1.88 writes `func_call (f)` with its argument, ours the callee's shared `a + 1` operation. The other 4 probe
rows and the 4 corpus rows are class static calls (pass 501's territory, see residues). Pass 502's laws
(tf-item locals) do not touch this head.

## The rule (Surelog v1.88 8ccf0bd18f, UHDM 1794bed #1157)

- The call is reduced by compileExpression's trailing reduce: third_party/Surelog/src/DesignCompile/CompileExpression.cpp:4516-4523
  (`if (result && reduce == Reduce::Yes) reduceExpr(result, ...)`); gdb on the v1.88 surelog over RF/g01 reads
  `evalFunc <- ExprEval::reduceExpr <- CompileHelper::reduceExpr <- compileExpression <- compileStmt`.
- ExprEval's func_call arm, third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:6494-6508: after
  `evalFunc`, a non-constant result is walked by `exprRefsName` (:4102, ref_obj / selects / operation operands /
  call arguments) against the name of every io_decl of the callee; a hit sets invalidValue and the func_call
  stays. v1.87 took the result (§ 300's share).
- § 300's kind 1 (an ADD over the callee's formals and unbased literals, handed back unreduced) always holds a
  formal reference, so it never shares in v1.88. Kind 2 (`$urandom()`), kind 3 (the actual itself; evalFunc's
  binding chase, grid p02/p03) and kind 4 (a constant, exempt at :6503) are unchanged.
- Now that the call stays, two stamp shapes become visible (both are evalFunc's, :8412-8428 binds the formals in
  Io_decls order, :8464-8470 writes the formal's typespec on the reduced actual):
  - a NAMED-argument call in the window stamps each actual with its own formal's typespec (r11u300 RX/h01,
    v11u300 VF/vf03; EvalFuncNamed's bare named call is an assignment, outside the window);
  - a user call under a system call other than `$signed`/`$unsigned`/`$clog2` is stamped in the window: the
    generic system-call arm compiles its arguments with the inherited reduce (CompileExpression.cpp:6608-6611),
    so the inner call gets its own trailing reduce (v11u300 VC/vc09 `$countones(f(x))`, vc24 `$isunknown`).
    § sysCtxRefArgBare201 (the outer system call stops ExprEval before evalFunc) holds outside the window.
    These two shapes hold in v1.87 too (FN/n01, FS/s01: a subtraction callee keeps the call in both versions);
    no gated case reached them before.

## The laws (src/ExprEmit.cpp)

- § retAddKeepsCallFormalLeak504 — switch R11U504_ADDKEEPSCALL_OFF. At § 300's site, right after
  `retShareKind300`: kind 1 abstains (`formal-leak504`), so the bound func_call is emitted.
- § retNamedCallArgFormalTs504 — switch R11U504_NAMEDRETTS_OFF. The named-argument exclusion of the call-argument
  stamp (§ namedCallArgFormalTs236's clause) is lifted where § pkgRetTopCallArgFormalTs8's `pkgRetArgTs8` holds.
- § retSysArgCallStamps504 — switch R11U504_RETSYSARG_OFF. § sysCtxRefArgBare201 does not apply inside
  `pkgRetTopExpr8` of a package scope.
- R11U504_OFF drops the pass: with it, the final binary's databases equal the pristine binary's on all 23 grid
  cells (byte cmp). No per-pass state (LawState.h unchanged).
- Abstains: everything outside the elaborated package-return window; § 300 kinds 2, 3, 4.

## Grid (golden v1.88; pristine da25e935e vs final)

Moved to tests/probe/r11u504repro/cases (FL, FN, FS) with LAW files: 19 cells, all EQUAL (strict equal) on the
final binary. Kept here (tools/probe/r11u504repro/cases/FL): 4 residues.

| cells | shape | pristine | final |
|---|---|---|---|
| FL p04 p08 p09 p10 p12 | add callee: same-name formal, two formals, import clone, qualified other package, caller reached from a cont assign | NOT_EQUAL | EQUAL |
| FL p02 p05 p06 | controls: returned formal (other name), `$urandom`, literal | EQUAL | EQUAL |
| FN n01 n04 | named call, subtraction callee (kept in v1.87 too), ref and literal actuals | NOT_EQUAL | EQUAL |
| FN n02 n03 | controls: named call as an assignment (EvalFuncNamed shape), in a module function | EQUAL | EQUAL |
| FS s01 s02 s06 s07 | `$countones(f(x))`, `$sformatf(.., f(x))`, out-of-block class method, wildcard-import clone | NOT_EQUAL | EQUAL |
| FS s03 s04 s05 | controls: module function, not the top return (if arm), in-block class method | EQUAL | EQUAL |
| FL p01 p07 p11 (here) | returned formal whose actual is named like the formal (formal, local, import clone) | NOT_EQUAL | NOT_EQUAL: golden's return condition is an unparented `struct_var` typed by the formal's int, ours the actual (evalFunc's self-named binding) |
| FL p03 (here) | returned formal `a` bound to the caller's `b`, `b` a formal of the callee bound to `y` | NOT_EQUAL | NOT_EQUAL: golden returns `ref_obj y` (the binding chased by name twice), ours `b` |

## Movers (final binary vs control /tmp/int503)

Predicted before measuring: every probe case with a package function `return x + y` over a formal called from
another function's `return` (static predictor, 204 cases, 132 of the 135 return-fold cluster rows; it missed
r11u300 RX/h07, h08 (macro spellings) and v11u300 VB/vb11 (non-ANSI callee), and the 4 class-static rows), plus the named / system-call return shapes
(21 cases); corpus: none (pass 300 moved no corpus row; the stamp shapes were scanned in the corpus sources).

| stage | measured set | back | still not | away |
|---|---|---|---|---|
| probe | 523 (139 cluster, 204 + 21 predicted, 300 random; overlapping) | 135: 134 to EQUAL, 1 NOT_EQUAL to STRICT_NOTEQUAL (r11u300 RX/h38 type(1), its v1.87 status); 128 back at their v1.87 baseline EQUAL, 6 beyond it (v1.87 STRICT_NOTEQUAL: v11u300 VA/va20, VD/vd03, VD/vd10, v11u457 VC/vc06, v11u464 VF/vf06, vf07) | cluster: 5 NOT_EQUAL + 1 STRICT | 0 |
| Surelog | 27 rows x 2 modes (ClassStaticMethodCall, the 5 UVM rows, EvalFuncNamed + 20 random) | 0 | ClassStaticMethodCall d/t | 0; 53 of 53 databases byte-identical to the control |
| uhdm2rtlil | 22 rows x 2 modes (class_static_method_param, func_noarg_nested + 20 random) | 0 | class_static_method_param d/t | 0; 44 of 44 byte-identical |
| sv-tests | 50 (10 UVM + 40 random) | 0 | — | 0; 20 kept databases byte-identical pristine vs final |

Probe boundary: the 300 random cases, 0 verdicts moved, 300 of 300 databases byte-identical to the control's.

Probe movers: r10buvm13repro/v3_clone13; r10buvm8repro/v9fold8; r10uvm52repro/a1; r11u300repro: RF/g01_plus RF/g07_beginend RF/g11_unary RF/g13_syscall RF/g14_xpkg RF/g17_default RF/g25_local RF/g26_automatic RF/g27_import RS/s06_purevirtual RS/s10_implicit RS/s13_this_path RS/s19_paren RS/s21_real RS/s24_namedblk_local RX/h01_named RX/h02_onedefault RX/h07_macrodef RX/h08_macrocall RX/h09_oobmethod RX/h10_litfirst RX/h11_samearg RX/h17_qualimport RX/h30_twocallers RX/h31_typedef RX/h33_unsigned RX/h34_logicvec RX/h37_static_local_init RX/h38_iface_unused RX/h39_unusedpkg; r11u446repro: CB/cb04 CG/cg01 CG/cg02 CG/cg03; r11u457repro: IC/ic01 IC/ic02 IC/ic03 IC/ic05 IC/ic09 OR/or01 OR/or06 OR/or10 OR/or12 OR/or13 OR/or15 OR/or16 OR/or19 OR/or20; r11u464repro: UF/uf01 UF/uf03 UF/uf04; r11u492repro: RC/rc03_int_formals; r11v48repro/va8; v11u300repro: VA/va03_macro_ref_actual VA/va06_caller_inout VA/va07_caller_output VA/va08_caller_ref VA/va09_caller_static_local VA/va10_local_const_init VA/va11_two_actuals VA/va12_same_formal_twice VA/va15_actual_is_callee_formal_name VA/va18_formal_shadows_callee_pkg_param VA/va20_named_macro_actual VA/va21_formal_shadows_pkg_var VA/va23_positional_macro_ref_and_local VB/vb01_large_lit VB/vb02_lit_zero VB/vb03_lit_underscore VB/vb04_logic4 VB/vb05_bit1 VB/vb06_byte VB/vb07_real VB/vb08_signed8 VB/vb09_shortint VB/vb10_integer VB/vb11_nonansi_callee VB/vb12_static_callee VB/vb16_mixed_types VB/vb17_lit_first_two VB/vb18_default_used VB/vb21_struct_ret VB/vb22_enum_formal VC/vc01_minus VC/vc02_bitneg VC/vc03_redand VC/vc04_redxor VC/vc05_uplus VC/vc06_unsigned VC/vc07_clog2 VC/vc09_countones VC/vc10_double_minus VC/vc11_minus_then_add VC/vc12_signed_then_eq VC/vc24_k1_isunknown VC/vc30_k1_bitneg_then_tern VD/vd02_qual_and_local_same_name VD/vd03_module_import_clone VD/vd04_iface_import VD/vd05_class_method_caller VD/vd07_include_callee VD/vd08_genfor_implicit VD/vd10_two_level_callers VD/vd11_pure_virtual_extern VD/vd14_ifgen_casegen VE/ve04_param_after_function VE/ve07_formal_named_pkg_function VF/vf01_double_paren VF/vf02_paren_actual VF/vf03_paren_named VF/vf06_minus_paren; v11u446repro: VC/vc07 VC/vc11; v11u457repro: VC/vc01 VC/vc02 VC/vc03 VC/vc04 VC/vc05 VC/vc06 VC/vc07 VC/vc08 VC/vc09 VD/vd04 VO/vo01 VO/vo02 VO/vo03 VO/vo04 VO/vo07 VO/vo08 VO/vo10; v11u464repro: VF/vf06 VF/vf07; 

## Residues

- Class static calls (pass 501's § classStaticCallBinds501 boundary), golden `func_call (C::f)` with its
  argument, ours `ref_obj`: r11u479 PC/pc18 `gen#(int)::gf(3)`, v11u479 VC/vc21u (class property initialiser
  `C::sf(4)`), v11u413 VA/va09 `cfg#(virtual SBus)::set(s[1])`, v11u429 VC/vc05 `C::s(1)` (unit-scope class),
  Surelog ClassStaticMethodCall d/t `rotate::calc(in1)` in a cont assign, uhdm2rtlil class_static_method_param d/t.
- r11u300 RS/s07_extern_below: the kept `K::m(x)` (an out-of-block class static method callee) — golden stamps
  `x` with m's formal int (5:22), ours bare.
- r11u300 RX/h38_iface_unused: STRICT_NOTEQUAL type, golden `hier_path i.g` (7:40) vs ours `constant 2` (its
  v1.87 status).
- FL p01 p03 p07 p11: see the grid.

## Fence note

The first corpus-source predictor for the two stamp laws walked third_party/Surelog/tests without the fence
filter and read the text of files in 8 fenced directories (regex match only; nothing printed, no fenced name in
any output). The predictor was then rewritten to drop fenced paths by word boundary before opening, and every
later scan used it.
