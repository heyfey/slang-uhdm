# v11u818 — adversarial verification of pass 818

Verifier of pass 818 (r11u818repro). Base: the pushed head 5066fd0323
(passes 814 to 816 included); the implementer wrote the pass seven commits
back and the master moved it with `git apply -3`. Matrix slang v12.3,
Surelog and UHDM v2.3. Direction everywhere: `<` / LHS / golden = Surelog,
`>` / RHS = ours.

## Verdict

| law | verdict |
|---|---|
| pkgForeachLoopVarReadUnbound818 (`R11U818_PKGFEREAD_OFF`) | ACCEPT |
| instMemberTsForeachLocal818 (`R11U818_INSTMEMBERTS_OFF`) | ACCEPT (two more named residues: a formal in place of the local, a member of the subroutine's generate block) |
| oobLawCCalleeShares818 (`R11U818_LAWCSHARE_OFF`) | ACCEPT (more named residues: the arity abstention is golden's on three forms, an inherited method of a class of the caller's own package, a named import) |

No source change of the verifier: the verified patch is the moved patch
(its source hunks are byte-identical to the rebased patch) plus this
directory's cases. A fix for the generate-block member (below) was written,
built and measured, and taken out again: it converts one of the five
cells only (the one where the module ALSO declares the name), because the
older instBodyMemberWinsFlatLocal238v gate decides first on the instance
body; a clause that holds for that one cell only would be the shape of the
cell, not golden's rule. The five cells stay residues with their pairs.

The verified binary is the tree's build of the moved patch (md5
2a49839532587967c9aaa67931a3b36b, the master's rebased build).

## Item 1: the merge

Cell runner of this directory (one output directory per case path; our
binary, `uhdm-dump`, `uhdm-cmp` and the strict comparator's exit status are
recorded for every run).

- The 43 own cases, 9 residue cells, the 24 targets, oc07, ob01, vo19 and
  v11u238 b09_net, b13_modparam (81 case directories), base against rebased,
  both views, `--single-unit` and without (324 runs a binary): every exit
  status 0. Verdicts, the same with and without `--single-unit`:
  - parse: 22 group A cells NOT_EQUAL -> STRICT_EQUAL (14 targets, 8 grid),
    22 group B cells NOT_EQUAL -> STRICT_EQUAL (4 targets, 17 grid, b09_net),
    5 group C cells NOT_EQUAL -> STRICT_EQUAL (oc01, oc10, vb01, d08, d10),
    3 NOT_EQUAL -> STRICT_NOTEQUAL (vn13, vs12, a09), 4 NOT_EQUAL moved
    (c07, oc07, ob01, vo19), 8 NOT_EQUAL byte-identical (the residues), 17
    STRICT_EQUAL byte-identical.
  - elab: the A cells byte-identical; 22 B and 5 C conversions as in parse.
- `R11U818_OFF=1`: the base's bytes and exit status on 324 of 324 runs.
  `R11U818_PKGFEREAD_OFF` turns back exactly the 25 A movers,
  `R11U818_INSTMEMBERTS_OFF` the 23 B movers, `R11U818_LAWCSHARE_OFF` the 8
  C movers; no cell gives a third set of bytes.
- The cases of passes 238, 300, 445, 455, 457 and 460 and their verifiers
  (678 more case directories, both views, `--single-unit`): byte-identical,
  677 of 677 in each view; tools/probe/v11u445repro/cases/VM/vm20 reads
  SURELOG_FAIL in both views (the Surelog run passed the cell runner's
  limits: not evidence).

## Item 2: law 1 (grid cases/L, 36 cells)

Template: `package pk; function automatic int f(...); int data [4]; int s
= 0; ... foreach (data[k]) s = s + k; return s; endfunction endpackage`,
one property changed per cell. Elaborated view: byte-identical on 36 of 36.
Parse view:

| axis | cell | golden's read of `k` | base | pass |
|---|---|---|---|---|
| shadow | sh_input, sh_output, sh_ref, sh_inout (formals) | bare | bound | bare (EQUAL) |
| shadow | sh_body (local), sh_block (local of an enclosing block), sh_static (static function) | bare | bound | bare (EQUAL) |
| shadow | sh_after (a local of a block AFTER the loop) | binds the loop variable | same | same (EQUAL, law silent) |
| shadow | sh_none, sh_pkgparam | binds the loop variable | same | same (EQUAL) |
| shadow | sh_pkgvar (a package variable, nothing local) | bare, loop variable a ref_var | bound, loop variable an array_var | = base: residue (another face, the swap of passes 9 and 445) |
| loop | lp_2d_one, lp_2d_both, lp_for_outer | bare | bound | bare (EQUAL) |
| loop | lp_2d_other (read of the unshadowed j), lp_for_alone | bound | bound | = base (EQUAL) |
| loop | lp_nested_diff | bare | bound | bare; the nested relist face remains (STRICT_NOTEQUAL name, pass 445's verifier residue) |
| place | pl_idx_self, pl_idx_other, pl_call_arg, pl_cond, pl_sys, pl_lhs_idx, pl_nested_block, pl_with, pl_case, pl_unary | bare | bound | bare (EQUAL) |
| home | h_pkg_task | bare | bound | bare (EQUAL) |
| home | h_cls_inbody, h_cls_oob, h_cls_mod, h_mod_fn, h_iface_fn, h_unit_fn, h_gen_fn | bare | bare | bare (EQUAL, law silent) |
| home | h_prog_fn | bare | bare | = base (the program hoist face, c07's) |

Coverage: golden leaves the read bare where the base bound it in 21 cells;
the law writes it bare in 21. A read golden binds that the pass leaves
bare: 0. Object keys (idlist23, both views): new 0, lost 0 on 72 of 72.

## Item 3: law 2

### Lifetime

- State: `instMemberArr818()` maps the foreach's iterated ref_typespec
  (`art`) to the slang Symbol of the member. It is written at the StmtEmit
  site in the same block that pushes `art` into pendingForeachArrayTs, and
  read once, in exportDesign's pendingForeachArrayTs drain, with `pf.rt`
  as the key (a pointer compare). The value is a slang Symbol, owned by the
  Compilation, which outlives the export; it is only a key into
  arrayVarArrayTs, the map the drain already reads for the local.
- So the law dereferences no UHDM object the drain did not already
  dereference (`pf.rt->Actual_typespec()` comes first), and a key of the map
  is always also an entry of pendingForeachArrayTs: an `art` erased between
  the statement and the drain would already be a use of freed memory of
  the base's drain. The member's array_typespec it binds is the one
  arrayVarArrayTs holds for a variable of the same instance body, read by
  the base's drain for that variable's own foreach.
- exportDesign runs once per process; the map is never cleared, which is
  safe for one export (no second drain reads it).
- Measurement: see "Sanitizer run" below.

### Pairs (grid cases/M, 44 cells; cases/G, 7 cells; both views)

Template: `module top; <member> function automatic int f(); int vals [3];
int s = 0; foreach (vals[i]) s = s + vals[i]; return s; endfunction int r;
initial r = f(); endmodule`.

| axis | cells | golden at the iterated reference | pass |
|---|---|---|---|
| member, unpacked variable | m_ua1, m_ua2, m_uvar_logic, m_queue, m_dyn, m_assoc | the member's array_typespec | EQUAL (base the local's) |
| member, packed | m_packed, m_pstruct, m_net | the member's declaration typespec | EQUAL |
| member, unpacked net, unpacked array of packed structs | m_unet, m_ua_pstruct | the local's | EQUAL (law silent) |
| member, parameter / localparam | m_param, m_lparam | a valued int_typespec (vals) | residue (= base; b13) |
| member, port | m_port | the port's array_typespec | residue (= base; c20) |
| member, typedef'd array | m_typedef | the typedef's array_typespec (at) | residue (= base; c22) |
| member after the subroutine | m_after, m_after_packed | the member's | EQUAL |
| local | l_same, l_elem, l_dims, l_queue, l_static | the member's | EQUAL |
| local of a nested block | l_nested | the member's | the member's (the loop variable's kind remains: another face, l_nested_ctl shows it without a member) |
| a formal in place of the local | l_formal | the member's array_typespec | residue (= base: the law reads locals only); l_formal_ctl (no member) EQUAL |
| scope | s_task, s_iface | the member's | EQUAL |
| scope | s_iface_packed | the member's logic_typespec | residue (= base; c21) |
| scope | s_prog | the member's | the member's (program hoist face remains) |
| scope | s_cls, s_cls_prop, s_pkg, s_gen_fn | the local's | EQUAL (law silent) |
| generate block holding member and subroutine | s_gen_both, G/g_both, g_both_packed, g_both_net, g_outer_and_inner | the block member's typespec | residue (= base) |
| generate block, member of an outer block / none | G/g_both_nested, g_both_ctl | the local's | EQUAL |
| instances | p_two (bound [N], two instances), p_genfor (3 iterations) | each instance's member array_typespec | EQUAL |
| instances | p_two_packed ([N-1:0] member) | the member's logic_typespec | the member's (a parameter actual remains) |
| two subroutines, two loops, read of the index only | t_two_sub, t_two_loops, t_read_only | the member's | EQUAL |

Coverage: golden binds the member's typespec in 37 cells; the law writes
it in 26 (25 EQUAL, the rest closer); 11 named residues, every one
byte-identical to the base. The eight abstentions of the implementer are
golden's boundary for c18 (m_ua_pstruct), c19 (m_unet), c26 (s_gen_fn) and
the class method (s_cls, s_cls_prop); golden binds the member where the law
abstains for b13, c20, c21, c22 (named residues, as the implementer has
them). Object keys over all cells, both views: new 0, lost 0.

### The generate-block fix that was taken out

`if (k818 == InstanceBody || (k818 == GenerateBlock && fixOn(818,
"R11V818_GENMEMBER_OFF")))` in the walk: converted g_outer_and_inner only
(golden STRICT_EQUAL); g_both, g_both_packed, g_both_net, s_gen_both stayed
the base's bytes, because the instBodyMemberWinsFlatLocal238v gate
(pkgWins238) looks for the name in the instance body only and the law runs
behind it. Reaching those cells means widening the older pass 238
verifier's gate, which is not this pass's ground. Residue, pair
G/g_both against tests/probe/v11u818repro/cases/G/g_both_ctl.

## Item 4: law 3 (grid cases/C, 34 cells; free-callee controls cases/CF, 9 cells)

Template: `package pa; function int calc(int a); $display(a); return a;
endfunction endpackage package pb; import pa::*; class K; int w; extern
function int g(); function int calc(int a); return a + 1; endfunction
endclass function int K::g(); return calc(w); endfunction endpackage`.
Golden's reading is the return's vpiCondition in the class copy: the actual
(shared) or the func_call.

| axis | cells | golden | pass |
|---|---|---|---|
| actual: a variable, a local | a_var, a_local | shares | EQUAL (base the call) |
| actual: none (constant return) | a_none | shares | the share (dump 28 -> 15 lines; another face remains) |
| actual: literal, unsized, cast, concatenation, operation, call, class parameter, two actuals | a_lit, a_unsized, a_cast, a_concat, a_op, a_call, a_param, a_two | shares | = base: the share's own gates (arg-kind, arg-not-local, prop-actual784) abstain; the free-callee controls CF/*_free read the same on the base (8 of 8 not equal there, a_var_free EQUAL) |
| free subroutine: another return type | f_byte | shares | EQUAL |
| free subroutine: defaulted extra formal, a method with a defaulted extra formal, a free one with fewer formals | f_dflt_free, f_dflt_meth, f_arity_less | shares (all three) | = base: the arity abstention |
| free subroutine: in the caller's package, before the class / after the class | f_same_pkg, f_same_pkg_after_cls | shares | EQUAL |
| free subroutine: after the method | f_after_meth | keeps the call | = base (callee-later) |
| free subroutine: a named import `import pa::calc;` | f_named_import | shares | = base: the law's lookup (pkgFreeSubForName72) sees wildcard imports |
| free subroutine: a package not imported | f_noimport | shares | = base (d01) |
| method: static, virtual, a static caller, a parameterized class | m_static, m_virtual, m_static_g, m_param_cls | shares | EQUAL |
| method: inherited over one and two levels from a class of the caller's package | m_inh1, m_inh2 | shares | = base: the law fires, the share writes nothing new |
| method: `this.`, `super.`, in-body caller | m_this, m_super, m_inbody | keeps the call | EQUAL (law silent) |
| class in a module, in `$unit` | c_module, c_unit | keeps the call | = base |
| a void callee, the call in a statement, the call as an operand | f_void, r_stmt, r_operand | (no return share) | = base |

Coverage: golden shares in 25 cells; the pass writes it in 11 (10 EQUAL,
a_none closer). A cell where the law fires and golden keeps the call: 0.
Fields at the call in every converted cell: STRICT_EQUAL (object, parent,
name, typespec). Object keys, both views: new 0, lost 0.

## Item 5: the movers that do not convert (idlist23 keys, golden / base / pass)

- vn13, vs12 (parse): no key moves; the two reads of the loop variable
  lose their vpiActual (int_var pk::f::i, io_decl i), which golden does not
  write: dump 45 -> 41 lines from golden. Elab byte-identical.
- oc07, ob01, vo19 (elab; parse moves the same objects without a count
  change, dump 143 -> 112): `func_call f ^return_stmt` 3 / 9 / 7, `ref_obj v
  ^func_call f` 3 / 9 / 7, `ref_obj v ^return_stmt` 7 / 0 / 2; key distance
  28 -> 22. No key above both golden's and the base's count.

## Item 6: suite rows

A token search of the sources (foreach in a file with a package, or an
out-of-body subroutine definition) finds 22 Surelog tests rows under
third_party/Surelog/tests, 7 under third_party/Surelog/third_party/tests
(AmiqEth, ariane, Ariane2024, Google, Ibex, IbexGoogle, Opentitan) and 5
uhdm2rtlil tests. Every one is a row of the gate's surelog or uhdm2rtlil
stage in both of its modes, read there (regressions, and the content scan
for the open rows).

## Item 7: the master's held-out cells

- y02: STRICT_EQUAL on the base and on the pass, byte-identical, both
  views, with and without `--single-unit`.
- y01: not equal on both. Keys: no key moves (parse 704 / 710 / 710, elab
  1192 / 1196 / 1196), new 0, lost 0. Moved fields: parse 12 reads lose a
  vpiActual golden does not write and 3 iterated references bind the
  member's typespec (golden's); elab the 7 iterated references of the
  two `leaf` instances and the interface. Every moved dump line goes to
  golden (parse 181 -> 151, elab 1049 -> 1035). What remains is other
  faces: the imported typedef's ref_typespec full name, the size of a
  range constant of u1's `vals`, the unreached tail.

## Sanitizer run

One address-sanitizer binary of this tree (the v816 verifier's script and
live-set check, copied into scratch): src/UhdmExporter.cpp, src/StmtEmit.cpp,
src/ExprEmit.cpp (the pass's files) and the command line with the check
instrumented (`-O1 -g -fsanitize=address -fsanitize-recover=address`),
linked with the tree's own objects of the four sources the pass does not
touch. 212 case directories (the 81 of item 1, the 129 of this grid, y01,
y02), both views, `--single-unit`, with `detect_leaks=0:halt_on_error=0`
and again with `max_free_fill_size=1000000:free_fill_byte=255`: 848 runs,
exit 0 on 848, 0 AddressSanitizer reports, 0 stale objects at
after_export and before_save, and the release binary's bytes on 848.

## Residues

1. L/sh_pkgvar: a package variable of the loop variable's name and no
   formal or local: golden keeps the loop variable a ref_var and the read
   bare; ours (base and pass) swaps it to an array_var and binds the read.
2. M/l_formal: a formal of the member's name in place of the local: golden
   binds the member's array_typespec; ours the formal's int_typespec.
3. M/s_gen_both, G/g_both, g_both_packed, g_both_net, g_outer_and_inner:
   a member of the generate block that holds the subroutine.
4. M/m_param, m_lparam, m_port, m_typedef, s_iface_packed: the
   implementer's b13, c20, c22, c21 on new cells.
5. C/m_inh1, m_inh2: an inherited method of a class of the caller's own
   package.
6. C/f_dflt_free, f_dflt_meth, f_arity_less: golden shares through any
   arity.
7. C/f_named_import, f_noimport: the lookup.
8. C/a_* and CF/*_free: the share's own gates, the same for a free callee.
9. The implementer's: a09, vn13, vs12, c07, d01, d03, d11, vp01.

## Gate

Prediction (written before the gate): probe stage regressions=0, the
implementer's 21 conversions (SK sk01-04, sk07; VK vk01, 03, 04, 06-10,
12; B b05_module, b07_module_shadow, b10_iface, b14_task_module; OC oc01,
oc10; VB vb01), 2 changes (v11u445 VN/vn13, VS/vs12: NOT_EQUAL to
STRICT_NOTEQUAL), 126 fresh cases EQUAL (43 r11u818repro, 83
v11u818repro); surelog, uhdm2rtlil, svtests: regressions=0, conversions=0,
changes=0. Content scan: the 126 fresh rows, the 23 probe movers above,
oc07, ob01, vo19 and the implementer's moved cells; no suite row.

Result (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`,
exit 0):

- probe: `regressions=0 conversions=21 changes=2 only-fresh=126
  only-committed=0`; the 21 CONVERSION lines and the 2 CHANGE lines are the
  predicted ones, the 126 fresh cases read EQUAL.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- svtests: `regressions=0 conversions=0 changes=0` (the one TIMEOUT row,
  uvm_tb_build_ss_tb, is the baseline's).

Movers against the prediction: as predicted, nothing else.

## Content scan (scripts/content_scan.sh, gate against control/base816)

`content moved: 152` = 126 ONLY_SWEEP (the fresh cases of both pass
directories) + 26 probe rows: the 21 conversions, vn13, vs12 (both read in
item 5) and oc07, ob01, vo19 (item 5: every moved key toward golden, none
above golden's and the base's count). The two RAW_STRICT_EQUAL rows
(r11u123canon t07_nested_struct_dag16, sv-tests tnoc) are the known noise
of every scan. No Surelog, uhdm2rtlil or sv-tests row moved; the three
v11u730repro cases did not appear.

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 817 and the harness's
crash status landed (the state header holds both passes' sections; the
merged sources hold exactly the verifier's change; every other file equal
to the verifier's tree); the tree's build is the landing binary. Base
binary: that head's build.

- The pass's own 181 single-file cells (126 gate cases and 55 residue
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases, parse view: 79 go from not equal to
  STRICT_EQUAL, 1 from STRICT_NOTEQUAL to STRICT_EQUAL, 46 keep the
  base's bytes. Elaborated view: 50, 1 and 75. Residue cells: 7 move in
  the parse view (2 of them to STRICT_NOTEQUAL) and 5 in the elaborated
  view, none further from golden; the others keep the base's bytes. No
  run dies.
- 174 held-out cells of earlier landings and of this one, parse and
  elaborated view: 173 keep the base's bytes (`landing/z02`, out-of-body
  methods that call own and inherited methods named as free package
  functions, among them: STRICT_EQUAL before and after). `landing/z01`
  (foreach variables named as formals and locals in a package, and
  locals that shadow members in two instances and an interface) moves
  toward golden and stays not equal (differing dump lines against
  golden: 181 to 151 in the parse view, 1049 to 1035 elaborated). Two
  older held-out cells have no golden in the elaborated view (Surelog
  v2.3 dies of a segmentation fault on them).
- By object keys, reached objects: one cell-view holds a key above
  golden's count and the base's. A `a_none` (a call with no actual,
  elaborated view) writes the shared return constant of the free
  function twice at golden's place (2:44) without a parent, where golden
  parents it at the return statement and the base wrote the two
  constants at the call's place (11:31), also without a parent, beside a
  call golden does not write. The cell moves toward golden (the verifier
  names it "closer"); the missing parent is the share's older gap.
- Cells right before and wrong after: 0.

### The landing gate

Passes 818 and 819 landed under one gate: the full sweep (five stages)
on the build of the tree that holds both.

    probe       regressions=0 conversions=31 changes=2 only-fresh=394 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=3 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The sweep exited 1 on the three lines of the uhdm2rtlil stage, which are
not the passes': `rp32_r5p_degu_soc_top`, `rp32_r5p_mouse_soc_top` and
`rp32_soc_vfriendly` read `SLANG_REJECT -> SLANG_CRASH` in the testflags
mode. This was the first full gate of a harness that reads a signal as a
crash. The build of the head before the two passes dies of the same
segmentation fault on each of the three rows (run by hand, exit 139).
The commit before these passes records the three rows as open rows; with
it the uhdm2rtlil stage, run again on the same binary, exits 0
(`regressions=0 conversions=0 changes=0`) with the csv of the full sweep
byte for byte.

Of the probe stage, pass 818 has 21 conversions, the 2 changes (vn13 and
vs12 of v11u445repro, from not equal to one strict field) and 126 fresh
cases; pass 819 has 10 conversions and 268 fresh cases. Every fresh case
reads EQUAL. The movers are the two verifiers' movers, case for case.

The content scan against the sweep of the head before the two passes:
36 probe cases whose content moved (the 33 status movers and three open
cases of pass 818 that move toward golden: oc07 of r11u455repro, ob01 of
r11u460repro, vo19 of v11u460repro), the 394 fresh cases, and no row of
a suite. The open row Earlgrey_f49474bc reads CMP_NOTEQUAL in both
modes, as before.
