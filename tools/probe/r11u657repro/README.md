# Pass 657 (r11u657repro): an operation golden keeps where ours writes a constant

Base feccfdfdd (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer pass; the verifier is v11u657repro.

## Table by cause

| Test (rows) | What differs first | Where, view | Cause | Taken |
|---|---|---|---|---|
| bits_pkg_typedef_alias (d, t) | golden keeps `$bits(pk::alias_t)-1` as an operation over a `$bits` sys_func_call, ours a folded constant | port and variable ranges, both views | `$bits` of a package alias-of-typedef is not sized by Surelog | yes: § pkgAliasBitsKeeps657 |
| | the kept call's ref_obj spans `pk::` alone | the same ranges | a scoped query-call argument is located at its scope prefix | yes: § scopedSysArgRefScopeSpan657 |
| | the topPackages struct alias has no parent, its references are named `pk::alias_t`, `pk::alias_t.a` | elaborated package listing | the struct alias of a signal written whole by a continuous assignment is unparented (UhdmWriter::writeCont_assign) | yes: § pkgStructAliasWriteUnparent657 |
| struct_member_typeparam_array (d, t) | golden keeps `N-1` in the range of the type parameter default's member `entry_t [N-1:0] arr`, ours UINT:3 | type_parameter struct_typespec member, elaborated | the boundary of pass 35's type-parameter anonymous-aggregate default for a member whose element is a named struct (grid TP: tp02 `logic [N-1:0]` is equal; tp01, tp03 are not); behind it ours writes an extra unparented struct copy and member references named `hdr` where golden writes `work@dut.bundle_t.hdr` (tp04, tp05 with no symbolic dimension differ the same way on the base) | no: the type-parameter ground of passes 647 and 653; the operation alone would not convert the row |
| OverriddenTableSelect (d, t) | golden keeps a multi-dimensional packed parameter's concatenation value as an operation (vpiReordered) with its typespec | override param_assign | a long tail (thousands of dump lines) | no (as pass 648) |
| param_genscope_localparam_elem_override (d, t) | the same, an element of a two-dimensional packed parameter | a generate scope's localparam, override | a long tail | no (as pass 648) |
| genvar_param_slice_by_struct_array_member (d, t) | the same kind of kept concatenation | a localparam over a genvar-indexed slice | a long tail of later differences | no (as pass 648) |

## Laws

### § pkgAliasBitsKeeps657 (src/TypeEmit.cpp, helper pkgAliasBitsCall657 and its use in makeTypespec; R11U657_ALIASBITS_OFF)

Golden's rule: a range bound holding `$bits(P::T)`, where T is a typedef of
package P declared over another named type (`typedef base_t T;`,
`typedef pk::base_t T;`, with packed dimensions or through a chain), is not
folded in any view. Golden keeps the sys_func_call over a ref_obj `P::T` with
no actual, and keeps the operation around it unreduced. `$bits` of the base
struct folds, as does the alias reached through a wildcard import or a
module-local alias. Abstains on: a name operand beside the call; another
system call in the bound; a bound written in a typedef declaration; a
parameter initializer; a continuous assignment; `$size`.

### § scopedSysArgRefScopeSpan657 (src/TypeEmit.cpp, the system-call argument ref_obj fallback of emitSyntaxExpr; R11U657_SCOPEDARGSPAN_OFF)

Golden's rule: a query-call argument written `X::name` (X a package or a
class) that stays a ref_obj is located at `X::` alone. The same name reached
through an import spans the name. Abstains on a nested or parameterized
scope (golden spans through the last scope).

### § pkgStructAliasWriteUnparent657 (src/ParamEmit.cpp, pkgStructAliasWrite657, run after pass 284's alias names; R11U657_STRUCTALIASWRITE_OFF)

Golden's rule: the elaborated package listing's object of a packed struct
alias-of-typedef is written without a parent when a continuous assignment
writes whole a signal declared with the alias in a module body. Its typedef
alias reference is then named `P::T` and each member's reference `P::T.m`.
A signal written by always_comb, written member by member, declared in a
generate block or in an interface, or an unwritten port keeps the package
parent. Abstains on a net declaration assignment (golden uses another
naming), a variable initializer, and a union alias.

Every clause and its pair or abstention cases: CLAUSES.

## Grid

Cases equal in both modes: tests/probe/r11u657repro/cases/{AV,BA,OF,SP,GS}
(48 cases). Residues and abstentions: tools/probe/r11u657repro/cases.
Every cell was run in both modes (default and --elabuhdm) on the base and
the final binary. In every cell, idnew (idlist195) prints no key, and no
cell's object count beyond golden rises above the base's.

- 81 cells. In 64, golden differs from the base in at least one mode. The
  final binary makes 33 of them strictly equal in both modes (b03 and b08
  among them; with BA v01 a copy of AV v01, they stay in tools/probe). The
  other 31 are named abstentions or residues: CLAUSES, and grid TP, which
  is the ground of struct_member_typeparam_array, not taken.
- Cells equal on the base: 17. None moved (pn=SAME in both modes).
- The parent comparator (`--parent 3`) shows parent records only where the
  base has the same records. These are pass 284's parentless vector and int
  alias listing objects (b03, b08, b04, v06, sp04) and the generate block
  typespec (g01). None rises.

Generate scopes (grid GS, the master's note): a generate-for with three
iterations, a generate-if, and a child module instantiated inside a generate
block and twice outside one, with sized (`4'd1`) and unsized (`'d1`) literal
operands, for each of the three laws, in both modes. Each cell was read by
the total object count and per key. idnew prints no key in any of them. In
no cell, in either mode, are more objects beyond golden than on the base:
g1/g2 default go from +9/+3 on the base to +6/+2, g3/g4 from +3/+6 to 0. The
total rises in g1 and g2 (154 -> 163 against golden's 160) because the kept
call writes golden's operation objects, while the surplus that remains is
the base's unparented generate typespec. 6 cells equal in both modes
(tests/probe/.../GS); 9 residues (CLAUSES).

The switch-off run: each switch moves back exactly the cases its LAW file
names.

## Predicted movers

- uhdm2rtlil bits_pkg_typedef_alias default and testflags:
  CMP_NOTEQUAL -> equal.
- No other status mover predicted. The equal rows holding a scoped query
  argument were pre-checked on the final binary and stay equal in both modes:
  pkg_typedef_member_packed_dim, bits_of_type_param, PkgTypedefMemberPackedDim,
  ParamComplex, ParamComplexVerilator and AllPackageSignal. Open rows of the
  large corpora (opentitan, pavona) may move content.

No independent verifier has run yet (v11u657repro to follow).

## Gate (final binary, stages probe, surelog and uhdm2rtlil; exit 0)

    probe      regressions=0 conversions=4 changes=8 only-fresh=48 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0

Suite movers: bits_pkg_typedef_alias default and testflags, CMP_NOTEQUAL ->
CMP_EQUAL, as predicted. Probe movers, not predicted, all toward golden:
r11u525repro W/w05_alias and W/w10_alias_port (fullname -> EQUAL, the
struct alias law), v11u568repro VB/x19 and VB/x30 (endcol -> EQUAL), and
eight VB cells (x01, x08, x11, x15, x24, x25, x28, x29: file(2) -> file(1)),
from the span law. In each, the objects beyond golden do not rise in either
mode, and idnew prints no key.

Content scan against the base's control sweep: every pair that is not
strictly equal outside this pass's cases and the probe movers above was
rerun with the base binary on the row's own command line. The rerun equals
the gate's database in every case (the checkout path inside `__FILE__`):
the ibex family, prim_lfsr_perm, SimpleUVM, MiniAmiq, SeqDriver, Scoreboard
and ApbSlave, both modes. Tnoc (raw walk): no law of this pass fires there.
The switch-off probe run (all three switches off) changes no committed probe
row: changes=0, conversions=0, only-committed=0; its 19 regressions are this
pass's new cases.
