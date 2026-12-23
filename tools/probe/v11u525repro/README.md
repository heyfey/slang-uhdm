# v11u525: the adversarial verification of pass 525

Verifier of r11u525 (ten laws on the `vpiNetType` of package-struct signals, `var` declarations and
module typedef chains). LHS / `-` = golden (Surelog v1.88), RHS / `+` = ours. The implementer's patch
was taken at 05e128883 and rebased onto 05e128883 -> 85e6b6fff (pass 524) -> 5da6720e2 (pass 521), the final base. Each rebase applied
the source without conflict.

## Verdict

**ACCEPT-WITH-FIX.** Every number of tools/probe/r11u525repro/README.md was reproduced. The attack grid
found one pristine-right, patched-wrong database (`var p::t m [2];`). It also found three faces where the
law printed the wrong value on a cell that was already wrong: a non-`wire` net keyword, and a later
declarator of a net declaration, in two places. The full probe stage at the final base found one
regression, v11u296repro/cases/VH/vh11_inst_in_genfor_local (EQUAL -> NOT_EQUAL, caused by
§ genStructNetOwnRefUnbound525). Four verifier fences fix these. Each fence is a
`lawFixOn(525, "R11V525_<X>_OFF")`, so `R11U525_OFF` still drops the whole pass and `R11V525_OFF` drops
only the fences.

| fence | switch | site | what broke, and the rule (Surelog source) |
|---|---|---|---|
| var fence of § pkgStructUnpackedWire525 | R11V525_PKGUNPVAR_OFF | src/EmitHelpers.h pkgStructUnpackedWire525 | A04 `var p::t m [2];`: pristine EQUAL, law NOT_EQUAL (`vpiNetType:1` on the definition net and the element). The `var` arm of compileDataDeclaration (CompileHelper.cpp:2541-2550, the § defVarKwNoNetType525 road) never reaches bindStructInPackage's Struct test, so golden prints no net type. |
| keyword of § pkgStructUnpackedWire525 | R11V525_PKGUNPKW_OFF | src/EmitHelpers.h pkgStructUnpackedKw525v; ModuleEmit def-view net type; TypeEmit emitArrayNet element | A01/A02/A19 and K `tri`/`wand`/`wor`/`uwire`/`tri0`/`tri1`/`triand`/`trior p::t m [2];`: golden prints 1 on the definition net, because bindStructInPackage overwrites the Signal type whatever the keyword. The element keeps the keyword (`netKeyword ?: sig->getType()`). The law printed the keyword on the definition net (the older arm) and 1 on the element, so both values were swapped. All 8 cases now read EQUAL. |
| instance bind of § genStructNetOwnRefUnbound525 | R11V525_GENINSTBIND_OFF | ModuleEmit emitGenScopes (GenInstBind525v around the four gen-scope child emissions); src/law/LawState.h genStructUnbound525v | vh11 `st_t ql;` in a gen-for with `sub u (.a(ql.f[il]))`: golden binds the HighConn as a bit_select whose vpiExpr is the struct_net `work@dut.gb[0].ql`. The law keeps the gen struct_net out of netMap, so the child connection became an unbound hier_path. While a gen-scope child instance is emitted, the dropped nets go back into netMap and are removed afterwards. The block's own cont_assign stays unbound. vh11 is EQUAL again, and the new cases b19 (`.a(r.f)`) and b20 (`p::t r`, `.a(r.f[i])`) read EQUAL (pristine NOT_EQUAL). |
| later declarator | R11V525_LATERDECL_OFF | src/EmitHelpers.h laterNetDeclarator525v; TypeEmit emitArrayNet element; ModuleEmit § netKwPaStructDimsDropped525 net | K `wire p::t m [2], n [2];` and D `wire t [2:0] w1, w2;`: only the first declarator carries the keyword into the elaborated net (the rule of § defOnlyNetLaterDeclNoType440v). Golden prints no net type on n's element or on w2's struct_net, and the law printed 1. |

## Reproduction (05e128883, law binary vs pristine; fixed binary identical on every claimed row)

- Implementer grid, 31 tests/probe cases: 22 EQUAL and 9 STRICT_NOTEQUAL, the same per cell as claimed. The 13 residue cases are wrong in both binaries.
- uhdm2rtlil: array_default_struct_pattern, comb_member_write_genscope_temp, lrm_var_keyword, struct_array_elem_field_read and typed_net_packed_struct_array go CMP_NOTEQUAL -> CMP_EQUAL in d/t. array2d_row_default_elem_write goes to STRICT_NOTEQUAL endcol(8) in d/t, and typaram_typedef_2d to STRICT_NOTEQUAL fullname(5) in d/t. bits_pkg_typedef_alias, lrm_unit_scope, packed_struct_array_member_read and typaram_pav_dims are unchanged.
- Surelog BitsSelectedMember: t -> CMP_EQUAL, d -> STRICT_NOTEQUAL fullname(1).
- Downstream: typed_net_packed_struct_array EQUIVALENT -> IDENTICAL. No other verdict among the 11 rows moved.
- Patch audit: no results/*.csv edit, no stray file, no fenced dispatch, no new getenv.

## Attack grid (118 cases, plus b19, b20 and vh11; pristine 5da6720e2 -> verified binary at 5da6720e2; downstream yosys lane)

The axes are declaration keyword (none, wire, tri, wand, wor, uwire, tri0, tri1, triand, trior, var),
packed and unpacked dims, aliases and aliases of aliases, member kinds (packed-dim member, typedef
member, reg, signed struct, unpacked struct), scopes (module, interface, modport, gen if/for/case,
nested gen, child instances with parameters), ports of every direction, several declarators per
declaration, and typedef chains of one to three links over vectors, structs and type parameters
(base-first, forward typedef base-last, package, imported, cross-scope, interface, gen, overrides,
two instances).

| class | count | cases |
|---|---|---|
| wrong -> right (the law works) | 43 | A a01-a03 a05 a06 a10 a12-a14 a16 a18 a19; B b01 b04-b07b b09 b10 b12-b16; C c07 c13 c14 c16; D d01 (STRICT endcol) d09 d11 (STRICT name) d15 d18; K k_tri0/tri1/triand/trior/wor_unp, k_tri_2d (STRICT endcol), k_tri_multi, k_wire_multi, k_bare_multi |
| right -> right (controls) | 18 | a04 a07 a20, b17 b18, c01 c02 c08 c10 c11, e08 e10 e14 e15 e18 e22 (STRICT; e10 and e18 fullname -> name), k_var_unp2 (STRICT endcol), k_var_unp_comb |
| wrong -> wrong (residue) | 57 | listed below |
| right -> wrong (break) | 0 after the fences (1 database before them: a04) |  |

Downstream: no case moves from NET_SAME to NET_DIFF. Seven move from NET_DIFF to NET_SAME: d01, d06, d09,
d15, d18, d19, and p04/p05 of the implementer.

Cases that read EQUAL or STRICT on the verified binary moved to tests/probe/v11u525repro/cases/ with
LAW files. There are 50: 44 EQUAL (with b19 and b20) and 6 STRICT_NOTEQUAL (d01 endcol, d11 name, e10 name, e18 name, k_tri_2d
endcol, k_var_unp2 endcol). The 56 residue cases (d17, rejected by slang, dropped) stay in tools/probe/v11u525repro/cases/. The grid and switch scripts are kept beside them.

## Residues (golden first, ours second; all wrong in pristine too)

- Package typedef over a type name in an unpacked or generate shape: a09 `p::taa m [2]`, a17 `p::ta m [2][2]` (the implementer's w06 face).
- a08 gen-for `p::t m [2]` and k_gen_unp_case: the generate road's array_net element prints no net type (the law covers the module road only).
- a11 `p::t [1:0] m [2]` (packed plus unpacked dims): the law abstains. a15 unpacked package struct: the struct_typespec faces.
- No dims with a non-`wire` keyword, k_*_nodim (`tri p::t m;`): golden 1 on the definition net and the keyword on the elaborated net. Ours is the other way round, from the older arms. This is the same Surelog rule as the keyword fence, at no dims. Also k_tri_gen and k_tri_inport.
- k_tri_local `tri lt m [2]` (module struct): the element's keyword is missing (not a package struct, so outside the law).
- d06, d19, k_wire_multi3, k_tri_multi_first: the definition view still prints the keyword on a later declarator of a typed net. This is the def-view half of the later-declarator rule, outside the law's sites. Downstream for d06/d19 is now NET_SAME.
- D d02 (tri), d14 (wor), d03 (unpacked dims), d04 (initializer), d07 (gen), d08 (interface), d12 (vector typedef), d13 (parameterized dims), d16 (ports): § netKwPaStructDimsDropped525 abstains as designed. d17 is rejected by slang.
- C c03 `var int`, c04 `var [3:0]`, c05 `var p::t`, c12 `var w_t` (the implementer's v03), c15 `var logic signed` (vpiSigned).
- E chains (e01-e07, e09, e11-e13, e16, e17, e19-e21): pass 510's Typedef_alias clone face (`ref_typespec (word_t)`, RHS null) and the package chain faces. e16 `typedef p_t e_t; wire e_t x;` over a type parameter: golden leaves p_t unparented (e_t is the parented clone), and ours parents it. So § modTdElemRefParentName525, which reads our parent, now names the Elem ref `work@dut.p_t` where golden writes `p_t`. Pristine matched that one field by accident. The database is NOT_EQUAL in both binaries, and the downstream verdict is NET_DIFF in both.
- B b02 `wire p::t r` in gen-for, b07c inline anonymous struct, b11 imported struct: other generate faces. K k_var_gen: golden named_begin.

## Switch-off identity

- At the final base, the grid's 165 cases (121 attack and 44 implementer), 18 configurations each: R11U525_OFF, and all 14 switches set together, are byte-identical to pristine 5da6720e2 (165 of 165 each). Each single switch changes 2 to 31 cases against the full binary, so every switch is live. The same check at 05e128883 read 162 of 162.
- At 05e128883, 20 random probe cases and 20 random uhdm2rtlil rows (both modes; 58 databases), harness work directories reused and old outputs deleted: every configuration is byte-identical to pristine. The pass does not touch them.

## Final gate (final binary at 5da6720e2, against the master's control rows of that base)

Control rows: the master's /tmp/int521 sweep at 5da6720e2. The verified binary is the worktree build at
5da6720e2. The harness is the main checkout's, except the probe stage, which uses the worktree's
check_probe.py so that the new cases are included.

| stage | rows | moves against control | regressions |
|---|---|---|---|
| probe (full) | 34689 | 79 new cases (r11u525 31, v11u525 48): 64 EQUAL, 15 STRICT_NOTEQUAL, each its claimed status; v11u510repro/cases/v37 STRICT fullname(6) -> name(4) (toward golden) | 0 |
| probe, b19 and b20 (added after the stage started; filtered run) | 2 | both EQUAL | 0 |
| uhdm2rtlil (whole corpus, d/t) | 3066 | the 14 claimed rows: 10 CMP_EQUAL, 4 STRICT_NOTEQUAL (array2d_row_default_elem_write endcol(8), typaram_typedef_2d fullname(5)) | 0 |
| Surelog suite minus the fenced tests (d/t) | 1758 | BitsSelectedMember t -> CMP_EQUAL, d -> STRICT_NOTEQUAL fullname(1) | 0 |
| sv-tests | 2346 | none | 0 |
| downstream | 1533 | typed_net_packed_struct_array EQUIVALENT -> IDENTICAL | 0 |

A first full probe stage, run on the binary before the instance-bind fence, read the vh11 regression and
nothing else. Its uhdm2rtlil, Surelog and sv-tests stages read the same rows as above.
