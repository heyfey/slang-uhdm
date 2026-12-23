# Pass 692 (r11u692repro): a class-scope alias renames its target's object; a parameter operand of a port actual's part-select bound folded

Implementer pass on base 23ba85b55 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4).  Direction everywhere: LHS / golden = Surelog, RHS = ours.
No independent verifier ran on this pass yet; the campaign's verify pass follows.

## Table by cause (targets of the brief; key distance base -> this pass, default / testflags)

| test | distance | what differs (golden vs ours) | cause | taken |
|---|---|---|---|---|
| Surelog ClassScopedClassTypedef | 10 / 13 -> **6 / 6, STRICT_EQUAL both modes** | (1) `typedef ty::s_t a_t;` in a class walked before `ty`: golden ONE class_typespec named `a_t`, spanned at `ty`'s `s_t` and parented at `ty`; ours made the alias the group's base, aliased `s_t` to it and listed the alias in the importing module; (2) the `int` default of `sh #(type T=int)` parented at the member variable in golden, at the type parameter in ours (unreached tail, not judged) | (1) Surelog's class-scope arm of compileTypespec compiles the unbound target in its class and bindTypedefs_ renames it (CompileType.cpp, ElaborationStep.cpp 206-221); (2) the default's parent | (1) yes: § clsScopedAliasRenamesTarget692; (2) no |
| Surelog ClassScopedTypedefMember | 18 / 38 -> 11 / 14 | the same rename (taken); the class queue typedef `sv_q_t` has no vpiElemTypespec in ours (golden: a reference `work@<class>::<name>` to the element, and on each variable's copy); golden's copy of `sv_q_t` under the renamed object's type parameter; the `int` default's parent | the rename; a class-scope dynamic container typedef's element reference (cases/SP s05, s07-s12: golden writes it for a queue, a dynamic and an associative array, in a class of $unit or of a package; the $unit/package listing already writes it, s06 equal) | rename yes; the element reference no (next cause, cases/SP) |
| Surelog ClassAliasScopeType | 33 / 35 -> 33 / 35 | struct T spanned at a function return; a nettype's narrowed struct; alias_t's span; net1 struct_var vs struct_net | four or more causes | no |
| uhdm2rtlil typeparam_relay_member_range | 22 / 22 -> 8 / 8 (STRICT_NOTEQUAL fullname) | `r_i.b.id[IdxWidth-1:0]` in an elaborated port actual: golden folds the operand `IdxWidth` to the instance's value; the rest: the type parameter's struct copy `resp_t` under the elaborated type_parameter, named `work@dut.t.u.resp_t...` in golden | the fold (taken); the type-parameter struct copy (not decoded) | fold yes: § elabConnHpPsBoundParamOperand692 |
| uhdm2rtlil relayed_typeparam_dependent_default | 37 / 37 -> 37 / 37 | `idx_t = logic [IdxWidth-1:0]` relayed: golden a packed_array_typespec where ours writes a logic_typespec, member typespecs parented at typespec_members, names through `rule_t.idx` | type-parameter default typespecs | no |
| Surelog TypeParamMemberAccess | 57 / 63 -> 57 / 63 | logic_typespec of typespec_member `sbe` element | not decoded | no |
| uhdm2rtlil foreach_typeparam_packed_array_elems | 66 / 66 -> 66 / 66 | packed_array_var `d1` | not decoded | no |
| Surelog StructParamPatternChildOverride | 109 / 109 -> 109 / 109 | an INT type parameter's logic_typespec 7:38 against a struct_typespec | not decoded | no |
| uhdm2rtlil typeparam_cast_in_genblock | 151 / 151 -> 151 / 151 | the cast's ref_typespec `narrow_chan_t` in `gen_prep[0]` | not decoded | no |

Rows converted (measured on the rows' own command lines, both modes):
Surelog ClassScopedClassTypedef.  Moved nearer: ClassScopedTypedefMember,
typeparam_relay_member_range.

## Predicted movers (written before the gate)

- Surelog: ClassScopedClassTypedef converts in both modes.  ClassScopedTypedefMember moves nearer, still not equal.  Any other row with a class-scope `typedef C::T A;` walked before `C` may move.
- uhdm2rtlil: typeparam_relay_member_range moves nearer, still not equal.  A row with a module parameter as an operand of a part-select bound in a member path of a port actual may move.
- No regression.

## Gate and content scan (final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`: exit 0.
- probe: regressions=0 conversions=0 changes=0 only-fresh=23.  The 23 are this pass's cases, all EQUAL.
- surelog: regressions=0 conversions=2.  Both are ClassScopedClassTypedef, default and testflags, CMP_NOTEQUAL -> CMP_EQUAL.
- uhdm2rtlil: regressions=0 changes=2.  typeparam_relay_member_range, both modes, CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname.

The movers match the prediction.

Content scan against the control sweep of the base: 56560 pairs STRICT_EQUAL, 76 moved.
- 23 are ONLY_SWEEP: the new probe cases.
- 3 are RAW_STRICT_EQUAL.  No law of this pass fires in them.
- The rest are NOT_EQUAL or STRICT_NOTEQUAL.  Rerunning the base binary in this worktree tells real moves from path noise (the control ran in another checkout):
  - Real, the targets: ClassScopedClassTypedef 10/13 -> 6/6, ClassScopedTypedefMember 18/38 -> 11/14, typeparam_relay_member_range 22 -> 8.
  - Real, one more: Surelog BuildUVMPkg, 8225 -> 8221 in both modes, nearer.  `uvm_resource_pool::table_q_t` renames `uvm_resource_types::rsrc_shared_q_t` as golden does (golden key `class_typespec table_q_t ^uvm_resource_types`).
  - Path noise: every other pair (the ibex rows, prim_lfsr_perm, ApbSlave, SimpleUVM, Scoreboard, MiniAmiq, SeqDriver).  The base binary and the final one write STRICT_EQUAL databases for them in this worktree.

## Laws

### § clsScopedAliasRenamesTarget692 (src/UhdmExporter.cpp, buildClassTypedefTs; switch R11U692_CLSALIAS_OFF)

A class-scope typedef `typedef C::T A;` whose target `T` is a typedef of a class
type in another, non-generic class `C` comes in Surelog's walk (class key
`<pkg>::<cls>` or `work@<cls>`, then typedef name) either before or after `C`.

- When `A` comes first and `T` is not bound yet, the class-scope arm of
  compileTypespec compiles `T`'s definition in `C`, and bindTypedefs_ renames
  the result to `A`. Golden then holds one class_typespec named `A`, spanned
  at `T`, parented at `C` and listed by `C`, with `T`'s specialization
  (CA a01, a03, a05-a07, a11-a13).
- `A` leaves drainClassNestedTdGroups54's group and buildClassRep25's
  representative. A plain typedef of the class elsewhere is the
  representative (a15, a18).
- `T` itself, and any later alias of it, gets the bound-definition clone:
  spanned at the renamed object, with a vpiTypedefAlias named
  `<C key>::<name>` and the specialization copied (a06; a04 on the base
  already).

The first alias is the minimum by walk position over every class of the
packages and compilation units. The law abstains:
- on a chain, i.e. a target written as a scoped name, or an alias that is
  itself a target (a17);
- in the same class (a14);
- on a struct or other non-class target (a09).

### § elabConnHpPsBoundParamOperand692 (src/ExprEmit.cpp, hpPsParamFold692; ModuleEmit.cpp names, UhdmExporter.cpp binds; switch R11U692_HPPSPARAM_OFF)

The site is an ELABORATED port High_conn whose actual is a member path closing
in a simple part select (`r.id[IdxWidth-1:0]`). A module parameter there that
is a direct operand of a bound's binary operation becomes Surelog's
substituted value:
- a copy of the instance's elaborated param_assign Rhs (UINT or INT,
  nonnegative), located at the read and parented at the operation;
- its typespec a ref_typespec named `<instance>.<port>.<path>.<member>`
  (`work@dut.ua.pop.r.id[2 - 1:0].id`), whose actual is a copy of the Rhs's
  typespec made once every module's parameter typespecs have drained;
- the path's name and the select's full name print the value
  (`r.id[2 - 1:0]`).

The parameter must be declared in the scope that holds the instantiation:
- an instance in a generate block reading the module's parameter keeps the
  reference (p11, p12);
- a generate block's own localparam is folded by golden, but the law abstains
  (p16, p24: its param_assign is not in the module listing).

These keep their reference or another form:
- a plain name (p02) and a continuous assignment (p17) keep the reference;
- a direct bound (p05, p13, p23) is the param_assign's own constant (not this
  law's);
- an indexed or bit select (p08, p20) is reduced whole (not this law's).

## Grids and checks (b4 against the base, both modes)

- CA: 18 cells × 2 modes, 9 STRICT_EQUAL in both modes (tests/probe), 9 residues.
- HP: 24 cells × 2 modes, 14 STRICT_EQUAL in both (tests/probe), 10 residues.
- SP: 12 cells, the next cause of ClassScopedTypedefMember, unchanged.
- Coverage: 2 and 3 instances (a12, p15, p13/p23), generate for of 3 and if (a13, p11, p12, p24), an overridden parameter (p14).
- lcobjects: go_n never above go_p. Flags only at:
  - a08: location-only twins of the a16 base residue;
  - a15: the class representative x_t, whose parent quirk a10 shows on the base.
- Parents (`--parent 3`): every difference is a base quirk:
  - the literal `1` operand's parent (p06, p17 on the base);
  - import_typespec's parent (a `module top; import p::*;` cell equal on the base);
  - a continuous assignment's LHS bound (p19).
- Switch-off identity: both switches off, 108 cells' dumps identical to the base.

## Residues

- CA a02, a10, a15, a18: the class representative's parent, which golden puts at the importing module_inst with vpiInstance. The base has it with no alias.
- CA a08, a16: the $unit specialization's location.
- CA a09, a14, a17: other orders or forms (struct target, same class, chain).
- HP p05, p13, p23: a direct bound.
- HP p08, p20: an indexed select and a bit select.
- HP p11, p12: a default-mode fullname, on the base too.
- HP p16, p24: a generate block's own localparam.
- HP p21: the type parameter struct's reference name with -elabuhdm.
- SP s01-s12: the class-scope dynamic container typedef's element reference (next cause of ClassScopedTypedefMember).
