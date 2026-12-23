# Pass 716, verifier (v11u716repro)

Verifier of tools/probe/r11u716repro. Base bd8356e18 (slang v12.2, Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.
Cells were run with the campaign's cell runner in both modes (default and `-elabuhdm` /
`--elabuhdm`); every cell is legal for both tools in both modes (no slang `error`, no
Surelog `SNT:`/`ERR:`; one cell, a function-call default, made Surelog die and was
dropped). Objects were judged by the list of all objects (kind, name, line, parent kind),
by the order-free distance of the dumps, and, for parents and bindings, by object
identity (a small UHDM reader that prints each object's parent and each reference's
actual by id).

## Verdict per law

| Law | Verdict |
|---|---|
| § enumArrParamClone716 | ACCEPT-WITH-FIX (cloneKeepsParent716v, tdArrElemAbstains716v) |
| § enumArrPatBin716 | ACCEPT-WITH-FIX (tdArrElemAbstains716v, nestedPatAbstains716v); one named residue in the elaborated view |

Both suite rows still convert, in both modes, on the verified binary:
Surelog PackedEnumArrayPattern and uhdm2rtlil param_dyn_elem_select (gate below).

## What broke and the fixes

1. **The copy lost its parent** (master's m03, key `packed_array_typespec 'pm::row_t'`
   without a parent, golden 1 / base 1 / patched 2). Not the array-of-array shape:
   the minimal pair is a port typed by the typedef. `output pm::row_t ro` written by
   `assign ro = ...` (d07): Surelog's writeCont_assign unparents the package listing,
   and golden's copy stays at the parameter's reference; law 134
   (contAssignLhsTsUnparented134) keys the typedef by kind, name and location and
   unparented our copy too. `input pm::row_t ri` (d06) unparents nothing. Fix
   § cloneKeepsParent716v (UhdmExporter.cpp, law 134's exemption list,
   `R11V716_CLONEKEEPPARENT_OFF`): an elaborated parameter's copy is no left side's
   typespec. d07, d08 (a body variable written by an assignment) and r03 (ports and a
   variable of the type) now hold golden's parent on every copy.
2. **An array of an array typedef** (`typedef row_t [0:2] mat_t`, row_t = `e_t [1:0]`;
   master's MAT). Golden keeps the value's pattern operation and clones the listing with
   the element renamed `row_t` and references named `<param>.<pkg>::<td>.<pkg>::<elem>`;
   the patch folded `'{default: '{default: X2}}` to `BIN:000000000000` and wrote the copy
   with the wrong names and two extra parentless `pm::row_t` copies. The plain
   two-dimensional `e_t [0:2][1:0]` with the same value folds to BIN in golden (q04, one
   line of the source apart from q03). Fix § tdArrElemAbstains716v (ParamEmit.cpp, the
   clone site, `R11V716_TDELEM_OFF`): when the listing's element is a NAMED packed-array
   typespec both laws abstain and the base's bytes stay (c02, q01, q03 read the base's
   bytes; m03 keeps no object above golden and loses none of golden's).
3. **A nested pattern** (`'{default: '{default: pm::X2}}` over `e_t [0:2][1:0]`, q02):
   golden writes `BIN:000000000000`, slang's value is the same (checked with `$info`),
   although every element names X2 (`101010101010` by my reading of IEEE 1800-2017
   10.9.1, which does not plainly settle a pattern given as another pattern's
   default). A value the LRM does not decide is not a value the law may claim: fix
   § nestedPatAbstains716v (ParamEmit.cpp, the BIN law's predicate,
   `R11V716_NESTEDPAT_OFF`): the fold abstains when the value's source holds an
   assignment pattern inside the pattern (read on the syntax: slang binds the inner
   pattern of a default at the leaf type, so a check on the bound expression missed
   it; measured, the first build of the fix left q02 unchanged). q02 then keeps the
   base's `UINT:0` (CMP_FAIL before and after, as on the base). Minimal source for the master's
   record (golden and slang agree, so not filed as a Surelog bug):

       package pm; typedef enum logic [1:0] {X0, X1, X2, X3} e_t;
         typedef e_t [0:2][1:0] mat_t; endpackage
       module top #(parameter pm::mat_t MAT = '{default: '{default: pm::X2}}) ();
       endmodule          // golden and slang: 12'b000000000000

A fourth candidate fix (keep an override's value reference on the parameter's own
copy instead of the package listing) was built and dropped: on a literal value (r09)
golden binds the listing, so the definition share that does it is right there, and
at the override golden binds a third object (an unnamed reference to a separate copy
`arr_t`). That is a named residue of the clone law (o01, a23): the base bound its logic
stub, the patch the package listing; neither is golden's object.

## The master's items

Numbers: golden / base / patched (implementer's binary) / verified, by `lcobjects.sh` and
`lcms.py` (order-free distance base -> ours; golden's objects missing; objects beyond golden).

1. **m03** (default / elaborated). Implementer: 2996 -> 2288 (439 -> 328; 5 -> 6),
   idnew 2, and in the elaborated view 16 keys of golden lost. Per parameter: ROW alone
   (c01) and ROW unused (c06) carry the parentless copy only when a port of the type
   is written (pair d06/d07); MAT alone (c02, c05) carries the wrong copy, the BIN
   zeros and every elaborated loss (the lost `constant 14:20/14:23 ^var_select 'MAT'`
   come from MAT's folded value changing the elaborated reduction of `MAT[1][0]`);
   MAT2 alone (c03) moves toward golden with nothing above; S (c04) is not reached
   (pn SAME). Verified: 2996 -> 2716 (439 -> 398; 5 -> 3), idnew 0, elaborated 2957 ->
   2677 (434 -> 393; 5 -> 3), no key lost, none above golden and the base.
   Golden at the abstained MAT: the pattern operation typed by a copy `mat_t`, the copy
   with element `row_t`.
2. **m04** (elaborated keys above golden and the base: `bit_select 'i' 14:38` 4/12/13,
   `operation 14:19` 4/12/13, `constant 14:20`, `14:44` without a parent 1/3/4). The
   thirteenth is instance c1 (P overridden by a pattern), generate iteration g[2]:
   the elaborated assignment `o[k] = (R[k] == L[k]) ? i[k] : (E == GL[k])` reduces to
   `i[2]` where golden writes `BIN:0` (the LRM value: R = P = Q0,Q1,Q2 against L =
   Q2,Q0,Q1). Cause, measured on single-parameter cells: the base misreads
   `parameter R = P` when P is overridden (k07 `R[k] == Q2`: golden g[2] = i, base and
   patched all 0, identical) and read L reversed (f01: base g[0] = i, golden and
   patched g[2] = i). The BIN fold makes L right and unmasks R's misreading at one
   iteration (k01: golden/base all 0, patched g[2] = i). The law does not write R;
   R's misreading is the base's (named residue, k01/k07). Values: golden folds P, R
   and L of every instance to BIN; ours folds L and the default P (`BIN:010101`,
   `BIN:100001`, bit for bit golden's), R = P keeps the base's `UINT` (not a
   pattern), P at the override c1 abstains (golden `BIN:000110`). E = P[1]: golden
   `INT:1`, ours `BIN:01` before and after (unchanged). Elsewhere the fold moves the
   reduction to golden's values: h01, h02, f01, k08 read golden's per-iteration
   results where the base did not, and the base's own leftover of each folded ternary
   (`constant 8:19 ^operation`, golden 0) then counts once per fold (h01 0/1/2, r01
   0/2/4): toward golden in value, named. Verified binary: identical to the
   implementer's on m04 (1002 / 1030 order-free; 103 golden objects missing).
3. **The value, bit by bit** (every elaborated parameter, both modes; golden = ours
   wherever the law fires): m01 l0.PA `'{default: A1}` 010101, l0.PB descending
   `'{B2,B0,B1,B2}` with values 6,1,4,6: 110001100110, m0.PA `'{A2,A0,A1}` 100001,
   the leaves' PB 110001100110 (const type 3, decompile `<n>'b<bits>`, the reference
   named by the instance and bound to the package listing, as golden). m02: ONE
   (`t_e [0:0]`, one element of three bits) folds `BIN:111` in golden and ours: the
   boundary is one bit WIDE, not one element (a28/a29). WA (no base type, 96 bits),
   FIVE and ALIAS (an array typedef that has an alias) are not reached (the base's
   bytes; golden BIN `...01100100 | 0x32 | ...01`, `111101000111101`,
   `101101101101101`, all the LRM's). Ascending and descending, keyed with a decimal
   index (r04 `'{0: Q0, 3: Q2, default: Q1}` over `[3:0]`), an enum-valued key list
   (r10 `'{0: Q2, 1: Q1, 2: Q0}`): STRICT_EQUAL. Not reached: a package parameter
   value (r08) and a conditional (r11), golden BIN there (gap, base bytes).
4. **m01 relay and override.** Fires for l0.PA, l0.PB, m0.PA, m0.l.PB, m1.l.PB
   (values above); abstains for the relayed m0.l.PA (`#(.PA(PA))`), the overridden
   m1.PA and m1.l.PA (golden BIN at each, ours the base's UINT). The copy fires for
   every elaborated parameter, override or not, and its names follow the parameter at
   every level (`work@top.m0.l.PA.pa::arr_t`, `work@top.m1.PA.pa::arr_t`, ...): every
   copy name of golden's is ours except golden's override copy `work@top.m1.PA.arr_t`.
   51 golden objects stay missing: the first are that override copy `arr_t` (its two
   references `^packed_array_typespec 'arr_t'`, its ranges) and three enum copies
   `pa::e_t ^ref_typespec` with their enumerators and base vectors.
5. **The request-twice reuse.** The key is (the package listing, the copy's alias
   name `<param path>.<pkg>::<td>`), held for the whole run. r01: two instances of a
   module with two parameters A, B of one type, a generate-for of three with a
   localparam, a second module with a parameter of the same name: golden 11 copies,
   one per elaborated parameter, each parented at that parameter's reference; ours
   the same 11 (both modes); the elaborated view's second listing of a generate
   localparam binds the same copy in golden and ours. No copy without a parent.
6. **param_dyn_elem_select**: `localparam pdes_pkg::fmt_ut_t UT = {PARALLEL, MERGED,
   NONE, MERGED, PARALLEL}` (a module-body localparam, a CONCATENATION over an
   ascending enum array). It stands on the copy only (the value is a concatenation,
   not the fold: p06/a06, a02, a21 cover the shape). Both comparators read it equal in
   both modes on the verified binary (STRICT_EQUAL, 392 / 387 objects), so the 9 keys
   the order-free distance still listed are not objects either comparator reaches.
   PackedEnumArrayPattern: STRICT_EQUAL in both modes (837 objects).
7. **Pass 646 and law 111**: the 356 cases of r11u646repro, v11u646repro,
   r11u111repro, v11u111repro (tests and tools), both modes: 351 keep the base's bytes;
   5 move, all residues of pass 646 that now read STRICT_EQUAL in both modes
   (r11u646 EA/ea03_enum_param, v11u646 E/param_lp_ports, E/param_opbound,
   landing/W_w1_variable_select, landing/W_w2_constant_select). None further.
8. **The B pairs**, rerun on both binaries in both modes; golden differs across every
   pair. Three of the implementer's pairs varied more than their property and are
   replaced in its CLAUSES by minimal ones (one line of the source apart):
   enum against logic-vector element for the copy p01/p02 (was a21/a33: the value
   forms differed too); for the fold a01/p04 (logic element with localparams A, B, C so
   the value text is the same); pattern against concatenation a06/p06 (a21 added a
   typedef and a read); pattern against replication p07/p08 (a24 held a localparam K).
   a29/a28 is minimal.
9. **Switch-off identity**: 453 cells (the master's, the implementer's 41, mine, the
   356 of item 7), both modes, five binaries each: with `R11U716_OFF=1 R11V716_OFF=1`
   the verified binary writes the pristine bytes in every cell; with `R11V716_OFF=1`
   alone it writes the implementer's binary's bytes in every cell; every run exited 0
   (`uhdm-dump` and both comparators too). Each switch alone (a01, d07, q02, q03):
   `R11U716_ENUMARRCLONE_OFF` gives the base's bytes (the fold reads the copy, so it
   goes too); `R11U716_ENUMARRBIN_OFF` gives a third set (the copy without the fold);
   `R11V716_CLONEKEEPPARENT_OFF` moves d07 only, `R11V716_TDELEM_OFF` q03 only,
   `R11V716_NESTEDPAT_OFF` q02 only. Suite rows with an enum-array package
   typedef: 84 source files match a grep superset (enum typedef and a packed-array
   typedef in one file, through fence.py); the rows the laws actually move are the
   content scan's list below, and each of those was checked the same way.
10. **The gate**: below.

## Attack grid (axes)

Where the construct stands: module header parameter, body localparam, generate-for
localparam, generate-if instance, instance in a generate-for, two instances, relay to a
child, override by a pattern, a second module with the same parameter name, a port, a
body variable, an always_comb target. The typedef: ascending, descending, one element,
one bit, 96-bit elements, an alias of the array typedef, an array of an array typedef,
two dimensions, a struct with an array member, an unpacked dimension on the parameter.
The value: default, positional, decimal-keyed, enum-valued keys, replication,
concatenation, cast, sized literal, package parameter, conditional, nested pattern,
a parameter defaulted to a parameter. Common to all cells and not varied: one file,
one package per typedef (m01 has two packages with the same names), `logic`-based enums
except m02's int-based one.

Coverage: cells where golden folds the value or binds the copy and the base does not:
the verified laws reproduce it in 33 of them (18 implementer cases, 14 of mine, 5 of
pass 646's residues; ROW, P/L of m04, five parameters of m01); not in the named gaps
(override values, `R = P`, package parameter and conditional values, an enum without a
base type, an aliased array typedef, a named array element, a nested pattern).

## Cases

tests/probe/v11u716repro/cases/V (STRICT_EQUAL in both modes, LAW files): p01, p06, p07,
d04, d06, d07, d08, f04, r02, r03, r04, r06, r09, r10.
tools/probe/v11u716repro/cases/V (residues and pair sides): p02, p04, p08, q01-q04,
c02-c04, k01, k07, h01, h02, f01, o01, r01, r05, r08, r11, m01-m04 (the master's cells).

## Gate (probe, surelog, uhdm2rtlil, svtests) and content scan

Prediction, written before the gate: probe only-fresh = the 18 cases of r11u716repro
and the 14 of v11u716repro, nothing else; surelog conversions PackedEnumArrayPattern
default and testflags; uhdm2rtlil conversions param_dyn_elem_select default and
testflags; svtests no mover. Content scan: those rows and cases, plus open rows that
hold a parameter typed by an enum-array package typedef (read below).

Measured (probe, surelog, uhdm2rtlil, svtests on the verified binary, exit 0):

    probe       regressions=0 conversions=0 changes=0 only-fresh=32 only-committed=0
    surelog     regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
                PackedEnumArrayPattern default, testflags  CMP_NOTEQUAL -> CMP_EQUAL
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
                param_dyn_elem_select default, testflags   CMP_NOTEQUAL -> CMP_EQUAL
    svtests     regressions=0 conversions=0 changes=0

The movers are the prediction, row for row (the 32 only-fresh are the 18 + 14 new
cases).

Content scan against the control sweep of bd8356e18: content moved 36 = the four rows
above (NOT_EQUAL against the control's bytes, the conversions) and the 32 new probe
cases (ONLY_SWEEP). No open row moved. Two pairs differ in bytes and read
RAW_STRICT_EQUAL (content unchanged): the probe case
r11u123canon/arms/t07_nested_struct_dag16 (no enum in its source) and the sv-tests
row tnoc (3.2 M objects): the strict comparator reads each pair equal against the
control's database, so their content did not move.

No independent second verifier ran on the verifier's three fixes (this pass is the
verifier).

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 711 to 715 (it
applied without a conflict), built in the main tree. Four held-out
cells written before verification (`landing/<cell>/dut.sv`) and
the eight cases of the four B pairs, both modes, the base being
the binary of the head with pass 715: every run exits 0, no slang
error, no Surelog error, no cell further from golden, no object of
golden lost.

| cell | default: order-free distance, base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| m01 two packages with the same typedef names, a relay, an override | 1962 to 350 (288 to 51; 12 to 4) | 2037 to 351 (298 to 51; 13 to 4) |
| m02 an enum without a base type, a one-element array, an alias of the array typedef | 1182 to 978 (173 to 143; 12 to 11) | 1293 to 1089 (191 to 161; 15 to 14) |
| m03 an array of an array typedef, two dimensions, a struct member | 2996 to 2716 (439 to 398; 5 to 3) | 2957 to 2677 (434 to 393; 5 to 3) |
| m04 a parameter defaulted to a parameter, body and generate localparams | 4348 to 1002 (601 to 103; 126 to 108) | 4378 to 1030 (601 to 103; 140 to 126) |

The copies without a parent and the lost objects of m03 on the
implementer's binary are gone. One cell holds keys above golden's
and the base's count, in the elaborated view only, named in item 2
above: m04, the continuous assignment of generate iteration g[2]
in the instance whose `P` is overridden (`bit_select 'i'` and
`operation` at line 14: golden 4, base 12, landing 13; two
constants without a parent 1, 3, 4). The base reads `R = P` of an
overridden `P` wrongly in that view; the fold of `L` is golden's
and exposes one reduced operation more.

The B pairs read as the clause tables say: the first cases of
§ enumArrParamClone716 and § enumArrPatBin716 and both cases of
§ cloneKeepsParent716v convert in both modes (CMP_FAIL to
STRICT_EQUAL); the logic-vector element and the named-element
abstention keep the base's bytes.

### The landing gate

Full gate on the landing binary (one gate for pass 715 and this
pass): exit 0, regressions=0 on all five stages. Movers of this
pass: Surelog PackedEnumArrayPattern and uhdm2rtlil
param_dyn_elem_select convert (default and testflags); the
downstream row of param_dyn_elem_select goes from EQUIVALENT to
IDENTICAL; 32 new probe cases, all EQUAL; sv-tests: no mover.
Content scan against the sweep of the previous head: the two
rows' four databases and the new cases; the other row it lists is
pass 715's.
