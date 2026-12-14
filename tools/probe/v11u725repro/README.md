# Pass 725, verifier (v11u725repro)

Base 59a7acd66 (Surelog and UHDM v1.96). The implementer's tree was
verified in place: its patch applied, its binary (rebased) frozen; the
pristine binary is the base's. Every number below is the verified binary's
unless named otherwise. "ofd" is the order-free distance (the multiset of
dump lines, ids normalised, golden against ours); "base -> patched".

## Verdict per law

| Law | Switch | Verdict |
|---|---|---|
| § tpValueTsIsDefault725 | R11U725_TPVALDEFAULT_OFF | ACCEPT-WITH-FIX (§ caWholeLhsNullsDefault725v, § instValueOwnCopy725v, § tpRenamedAbstains725v, § ovrInstOpKeepsOverride725v, § ovrValueDefaultSpanAbstains725v; one pair partner replaced) |
| § caElemMemberFoldsLeaf725 | R11U725_ELEMMEMBER_OFF | ACCEPT-WITH-FIX (§ leafFitsLhs725v) |
| § phantomTakesPkgArrClone725 | R11U725_PHPKGARR_OFF | ACCEPT |
| § relayOvArrTsOwnCopy725 | R11U725_RELAYOVTSCOPY_OFF | ACCEPT (its only row effect is on a testflags golden Surelog wrote with errors: item 4) |
| § impCopyNestedPatAtTag725 | R11U725_IMPCOPYNEST_OFF | ACCEPT |

The pair LocalParamShadowsImport (Surelog) and local_param_shadows_import
(uhdm2rtlil) reads STRICT_EQUAL in both modes on the verified binary
(1708 / 1609 and 1708 / 1618 objects).

## Fixes of the verifier

Each fix is `fixOn(725, "R11V725_<X>_OFF")`; with R11V725_OFF=1 the verified
binary writes the implementer's bytes on every cell below (710 cell-modes).

- § caWholeLhsNullsDefault725v (R11V725_CALHSNULL_OFF), src/ModuleEmit.cpp
  tpValueTsDrain725 and the record in src/ParamEmit.cpp. Golden writes the
  type parameter's default typespec WITHOUT a parent when the module body
  writes a net, variable or port typed by T as a whole name: a continuous
  assignment's left side (`assign v = i;`, TC v1, TD w1, w5, w6), a
  procedural one (TC v2) or a net declaration assignment (`wire T w = i;`,
  TC v3). A part-select or concatenation on the left side keeps the parent
  (TE v13, v14). The implementer moved the default under the value parameter
  in all of them: on v1/v2/w1/w2 the cell read CMP_FAIL with a key golden
  lacks (`logic_typespec ^parameter`); with the fix they read STRICT_EQUAL.
- § instValueOwnCopy725v (R11V725_INSTOPCOPY_OFF), tpValueTsDrain725's walk.
  In an instance view an assignment-pattern value of the parameter binds its
  own copy of the default parented at its reference, one per instance
  (golden TA t01, t02, t03, TF o1); the implementer bound the definition's
  default (shared), which left t02 and residue tq_b08 further from golden
  than the base (288 -> 336). A constant value keeps the definition's
  default (golden TA t09 `Y = 8'h7`): the first version of this fix copied
  for constants too and added four keys on t09; it is restricted to
  operations.
- § tpRenamedAbstains725v (R11V725_TPRENAMED_OFF), src/ParamEmit.cpp. Golden
  mutates the shared default when a later user names T: a subroutine formal
  typed by T relocates the default's span to the formal's `T` token (TC v6,
  v9, TA t07, TB m5, TD w8); `typedef T tt_t` renames it `tt_t` with a null
  parent (TC v10). The law wrote keys golden lacks there; it abstains in
  such a module (the cells keep the base bytes).
- § ovrInstOpKeepsOverride725v (R11V725_OVROPKEEPS_OFF), the walk. An
  instance that overrides both T and the value parameter keeps the
  override on the value's pattern: golden binds the overriding type there
  (TypeParamMemberAccess u_dec `ex_s`, StructParamPatternChildOverride dut,
  pair OV ov10 / ov11); only the parameter itself takes the default's copy.
  With T overridden alone the default's pattern takes the default's copy
  (ov11, ov1). The implementer rebound the override to the shared default.
- § ovrValueDefaultSpanAbstains725v (R11V725_OVRVALSPAN_OFF), the walk.
  A value overridden by an assignment pattern that this exporter writes as
  a constant at the default's span (a base error: golden writes the
  override's pattern with its own copy of the default) is left alone; the
  law shared the default there and took the cell further (OV ov6: ofd
  110 -> 149; with the fix 110 -> 92). A scalar override (TQ b10) is not
  touched.
- § leafFitsLhs725v (R11V725_LEAFFIT_OFF), caElemMemberDrain725. Golden folds
  a leaf whose digits need more bits than the left side with the left
  side's size and the full digits (`8'hA5` into 4 bits: HEX:A5 size 4;
  `8'h5` into 1 bit: HEX:5 size 1; OCT:5/1, BIN:101/1), which is not the
  value LRM 11.6.1 / 10.7 gives (truncation). The fold abstains where the
  digits do not fit (hex8_w1, hexA5_w1, hexA5_w4, oct8_w1, shex8_w1,
  ubin_w1, uhex_w1 and the master's g02); it already abstained on the
  UINT cases golden masks.

A sixth fix of a first round (abstaining in every instance that overrides
T) was withdrawn: it lost the pair rows (golden types the value parameter
by a copy of the default there too, s row: `CoproInstr` element 20:39) and
took TypeParamMemberAccess further (637 -> 662).

## The master's items

1. **g01 type-parameter law forms.** g01 ofd 1393 -> 819 (default),
   1505 -> 939 (testflags), as the implementer's. Held-out grid TA (23
   cells: one/two/five instances, generate-for/if, ports, variables,
   formals, casts, packed dimension of T, interface, relay two levels,
   signed, byte, enum, scalar), TB (9: T and T-vector users before and
   after), TC (13: the default's later users), TD (8), TE (3), OV (11:
   overrides). Breaks found and fixed are the five fixes above. g01 keeps
   one known mis-binding of the base (the definition's X binds the package
   object, T and the ports a second one): not made by the law.
2. **g02 fold sizing.** FA grid: 11 literal forms (dec8, int, hex8, uhex,
   bin8, ubin, oct8, sdec8, shex8, a 200-wide value, hexA5) x left widths
   1, 4, 8, 16, 33, 64, 65 = 77 cells, golden / base / patched constant per
   cell in scratch (carhs). Every cell where the law folds matches golden's
   constant; the law abstains on big_w1/w4, bin8_w1/w4, int_w1 (golden
   masks) and, with the fix, on the seven cells where golden's value is not
   LRM's. g02 ofd 7743 -> 7593 / 7662 -> 7482 (the implementer's 7518 /
   7395 included those non-LRM constants). FB (12 member types): no
   FURTHER, no key golden lacks.
3. **g03, d06.** g03 7027 -> 6581 / 7096 -> 6646. d06: the reference under
   S1's pattern operation that looked orphaned exists in the base too; the
   patched extra reference is golden's second array-operation reference.
   d06 reads STRICT_EQUAL in both modes on the verified binary. PA (6
   cells) and IA (5): no FURTHER, no key golden lacks.
4. **g04 relays, errored goldens.** g04 9760 -> 8324 default; its
   testflags golden has 4 Surelog errors and is out of evidence. The s
   row's testflags golden (`--elabuhdm`) is a database Surelog wrote with 4
   `[ERR:UH0725] ... Unresolved hierarchical reference "CoproInstr[1].mask"`
   (and [1].instr, [0].mask, [0].instr), rc 4: the harness caches it as a
   golden. § relayOvArrTsOwnCopy725's only row effect is that cell; its own
   pair r02 / r06 is legal in both modes. No other cell of either grid has
   an ERR or SNT line, and no slang log has an error.
5. **Copies per instance.** TA t02 (2), t11 (5 instances), t12 (same
   override twice), t03/t04 (generate-for), t16 (relay two levels), RA r1-r6,
   PA h3/h5: with the fixes no cell holds a key golden lacks; t04, t09-t12,
   r1-r6, h3, h5 read STRICT_EQUAL.
6. **Moved open rows.** TypeParamMemberAccess ofd 731 -> 596 (default),
   756 -> 641 (testflags); the implementer's binary 637 / 684.
   StructParamPatternChildOverride 706 -> 505 / 656 -> 455 (implementer's
   519 / 469). Neither holds a key golden lacks on the verified binary (the
   implementer's had none either; a first version of my copy fix added one
   on each, which led to § ovrInstOpKeepsOverride725v). The sv-tests Tnoc
   row is not moved by this patch (no cell of it is reached: the corpus
   counts of reached files are 3 / 0 / 0 for the three laws in sv-tests).
7. **Neighbours.** 2490 case directories of passes 55, 69, 167, 279, 287,
   289, 538, 547, 572, 643, 663, 694, 708, 714, 715, 716, 719, 720 (tests/
   and tools/, r and v), both modes. Base against verified: 58 directories
   move (the implementer's 21 in tests/ plus tools/ cases). None leaves
   STRICT_EQUAL, two convert (v11u279 VA va26, AT at06), none goes further,
   none adds a key golden lacks except a reparenting golden shares: the
   unary operation under a tagged pattern of r11u289 MS m29, r11u694 A a28,
   v11u694 H h03 and landing p03 moves from `^operation` to
   `^tagged_pattern` (golden's object at that place, a folded constant, has
   the tagged_pattern parent: § impCopyNestedPatAtTag725). The implementer's
   binary and the verified one write the same bytes on every neighbour
   (the 6 differing cell-modes are slang rejections, rc 3 on both).
8. **B pairs.** Every B pair of tools/probe/r11u725repro/CLAUSES rerun on
   the verified binary: every case STRICT_EQUAL in both modes, every pair
   differing in one line, except b06 / a02 (instances, type and value
   differ): its partner is replaced by a04 (one instance, same type and
   value).
9. **Switch-off identity** on 355 directories (pass cases, residues, my
   grids, master cells, the moved neighbours, the four suite rows), both
   modes: R11U725_OFF=1 R11V725_OFF=1 and R11U725_OFF=1 alone give the
   pristine binary's bytes (710 / 710); R11V725_OFF=1 gives the implementer's
   bytes (710 / 710). Each of the 11 switches alone moves only cells where
   its own law's trace fires (0 untraced moves for every switch).
10. **Gate:** see "Gate" below.

## Residues

Under tools/probe/v11u725repro/residue/ (LAW files name the laws that fire):

- TA t01-t03, TF o1, OV ov1-ov3: the instance's pattern struct members are
  named `pk::pk::s_t::a` where golden writes `work@dut.u.X.pk::s_t.a`
  (a full-name rule of the base, not of this law).
- TA t07, TB m5, TC v6, v9, TD w8 (formal typed by T), TC v10 (typedef of
  T): the law abstains; golden's relocated/renamed default is not written.
- TC v3_wire_T: the default's parent is right; other keys remain (ofd 46 ->
  21).
- OV ov4-ov11: overrides of T and of the value; the base writes the
  override's value as a constant at the default's span (ov5, ov6), or
  names the override's copy `T` where golden writes its name (ov8, ov10).
- FA w1/w4 abstentions, FB b4, b8, b10, b12, IA i3-i5, PA h2, h6, RA r7,
  r8, TA t06, t08, t13, t15, t16, TB, TC v5, v8, TD w3, TE v13: closer to
  golden than the base, not equal, no key golden lacks.
- The implementer's tq_c01 / tq_c02 (relay of T): no key golden lacks; 13
  golden objects not written (ofd 124 -> 95, 241 -> 107).

## Surelog behaviour against the LRM (internal records, nothing filed)

- **Narrow left side of a member read.** `parameter s_t CC [2] = '{'{a:
  8'hA5, ...}, ...}; logic [3:0] o; assign o = CC[0].a;` golden writes the
  folded right side as `HEX:A5` with vpiSize 4 (also `HEX:5`/1, `OCT:5`/1,
  `BIN:101`/1 at width 1); LRM 10.7 / 11.6.1: the value assigned is the
  truncation (4'h5). Cases FA hexA5_w4, hex8_w1.
- **Overridden type parameter.** `c #(.it(ex_s)) u_dec` with `parameter
  type it = logic, parameter it INT = '0`: golden types u_dec's INT by a
  copy of the default `logic` (TypeParamMemberAccess), LRM 6.20.3 types it
  by the override. Reproduced (golden writes it consistently, so it is a
  reference golden writes, not a value).
- **Testflags golden with errors.** LocalParamShadowsImport `--elabuhdm`:
  4 ERR:UH0725 unresolved hierarchical references on a legal design, rc 4.

## Hunks beside passes 721, 722, 723

- src/ParamEmit.cpp, after impCopyTagTsAtRef694 (line 73 of the base): the
  implementer's § impCopyNestedPatAtTag725 inserts at the same place as
  pass 721's law unpStructPatCloneChain721, whose rule also parents the
  element pattern of an index key at its tagged_pattern: a textual
  conflict and an overlap of rule to check when both land.
- src/law/LawState.h, the end of the file: pass 722 and 723 append state
  there (base lines 2958, 2983); this pass appends at 3037.
- No other hunk is within 80 lines of a hunk of 721, 722 or 723.

## Prediction of the gate's movers (written before the gate)

Conversions: Surelog LocalParamShadowsImport (default, testflags) and
uhdm2rtlil local_param_shadows_import (default, testflags); the new probe
cases of r11u725repro and v11u725repro enter as new rows, all equal. No
regression. Content moves while not equal: Surelog TypeParamMemberAccess,
StructParamPatternChildOverride and uhdm2rtlil rows with a value parameter
typed by a type parameter, a member read of a parameter array element or
a wildcard import shadowed by a package-array parameter. sv-tests: no row
moves.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, exit 0:

- probe: regressions=0 conversions=1 (v11u572repro AT at06_typeparam_byte
  STRICT_NOTEQUAL line -> EQUAL) only-fresh=160 (the cases of r11u725repro
  and v11u725repro, all EQUAL);
- surelog: regressions=0 conversions=2 (LocalParamShadowsImport default and
  testflags, CMP_NOTEQUAL -> CMP_EQUAL) changes=2 (StructParamPatternChildOverride
  default and testflags, CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname(5));
- uhdm2rtlil: regressions=0 conversions=2 (local_param_shadows_import default
  and testflags);
- sv-tests: regressions=0 conversions=0 changes=0.

Against the prediction: the four conversions as written; at06 converts in
the probe stage (a neighbour, measured in item 7, not written in the
prediction); StructParamPatternChildOverride moves further than predicted
(it reads uhdm-cmp equal now).

Content scan against the control sweep of 59a7acd66: 169 rows moved = the
160 new probe rows, at06, and eight suite databases: Surelog
LocalParamShadowsImport, TypeParamMemberAccess and StructParamPatternChildOverride
(both modes) and uhdm2rtlil local_param_shadows_import (both modes). No
uhdm2rtlil row moved while not equal. The two RAW_STRICT_EQUAL rows are the
known ones (r11u123canon t07_nested_struct_dag16, sv-tests tnoc); the
Surelog Tnoc row did not move.

## Landing check (master, land-change 1a)

The verified patch on the head with passes 721 to 724, 726 and
727 (no merge conflict), four held-out cells of the master
(`landing/`) and the 18 cases of the nine B pairs, both modes,
base = the head's binary. Every run exits 0; slang accepts every
cell; Surelog accepts every cell in the default mode and all but
g04 under -elabuhdm (four `Unresolved hierarchical reference`
errors: that run is no golden and is not evidence). Order-free
distance to golden (base to landing; golden's objects missing;
objects beyond golden):

| Cell | default | elaborated |
|---|---|---|
| g01_value_param_typed_by_type_param | 1270 to 754 (190 to 71; 104 to 45) | 1400 to 918 (190 to 71; 134 to 75) |
| g02_elem_member_reads | 6783 to 6621 (1036 to 1006; 117 to 111) | 6810 to 6594 (1003 to 973; 285 to 261) |
| g03_shadowed_imports | 6545 to 6099 (1032 to 960; 61 to 57) | 6614 to 6164 (1036 to 964; 113 to 103) |
| g04_relays_of_array_params | 9760 to 8324 (1582 to 1326; 63 to 49) | no golden |

No cell is further from golden and no new object lacks a parent.

The merge with pass 721. On g01 the landing binary writes three
copies of the package struct more than the verifier's binary
(17 against 14 named `pk::s_t`; golden 18): with this pass the
unpacked array parameter `T A [2]` is typed by the type
parameter's default, and then the clone chain of pass 721
(unpStructPatCloneChain721, switch R11U721_UNPSTRUCTCHAIN_OFF)
fires on it once per instance. The three copies are golden's:
each is owned by the reference named for its instance
(`work@top.a`, `.b`, `.c`), where golden holds one copy each, and
the array chain then has golden's counts (array_typespec at 17:13
7 / 7, against 4 without the chain; its operations 14 / 14
against 11). The keys of the struct's member ranges read 21
against golden's 18 for that reason: 17 right copies plus the
three copies named `T` (the generate localparam and the instance
with a value override, the base's surplus of 11 brought down to
3 by this pass and present on the verifier's binary too) and the
base's second copy under the package.

All 259 cases of the pass (tests/ and tools/, both modes) on the
landing binary against the verifier's binary: 256 byte-identical,
three nearer to golden through the same chain (EM/k33 and TQ/d05
stay STRICT_EQUAL with the parents golden writes; the residue
k22, a module's own struct, 250 to 25).

On the verifier's pair of § ovrInstOpKeepsOverride725v the keys
of the struct's member ranges read one below golden where the
base read one above (5 / 6 / 4 and 4 / 6 / 3): the override's
copy that the base names `T` (the OV residue above); both cases
are nearer (157 to 140, 217 to 128).

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: Surelog LocalParamShadowsImport and uhdm2rtlil
local_param_shadows_import convert (default and testflags); the
downstream row of the latter goes from EQUIVALENT to IDENTICAL;
Surelog StructParamPatternChildOverride goes from CMP_NOTEQUAL to
STRICT_NOTEQUAL (fullname, 5) in both modes; the probe case
v11u572repro cases/AT/at06_typeparam_byte converts; 160 new probe
cases, all EQUAL; sv-tests: no mover. Content scan against the
sweep of the previous head: those rows, the new cases and the
open Surelog row TypeParamMemberAccess in both modes (toward
golden: item 6 of the verification). The Surelog row Tnoc does
not move. The sv-tests tnoc database reads strictly equal to the
previous head's (its dump holds the sweep's work directory).
