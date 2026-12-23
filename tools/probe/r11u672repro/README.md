# Pass 672 (r11u672repro): the nearest open rows on scoped typedefs and the typespecs of parameters and ports

Base 74979d4c1 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer's record. A verifier follows (campaign pass); this README does
not claim an independent verification.

## Table by cause (targets, both modes, read on the base)

Distances are the brief's key counts (idlist, default mode). Every row was
read golden against ours (dump with ids and paths stripped, the strict
comparator, idlist keys).

| Row | Mode | What differs, cause | Pairs | Taken | After |
|---|---|---|---|---|---|
| uhdm2rtlil lrm_array_reduction_with (11) | d, t | `item.index[0]` in a `with` clause: ours wrote NOTHING for the select (the element-select arm has no Call base; `unsupported: element select base`), golden the hier_path `item.index[0]` = [ref_obj item, bit_select index] exactly as for a struct member select `s.f[0]` | ix a01/a02, a03/a02, a01/a08 | § methSelIsMemberSelect672 | STRICT_EQUAL both modes |
| Surelog LogicTypespec (15) | d, t | `p::t [1:0][7:0] my_instance` (a package logic typedef with TWO outer packed dims): golden's definition net binds a fresh wrapper (every outer range, Elem the typedef itself, no start, end of the first packed dim); ours bound the shared typedef (the two-dim abstention of pass 648's verifier, wrapFormAbstains648v; the 576v package-net abstention in makeTypespec) | L l01/l05, l01/l02 | § pkgTdMultiDimWrapped672 | STRICT_EQUAL both modes |
| Surelog PackFunc (14) | d | `reg [$bits(a)-1:0] a_vec` in a package function whose formal `a` is declared in the BODY (`input b::foo_bar_t a;`): golden's ref_obj `a` is unbound without -elabuhdm; ours bound the io_decl (an old unswitched bind in TaskFuncEmit, written against the -elabuhdm view). The other 14 keys (the default view's struct_typespec clones of the return variable in the weakly-referenced tail) read equal to the strict comparator (cell pf f01: golden has them, base strict-equal) | pf f07/f14, f07 d/t, f07/f09 | § bodyFormalLocalTypeUnbound672 | STRICT_EQUAL (t was already equal) |
| Surelog ClassScopedClassTypedef (9) | d, t | (1) `typedef CLS::T alias;` inside a class, T a class typedef: golden RENAMES the target's class_typespec object (one object, named after the alias, listed in both classes' typedefs, no Typedef_alias); ours a fresh alias object; (2) the default `int` of `class uvm_shared #(type T = int)` parented at the member `value` in golden, at the type_parameter in ours. The `import_typespec` key (parented in ours, unparented in golden) is idlist noise: grid im, eight cells, all strict-equal on the base | ca c01-c07 (the rename differs by target kind: c04/c07 class, c05 struct, c06 package scope) | no: the rename takes three forms by target kind and a second cause stands behind it; pass 616 named it (residue S/s06) | unchanged |
| Surelog ClassScopedTypedefMember (18) | d, t | the same rename (`typedef types::shared_q_t table_q_t`), plus golden's specialization class_typespec carries the type_parameter T and its param_assign (the array typespec `sv_q_t` cloned under it), plus the int default's parent | ca | no (same as above, longer tail) | unchanged |
| Surelog PortRepeatedEmpty (9) | d, t | pass 664's two causes (an empty non-ANSI port is a nameless port; a repeated port shares one net): every port writer (definition, top, child, elaborated) | r11u664repro R | no: two causes over four writers, no time left in this pass | unchanged |
| Surelog WildcardConcatExtend (15) | d, t | (1) the override value `{64'b????????????????}` of a packed 2-D parameter folds to `z` size 40 UINT in ours, golden keeps the 64-bit BIN wildcard pattern (and 80'b... for the second instance); (2) the parameter's int_typespec spans 6:28-6:39 with the packed range in golden, 6:28-6:61 without it in ours | none | no: a value-fold cause plus a typespec cause, both outside this pass's ground | unchanged |
| Surelog ParamTypespec (17) | d, t | the untyped `parameter P = PartInvDefault` (an imported package parameter): golden types P and its value with an int_typespec 12:4-12:32 (size 32), ours leaves it untyped at size 3; behind it the `$bits` constant's parent (param_assign in golden) and two integer_typespec copies' order | none | no: three causes | unchanged |

Shared causes: none between the converted rows; the class alias rename is
shared by the two ClassScoped rows.

## Laws

All three are switched (`R11U672_<NAME>_OFF`, all of them with
`R11U672_OFF`); with a switch set the output is the base's, byte for byte
(measured: every grid cell in both modes and the 16 target databases).

- **§ methSelIsMemberSelect672** (src/ExprEmit.cpp, `methSelAsMember672`
  and its call at the head of `emitExpr`; `R11U672_METHSEL_OFF`). A select
  (element or range, any index form) written on a built-in method that
  takes no parentheses, over a plain name or a member chain over one
  (`item.index[0]`, `item.index[1:0]`, `item.index[i]`, `item.index[0 +:
  2]`, `q.size[0]`, `e.name[0]`, `s.len[3:0]`, `e.next[0]`,
  `s.q.size[0]`), is no method call to Surelog: the grammar reads a dotted
  name with a select, the struct member select's road (compileSelectExpression,
  CompileExpression.cpp:1495-1537). Golden writes the same hier_path as for
  `s.f[0]` (ix a01/a08, a03/a09). The law hands the select to the member
  select builder over a synthetic member named for the method (a
  FieldSymbol and MemberAccessExpression allocated in the compilation),
  so every select form, index form and context takes the member select's
  path. Boundary: the written select (a01 against a02, where the older law
  parensLessCallIsPathRefObj writes `item.index` as a path ref_obj).
  Abstains: a receiver through an element select (c17, no pair); the
  parenthesised spelling is rejected by Surelog (b03, b04).
- **§ pkgTdMultiDimWrapped672** (src/ModuleEmit.cpp, the pass-290/648 site
  of the definition net's typespec; src/TypeEmit.cpp, the 576v package-net
  abstention; state `multiDimWrapSym672` in src/law/LawState.h;
  `R11U672_MULTIDIMWRAP_OFF`). A package-scoped logic typedef with two or
  more outer packed dims (`p::t [1:0][7:0] x`) is wrapped as one dim is
  (CompileType.cpp:1803-1830): one logic_typespec with every outer range,
  Elem the typedef itself, no start, the end and file of the first packed
  dimension. The wrapper is makeTypespec's 576 form, built outside the
  write phase's tf context; the 576v abstention stands down for this one
  declaration. Pass 648's other clauses are kept (logic typedef, not in an
  interface / subroutine / net declaration, bound forms boundFormOk648v
  admits). It takes over the cell where wrapFormAbstains648v (verifier of
  648) bound the shared typedef for two or more dims; that law is not
  edited.
- **§ bodyFormalLocalTypeUnbound672** (src/TaskFuncEmit.cpp, the old
  `$bits(<formal>)` local-type bind; `R11U672_BODYFORMALBITS_OFF`). A
  reference to a formal from the declared type of a subroutine local stays
  unbound in the view without -elabuhdm when the formal is declared in the
  BODY (its declarator's owner a PortDeclaration, not a header
  FunctionPort) and the subroutine's home is a package, a class or `$unit`.
  Pairs: f07 (body) / f14 (header); f07 default / f07 -elabuhdm (bound);
  f07 package / f09 module (golden binds an implicit module net there, in
  both views: not modelled, the base's io_decl stays). Coverage: a task
  (f11, f19 an output), `$size` (f16), another bound form (f12), two locals
  (f18), a second formal (f28), a class method (f21), `$unit` (f26), a
  static function (f27), the target's own shape (f05, f06), a package
  function called from a module (f15).

## Grid

Cases equal in both modes are under tests/probe/r11u672repro/cases
(ix 30, L 13, pf 20, each with a LAW file); residues and the cells of the
causes not taken under cases/ here (ix, L, pf residues; ca the class alias
rename; im the import_typespec noise).

Axes, method select (ix): bit, part, indexed part select; literal, sized
literal, variable, module parameter, package parameter (qualified) index;
iterator `index`, queue `size`, string `len`, enum `name` and `next`;
always_comb, function body, case arm, if condition, for loop, a named
block, a value later used as a port actual, a generate-for of three; a
class method; a member chain receiver; two selects in one expression; the
struct controls a08 / a09. Multi-dim wrapper (L): two and three dims,
descending and ascending, parameter bounds, two variables in one
declaration, a read and a write, a module instantiated twice, inside a
generate-for of three and a generate-if, overridden; abstentions bit
typedef, wire, interface, port, var, unpacked dim, generate-local
declaration, subroutine local, sized literal bound, initializer (l17:
another cause, the elaborated packed_array_var's initializer). Body formal
(pf): listed above; controls f10 (a local, not a formal), f13 (a statement
read), f14 (header), f17 (a package parameter bound), f22 (a formal's own
type).

Coverage (both modes, cells where golden differs from the base on the
law's object): methSel 25 of 26 in-scope cells per mode now strict-equal,
the 26th (b10) moves toward golden (the select is right, the named
iterator's binding is another cause), c17 abstains; multi-dim wrapper 11
of 12 in-scope cells per mode, l17 moves 67 -> 18 dump lines (residue, the
initializer); body formal 13 of 13 in-scope default-mode cells (f03, f04,
f08 differ on the base by other causes the law does not touch). Cells
where the patched database has an object neither golden nor the base has
(idnew): 0 in every cell, both modes. Every binary exited 0 (a05 and c15:
slang rejects the source on both binaries; b03, b04, b09: Surelog rejects).

## Predicted movers

- uhdm2rtlil lrm_array_reduction_with d/t: CMP_NOTEQUAL -> EQUAL.
- Surelog LogicTypespec d/t: CMP_NOTEQUAL -> EQUAL.
- Surelog PackFunc d: CMP_NOTEQUAL -> EQUAL.
- probe: the 63 new cases EQUAL; no old case moves.
- Rows with a package-scoped typedef and two packed dims may move bytes
  (FilePackUnion, PackageMemberTypespec, UnsupportedTypespecRange;
  uhdm2rtlil FileLevelUnionWithMultirange, UnionInPackageWithMultirange,
  packed_struct_2d_row_actual, dyn_field_select, cva6_equiv) where the
  declaration is a module-level net or variable of a logic typedef.
- sv-tests (not run by this implementer): no row predicted (no select on a
  parens-less method and no scoped two-dim typedef declaration found by a
  fenced scan); the verifier's gate reads it.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the final binary,
exit 0:

- probe: regressions=0 conversions=9 changes=0 only-fresh=63 (the 63 new
  cases, all EQUAL). The nine conversions were not predicted by name but
  are the multi-dim wrapper's own shape: r11u290repro T t01_two_dims,
  t08_two_modules, t16_two_decls_one_mod, t25_crlf, t26_hdr_two_mods and
  v11u290repro VT vt01_alpha_zfirst, vt02_alpha_afirst_ztop, vt08_two_tops,
  vt17_alpha_three_inst_order (`p::t [..][..]` declarations).
- surelog: regressions=0 conversions=3 (LogicTypespec default and
  testflags, PackFunc default), as predicted.
- uhdm2rtlil: regressions=0 conversions=2 (lrm_array_reduction_with
  default and testflags), as predicted.
- sv-tests and downstream: not run by the implementer.

Content scan against the base's control sweep: 122 pairs moved. 63 are
the new cases, 14 are the gate's conversions, and 3 are RAW_STRICT_EQUAL.
The other 47 are open rows: SimpleUVM, MiniAmiq, SeqDriver, Scoreboard
and ApbSlave in the Surelog suite, and 18 ibex rows plus prim_lfsr_perm
in uhdm2rtlil, in either or both modes. Each was rerun with the pristine
and the final binary on its own command line, and the two databases are
byte-identical. The checkout path moved them, not the laws.
