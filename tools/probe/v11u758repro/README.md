# Pass 758, verifier (v11u758repro)

Base: a64f940fb (the pushed head; pass 755 landed after the implementer's
base). The implementer's patch was moved onto it by the master; its build is
`rebased.bin`, the head's `base.bin`, the verified build `verified.bin`. All
cells run with `--nobuiltin` in the parse (d) and elaborated (e) views
against Surelog v1.96's golden; objects judged by identity (kind, name,
line, parent kind: golden / base / ours) as well as by verdict.

## Verdict per law

| Law | Verdict |
|---|---|
| § oobClsTdArrLocalForeach758, bare spelling | ACCEPT-WITH-FIX (constructor: § ctorLocalAbstain758v; a local shadowing the property: § localShadowsPropBinder758v; the fixed-target abstention was not one: rewritten as a boundary) |
| § oobClsTdArrLocalForeach758, class-scoped spelling | ACCEPT-WITH-FIX (the constructor fix covers it too, k21) |
| § dottedLoopVarRootArrVarInt758 | ACCEPT |
| § refVarDeclSkippedSelAssign758 | ACCEPT |

## The merge (item 1)

- The 47 cases of tests/probe/r11u758repro read STRICT_EQUAL on
  rebased.bin in both views (as on the implementer's final.bin).
- `R11U758_OFF=1`: rebased.bin gives base.bin's bytes on all 65 cells of
  the pass in both views (130 of 130), exit status 0 everywhere.
- Each switch alone (against base.bin): FELOCALTD off leaves only the cells
  of the other two laws moved (b02, b11, c01, c02, c04, c06, c07, c08);
  FESCOPEDTD off gives the base on the scoped cells' share; DOTLVROOT and
  REFVARDECL off each give the base on their own cells only where no other
  law fires. No crash.

## Pass 753's binder (item 2)

- The change sits under `R11U758_FELOCALTD_OFF` (and `R11U758_OFF`). With
  `R11U758_OFF=1` rebased.bin gives base.bin's bytes on all 274 cells of
  tests/probe/r11u753repro, tests/probe/v11u753repro and
  tools/probe/v11u753repro/landing (548 of 548 in two views).
- All 271 cases of the two 753 probe directories read STRICT_EQUAL on
  rebased.bin and on verified.bin in both views. Landing cells z01, z02:
  the base's bytes; z03 (= H/q01) moves CMP_FAIL to STRICT_NOTEQUAL `type`,
  12 to 8 objects beyond golden, 5 to 2 of golden's missing (d view), no
  key above golden's and the base's.
- The boundary: a foreach whose array reference is a placeholder named for
  ANOTHER array than the property (a local loop, a22 a29) is skipped; one
  named for the SAME array (the property loop) is bound to the property's
  copy as before. Golden binds the local loop's variable to the typedef's
  listing and the property loop's to the property's copy.
- Break found: the skip is by NAME. A local that shadows the property
  (`edges_t m_pred;` in another out-of-body method, k15) has a placeholder
  named like the property, the binder rebinds its loop variable to the
  property's copy: STRICT_NOTEQUAL `type` where k16 (the local named
  `m_loc`, one line apart) reads equal. Fixed: § localShadowsPropBinder758v
  (`R11V758_SHADOWLOCAL_OFF`, UhdmExporter.cpp): the loop is a local's when
  a scope between the loop and its subroutine declares the placeholder's
  name. k15, k28 (the local in a begin), k29 (the begin in the property
  loop's own method) read equal; k16, k27 unchanged.

## Item 3: t01 and the fixed target

The trace (`R11U758_TRACE`) shows the law firing on a fixed target: a07
(`§ oobClsTdArrLocalForeach758 x`, `loopvar i`), t01's `list_t l` (two
loops) and `phase::list_t lst` (scoped). a07 and d07 read STRICT_EQUAL in
all four modes (parse and elaborated, with and without the builtin package)
on rebased.bin, CMP_FAIL on base.bin: the abstention named a difference
that is gone on this base (pass 755 is the one source change between the
two bases). The clause is now a boundary (a06 against a07, d06 against
d07, one line each: `[]` / `[4]`, `[$]` / `[3]`), the two cells moved to
tests/probe/v11u758repro/cases/F.

## Item 4: t02

Default view: STRICT_NOTEQUAL `type`, 293 objects against golden's 287.
Objects ours has beyond golden (8): `array_typespec arr_t` parented at
`array_var kids` with its `range`, two `constant`s and a `ref_typespec`,
plus the two `import_typespec p` keys; all eight are in the base's database
too. Golden's objects we lack (2): `ref_obj base` under the `operation` of
`set_t`'s index and `import_typespec p` with no parent: both missing on the
base too. The object left is the property `kids`'s copy of the typedef
`base arr_t[]` (the typedef of a dynamic array of the class itself), not the
select `k[i].kids`: k30 (the class with the typedef and the property, no
method, no foreach) has the same five objects beyond golden on the base and
on ours, byte-identical. No law of the pass wrote any of them.
`foreach (k[i].kids[j])`: golden writes the reference as the placeholder
`k` and `j` as an array_var bound to `arr_t`'s listing, which is what the
law writes (the trace shows it firing on `k ... loopvar j`).

## Item 5: § dottedLoopVarRootArrVarInt758 in the elaborated view

- On the B cells Surelog's elaborated run reports
  `[ERR:UH0725] Unresolved hierarchical reference "".` (b01) and still
  writes a database; b04 (the local written `bit x[ph]`, one line apart)
  reports none. In that database the dotted loop's variable is the same
  object as in the parse view, once per copy: b01 golden e view holds
  `int_var q` twice and the placeholder `ref_var q` twice (parse view: one
  each); ours writes the same objects in the same number, the base wrote
  `array_var q`. So the elaborated view writes the parse view's objects,
  not the base's bytes.
- The rows' goldens: BuildUVMPkg with testflags (an elaborated row, cached
  golden) holds `next_p` of `foreach (p.m_predecessors[next_p])` twice: the
  class listing's copy as `ref_var next_p` over `unsupported_typespec
  (next_p)` 38745:36, the elaborated package's copy as `int_var next_p`
  over an `int_typespec`. That is the shape the law writes, on a row whose
  golden needs no error-bearing cell.
- Pairs one line away (all equal in both views on verified.bin): a member
  associative by int (m01) and by string (m02), a queue member (m03), the
  root the loop variable of a property (m05) and of a local (m06) against a
  formal (m04, the base's) and a plain class variable (m07, the base's),
  two dotted levels (m08), the class instantiated (m09). A root that is
  the loop variable of a queue, a dynamic or a fixed array is an integer
  index: `i.m[j]` does not compile.

## Item 6: § refVarDeclSkippedSelAssign758

- The old law's own evidence (tools/probe/r10buvm19repro/grid19.sv,
  r10buvm33repro/g33a2.sv, r10vbuvm19repro/*.sv, and the .sv files of
  r10buvm20repro, r10vbuvm20repro, r10buvm21repro, r10vbuvm31repro): 38
  files, two views, verified.bin = base.bin byte for byte (one file,
  gv31a3.sv, slang rejects with both binaries).
- Pairs (tests/probe/v11u758repro/cases/N, equal in both views): the
  assignment after the foreach (n01) and before it (n02) alike; a `delete()`
  call (n03), a `push_back` (n04) and a read (n06) keep the typespec where
  the select assignment clears it (n02, n05 on a queue); the declaration in
  a begin (n07), a compound assignment (n12), two locals with one assigned
  (n09: only the assigned one's reference loses its typespec) alike; an
  assignment in a sibling block (n13) and `this.x[..] = ` (n14, a hier_path)
  are not taken; a formal (n08) is an io_decl, the base's. In-body (n10) and
  module function (n11) locals are no ref_var: the law is not reached (the
  base's residues). In a constructor (k23) the law fires and moves the
  reference toward golden (golden has one of the two copies without a
  typespec, so do we).

## Item 7: § oobClsTdArrLocalForeach758, both spellings

- Every word on a pair: own (a01) against a base class's (a17) and a base
  two levels up (k11), the scoped spelling of a base class from the derived
  (k12); a typedef of a typedef (k02: fires, nearer, the class listing of
  the second typedef differs, the base's, as in k03); one dimension against
  two (a25, the base's) and against an element that is itself an unpacked
  array (k09, abstains, the base's); the typedef of the class against the
  package (a16, a20) against a parameterized class specialization through a
  scope (k04: not reached, the base's); out-of-body against in-body (a13,
  a14); function (a01) against task (a15) against the constructor (k24:
  BREAK, fixed below) against a static method (a28); the class in a package
  (a01) against a module (k07: fires, nearer, the listing's full name
  differs, the base's) against the compilation unit (k08: not reached);
  instantiated or not (a02/a01, k18 in generate for and generate if); a
  foreach against a read (a10) against a method call (a11, a12) against an
  index (m10, k19); the loop variable used or not (k01).
- The placeholder: one `unsupported_typespec` named for the local, located
  at the reference (its line and columns), no parent, `vpiInstance` the
  package (none when the class is in a module, k07, as golden), one per
  foreach reference and per copy of the body: two per foreach in both views
  (a01: golden 2, ours 2), four for two loops over one local (a09: golden
  4, ours 4).

## Verifier fixes

1. § ctorLocalAbstain758v (`R11V758_CTORLOCAL_OFF`, src/StmtEmit.cpp):
   a constructor's local is hoisted by Surelog into the package
   (`logic_var x` under `package pk`); golden's foreach over it has one copy
   with an `int_var` and one with a `ref_var` placeholder loop variable. The
   law wrote an `array_var k` bound to the typedef's listing, a key neither
   golden nor the base has (k05, k21-k24: idnew 2 to 3 per cell, both
   views). The law abstains in a constructor: the base's bytes there. Pair
   k24/k25 and k05/k06 (`function new()` against `function void g()`).
2. § localShadowsPropBinder758v (`R11V758_SHADOWLOCAL_OFF`,
   src/UhdmExporter.cpp, in pass 753's binder under the implementer's
   switch): see item 2.

With `R11V758_OFF=1` verified.bin gives rebased.bin's bytes on all 121
cells (242 of 242); with `R11U758_OFF=1` base.bin's bytes (242 of 242);
each verifier switch alone moves only its own cells (CTORLOCAL: k05,
k21-k24, k26; SHADOWLOCAL: k15, k28, k29). On the 274 cells of pass 753
verified.bin = rebased.bin byte for byte.

## Item 8: the uvm_resource group (35 rows)

Read on testbenches/uvm_monitor_env, its cached golden against the control
sweep's database (the base binary):

- uhdm-cmp's first divergence is a `class_typespec (uvm_resource)` 53:3 to
  53:15 that golden writes with a `vpiParameter` `type_parameter
  (uvm_resource.T)` (its `ref_typespec` bound to a copy of the
  specialization's type, here `logic_typespec (uvm_integral_t)` parented at
  the type_parameter) and a `vpiParamAssign` `param_assign` (Lhs the class's
  own `type_parameter uvm_pkg::uvm_resource::T` 52:27, Rhs the
  type_parameter above). It is the type of the macro's declaration
  `uvm_resource#(TYPE) __tmp_rsrc__;` (uvm_resource_defines.svh line 53,
  `uvm_resource_builtin_int_read` with TYPE `uvm_integral_t`,
  `uvm_bitstream_t`, `int`).
- Counts: golden 92 `class_typespec (uvm_resource)` 53:3 (84 unparented, 8
  parented at the package-level `class_var uvm_pkg::__tmp_rsrc__` 53:22,
  53:31, 53:33, 53:34, the constructor locals of uvm_component::new that
  Surelog hoists into the package), 42 of them with the type_parameter and
  param_assign pair; ours 116 (92 unparented, 24 parented at the
  `ref_typespec` of `work@env`, `work@monitor`, `work@packet_out`
  `::__tmp_rsrc__`), 2 with the pair. The `__tmp_rsrc__` variables are the
  same in both (kind, line, parent, count).
- So the next link starts from: the specialization parameters on the
  class_typespec of a local declared `uvm_resource#(T) x;` inside a
  function of a class (and the constructor-hoisted copies' parent).

## Item 9: Surelog bugs (records only, nothing sent)

1. The loop variable of a foreach over an associative array keyed by a
   class, declared with a class typedef in an out-of-body method, is typed
   with the whole array (`array_var p` bound to `edges_t`) where LRM
   1800-2017 12.7.3 gives it the index type (the class). A member select on
   it is then unresolved in the elaborated view. Source:
   tests/probe/r11u758repro/cases/B/b01_local_root_lv; `surelog -parse
   -elabuhdm -nobuiltin`: `[ERR:UH0725] Unresolved hierarchical reference
   "".` and `[  ERROR] : 1`. Control one line away: b04 (`bit x[ph];`
   instead of `edges_t x;`): `[  ERROR] : 0`.
2. `x.delete(this);` on a local `edges_t x;` (`typedef bit edges_t[ph];`)
   of an in-body class FUNCTION: `[ERR:CP0332] dut.sv:6:7: Function
   "delete" is not defined for variable "x" of type edges_t,` (exit 4).
   Controls: the same in a task: no error; the local written `bit x[ph];`:
   no error. LRM 1800-2017 7.9.2 (delete() of an associative array).
   slang accepts all three.

## Item 10: `--parent 1`

The 34 cells (both views) that uhdm-cmp reads equal on the base: the
strict comparator with `--parent 1` gives the same last line on base.bin
and on verified.bin in every one.

## Attack grid

Held-out cells under tests/probe/v11u758repro/cases/{F,K,M,N} (equal in
both views) and tools/probe/v11u758repro/cases/{K,M,N} (residues). Axes:

| axis | cells |
|---|---|
| names (`pk`, `node`, `tbl_t`, `names`, `key`) | k01 |
| typedef of a typedef | k02, k03 |
| specialization of a parameterized class, scoped | k04 |
| constructor (bare, scoped, dotted, select assignment, arguments) | k05, k21-k24, k26 against k06, k25 |
| class in a module, in the compilation unit | k07, k08 |
| element itself an unpacked array; packed element under int key | k09, k10 |
| base two levels up; scoped base from derived | k11, k12 |
| dynamic array of the class, member read through the element | k13 |
| local in a fork of a task | k14 |
| a local shadowing the property name (another method, begin, same method), control | k15, k16, k27-k29 |
| module instantiated in generate for and generate if | k18 |
| two locals, two typedefs, index of one by the other's loop variable | k19, k20 |
| property `base arr_t[]` without foreach, and with a nested dotted foreach | k30, k31 |
| dotted member associative by int, by string, a queue | m01-m03 |
| root: formal, property, local, plain class variable | m04-m07 |
| two dotted levels; the class instantiated; member read through loop variable | m08-m10 |
| root loop variable of a package function's plain associative local; in-body | m11, m12 |
| select assignment after / before the foreach | n01, n02 |
| delete call, push_back, select assignment of a queue, read | n03-n06 |
| declaration in a begin; a formal; two locals one assigned | n07-n09 |
| in-body method; module function | n10, n11 |
| compound assignment; assignment in a sibling block; `this.x[..] = ` | n12-n14 |

A root that is the loop variable of a queue, of a dynamic array or of a
fixed array of classes (item 5) cannot be written: that loop variable is an
integer index, `i.m[j]` is illegal (slang rejects it).

## Residues

- Constructor locals (k05, k21-k24, k26): Surelog hoists the local into the
  package as a `logic_var` (ours: an `array_var` there, the base's); golden
  gives the foreach one copy with an `int_var` and one with a `ref_var`
  placeholder loop variable. The base's bytes after the fix.
- k02/k03: a class with a typedef of its own typedef: the listing differs
  (the base's); the law fires and moves both nearer.
- k04, k08, k09, m11, m12, n10, n11: the base's bytes (law not reached).
- k07: class in a module: the listing's ref_typespec full name
  `work@top::node::e_t` against ours `work@node::e_t` (the base's).
- k30, k31, t02: the property's copy of `base arr_t[]` (the base's).

## Gate and scan

One gate on verified.bin (frozen, md5 a476406bcf5b48ea856dee54c372371a,
the tree's build), `tests/sweep.sh --corpus "probe surelog uhdm2rtlil
svtests"`, exit status 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=87
  only-committed=0` (the 47 cases of r11u758repro and the 40 of
  v11u758repro, all EQUAL).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0` (no uhdm2rtlil row's
  bytes moved: the scan lists none).
- svtests: `regressions=0 conversions=0 changes=1`: `CHANGE
  generated/tnoc/tnoc.sv: DIFFERENT -> TIMEOUT`. Load: the row's slang run
  is 89.4 s in the control sweep against a 120 s limit; rerun alone with
  verified.bin it took 69.6 s and its database reads RAW_STRICT_EQUAL
  against the control's (`--no-canon`; the canonical walk overflows). Not
  a mover of the pass.

SimpleUVM (both modes), Scoreboard (default), SeqDriver (both), MiniAmiq
(both) read CMP_EQUAL / equal; BuildUVMPkg CMP_NOTEQUAL in both modes.

Content scan against control/a64f940fb (strict comparator
strictcmp.bin): 59068 pairs, 58821 STRICT_EQUAL, content moved 245:
87 ONLY_SWEEP (the fresh probe cases), 158 NOT_EQUAL (the 156 UVM sv-tests
rows and BuildUVMPkg in both modes), 2 RAW_STRICT_EQUAL (the probe case
r11u123canon t07 and sv-tests tnoc, the known pair). No other row: the
prediction held.

First divergence (uhdm-cmp against the cached golden):

| rows | base (control sweep) | verified.bin |
|---|---|---|
| 120 | `unsupported_typespec (predecessors)` 1462:15 | `ref_typespec (uvm_pkg::uvm_component::CONFIG_DEFAULT)` |
| 35 | `class_typespec (uvm_resource)` 53:3 | the same |
| 1 (uvm_param_vif_config_db) | `package uvm_pkg` | the same |
| BuildUVMPkg default | `unsupported_typespec (predecessors)` 38742:15 | `ref_typespec (uvm_pkg::uvm_component::CONFIG_DEFAULT)` |
| BuildUVMPkg testflags | the same | the same |

Object distance on a spread sample (objects beyond golden, golden's
objects missing; base -> verified):

| row | beyond golden | golden missing | key above golden and base |
|---|---|---|---|
| testbenches/uvm_monitor_env | 3926 -> 3881 | 8959 -> 8927 | 0 |
| chapter-16/16.10--property-local-var-uvm | 3072 -> 3027 | 6714 -> 6682 | 0 |
| generated/uvm-examples/uvm_param_vif_config_db | 52169 -> 52132 | 85180 -> 85156 | 8 |
| BuildUVMPkg default and testflags | 2392 -> 2348 | 2303 -> 2272 | 1 |

Named: uvm_param_vif_config_db holds eight copies of each foreach (golden
eight too); golden's reference binds a placeholder in all eight, two
unparented and six parented at a `ref_typespec`; the base wrote seven
unparented and the array_typespec in the eighth, ours the placeholder in
all eight, unparented (the six parents are the base's difference). The
eight keys are the placeholders of `predecessors`, `successors`,
`pred_of_succ`, `m_keys` and their `int_typespec`. BuildUVMPkg: one more
unparented `int_typespec` (golden 8, base 8, ours 9): the int_typespec of
golden's `int_var next_p` (the dotted law), which golden holds among its
8; the base's eighth is a surplus elsewhere. In BuildUVMPkg testflags
golden holds `int_var next_p` and the placeholder `ref_var next_p`, ours
the same, the base `array_var next_p`.

## Predicted movers (written before the gate)

- probe: only-fresh rows = the 40 cases of tests/probe/v11u758repro and
  the 47 of tests/probe/r11u758repro; no conversion, no regression, no
  change.
- surelog, uhdm2rtlil, svtests: `regressions=0 conversions=0 changes=0`.
- content scan against control/a64f940fb: the 87 fresh probe rows; the
  156 UVM sv-tests rows and BuildUVMPkg in both modes (toward golden); no
  other row (the 163 work-path rows, t07 and tnoc are the known noise).

## Landing check (master, land-change 1a)

The verified patch was written on the head before pass 756 and is
landed on the head after it; pass 756 touches other sources, the
patch applies without a merge and the three sources equal the
verifier's tree byte for byte. On the landing binary, against the
control binary of the head, both modes, every run of our binary
exits 0:

- The 87 equal cases of this pass (implementer's 47, verifier's
  40): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes. For 17 of
  them (the dotted-loop cells of grids B and M) Surelog's
  elaborated database is written beside `[ERR:UH0725]` (the
  recorded Surelog bug, item 9): those are evidence in the parse
  view only.
- Two held-out cells of the master (`landing/z01`: out-of-body
  locals of three class typedefs, bare and class-scoped, with
  foreach; `landing/z02`: a derived class's out-of-body locals of
  the base class's typedefs with nested dotted foreach): `z01`
  converts in both modes; `z02` moves from CMP_FAIL to
  STRICT_NOTEQUAL on `type` in the parse view (what is left is the
  property copy of a typedef of a dynamic array of the class, a
  cause of the base: item 4) and its elaborated golden stands
  beside the same Surelog error. Pass 753's `landing/z03` moves
  from CMP_FAIL to STRICT_NOTEQUAL on `type` in both modes (item
  2). No cell holds fewer of golden's objects than the control and
  no reached key stands above golden's and the control's count.
- 28 further held-out cells of passes 745 to 756 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No row changes its verdict in any stage; 87 new probe
cases read EQUAL; the sv-tests tnoc row reads DIFFERENT as in the
baseline (no timeout in this run). Content scan against the
control sweep: BuildUVMPkg in both modes and the 156 UVM rows of
sv-tests (not equal before and after, nearer golden by the
verifier's reading), the new cases, and nothing else: no equal row
and no other open row moved.
