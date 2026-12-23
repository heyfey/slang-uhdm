# Pass 635, verifier (v11u635repro)

Verdict: **ACCEPT-WITH-FIX**. Base c0ad4f623 (the implementer's patch,
written on 516fd4853, applied with `git apply -3`).

| law | verdict | suite rows it carries |
|---|---|---|
| § impPkgVarTdUnseenDefTs635 | ACCEPT | ImportPkgVarType, import_pkg_var_type (both modes) |
| § impPkgVarTdUnseenVarKind635 | ACCEPT | the same two rows, elaborated view (testflags) |
| § pkgScopedVecMemberElemShares635 | ACCEPT-WITH-FIX (§ pkgScopedVecMemberUnit635v) | PkgTypedefMemberPackedDim, pkg_typedef_member_packed_dim |
| § pkgAggElabAliasInstance635 | ACCEPT | PkgTypedefMemberPackedDim, pkg_typedef_member_packed_dim |
| § ifaceElemCallHierPath635 | ACCEPT-WITH-FIX (§ ifaceElemCallElabCaIdxAtElem635v) | InterfacePortMethodCall, iface_method_nested_query_call |

## Reproduction

- The twelve claimed rows convert on the base c0ad4f623 with the rebased
  binary and with the verified one: CMP_NOTEQUAL to CMP_EQUAL, strict
  `equal`, default and testflags (ImportPkgVarType,
  PkgTypedefMemberPackedDim, InterfacePortMethodCall; import_pkg_var_type,
  pkg_typedef_member_packed_dim, iface_method_nested_query_call).
- The implementer's 58 cells (IV, PQ, MC; both modes): every cell it lists
  as STRICT_EQUAL reads STRICT_EQUAL; every A-clause cell (iv08, iv09, iv13,
  iv20, pq11, pq12, pq18, mc14) is at the base's bytes; mc02 and mc05 move
  toward golden (dump distance 114 -> 36, 311 -> 194), not equal.
- Switch-off identity (205 cells: the implementer's 58 and this grid's
  147, both modes, 410 databases): `R11U635_OFF=1` gives the pristine
  binary's bytes 410 of 410; `R11V635_OFF=1` gives the implementer's
  (rebased) binary's bytes 410 of 410; all five implementer switches
  together give the pristine bytes 410 of 410.

## Breaks found and fixed

1. **`$unit::t [d]` (pkgScopedVecMemberElemShares635 wider than golden).**
   The predicate took every `ScopedName` member type; `$unit::t [3:0] m` in
   a module struct went from STRICT_NOTEQUAL (col) to CMP_FAIL: golden keeps
   the wrapper LOCATED (at `t [3:0]`, after the prefix) and binds the $unit
   typedef, the law wrote an unlocated wrapper (idnew: a `logic_typespec`
   at 0:0 that neither golden nor the base has). Fix § pkgScopedVecMemberUnit635v
   (src/TypeEmit.cpp, `pkgScopedVecMember635`): a `$unit` prefix abstains
   (base bytes). Switch R11V635_PKGSCOPEDUNIT_OFF. Pair Q/b29 against Q/b01.
2. **The elaborated clone of an operation RHS (ifaceElemCallHierPath635).**
   `assign o = a[1].g(i) + 4'd1` (also `~a[1].g(i)`, `{a[1].g(i)}`,
   `c ? a[1].g(i) : a[0].h()`, `a[K].g(i) + 4'd1`): Surelog re-writes the
   elaborated continuous assignment as a clone, and clone_tree parents the
   index at the clone's bit_select, a reference index named through the
   path (`work@top.a[K].g.K`). The law hung the clone's constant unparented
   and the reference at the path with `work@top.K` (e04 STRICT_NOTEQUAL
   fullname; the others' parent invisible to the default strict reading but
   printed by idnew as new keys). Fix § ifaceElemCallElabCaIdxAtElem635v
   (src/ExprEmit.cpp, at the law's element): in `contAssignView == 2`, a
   system-call RHS excepted, the index parents at the bit_select and a
   reference is handed to the 178 drain, the ground
   hierPathSelIdxCloneKeepsElem178v already holds for the variable-read
   form. Switch R11V635_ELABCAIDX_OFF. Pairs M/e04 against M/d03, M/d14
   against M/d01. After it d14, d19, e04, e06, e07 read STRICT_EQUAL in
   both modes with idnew empty. (The variable-read form `a[1].d + 4'd1`
   keeps a constant index unparented in its clone at the base too, M/e01,
   STRICT_EQUAL under the default reading; that is not this pass's object.)

## Held-out grid (written before the implementer's cases were read)

147 cells in five groups, `gen/gen*.py` (each takes its output directory),
both modes, `--single-unit` as the probe stage runs a case; judged by
verdict, by `idnew.py` (golden, base, ours) and per key where it printed.

| group | cells | EQUAL after, both modes | of those not equal on base | law fires, not equal |
|---|---|---|---|---|
| V (imported package variable) | 34 | 18 | 14 | 5 |
| Q (`pkg::t [d]` member) | 37 | 23 | 20 | 7 |
| G (package aggregate alias instance) | 34 | 28 | 7 (1 more byte-moved, dump-equal) | 2 |
| M (interface-array element call) | 38 | 23 | 19 | 6 |
| X (combinations) | 6 | 5 | 5 | 1 |

Axes varied. V: typedef kind (struct, enum, union, vector, typedef of a
typedef, a third package's typedef reached by wildcard in the variable's
package), import form (named in body, in the module header, at file level,
typedef imported after, typedef imported at file level, named plus wildcard,
`export` through a second package, transitive wildcard), the read form
(plain, field, package-qualified with and without import, assignment
target, port actual, in a function, with an initializer), two variables,
a parameter of the same type, a `wire`, dims (packed, unpacked), two
importing modules, an interface importer, a same-name typedef at $unit and
in the module, anonymous struct, plain logic, a qualified declared type.
Q: where the struct stands (module, package, $unit, interface, class at
file level, class in a package, generate block, module function), union,
nested, typedef kind (logic, bit, signed, struct, enum), the dimension
form (literal, sized literal, local parameter expression, third package's
parameter, the typedef's own package parameter), the scope prefix (package,
`$unit`, class, parameterized class), package order (two orders), chains,
two users, two modules, a port, an unpacked member, two members in one
declaration, the same type used as a variable. G: package, union, nested,
class in package, class at file level, $unit, interface, module function and
package function, imported typedef, enum and struct element, with and
without dims, unused, wildcard import, two packages. M: index form
(decimal, 0, sized, based, unsized, hex, parameter, localparam with
underscore, expression, package parameter, genvar, genvar expression,
parameter and localparam in a generate block, blanks), the position
(cont assign, always_comb, initial, function, port actual, argument of a
module function, nested call, operation, ternary, unary, concatenation,
generate if / for), no-argument call, element argument, task call, a
modport array port, an array with a `[1:2]` range, a module instance
array, a scalar instance. X: pass 632's laws in the same design, the IV law
with a `p0::t [1:0]` member, a struct package before a second user, bare and
scoped member in one struct, a parameter-sized typedef.

What every cell shares (unvaried): one file, one top module, `--single-unit`;
names are short and distinct per role.

Coverage (cells where golden shows the behaviour; the law reproduces it in):
- impPkgVarTdUnseenDefTs635: golden writes the unsupported_typespec in 24 V
  cells; the law in 19 (gaps a06 third-package typedef, a10 export, a19
  packed dims, a36 unpacked = iv13, a37 file-level import = iv08).
  Where golden binds a visible typedef (a07, a09, a17, a31, a34, a35, a38)
  the law abstains: true boundaries.
- impPkgVarTdUnseenVarKind635: golden keeps `struct_var` in every fired
  struct cell (elab); enum, union and vector variables were already right.
- pkgScopedVecMemberElemShares635: 27 of 29 (gaps b15 class at file level,
  b23 module function local); b29 `$unit::` fixed to abstain; b18 ($unit
  struct, golden a packed_array_typespec) and b30/b34 (class prefix: golden
  an unsupported_typespec) are not the behaviour, base bytes.
- pkgAggElabAliasInstance635: every package cell with a dimensioned bare
  member converts (c19, c20, f05, f06, f08, f11, f13, x05) or moves (f09,
  f10); class in a package (f01) and file level stay at base and equal.
- ifaceElemCallHierPath635: 27 of 34 interface-array cells; the 7 gaps are
  index forms that are not a plain decimal or a name (d02, d04, d05, d18,
  d21, d24, d27; golden writes the element form there too).

## Per-key reading of the cells idnew prints (final binary)

Only three, all M, elaborated mode, each key at the base's own count:
- d06 (genvar loop), d12 (port actual), d30 (generate if, parameter
  index): ours writes the hier_path form as many times as the base wrote
  the method_func_call form (d06: golden 3, base 4, ours 4; d12: golden 2,
  base 3, ours 3; d30: golden one `a[K].g` and one folded `a[1].g`, base 2,
  ours 2 `a[K].g`). The extra copy and the unfolded generate index are the
  base's; no key rises above the base's count of the same object.

## Residues ranked

1. Index forms the element form does not cover (d02 sized, d18 hex, d27
   unsized, d04 expression, d05 package parameter, d21 genvar expression,
   d24 blanks): golden the same element form with that index; ours the
   base's form.
2. The imported-variable gaps (a06, a10, a19, a36, a37).
3. Generate copies of the element call (d06, d15, d30, d31, e03): one
   copy too many (the base's count), the generate index unfolded.
4. Q/b15 and Q/b23 (golden unlocates; ours the base's located wrapper).
5. Q range bounds folded (b06, b19, b05, b27): the base's range rule.

## Meeting other passes

- 632 (in the base): its unreached-copy drop runs in `uhdm_main.cpp` after
  `exportDesign` returns; this pass's rebinding runs inside `exportDesign`
  (beside drainLocalEnumClone624). Cells X/x01 (632's part-select bound in
  a generate loop) and X/x02 (632's generate function formal plus an
  element call) carry both and read STRICT_EQUAL in both modes.
- 616 (in the base): class-property typespec copies; Q/b32 (a `p::t [1:0]`
  member of a struct in a class in a package) reads STRICT_EQUAL.
- 633 / 634 / 636 (not in the base) touch TypeEmit.cpp and ExprEmit.cpp:
  no rule here writes interface-port typedef sharing or packed-alias type
  links; the shared ground is buildStructTs's member arms (633 stops a
  member-value stamp on shared structs) and the dotted call arm.

## Gate (every stage but downstream, verified binary)

Predicted movers: the twelve rows above (CONVERSION, both modes); the 97
new cases of this directory and the implementer's 38 as only-fresh;
the implementer's two probe conversions (r11u279repro B/b13_module_struct_ctl,
r11u305repro TQ/s05_packed_dim); in sv-tests none expected to leave EQUAL;
open rows moving content: Tnoc (both modes), struct_member_elem_writes_update_range,
v11u290repro VT/vt19_struct_member_and_net.

Run once on the frozen verified binary (`tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"`): exit 0.

    probe       regressions=0 conversions=2 changes=0 only-fresh=135 only-committed=0
    surelog     regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Movers equal the prediction: the twelve suite rows; probe r11u279repro
B/b13_module_struct_ctl and r11u305repro TQ/s05_packed_dim (STRICT_NOTEQUAL
file -> EQUAL); 135 only-fresh = this directory's 97 cases and the
implementer's 38. Both probe conversions hold the law's own predicate (a
module struct member `q2::row_t [0:1] U`, `pk::w_t [1:0] a`: a package-scoped
vector typedef with a packed dimension), not a wider rule reached by the
unlocated wrapper. The downstream stage was not run (the master's landing
gate). uhdm2rtlil rows whose database content moved while their verdict
stayed not equal: struct_member_elem_writes_update_range (both modes); the
ibex_* rows and prim_lfsr_perm are path noise (below).

## Content scan (against the control sweep of c0ad4f623)

`scripts/content_scan.sh` of the gate against the control sweep of
c0ad4f623: 356 pairs moved content: 135 ONLY_SWEEP (the new cases), 219
NOT_EQUAL, 2 STRICT_NOTEQUAL, 1 RAW_STRICT_EQUAL.

| rows | reading |
|---|---|
| the twelve targets; probe b13, s05 | gate conversions |
| surelog Tnoc, default and testflags | per key (golden / base / ours): 42 keys moved in each mode, all 42 toward golden, none away, none above both golden and base; key distance 1192261 -> 1186309 (default), 1192214 -> 1186262 (testflags) |
| uhdm2rtlil struct_member_elem_writes_update_range, both modes | per key: 10 keys moved, 10 toward golden (the `racl_role_t` alias clones and their ranges go, the unlocated member wrapper comes), idnew empty |
| probe v11u290repro VT/vt19_struct_member_and_net | dump distance 46 -> 35, idnew empty: the `p::t` member wrapper unlocated, the alias clone gone |
| SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, ApbSlave (9 databases), every ibex_* row and prim_lfsr_perm (50 databases, both modes); 13 sv-tests databases (a sample of every 13th of the 157 moved: UVM and constraint rows) | path noise: the pristine binary rerun in this worktree on the same command lines gives databases STRICT_EQUAL (`--canon-fullname 2`) to the gate's, 72 of 72 |
| probe r11u123canon t07_nested_struct_dag16 (RAW_STRICT_EQUAL) | the pristine rerun's object list is identical to the gate's, key for key; the source holds no construct the laws read |

No open row moved away from golden.

No independent second verifier ran; the master's landing gate follows.

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 634 without a
conflict. On the landing binary, 24 cells under `landing/`, default
and elaborated mode, read by verdict, by `idnew.py golden base
patched` and by the list of all objects. The verifier's grid varied
the visibility of the typedef, the order of the packages and the
form of the index; the held-out cells vary the place of the
construct and the kind of the type:

- the imported variable (ia1 to ia9): a child instantiated twice,
  a child in the parent's generate block, the import in the module
  header, two variables of one type, an enum, a vector typedef and
  a union as the variable's type, the import inside a generate
  block, the type also used by a port through its qualified name;
- the package-scoped member (pa1 to pa8): a child twice, a struct
  and an enum as the element, a package parameter in the
  dimension, two members of one type, the type also used by a
  port, a variable instead of a port, a module-scope struct in a
  child instantiated twice;
- the element call (ma1 to ma7): a child twice, the array as an
  interface-array port of a child, a parameter index with two
  overrides, a signal as the argument, two calls in one continuous
  assignment, a call as an if condition, a for-generate in a
  child.

Result, both modes alike: 19 cells convert to STRICT_EQUAL (18 from
CMP_FAIL, pa8 from STRICT_NOTEQUAL), two move toward golden and stay
open (ma2, the interface-array port: the verifier's abstention;
pa4, the parameter dimension: the objects beyond golden fall from
13 to 1), two stay at the base's bytes (ia8, the import inside a
generate block; pa3, the enum element), one is equal before and
after (pa2, the struct element). No cell is right before and wrong
after; idnew prints nothing in any cell of either mode; no count of
objects beyond golden or of golden's objects missing rises. The
object lists of the landing binary equal those of the verifier's
binary on all 24 cells.

Clause pairs rerun on the landing binary, sources diffed: iv01 /
iv02 (one line: the import by name or by wildcard), iv19 / iv18
(one word: `wire`), pq01 / pq04 (the member's type written
`ep::l_t` or reached bare through an import; both convert, each
by its own law), pq14 / pq15, mc03 / mc04 (the element of an
instance array or the whole instance), and the verifier's
b29_unitscoped / b01_modstruct and e04_callbinop_param / d03_param:
each reads as its clause says.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on five
stages. Surelog suite: ImportPkgVarType, InterfacePortMethodCall
and PkgTypedefMemberPackedDim convert in both modes; uhdm2rtlil:
import_pkg_var_type, pkg_typedef_member_packed_dim and
iface_method_nested_query_call convert in both modes; probe: 2
conversions (r11u279repro B/b13_module_struct_ctl, r11u305repro
TQ/s05_packed_dim) and 135 new cases; sv-tests: no mover.
Downstream: iface_method_nested_query_call STATUS_DIFF to
IDENTICAL, import_pkg_var_type EQUIVALENT to IDENTICAL.

Bytes against the control sweep of the head: besides the converted
rows, Tnoc (both modes) and struct_member_elem_writes_update_range
(both modes, and its downstream database) moved and stay open. Read
against golden by the list of all objects: Tnoc default, objects
beyond golden 430594 to 428610 and golden's objects missing 761667
to 757699 (testflags 430557 to 428573, 761657 to 757689);
struct_member_elem_writes_update_range, 44 to 30 and 9 to 7 in both
modes; idnew prints nothing in the four rows. Content scan: 20
pairs moved: the twelve converted rows, the two probe conversions,
Tnoc in both modes and in sv-tests, the uhdm2rtlil row above in
both modes, and the open probe case v11u290repro
VT/vt19_struct_member_and_net (the verifier read it: dump distance
46 to 35).
