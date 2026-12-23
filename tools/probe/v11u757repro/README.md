# Pass 757, verifier (v11u757repro)

Base: the local commit d69b13687a (head 25b4d8e6b plus pass 752 as
verified), Surelog and UHDM v1.96. The implementer's patch applied
uncommitted; its binary (rebased.bin) and the base binary checked by md5
before the first edit. Golden is the cached or freshly built Surelog
v1.96 database of each cell; every cell was run in both modes (default and
`-elabuhdm` / `--elabuhdm`) on the base binary, the implementer's binary
and the verified binary.

## Verdict per law

| law | verdict |
|---|---|
| § impDefCopyUnbasedZeroRaw757 | ACCEPT |
| § impBareReadNoInstFolds757 | ACCEPT-WITH-FIX (§ impBareReadFoldMemberTs757v) |
| § impBareReadZeroRaw757 | ACCEPT |
| § nestedDefOnlyNeverElab757 | ACCEPT |
| § expImportTfSourceOrder757 | ACCEPT (two gaps named) |

## The break and the fix

§ impBareReadNoInstFolds757 routes a bare struct read to the integral
fold, which stamps a fresh clone of the struct type on the folded
constant (golden does the same: one struct_typespec per read, parented
at the constant's ref_typespec). Golden hangs a member's own type in
every such copy at the member's ref_typespec; the clone hung it at the
typespec_member. One reached key per member above golden's and the
base's count: the master's held-out cell p01
(`logic_typespec '' 3:27 ^typespec_member 'r'`, golden 2, base 2,
implementer 3; switch by switch: only R11U757_BAREREADFOLD_OFF brings it
back to 2; the reader is `assign cfg_o = RSP_DEFAULT` in the
never-elaborated `never`), and every struct or union cell of the fold
(W w_int_never_imp, w2_union_never, ...; C c10, c12, c13, c14, ...).
ibex_top shows it too: `logic_typespec '' 16:5 ^typespec_member 'rsp'`
golden 2, base 2, implementer 3, verified 2.

§ impBareReadFoldMemberTs757v (`R11V757_FOLDMEMBERTS_OFF`, ExprEmit.cpp
after the fold's makeParamTs clone): when the fold of
§ impBareReadNoInstFolds757 fired, a member type whose parent is the
member (a type the clone minted) is re-parented at the member's
ref_typespec, recursively for a nested struct; a shared type (an enum
member, C c15) keeps its parent. After it: p01 2/2/2, no reached key
above golden's and the base's count in any cell except the operand
parent below. No verdict moves (vpiParent is not a field of either
comparator at their defaults); `--parent 3` reads the moved objects
equal to golden.

## Master's items

1. p01: the third copy is written by § impBareReadNoInstFolds757 alone
   (switch by switch: IMPDEFZERORAW, BAREREADZERO, NESTDEFONLY,
   EXPIMPTFORDER off keep 3; BAREREADFOLD off gives 2), at the fold of
   `assign cfg_o = RSP_DEFAULT` in `never` (trace: `struct RSP_DEFAULT
   in work@never`); not `once` (elaborated: the law abstains), not the
   port actual. Golden there: constant 25:18 -> ref_typespec ->
   struct_typespec ^ref_typespec -> typespec_member r -> ref_typespec ->
   logic_typespec ^ref_typespec. Fixed above (golden / base / verified:
   2 / 2 / 2; `logic_typespec ^ref_typespec` 12 / 4 / 5). Objects 887 /
   742 / 746 (default), 943 / 797 / 801 (elaborated). What is left:
   `uhdm-cmp` on the base first reads the copy `'0` at 4:33 (this pass's
   § impDefCopyUnbasedZeroRaw757 removes it); on the verified binary the
   first divergence is the port actual `.cfg_i(REQ_DEFAULT)` of `inner`'s
   instance in `never` (29:34): golden the copy's clone parented at
   `never`'s param_assign, size 12; ours parented at the package's
   param_assign, size -1, identical bytes on the base. A port actual is
   not a continuous assignment's read: not this pass's ground. Strict
   comparator: NOT_EQUAL stage1 in both modes, both binaries.
2. § expImportTfSourceOrder757, grid A (34 cells, both modes): the
   explicit import listed in source order converts in every module cell
   that holds it: an import never called (a02), the same subroutine
   imported twice (a04), a class method named like the import (a10),
   a DPI import between (a12), a task (a13), a header import list
   (a14), own / import / own (a17), a parameter import beside it (a18),
   a task and a function of one name in two packages (a11), elaborated
   once (the `_once` cells). The p02 cell of the master: STRICT_EQUAL in
   both modes. Unchanged (base bytes): an import inside a generate block
   (a05, equal on both) and inside a function (a06: golden appends the
   import at the end, ours omits it: a base cause), a wildcard between
   or after own subroutines (a01, a16: golden lists the wildcard group
   after the own one, the base before it; the implementer's
   y_own_before_wild abstention, the same rule), a package that imports
   and re-exports (a09: a wildcard import of the re-exporting package),
   a program (a08: golden lists the import, ours omits it: base cause).
   Gaps named in CLAUSES: an interface (a07: golden fa, own; ours own,
   fa: the law reads module_inst only) and the second and later
   elaborated instances of one definition (a19, a20: the first instance
   converts, the others keep the base's order). A subroutine called
   above its import line, between two own functions (a21, never and
   once): golden lists own, fa, own2 by the import line, the law
   likewise: converts in both modes.
3. § nestedDefOnlyNeverElab757: the laws that read defOnlyDefs or the
   flag it sets: § defOnlyNoArgTs (ExprEmit, the call actual's stamp),
   § defOnlyAliasVarNoNetType440, § defOnlyAliasPortNoNetType752,
   R11U440_ERRPORTRANGE (TypeEmit), § uninstGrCaExplicitTopOnly428v,
   § defGenConnVarSelRange424 (R11U440_GENVSIDXPART). Grid B (15 cells):
   an instance array (b01), a generate-for of three in the
   never-elaborated module (b02), a bind into the nested module (b04),
   two never-elaborated parents (b05), an override (b06), a fill and an
   output port (b07), the nested module also elaborated directly in a
   taken branch (b08: the law does not fire, equal on both), inside a
   taken generate-if of the never-elaborated module (b09), under an
   untaken branch of a never-elaborated (b10) and of an elaborated module
   (b11: the direct case, older laws, equal on both), a parameterized
   port (b12), the fold in the nested module (b13), the subroutine order
   in it (b14), the import copy in it (b15): every cell STRICT_EQUAL in
   both modes, none moved away. Gap: an interface instantiated only
   inside a never-elaborated definition (b03: golden writes no logic_net
   for its port, ours does: base bytes; the law reads modules only).
   Suite firings: from the gate's trace (gate section).
4. The fold laws, grid C (52 cells): literal forms `'1`, `12'h5a5`,
   `12'd7`, `5`, and `'z`; a cast `req_t'(3)`, a concatenation and a
   `'{default:}` pattern initializer (the law abstains: base bytes,
   equal on both); union, signed struct, two members, nested struct,
   typedef'd members, an enum member, a `bit` struct, a package
   localparam; the read as a whole right side, an operand of a binary,
   unary, comparison and replication operator, a concatenation with a
   net, a ternary arm, a member select, an index, a cast, a part of the
   left side, a wider target, a struct-typed target, an output port;
   explicit, body wildcard, header wildcard, `$unit` wildcard import; no
   parameter port, `#()`; qualified and bare read in one module (c44:
   the 752 and 757 folds are exclusive by the ScopedName test, both fire
   on their own read, equal); the module under a case generate, nested
   in a never-elaborated module (c50: the new class gets the fold), a
   generate-for of three with `'0` and with a sized literal, a
   generate-if, two never modules. Every struct and union cell that
   moved converts except: `'z` (c04, abstains, base bytes), a nested
   struct (c13: a package cause first, nearer) and typedef'd members
   (c14: a module typespec cause first, nearer), a call argument (c21)
   and a port actual (c25: the copy moves, the actual is the base's),
   an elaborated reader (c56, c59: the abstention), a procedural read
   (c58), an interface (c57: golden folds, the law reads modules only:
   named in CLAUSES), the `$unit` import (c45, nearer). Operand parent
   (named in CLAUSES): golden parents the folded operand of a unary
   operator, a concatenation or a replication at the copy's param_assign,
   ours at the operation (c27, c29, c65, W w_pcat_never); the base's
   vector fold writes the same parent (c60 `~V`, c61 `{V}`; c62 `V ^ i`
   and c64 `REQ ^ i` are golden's operation parent and equal).
5. § impDefCopyUnbasedZeroRaw757, grid D (29 cells): `'0` against
   `'z` (abstains: base bytes) and a sized `12'h0` (equal on both);
   struct, struct array, signed vector, `bit` vector, scalar, `int`,
   `int unsigned`; a parameter port against none (body wildcard without
   a port: equal on both, the law does not fire there) against a type
   parameter port and a localparam port; elaborated never, once, twice
   with different overrides, in a generate-for of three, in a
   generate-if, a top that is never instantiated; two package
   parameters; a module parameter defaulted to the package parameter
   (d_pdefault_*, converts in both modes). Every moved cell converts
   except d_arr_struct_once and d_struct_z_* (base causes, same bytes).
   u_port_struct (the implementer's residue): the copy listed in the
   definition is equal after the law; what differs is the module's own
   parameter `D = pk::REQ`: the constant of D's param_assign (5:52, the
   folded qualified read) is size 12 in golden and -1 in ours on both
   binaries. That object is the module parameter's own default, not the
   import copy the law respells (the law's predicate is the copy's row,
   `defViewOrig9`), so it is not reached; the cell is no further from
   golden than the base (gn 102 against gp 104, the two lines the copy
   moved).
6. Rows: reproduced on rebased.bin and on the verified binary (verified
   = rebased in content: STRICT_EQUAL, one parent moved by the fix).
   ibex_top: uhdm-cmp reports the whole `module_inst work@ibex_top`
   (both modes). ibex_top_tracing: `package ibex_pkg`, RHS null, at
   `ExcCauseIrqSoftwareM` (both modes). That divergence is older: every
   object of ibex_pkg.sv lines 341-349 (kind, name, line, parent) is the
   same multiset on base.bin and on the verified binary, and both hold
   four parentless member constants at 342:16 where golden has two (golden
   22 at `tagged_pattern`, ours 20): the implementer's next cause N/n01,
   behind prim_ram_1p_pkg 19:55 on the base. Order-free distance
   (golden-only / ours-only): ibex_top 59886/2070 -> 59836/2036 (default),
   59861/2045 -> 59811/2011 (testflags); ibex_top_tracing 73959/2759 ->
   73909/2725, 73934/2734 -> 73884/2700. Each switch alone (default,
   ibex_top): IMPDEFZERORAW off 59842/2042, BAREREADFOLD off 59898/2040,
   BAREREADZERO off 59836/2036, NESTDEFONLY off 59818/2060 (the law
   brings the six stamped call actuals of prim_ram_1p_adv to golden's
   counts; the 18 lines are generic `|vpiTypespec:` lines), EXPIMPTFORDER
   off 59836/2036 (order only). Earlgrey_0_1: the gate.
7. `--parent 1`: on the 66 cells per mode that `uhdm-cmp` reads equal on
   the base, the parent field count is the same on base and verified
   binaries (132/132).
8. The gate below.

## Switch-off identity

On all 250 cells of both grids (the implementer's 119 and the
verifier's 131), both modes (500 runs), exit status 0 for the base, the
implementer's and the verified binary: `R11U757_OFF=1 R11V757_OFF=1` on
the verified binary = the base binary's bytes 500/500;
`R11V757_OFF=1` = the implementer's binary's bytes 500/500. On both rows
in both modes: all off = base bytes 4/4, `R11V757_OFF=1` = rebased bytes
4/4.

## Cases

104 verifier cells STRICT_EQUAL in both modes under
tests/probe/v11u757repro/cases (A B C D) with LAW files; 27 residues under
tools/probe/v11u757repro/cases with the first difference above.
Generators of the grids are not part of the patch (their cells are).

## Surelog bugs

None found.

## Prediction of movers (written before the gate)

Probe: only-fresh rows: r11u757repro's 92 cases, v11u757repro's 104,
pass 752's 223 (all EQUAL); conversions: pass 752's three
(r11v131repro pat/k09_gen_read, v11u438repro VA/va09, VN/vn04); no
regression. Surelog, uhdm2rtlil, svtests: no status change. Content
scan: the fresh cases, ibex_top and ibex_top_tracing in both modes
(toward golden), the known t07 / tnoc RAW_STRICT_EQUAL noise; no equal
row moves.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary (md5 5087373beceaf7399b95bb79cf13e172 = the
tree's build) through the sweep lock, with the pass's trace on: exit 0.

- probe: regressions=0 conversions=3 changes=0 only-fresh=419
  only-committed=0. Conversions: pass 752's three (r11v131repro
  pat/k09_gen_read, v11u438repro VA/va09, VN/vn04). Only-fresh: 92 +
  104 + 223, all EQUAL. As predicted.
- surelog: regressions=0 conversions=0 changes=0 (both modes);
  Earlgrey_0_1 CMP_EQUAL and equal in both modes.
- uhdm2rtlil: regressions=0 conversions=0 changes=0 (both modes).
- svtests: regressions=0 conversions=0 changes=1: tnoc DIFFERENT ->
  TIMEOUT. Not the pass: the gate's database was cut short by the
  harness's timeout at a machine load of 24; run alone, the verified
  binary writes the base binary's bytes on tnoc (byte-identical, 90 s
  against the base's 93 s), and no law of the pass fires there (trace).

Where the laws fire outside the pass's own cases (the gate's trace):
§ nestedDefOnlyNeverElab757 on 41 probe cases of older passes (r11u101,
r11u103, r11u440, r11u447, r11u448, r11u451, r11u752, r11v58,
v11u405, v11u440, v11u447, v11u448, v11u451, v11u752), all still EQUAL;
on uhdm2rtlil ibex_if_stage and valueless_param_ref_not_a_signal (both
modes, verdicts unchanged), on two rows of the Surelog stage that the
fence filter withholds (one row, both modes; regressions=0 there) and
on 15 sv-tests rows (basejump 8, black-parrot 6, rsd 1; no status
change). § impDefCopyUnbasedZeroRaw757 on r11u210 P/p04 and r11u254
Q/q04_ctrl_unq (EQUAL). Every law of the pass and the fix fire on
ibex_top and ibex_top_tracing (both modes). The content scan below
reads the rows whose bytes moved.

## Content scan

`scripts/content_scan.sh` of this gate against the control sweep
951533987 (the head with pass 752), strict comparator of the campaign's
v1.96 build: 58766 pairs differ in bytes, content moved in 201:

| rows | reading |
|---|---|
| 196 ONLY_SWEEP | the new cases: r11u757repro 92, v11u757repro 104 |
| uhdm2rtlil ibex_top, ibex_top_tracing, both modes (NOT_EQUAL stage1) | the pass's targets, toward golden: order-free distance 59886/2070 -> 59836/2036, 59861/2045 -> 59811/2011, 73959/2759 -> 73909/2725, 73934/2734 -> 73884/2700 (golden-only / ours-only), no reached key above golden's and the base's count left by the fix (`logic_typespec 16:5 ^typespec_member 'rsp'` 2 / 2 / 2); the gate's databases read STRICT_EQUAL against the verified binary's runs measured above |
| r11u123canon arms/t07_nested_struct_dag16 (RAW_STRICT_EQUAL) | the canonical walk overflows; the verified binary writes the base binary's bytes on it (run directly) |
| sv-tests tnoc (unreadable) | the gate's database was cut by the harness timeout (the svtests CHANGE above); run alone the verified binary writes the base binary's bytes |

No equal row moved; no other open row moved. Predicted movers = observed
movers, plus the tnoc timeout (machine load, shown above).

## Landing check (master, land-change 1a)

The verified patch was written on a local base (the head before
passes 753, 755, 756 and 758, plus pass 752) and is landed on the
head after them: a three-way apply without a conflict; the change
of each of the five sources equals the verifier's tree line for
line. On the landing binary, against the control binary of the
head, both modes, every run of our binary exits 0 and no Surelog
log of a cell holds an error:

- The 196 equal cases of this pass (implementer's 92, verifier's
  104): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master (`landing/z01`: package
  parameters initialized by fills, read bare in modules that are
  never elaborated and elaborated once; `landing/z02`: explicit
  imports between a module's own subroutines): `z02` converts in
  both modes; `z01` stays not equal and moves nearer golden in
  both modes (order-free distance 1132 to 1069 dump lines in the
  parse view, 1150 to 1087 elaborated; what is left is the port
  actual of item 1, a cause of the base). A held-out cell of pass
  752 (package parameter reads in generate assignments) moves
  nearer in both modes (645 to 639, 780 to 774). No cell holds
  fewer of golden's objects than the control and no reached key
  stands above golden's and the control's count.
- 30 further held-out cells of passes 745 to 758 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. No row changes its verdict in any stage; 196 new probe
cases read EQUAL. Content scan against the control sweep: ibex_top
and ibex_top_tracing of the uhdm2rtlil suite in both modes (not
equal before and after, nearer golden by the verifier's reading),
the new cases, and nothing else: no equal row and no other open row
moved.
