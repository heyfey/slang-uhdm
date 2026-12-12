# Pass 699 (implementer): anonymous aggregate elements of unpacked-array struct members

No independent verifier ran inside this pass; the campaign's verify-pass
follows it.

## Table by cause (the nine targets of the brief, both gate modes)

Distances are object keys golden and ours do not share (idlist key: kind,
name, line:col, parent kind, parent name): `vis` without the parent in the
key, `all` with it.  `default` and `testflags` are the gate's two modes; for
these uhdm2rtlil rows both read the same.  Base = d0896cfa3, after = this
pass's final binary.

| Test | What differs (keys) | Where / view | Cause | Comparator | Taken | default vis/all before -> after | testflags before -> after |
|---|---|---|---|---|---|---|---|
| struct_unpacked_array_member_genvar | (1) the anonymous struct ELEMENT of `struct {..} mtimecmp[2]` missing: struct_typespec x6, typespec_member x10, logic_typespec x6, range/constant/operation of the array and of the members, 12 ref_typespec (52 keys); (2) the array of a member of a NESTED anonymous struct written in the clone shape (array at the member ref, named Elem ref, range at the array: parents and names); (3) the element's nested member refs named `low.next` instead of through the member | typedef listing, both module listings | (1) the element of an unpacked-array member was built only for vector kinds; (2) the listing shape was keyed on a dotted alias name, a nested anonymous struct has none; (3) the anonymous-member ref chain stopped at the array | uhdm-cmp (1), strict fullname/parent (2, 3) | yes: § anonStructElemMemberTs699, § anonMemberArrayListingShape699, § anonElemMemberRefChain699 | 56/60 CMP -> 0/0 STRICT_EQUAL | 56/60 -> 0/0 STRICT_EQUAL |
| func_const_table_packed_elem_select | (1) the package parameter `RandWidth = LfsrWidth / 2`: golden folds the rhs in one listing and keeps the operation in the other (order swapped against ours); a ref_obj's actual; 4 int_typespec 9:13 under ref_typespec (golden) vs parameter; (2) the import typespec of the module-header import: golden one unparented, ours two parented at the module (dump-invisible) | package parameter, import | (1) a value fold of a package parameter read through an import (pass 680's ground); (2) import_typespec parent | strict decompile (1) | no: value fold, no rule found on pairs this pass | 6/14 -> 6/14 | same |
| packed_struct_array_member_read | (1) input port `psam_pkg::keymgr_data_t [N-1:0] rom_digest_i` read with a genvar index in a generate-for: golden packed_array_net/struct_net, ours packed_array_var/struct_var (4 keys); (2) `$bits(rom_digest_i[k].data)` as a parameter override actual: golden keeps the sys_func_call with a hier_path, ours folds to 256 (about 15 keys); (3) `$bits(a[0].data)` in a module body (cell PN pn03, golden folds where ours does not) | port, parameter override | (1) net kind of a packed-array port read in a generate scope (pair: scratch PN pn04 genfor read -> net, pn01 body read -> var); (2) `$bits` fold boundaries | uhdm-cmp | no: two rules, neither proven this pass | 27/35 -> 27/35 | same |
| typedef_packed_alias_elem_dyn_row_select | (1) spans of `$unit` typedefs `WordIdx`/`LineT`/`InsnPath` (golden stretched to a use: 11:9-22:22, 23:3-23:29, 9:9-24:29) and a `$unit` named-dims copy (about 14 keys); (2) the port actual `.seed(i == 0 ? seedA : seedB)` in a generate-for: golden folds to the chosen ref_obj, ours keeps the operation (12 keys; scratch TC tc01/tc02 fold, tc03 continuous assignment does not) | `$unit` typedefs, port high-conn | (1) `$unit` named-dims shape (pass 695's residue); (2) constant-condition ternary port actual folded | strict / uhdm-cmp | no: (1) pass 695's verifier residue; (2) a rule seen on three cells, not crossed, and it alone converts no row | 28/34 -> 28/34 | same |
| struct_array_elem_pattern_assign | `2'(k)` in a pattern under a generate-for: golden a 2-bit constant without decompile, ours the cast operation (4 x 5 keys); parents of pattern operands | generate scope pattern | cast-of-genvar fold (evaluator) | uhdm-cmp | no: value fold, rule not found | 28/52 -> 28/52 | same |
| param_default_pattern_packed_words | `localparam int unsigned RepWidth = RepWidths[d-2]` in a generate scope: golden types the folded constant by the vector parameter's WHOLE logic_typespec (12:13-12:37), ours by int (2 keys); golden keeps an unreached copy of `assign rep_o[(d-2)*32 +: 32] = 32'(local_rep)` per iteration (26 keys, unreached) | generate scope parameter | element select of a packed vector parameter folded | strict | no: one comparator key per iteration, rule not proven | 30/40 -> 30/40 | same |
| param_dyn_elem_select | a localparam typed `pdes_pkg::fmt_ut_t` (= `typedef ut_e [0:NFMT-1]`): golden a packed_array_typespec with an enum element clone (enum_typespec, enum_const x3, ranges, 33 keys), ours a logic_typespec | localparam typespec | package typedef of a named enum with dimensions (the shape of pass 108/111/695) | uhdm-cmp | no: not decoded to a rule this pass | 39/49 -> 39/49 | same |
| func_struct_array_member_cond_write | in a PACKAGE function, `part_access_t [NumPart-1:0]` (return and local `acc`): golden keeps the bound `NumPart-1` as an operation over `pkg::f::acc::NumPart`, located; ours folds to 3, unlocated (34 keys); the import typespec as in the second row (2 keys) | package function | pass 687's named abstention (tools/probe/r11u687repro/cases/pf/p02_local) | uhdm-cmp | no: not reached this pass | 40/42 -> 40/42 | same |
| const_func_case_chain | (1) package function `return 32` in case arms: golden types the constant by the function's return typespec (10 ref_typespec); (2) the module parameter `CONV_INT` value: golden `4'b1111` BIN typed `ifmt_logic_t`, ours UINT 15 typed `pk::ifmt_logic_t`; typedef range constants | package function, parameter value | (1) return-constant typespec; (2) fold format of a function-call parameter | uhdm-cmp | no: not reached | 41/43 -> 41/43 | same |

Shared causes: the import typespec of a module-header import (rows 2 and 8,
dump-invisible).  None of the causes this pass took is in another target.
Causes held by other passes: none of 694 / 696 / 697 / 698's shapes is in
the row this pass converted.

## Laws

All five are in src/TypeEmit.cpp (struct and union builders) and
src/ParamEmit.cpp (the package instance stamp), state `aggBuild699` and
`listingArrayElem699` in src/law/LawState.h.  Surelog's rule is one loop,
CompileType.cpp:2033-2103 (the struct / union member loop of
compileTypespec): the member's Data_type is compiled with the containing
struct as `pstmt` and parented at the typespec_member; an unpacked dimension
wraps it in an array_typespec with no parent whose ranges come from
compileRanges(..., pstmt, ...) and whose Elem ref_typespec has neither
parent nor name.

### § anonStructElemMemberTs699 (R11U699_ANONSTRUCTELEM_OFF)

A struct or union member that is an unpacked array of an anonymous struct or
union (`struct {..} m[2]`) gets the ranged array_typespec whose Elem ref
reaches a fresh struct_typespec (or union) built from the member's own type
syntax, parented at the member.  The pristine arm built the element only for
vector kinds (`anonAggregateElemTs`) and left the array bare for a struct.

### § anonMemberArrayListingShape699 (R11U699_ANONMEMBERARRAYMAIN_OFF)

An unpacked-array member of a struct built below a module, package or class
listing (the nearest named struct on the build stack has a dotted or scoped
alias name) or of an anonymous struct variable takes the listing shape:
array_typespec, Elem ref and the `1` constant parent-free, the Elem ref
unnamed, the element parented at the member, and the range parented at the
struct one level above the struct that holds the member (none at the
outermost).  The pristine arm keyed this shape on the alias name alone, so a
nested anonymous struct (empty alias) took the clone shape.  It abstains
inside a clone build (any frame built under castAggCloneCtx,
structCloneMemberRefParent or paramOpCloneCtx: golden keeps the clone shape
for a struct parameter's copies, cell sa39) and below a bare alias name (a
`$unit` typedef listing or a typedef clone: golden writes the listing shape
for `$unit` too, cells sa26/sa09, but a bare name does not tell a `$unit`
listing from an element clone, so the law does not reach it).

### § anonElemMemberRefChain699 (R11U699_ANONELEMREFS_OFF)

anonMemberRefChainName134 (pass 134)'s chain runs through an unpacked-array member in
the listing shape to its anonymous element: the element's member refs, and
those of anonymous aggregates nested in it, are named through the member.

### § pkgNestedElemInst699 (R11U699_PKGELEMINST_OFF)

In a package, the element typespec of a listing-shape array member (and the
members of an anonymous aggregate element) carries the package's
vpiInstance; the array_typespec does not (pkgNestedAnonAggMemberInst461 (pass 461)
stamped the array instead).

### § anonChainPkgSep699 (R11U699_ANONCHAINSEP_OFF)

When anonMemberRefChainName134 (pass 134) prefixes an inner chain already named with
"." (`m.x`) by a package prefix, the inner joins become "::" too
(`p::p::t_t::r::m::x`): Surelog's ComputeFullName joins the whole chain with
"::" once a package is on it.  This is a base cause (cell sa34 was
STRICT_NOTEQUAL on the base) that the package cells of this law family meet.

Clause table: CLAUSES in this directory.

## Grid

tools/probe/r11u699repro/cases/SA (41 cells; the cells that read
STRICT_EQUAL on the final binary are copied, with LAW files, under
tests/probe/r11u699repro/cases/SA).  Axes: element kind (anonymous unpacked
struct, packed struct, union member, packed union element, enum, logic,
named struct), dimension form (`[N]`, `[l:r]`, parameter size, two
dimensions, none), depth (outermost, nested, two levels down, element with a
nested anonymous member), home (module typedef, package typedef, `$unit`
typedef, anonymous variable, generate-if, function local), instances (one,
two, three in a generate-for), clone (struct parameter).

### Coverage (final binary, both modes: default `-parse` and `-elabuhdm`)

- Cells where golden differs from the base: 31 of 40 (the others are the
  controls sa02, sa03, sa25, sa35, sa38, sa40 equal on the base, sa22,
  sa26, sa37 base controls with their own differences).
- Cells the final binary reads STRICT_EQUAL: 20 law cells (all moved to
  tests/probe/r11u699repro/cases/SA) in both modes, except sa10 (an
  anonymous struct variable; elab mode keeps the base's member-ref names).
- Switch-off identity: with the five R11U699 switches set, the final binary
  writes the pristine binary's bytes on all 40 cells and on the target row.
- Objects (lcobjects.sh, both modes): golden's objects missing never rise
  (go_n <= go_p in every cell).  Cells with a key above golden's and the
  base's count, every one named:
  - sa04 (`[0:1]`), sa15 (`[N]`): the range the member arm writes for every
    element kind is unlocated / folded where golden locates it / keeps the
    parameter reference; the base writes the same keys for a logic element
    (sa22, sa37).  The struct element now goes through that range.
  - sa09 (`$unit` typedef): the abstention of § anonMemberArrayListingShape699;
    the anonymous element takes the base's bare-alias clone shape, the keys
    the base writes for a logic element there (sa26).
  - sa39 (a struct parameter's copies): golden parents the whole clone tree
    of the parameter at refs; the base already parents the nested anonymous
    member `r` of those copies at its typespec_member (no clone flag is set
    for them), and the laws follow the base there.  Distance to golden
    falls (keys 120 -> 96 with parents, 96 -> 52 without), golden's objects
    missing 108 -> 72, ours beyond golden 12 -> 24 (parents only).
- Instances: one, two (sa13), three in a generate-for (sa14), generate-for
  reads (sa06): equal, no surplus.

### Targets before -> after (both modes read the same)

| Row | default vis/all | testflags vis/all |
|---|---|---|
| struct_unpacked_array_member_genvar | 56/60 CMP -> 0/0 STRICT_EQUAL | 56/60 CMP -> 0/0 STRICT_EQUAL |
| func_const_table_packed_elem_select | 6/14 -> 6/14 | 6/14 -> 6/14 |
| packed_struct_array_member_read | 27/35 -> 27/35 | 27/35 -> 27/35 |
| typedef_packed_alias_elem_dyn_row_select | 28/34 -> 28/34 | 28/34 -> 28/34 |
| struct_array_elem_pattern_assign | 28/52 -> 28/52 | 28/52 -> 28/52 |
| param_default_pattern_packed_words | 30/40 -> 30/40 | 30/40 -> 30/40 |
| param_dyn_elem_select | 39/49 -> 39/49 | 39/49 -> 39/49 |
| func_struct_array_member_cond_write | 40/42 -> 40/42 | 40/42 -> 40/42 |
| const_func_case_chain | 41/43 -> 41/43 | 41/43 -> 41/43 |

### Predicted movers (written before the gate)

- uhdm2rtlil struct_unpacked_array_member_genvar, default and testflags:
  CMP_NOTEQUAL -> EQUAL.
- probe: the 20 new cases under tests/probe/r11u699repro (new, EQUAL); no
  existing case moves.
- Surelog suite: none predicted (no open row was read with this shape).
- sv-tests (stage not run by the implementer): rows with an anonymous
  struct or union array member or a nested anonymous struct holding an
  unpacked array may change bytes (the struct/union typedef tests under
  chapter 7); predicted no verdict change.

### Gate (final binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit 0)

- probe: regressions=0 conversions=4 changes=0 only-fresh=20 only-committed=0.
  The 20 new cases are this pass's (all EQUAL).  The four conversions were
  not predicted: r11u461repro/cases/UN/un21, un26, v11u461repro/cases/VC/vc08,
  VN/vn03 (STRICT_NOTEQUAL fullname -> EQUAL), all by § anonChainPkgSep699
  (traced): pass 461's nested anonymous unions in a package, whose inner
  chain was joined with "." under a "::" prefix.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2 (struct_unpacked_array_member_genvar
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL, as predicted).
- sv-tests and downstream: not run by the implementer.

### Content scan (gate against the control sweep of d0896cfa3)

71 pairs moved in content: 20 ONLY_SWEEP (this pass's new probe cases), the
4 probe conversions above, the target row in both modes, and 45 + 2 pairs
of the known worktree noise (`__FILE__` path strings: the UVM rows
SimpleUVM, MiniAmiq, SeqDriver, Scoreboard and the ibex / prim rows of
uhdm2rtlil; ApbSlave's column).  The pristine binary, rerun on each of
those 47 rows' own command lines in this worktree, writes a database that
reads STRICT_EQUAL (`uhdm-strictcmp --canon-fullname 2`) against the
gate's: the pass did not touch them.  No open row moved.

## Slips

- One `rm -rf` of a scratch grid cell directory ran chained behind other
  commands in one Bash call (a literal absolute path under this pass's
  scratch); every other removal was a call of its own.
