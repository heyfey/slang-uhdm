# Pass 694, verifier (v11u694repro): § impCopyTagTsAtRef694 ACCEPT, § topPatValueParent694 ACCEPT-WITH-FIX (§ ovDefaultTreeAbstain694v)

Base bffa3861f (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Verified in place in the implementer's worktree (no rebase; its binary
reproduced by md5). Direction everywhere: LHS, `-`, golden = Surelog; RHS,
`+` = ours.

Measures per cell (both modes, default and `-elabuhdm` / `--elabuhdm`),
golden / base / patched:

- `go`: golden's object keys (kind, name, line, parent kind; `idlist`) the
  database lacks; `oo`: its keys golden lacks;
- `above`: keys the patched database holds more often than golden AND the
  base;
- `par`: parent distance = the key distance with the parent kind minus the
  key distance without it (the strict comparator's `--parent` reads only
  when uhdm-cmp is equal; in the CMP_NOTEQUAL cells this is the reading);
- `dist`: the order-free distance (dump lines, `id:` dropped, indentation
  stripped, multiset).

## 1. The master's p04 and the fix

`p04_overrides_and_children` (master's cell, a copy in `cases/M/p04`):
`constant 6:49/6:58/6:70/6:79 ^tagged_pattern` golden 2, base 0, patched 6,
both modes. The six are in `leaf` copies x0.u0, x1.u0 (C keeps its
default: golden has these two), x0.u1, x1.u1 (`.C(PA)`) and x0.g[0].u,
x1.g[0].u (`.C(GL)`). In the four overridden copies golden writes the
ACTUAL's tree (u1: PA's constants, line 3, parented at the tagged_pattern;
g.u: GL's, line 23); the base writes the declaration DEFAULT's tree there
with `vpiOverriden:1` (ParamEmit's generic tail, `init0 = overridden ?
defaultInit`: an older defect, not this pass's). So the law's parent is
golden's rule in every copy golden writes; it was applied to a copy golden
does not write at all.

Grid `cases/Q` (one `leaf #(parameter pk::in_t C [2] = '{...})`, golden):

| cell | instance | golden: default's values in the copy | base tree | law (rebased) | verified |
|---|---|---|---|---|---|
| q01 | one, default kept | at tagged_pattern | default | writes golden's | same |
| q06 / q07 | two / three, default | at tagged_pattern, per copy | default | golden's | same |
| q08 / q12 | generate-for x3 / generate-if, default | at tagged_pattern | default | golden's | same |
| q13 | `import pk::*`, default | at tagged_pattern | default | golden's | same |
| q03 | `.C('{...})` literal | none (the actual's at tagged_pattern) | actual (law 529) | golden's | same |
| q04 / q05 | `.C(L)` module localparam / module parameter | none | actual | golden's | same |
| q02 | `.C(pk::PA)` qualified | none | actual | does not fire | same |
| q10 | u0 default + u1 `.C(pk::PA)` | one copy | default in u0 | golden's | same |
| q11 | `import pk::*`, `.C(PA)` | none | DEFAULT (defect) | above: 4 keys 0/0/1 | abstains: above 0 |
| q09 | generate x3, `.C(GL)` gen localparam | none | DEFAULT (defect) | above: 4 keys 0/0/3 | abstains: above 0 |

Fix § ovDefaultTreeAbstain694v (`fixOn(694, "R11V694_OVDEFAULT_OFF")`,
state `ovDefaultTree694v()` in src/law/LawState.h, set around ParamEmit's
generic-tail `emitExpr` when `overridden && init0 == defaultInit`; read in
both module-half sites of § topPatValueParent694 in src/ExprEmit.cpp): the
law abstains inside the declaration default an overridden copy emits.
Minimal pair: `cases/Q/q11` (overridden: abstains) against `cases/Q/q13`
(the same source without `#(.C(PA))`: the law writes golden's parent).
Residue: q09, q11 and p04's four copies keep the base's tree (the actual's
tree is not written: the cause is the override road, not the parent).

p04 after the fix, both modes: above 0 (was 4), go 1192 -> 1138 (d) /
1206 -> 1152 (e), par 220 -> 112, dist 7450 -> 7446 / 7420 -> 7416.

## 2. Every moved parent is golden's (master's 43 cells, both modes)

Implementer's 38 cells (`scratch` grid A, its 29 shipped cases among
them), master's five, my Q (13) and H (17): 73 cells, 146 runs. On the
verified binary: no cell with `above` > 0; no cell with `go` or `oo` above
the base; `par` falls in every cell the law touches and is flat elsewhere
(no cell rises). Parent distance, base -> verified, (d) / (e):
implementer's grid 1082 -> 390 / 1050 -> 358 (falls in 33 of 38 cells,
flat in a02 a04 a18 a22 a29); master's five 1802 -> 628 / 1818 -> 644
(p01 402 -> 110, p02 470 -> 218, p03 602 -> 128, p04 220 -> 112, p05
108 -> 60); Q 464 -> 184 / 470 -> 190 (flat: q02); H 824 -> 254 / 804 ->
234 (flat: h07). Rises: none.

The order-free `dist` rises by 4 or 8 in three cells (a37, h11, q11, both
modes), all in the PACKAGE half: the patched database drops the
`|vpiParent:` and `\_operation` lines of the package listing's member
constants that golden also writes unparented (golden: 2 unparented copies
per member, base 0, patched 1). Golden holds more `|vpiParent:` lines than
ours overall (a37: 256 / 173 / 169), so dropping a parent line golden also
lacks at that object reads as a rise in an indentation-free multiset. By
key (kind, name, line, parent kind) each of the three moves toward golden
(a37 go 107 -> 91, par 40 -> 8).

## 3. Held-out grid `cases/H` (17 cells, both modes)

Axes, none from the implementer's template: the module's own typedef
(h01), an interface localparam (h02), value forms `'1 '0 5 'h7 -1 8'sd3
3'o7` (h03), a struct in a struct (h04), `default:` keys with and without
members (h05), [2][2] (h06), positional elements (h07: the law does not
fire, pn SAME), two importing modules (h08), a generate-for localparam x3
(h10), a packed array of structs (h11), an explicit `import q::TBL` in the
body (h13), an enum literal value (h14), a package importing another (h16),
index keys `0: / 1:` (h17), an importing child under a generate-for x3
(h18), a read in a function (h19), members in reverse order (h20). Every
cell: above 0, go and oo no higher than the base, par falls or stays flat.
h04 h13 h14 h19 h20 read STRICT_EQUAL in both modes on the base and on the
verified binary (h08, h18 in the elab mode): they stand as guards under
tests/probe/v11u694repro/cases/H.

What every cell still shares: one package or module per parameter, the
value read by a continuous assignment, no class scope (a class parameter's
pattern is not varied), no defparam override (the fix's flag covers it by
construction: `isOverriddenParam`).

## 4. Abstentions (master's item 3), by golden

- a07 (type key `int: 3`): a GAP. Golden's import copy hangs its key's
  int_typespec at the key's ref_typespec (key `int_typespec 3:32
  ^ref_typespec`: golden 1, ours 0; our three int_typespecs are
  unparented); the law reads string_typespec only.
- a10 (package q's listing of a parameter it imports from p): a GAP.
  Golden: `string_typespec 'a' 3:23 ^ref_typespec` 5, base 0, patched 1;
  golden hangs the tags at their refs in q's copies too.
- a28 (a cast value `4'(3)`): another cause. Golden folds the cast to a
  constant at the tagged_pattern; ours keeps the cast operation: the law
  reads constants, the object golden parents is not ours.
- a19 (value reads `W`): a GAP of a different rule. Golden: `constant 4:41
  ^param_assign` 2 (the package listings), ^tagged_pattern 2; ours after
  the law: ^param_assign 1, ^operation 1, ^tagged_pattern 2. Golden's
  constant there is W's value whose parent stays W's own param_assign (the
  substitution keeps the source's parent). The law could write it by
  looking up W's param_assign in the same listing; it does not because
  that is the substitution's rule, not the tagged tree's, and no pair
  measures it (W in another package, a module parameter, `W + 1`).

## 5. Switch-off identity (146 runs: 73 cells x 2 modes)

- `R11U694_OFF=1`: verified == pristine, 146/146.
- `R11U694_IMPCOPYTAGREF_OFF=1 R11U694_TOPPATVALPARENT_OFF=1`: == pristine,
  146/146.
- `R11V694_OVDEFAULT_OFF=1`: verified == the implementer's binary, 146/146.
- `R11U694_TOPPATVALPARENT_OFF=1`: verified == the implementer's binary
  with the same switch, 146/146.
- `R11U694_IMPCOPYTAGREF_OFF=1`: == the implementer's binary with the same
  switch in 140/146; the six others (p04, q09, q11, both modes) are the
  fix's cells and equal it with `R11V694_OVDEFAULT_OFF=1` added, 6/6.

## 6. Gate prediction (written before the run)

probe: `regressions=0`, 13 fresh rows (the implementer's eight under
tests/probe/r11u694repro and my five under tests/probe/v11u694repro), all
EQUAL; no other mover. surelog, uhdm2rtlil, svtests: `regressions=0`, no
CONVERSION, no CHANGE (the laws move parents only; neither comparator
reads parents).

## 7. Gate (verified binary, frozen; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`): exit 0

- probe: `regressions=0 conversions=0 changes=0 only-fresh=13 only-committed=0`
  (the 13 new cases, all EQUAL: as predicted).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- svtests: `regressions=0 conversions=0 changes=0`.
- Movers: none but the 13 fresh probe rows (prediction held).

## 8. Content scan against the base's control sweep

`content moved: 214` = 13 new probe rows, 4 RAW_STRICT_EQUAL (a probe
case and the three Tnoc rows: the raw walk is equal), ApbSlave (2, `col`),
195 NOT_EQUAL at stage 1 (11 surelog: the UVM rows SimpleUVM, MiniAmiq,
SeqDriver, ApbSlave, Scoreboard and Tnoc; 36 uhdm2rtlil: the ibex rows and
prim_lfsr_perm; 157 sv-tests UVM and constraint rows).

Reruns of the PRISTINE binary in this worktree, compared with the gate's
database (`uhdm-strictcmp --canon-fullname 2`, and the same with
`--parent 3`):

- all 47 suite rows: 45 STRICT_EQUAL, Tnoc x2 canon overflow (raw-equal in
  the scan): the scan's difference is the checkout path, no content moved.
- with `--parent 3`: 17 STRICT_EQUAL, 28 STRICT_NOTEQUAL `parent`: the 14
  ibex/prim rows x 2 modes import ibex_pkg's pattern arrays; the laws move
  parents there. Each read against golden by key (kind, name, line,
  parent kind): parent distance falls in all 28 (ibex_top 10960 -> 2836,
  ibex_top_tracing 13628 -> 4388, ibex_if_stage 2514 -> 556, ...); golden's
  objects missing fall in all 28; no key above golden's and the base's
  count except ibex_top_tracing (64 keys `constant 751..766:* ^-`: golden
  2, base 2, verified 3): named, not a break. By owner (dump contexts):
  golden leaves the PmpCfgRst member constants unparented in ibex_pkg's
  two listings and hangs them at the tagged_pattern in ibex_tracer_pkg's
  two listings; the base has ibex_pkg 1 unparented + 1 at the operation,
  ibex_tracer_pkg 1 unparented (def listing, the base's own defect) + 1 at
  the operation; the verified binary moves ibex_pkg's elaborated listing
  to golden's (unparented) and leaves ibex_tracer_pkg as the base has it.
  The third unparented copy is the base's, the law's move is golden's.
- a spread sample of 16 of the 157 sv-tests rows (every tenth):
  16 STRICT_EQUAL, also with `--parent 3`: path noise.

uhdm2rtlil rows whose database bytes moved while the verdict stays not
equal (where a downstream verdict could move): ibex_top, ibex_top_tracing,
ibex_cs_registers, ibex_if_stage, ibex_compressed_decoder, ibex_ex_block,
ibex_dummy_instr, ibex_icache, ibex_multdiv_slow, ibex_multdiv_fast,
ibex_branch_predict, ibex_wb_stage, ibex_decoder and prim_lfsr_perm by
their parents (both modes); the other ibex rows and every other row by path only.

## 9. The thirteen target rows (base -> verified, both modes the same
except where shown; keys = key distance, par = parent distance)

| row | keys | par | golden's objects missing |
|---|---|---|---|
| struct_array_param_pattern | 820 -> 398 | 442 -> 20 | 587 -> 376 |
| ibex_pmp | 1242 -> 556 | 798 -> 112 | 842 -> 499 |
| ibex_dummy_instr | 1307 -> 621 | 778 -> 92 | 877 -> 534 |
| prim_lfsr_perm | 1000 -> 314 | 812 -> 126 | 571 -> 228 |
| ff_reset_loop_named_pattern_cfg_index | 786 -> 722 | 126 -> 62 | 717 -> 685 |
| genvar_param_slice_by_struct_array_member | 746 -> 730 | 34 -> 18 | 703 -> 695 |
| struct_param_compare_genif | 1240 -> 1204 | 142 -> 106 | 1119 -> 1101 |
| StructPatternCompare (d / t) | 1400 -> 1356 / 1456 -> 1412 | 178 -> 134 / 176 -> 132 | 1255 -> 1233 / 1314 -> 1292 |
| FuncStructVal | 861 -> 861 | 268 -> 268 | 699 -> 699 |
| struct_param_indexed_member_read | 750 -> 750 | 316 -> 316 | 569 -> 569 |
| genscope_packed3d_indexed_partsel | 890 -> 890 | 4 -> 4 | 887 -> 887 |
| param_genscope_localparam_elem_override | 910 -> 910 | 64 -> 64 | 816 -> 816 |
| param_packed_3d_elem_override | 1029 -> 1029 | 64 -> 64 | 867 -> 867 |

No key above golden's and the base's count in any of the 26 runs; every
row stays CMP_NOTEQUAL (pristine against verified without parents:
STRICT_EQUAL in all 26). ibex_dummy_instr and prim_lfsr_perm read 48 / 0
keys fewer than the implementer's table: both sides here were run in
this worktree.

## 10. C3, for the next pass (not written)

First divergence on the verified binary: struct_array_param_pattern:
uhdm-cmp `LHS <null>` at design > package(pi_pkg) > param_assign >
constant (the value 5 of `DecLcStateWidth`, line 7): a slot golden's
visit-once walk has already passed, not a typespec-closure object;
ibex_pmp: `LHS <null>` at constant > ref_typespec (`logic matched =
1'b0`, ibex_pmp.sv:140, a local variable's initializer typed by its
logic_typespec): no C3 object. The strict comparator re-expands every
typespec subtree at every reference (identity canonicalisation), so C3's
clone-per-reference against our shared object reads equal there; only the
clone's PARENT (the ref) differs, which neither gate comparator reads. A
C3 law would take over § leftoverTsCopyPerElabUse272, § lotsCopyNestedGenWalk274
/ § elabMemberReadCopyChain274, § importCopyTsInstByRole469 /
§ importEnumCloneHomeInst469 and § tpAggCloneDeepCopy637 /
§ tpAggCloneCaUnparented637 cells, measured against their grids.

## 11. Residues (ranked by keys left)

1. The overridden copies that hold the declaration default (q09, q11, p04's
   four copies): the base's override road; the law abstains there.
2. a10 / ibex_tracer_pkg: a package's copy of another package's parameter
   (golden: tags at the ref, values at the tagged_pattern, in both
   listings); the laws abstain (`pkgImportedParamClone`).
3. a19: a member value that reads a parameter (golden: W's param_assign).
4. a07: a type key's int_typespec (golden: at the key's ref).
5. a28: a cast member value (golden folds it).

No independent re-verification of this verifier's fix ran beyond this
pass's own grid and gate.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 692, 693 and 695,
on top of pass 696 (landed under the same gate), built in the main
tree, against the binary without it. Five held-out cells
(`landing/`) and the six cases of the three clause pairs, default
and `-elabuhdm`: every run exits 0, no verdict moves, no object
neither golden nor the base has, no key of golden lost, no key above
golden's and the base's count. Golden's objects missing with the
parent in the key (base to patched), default / elaborated:

| cell | default | elaborated |
|---|---|---|
| p01 pattern shapes read through a wildcard import | 1029 to 883 | 1029 to 883 |
| p02 import forms and owners (explicit import, qualified read, package to package) | 986 to 860 | 986 to 860 |
| p03 value forms in arrays of structs (literals, parameters, casts, concatenations) | 1560 to 1323 | 1562 to 1325 |
| p04 overridden children, generate blocks | 1192 to 1138 | 1206 to 1152 |
| p05 patterns that are not parameter values | 173 to 149 | 177 to 153 |

In p04 the first build of the pass held six constants at a
tagged_pattern where golden has two; with § ovDefaultTreeAbstain694v
the count above golden is zero. The order-free distance of the dump
lines rises by 4 in the fix's own case q11 while its golden objects
missing fall (127 to 111): the verifier's README explains the
parent lines.

### The landing gate

Full gate on the landing binary (pass 696 and this pass together,
one gate): exit 0, regressions=0 on all five stages. This pass's
movers: 13 new probe cases, all EQUAL; no suite row, no sv-tests
row, no downstream verdict. The content scan (which does not read
parents) shows no database of this pass's: every difference to the
previous head is pass 696's.
