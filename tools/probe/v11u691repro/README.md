# Pass 691, verifier (v11u691repro)

Verifier of pass 691 on base 23ba85b55 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4), in the implementer's worktree (patch as left, no rebase).
Direction everywhere: LHS / golden = Surelog, RHS = ours.  "go" = golden's
object keys (kind, name, line, parent kind) a database lacks, "oo" = keys it
has beyond golden, both over ALL objects; "order-free" = the multiset
distance of the uhdm-dump lines.

## Verdict

| law | verdict |
|---|---|
| § elabParamRebindFirstBySource691 | ACCEPT (the "several tops" abstention is a boundary now, measured) |
| § tpRelayDefaultCopyPerInst691 | ACCEPT-WITH-FIX: § relayCopyNamedOnly691v (`R11V691_RELAYORDERED_OFF`) |
| § evalStampFollowsLocalTs691 | ACCEPT-WITH-FIX: § stampFollowOwnPkgTd691v (`R11V691_STAMPOWNPKG_OFF`) |

Both suite rows the implementer converted (Surelog FuncStruct, uhdm2rtlil
net_whole_assign_genscope_inst) still convert on the verified binary, both
modes: its databases of the four rows are byte-identical to the
implementer's binary.

## Reproduction

The implementer's 42 cases (35 under tests/probe/r11u691repro, 7 residues),
both modes, pristine against the implementer's binary: every verdict of its
README reproduced.  Object check (lcobjects): no FLAG, idnew 0, go never
above the base's.  Remarks:

- tests/probe/r11u691repro/FS (12 cases) reads CMP_FAIL under `--elabuhdm`
  on the base and on the patched binary alike (another cause, same object
  counts), and LS/l12_unsized reads STRICT_NOTEQUAL there (base too).  The
  probe stage judges the default mode only; in default mode all 35 are
  STRICT_EQUAL.
- LS/l15_begin_local is not "unchanged": golden writes NO stamp on the
  stored literal; the base stamps `pk::w_t` and the patched binary re-points
  that stamp to the local's copy `w_t` (same object count, CMP_FAIL before
  and after, order-free equal).  The implementer's A line now says so.
- The law state lives in function-local statics in the emitter sources, not
  in src/law/LawState.h (the master's note named it; the patch does not touch
  it).  The pattern is the one many older laws use; left as is.

## Breaks found and fixed

1. **Positional relay (master's item 1).**  `leaf #(T) u2` in the master's
   m04: the law copied the source for u2 and parented the copy at u2's
   type_parameter, which made that type_parameter reachable: `type_parameter
   'T' 0:0 ^module_inst 'u2'` golden 0 / base 0 / implementer 2,
   `ref_typespec 0:0 ^type_parameter 'T'` 34 / 34 / 36.  Golden applies no
   positional type override at all: u2 lists the definition's `work@leaf.T`
   and its port `a` is typed by leaf's own default `logic` (5:34).  So a
   positional relay has nothing to hold a copy.  Fix § relayCopyNamedOnly691v
   (src/ParamEmit.cpp, `R11V691_RELAYORDERED_OFF`): the law abstains on an
   ordered override (tpOrderedOverride637) and the positional instance
   claims no "first".  Pair tests/probe/v11u691repro/RO/o01_named_second
   against tools/probe/v11u691repro/cases/RO/o02_positional_second.
   Cells: o02 (positional second) byte-identical to the base again (go 1/1,
   oo 1/1; implementer oo 8, idnew 7); o03 (positional first) go 7 -> 1, oo
   1 -> 1 (implementer oo 6, idnew 5); o10 (both forms in a generate-for)
   go 7 -> 1, oo 1 (implementer oo 14, idnew 8).  m04 after the fix: idnew
   0, oo 6/6 (base/verified; implementer 10), go 290 -> 234 (implementer
   222: its u2 copies matched golden's count of other instances' copies),
   order-free 1880 -> 1568 default, 1908 -> 1580 elab.  The residue (u2's
   port typing) is the base's, byte-identical.

2. **A local of another package's typedef.**  Held-out cell
   tools/probe/v11u691repro/cases/SF/s02_other_pkg_typedef (`pq::h_t s;` in
   a pk function): golden stamps `pq::h_t` (5:38, the use-site object), the
   base too; the implementer's binary re-pointed it to `h_t` 2:11, an object
   golden does not have at all (ours re-types the local to it, another
   cause): order-free 50 -> 52, a field right on the base and wrong after.
   Fix § stampFollowOwnPkgTd691v (src/TaskFuncEmit.cpp,
   `R11V691_STAMPOWNPKG_OFF`): the stamp follows only when the stamped
   typedef is one of the function's own package (`<pkg>::` prefix).  Pair
   tests/probe/r11u691repro/LS/l01_pkg_fn against s02.  s02 is
   byte-identical to the base again; FuncStruct, const_func_case_chain and
   every LS cell keep the implementer's bytes.

## The master's items (golden / base / verified)

1. m04 per source kind, copies parented at a type_parameter: `logic
   [W-1:0]` (u0, u1, leaf2 u3, mid u4/u4b and mid's inner relay) 13 / 1 / 7
   (+ unparented 2 / 0 / 2); plain `logic [3:0]` 4 / 0 / 2; struct `pk::s_t`
   4 / 0 / 0; enum `pk::e_t` 4 / 0 / 0; `bit [W-1:0]` 4 / 0 / 0; positional
   u2 0 / 0 / 0 after the fix.  Golden copies for EVERY relaying instance,
   the first included; the gaps are A lines: the first instance and the
   second hop (implementer's), bit (c11), struct (RS/r01) and enum (RS/r02,
   both STRICT_EQUAL with golden's copies missing: fields no comparator
   reads).  relayCopyParent691 iterates only relayCopies691(), which holds
   only the law's own aggCopy637 copies; it sets a parent only where one is
   set and differs (an unparented copy stays).  Its place: after the
   elaborator/adjuster and the 525 names, before the 577 names (they read
   through the copy's parent), before every sweep of unreached objects (622,
   632v, 637, 647, 649v, 648v, 662, 650, 664v, 657v: a copy put back at its
   type_parameter must be judged reached there), and the 669 collection in
   Save last.
2. § elabParamRebindFirstBySource691: what makes the first instance matter
   is a parameter read as a CALL ARGUMENT of a module function whose formal
   has another typespec (`K` -> `pick(input int unsigned k)`): Surelog
   rebinds the definition parameter's int_typespec to the formal's when it
   elaborates the call, so the first instance cloned the pristine
   definition (own `1:56` typespec) and every later one the formal's
   (`6:39`).  Held-out cells (all names changed: cellx, N, K, pick): o01
   three levels with the first by source at the deepest generate-if (law
   converts), o02 a generate-for of three whose second iteration holds it
   (converts), o03 an instance array in a generate block before a direct
   instance (converts), o04 the direct instance before an array (equal on
   both), o05/o06 two parents (golden: the parent instantiated first wins,
   not the module written first; equal on both), o07/o08 two tops in both
   file orders (golden: the top written first wins; equal on both), o09
   generate-ifs before and after (converts).  Elab mode: CMP_FAIL on both
   binaries in every cell (the FS cause), patched nearer by 6 diff lines in
   the converted ones, same object counts.  The master's m01-m03, m06, m07:
   byte-identical to the base, both modes; m02 elab CMP_FAIL unchanged.
3. § evalStampFollowsLocalTs691 in m05 (per stored literal, golden / base /
   verified): `s = 32'h11111111`, `t = 32'h2` -> `w_t` / `pk::w_t` / `w_t`;
   `u = 8'h5` -> `b_t` / `pk::b_t` / `b_t`; `acc = 32'h0` -> `w_t` /
   `pk::w_t` / `w_t`; struct `r = 8'h3c` -> `pk::st_t` all three; module
   function `m = 32'h77` -> `w_t` all three; task `s = 32'hff`: no stamp in
   any.  The law reaches all four typedef-copy stores.  The 23 golden keys
   missing are unchanged and not the law's: copies of the typedefs with
   their ranges (`w_t` at a ref_typespec 4, range 2:17 3, its constants
   3 + 3; `b_t`'s range 3:17 2, its constants 2 + 2), the param_assign
   constant 49:15 (1), the unparented import_typespec (1) and two parents
   (`pk::w_t` unparented, `pk::b_t` at the module_inst: 1 + 1).  stampFollow691 re-points only the ref_typespecs its own record
   holds (constants that had no typespec before § evalFuncLocalLitTs497's
   put); it creates and erases nothing, so its place among the sweeps does
   not matter; it runs after the elaborator, where a clone of a stamped
   constant would keep the old binding: no cell shows one (package functions
   are not cloned; module-function cells l09, s07 do not fire).  Held-out:
   s04 `'1` and s05 a packed-array typedef convert; s06 a parameter
   initializer call moves nearer (163 -> 161, CMP_FAIL); s03 typedef of a
   typedef (golden stamps `pk::v_t`, no copy), s01 case arms and s08 if/else
   (golden writes no stamp) are untouched.  Abstentions: the declaration
   initializer (l14) stays an A line (golden stamps the copy, another arm
   writes ours); the begin-block local (l15) is described above.
4. typeparam_default_twin_inst, both modes: go 18 -> 12, oo 0 -> 0, idnew 0;
   order-free 508 -> 472 default, 458 -> 422 testflags.  The 12 keys left
   are two `addr_t` copies of six objects each (logic_typespec 21:39 at a
   type_parameter, its range, operation, ref_obj, two constants): golden 5
   objects 21:39 (3 at a type_parameter, 2 unparented), ours 3 (1 and 2).
   By the implementer's attribution: the first relaying instance and the
   second hop (dec), one copy each.  const_func_case_chain, both modes: go
   40 -> 40, oo 3 -> 3, idnew 0, order-free 563 -> 561 (default), 513 ->
   511 (testflags): the stamp of `res = '0` moves to golden's
   `ifmt_logic_t`.
5. FuncStruct: go 8 / 8, oo 4 / 4 default, 8 / 8, 2 / 2 elab, STRICT_EQUAL
   both modes; net_whole_assign_genscope_inst: go 7 / 7, oo 4 / 4 both
   modes, STRICT_EQUAL.  idnew 0 on all four.
6. Switch-off identity, 78 cells (the implementer's 42, the verifier's 29,
   the master's 7) in both modes = 156: `R11U691_OFF=1` and the three law
   switches together give the pristine binary's bytes in 156 / 156;
   `R11V691_RELAYORDERED_OFF=1 R11V691_STAMPOWNPKG_OFF=1` give the
   implementer's binary's bytes in 156 / 156.
7. The gate: below.

## Grid axes (held-out)

FO: nesting depth (3), generate-for iteration holding the instance, an
instance array in and out of a generate block, two parents (written order
against instantiation order), two tops in both file orders, generate-ifs on
both sides; names all new.  RO: named / positional, positional first,
localparam type source, packed array of T in the leaf, other names and a
`[WD:0]` range, a two-dimensional default, a `$clog2` bound, two instances
of the source module (one overriding the width), a generate-for mixing both
forms, struct and enum defaults.  SF: case arms, another package's typedef,
typedef of a typedef, `'1`, a packed-array typedef, a parameter initializer
call, a module function of an imported typedef with two instances, if/else
in a generate-for of three.  Every cell both modes.  Not varied: interfaces
and classes as the holder of the function or the relay (out of the order the
master set).

## Predicted movers of the gate (written before it ran)

- surelog FuncStruct default and testflags: STRICT_NOTEQUAL -> CMP_EQUAL.
- uhdm2rtlil net_whole_assign_genscope_inst default and testflags:
  STRICT_NOTEQUAL -> CMP_EQUAL.
- uhdm2rtlil typeparam_default_twin_inst default and testflags: CHANGE,
  nearer, not equal.
- probe v11u577repro/cases/TR/r15_two_leaves_one_writes: -> EQUAL.
- probe only-fresh: the 35 cases of tests/probe/r11u691repro and the 19 of
  tests/probe/v11u691repro, all EQUAL.
- svtests: no mover.
- content moved, not a mover: uhdm2rtlil const_func_case_chain (both
  modes), toward golden.

## Gate (verified binary; stages probe, surelog, uhdm2rtlil, svtests; exit status 0)

    probe:      regressions=0 conversions=1 changes=0 only-fresh=54 only-committed=0
    surelog:    regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=2 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Movers, every one predicted:

    CONVERSION v11u577repro/cases/TR/r15_two_leaves_one_writes STRICT_NOTEQUAL differ:fullname(5) -> EQUAL
    CONVERSION FuncStruct default / testflags STRICT_NOTEQUAL differ:name(2) -> CMP_EQUAL
    CONVERSION net_whole_assign_genscope_inst default / testflags STRICT_NOTEQUAL differ:line(2) -> CMP_EQUAL
    CHANGE typeparam_default_twin_inst default / testflags differ:fullname(10) -> differ:fullname(6)

only-fresh 54 = the 35 cases of tests/probe/r11u691repro and the 19 of
tests/probe/v11u691repro, all EQUAL.  uhdm2rtlil rows whose bytes moved
while not equal (where a downstream verdict could move):
typeparam_default_twin_inst and const_func_case_chain, both toward golden.

## Content scan (gate against the control sweep of 23ba85b55)

56839 pairs differ in bytes, 264 in content: 54 ONLY_SWEEP (the new cases),
6 gate movers' pairs (FuncStruct, net_whole_assign_genscope_inst,
typeparam_default_twin_inst, both modes) plus the probe mover r15,
const_func_case_chain both modes (STRICT_NOTEQUAL name: the stamp of
`res = '0` moved to golden's `ifmt_logic_t`, order-free 563 -> 561 and
513 -> 511, keys unchanged), 4 RAW_STRICT_EQUAL (Tnoc both modes, sv-tests
tnoc, probe r11u123canon t07: past the canonical walk), ApbSlave's column
(both modes) and 199 NOT_EQUAL at the checkout path (the UVM rows of the
Surelog suite, the ibex and prim_lfsr_perm rows of uhdm2rtlil, sv-tests'
UVM, chapter-16 `-uvm` and chapter-18 rows).  The pristine binary rerun on each row's own
command line in this worktree, compared with the gate's database
(uhdm-strictcmp --canon-fullname 2): all 36 ibex/prim pairs, all 9 Surelog
UVM and ApbSlave pairs and 13 of 13 sampled sv-tests pairs (every twelfth of
the 155) read STRICT_EQUAL; Tnoc (both modes) and sv-tests tnoc read
STRICT_EQUAL by the raw walk.  So no open row moved but
const_func_case_chain, toward golden.

## Landing check (master, land-change 1a)

The verified patch on head 298373ca6 (it applies without a conflict;
passes 687, 688 and 689 landed after the pass's base), the landing
binary against the head's binary, both modes, on seven held-out cells
of the master (`landing/`, m01 to m07) and the ten cells of the
clause pairs. Every run exits 0. No cell is further from golden, no
key holds fewer of golden's objects than the base and none stands
above golden's and the base's count.

- m04 (type parameter relays of five source kinds, a positional
  relay, a second leaf module, a relay through a middle module, two
  instances): order-free distance 1880 to 1568 (1908 to 1580
  elaborated), golden's objects missing 290 to 234, ours beyond
  golden 6 and unchanged (the positional relay keeps the base's
  bytes: the verifier's fix).
- m05 (literals stored in typedef locals): 153 to 145 (967 to 959),
  golden's objects missing 23 and unchanged.
- m01, m03, m06, m07 (instance orders of a module without a
  function-typed read, two top modules in both file orders): equal
  on both binaries, bytes unchanged; m02 unchanged (equal in default
  mode, the base's elaborated-mode difference).
- Five of the ten pair cells convert to STRICT_EQUAL in default
  mode, four of them also in the elaborated mode (the source-order
  pair is not equal there on the base either and moves nearer, 90
  to 84); the other sides keep the base's bytes.

### The landing gate

One full gate ran on the landing binary of this pass with pass 690
applied on top (two verified passes under one gate, one commit
each). It exits 0 with `regressions=0` on all five stages. Movers of
this pass: Surelog suite FuncStruct and uhdm2rtlil
net_whole_assign_genscope_inst, default and with the test's flags,
STRICT_NOTEQUAL to EQUAL; uhdm2rtlil typeparam_default_twin_inst
stays STRICT_NOTEQUAL and moves nearer (fullname 10 to 6) in both
modes; probe v11u577repro TR r15_two_leaves_one_writes
STRICT_NOTEQUAL to EQUAL; 54 new probe cases, all EQUAL. No
downstream or sv-tests row moves. The content scan against the
control sweep of the head names, for this pass, these rows and the
open row const_func_case_chain (one object toward golden), each in
its two modes.
