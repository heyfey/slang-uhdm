# Verifier of pass 828 (v11u828repro)

Base: the pushed head 4a96761823 plus pass 826 as delivered (local commit
49fb8f5206). Pins: slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5.
The implementer's patch, moved over passes 825 and 826 by the master
(`git apply -3`, one conflict in `src/law/LawState.h` resolved by keeping
both sections; build rc 0, the tree's build = rebased.bin), is the start.

Direction everywhere: golden = Surelog = LHS / `-` / `<`; ours = RHS.

## Verdict

| law | verdict | what changed |
|---|---|---|
| § arrPlaceholderInvalidRetry828 (law 1) | ACCEPT | nothing |
| § impCopyUnpStructKeepsTags828 (law 2) | ACCEPT-WITH-FIX | its clause "no member select of the parameter written anywhere in the sources" is replaced by the boundary golden shows (§ impCopySelScope828v) |
| § pkgPatMemberPatParamClone828 (law 3) | ACCEPT-WITH-FIX | its importer clause, a second writer of the typespec reference pass 826 writes, is switched off (§ patCloneTsOnce828v); its package clause is widened to a parameter of another package (§ patCloneOtherPkg828v) |

Verifier's switches: `R11V828_SELSCOPE_OFF`, `R11V828_QUALPKG_OFF` (the
qualified-select clause inside it), `R11V828_IMPONCE_OFF`,
`R11V828_OTHERPKG_OFF` (`R11V828_OFF=1` drops all four). Each one set gives
the delivered law back (QUALPKG: the first verified build's bytes).

Slips of the verifier, to be known: the edit of § patCloneOtherPkg828v in
src/ExprEmit.cpp was made by a python replace and not by the Edit tool
(the content is the one shown in the diff); the first gate was started on
the second build while that build's Earlgrey_f49474bc export still ran
(about four minutes together), and was stopped by its PIDs when the cells
s54, s55, s59 showed the second build wrong; the gate below is on the
third build alone.

## 1. The merge (item 1)

The pass's 9 gate cases on rebased.bin: STRICT_EQUAL in both views
(a01 165, a02 89, a06 207, a11 287, a12 319, r01 64, r02 67, r03 49, r04
117 objects default view). Pass 826's 10 gate cases: STRICT_EQUAL on
rebased.bin and on the verified binary, both views. Identity on 233 cell
directories (the pass's 33, pass 826's 26, the verifier's grids, the
master's y01 and y02), both views, 466 databases:

| binary and switch | against | same bytes |
|---|---|---|
| verified, `R11U828_OFF=1` | base (pristine.bin) | 466 / 466 |
| verified, `R11V828_OFF=1` | rebased.bin (the delivered pass) | 466 / 466 |
| verified, `R11V828_QUALPKG_OFF=1` | the second build | 466 / 466 |
| verified against the second build | | 460 / 466 (s54, s55, s59 move) |

Each switch alone moves only its own law's cells:
`R11U828_ARRPHRETRY_OFF` 74 cells (R only), `R11U828_UNPIMPTAGS_OFF` 64
(B, S, the A / E / G importers with a port list, y01, y02),
`R11U828_PATPARAMCLONE_OFF` 38 (A, E, G, y01, y02, s51),
`R11V828_SELSCOPE_OFF` 30 (S, y02), `R11V828_IMPONCE_OFF` 21 (the
importer cells), `R11V828_OTHERPKG_OFF` 4 (g15, g16, s51, y02). The four
slang-rejected cells of the first R grid were removed (no database on any
binary).

## 2. Generality, and one rule written twice (item 2)

### The three sites in the source

- pass 820 (src/ModuleEmit.cpp, src/TaskFuncEmit.cpp): a bare read of a
  package parameter inside a MODULE's pattern (an assignment, a function
  actual, a body literal).
- pass 826 `impCopyPatSubstOpTs826` (src/ExprEmit.cpp record, binding
  design-final in src/UhdmExporter.cpp): in the importer's DEFINITION
  listing, the operation substituted for a bare read of a struct package
  parameter inside an import copy gets a `ref_typespec` named after the
  importer onto the read parameter's typespec.
- pass 828 law 3: the package's own listings (the copy itself: an
  operation at the read's span, parented at the read parameter's
  param_assign, its tagged patterns, constants and key references copied),
  PLUS an importer clause (src/ExprEmit.cpp) that writes, at emission, a
  `ref_typespec` named after the importer on the importer's copy.

### Do pass 826's law and pass 828's write the same object? Yes.

Traces (`R11U826_TRACE`, `R11U828_TRACE`) on rebased.bin: on every cell
where the importer clause of law 3 fires, pass 826 has recorded the same
operation and then abstains at its design-final binding ("abstain: already
typed"). 18 cells: pass 826's A a02, a09, a12, a14, a16; pass 828's A a03,
a05, a07, a13; E e01; the verifier's G g24, g26 to g32; the master's y01.
On the base the same reference is written by pass 826 on every one of
them that the base reaches (a02, a05, a07, a09, a12, a13, a14, a16, e01;
a03 and the port-list importers are flattened on the base). With the
importer clause off (`§ patCloneTsOnce828v`) pass 826 writes it again: the
dumps are identical on 16 of the 18 cells (strict STRICT_EQUAL between the
two databases, `--parent 1`); on two the actual differs:

| cell | delivered (clause) | verified (826) | golden |
|---|---|---|---|
| r11u826 A a16 `logic [W-1:0] x` | the typedef's struct typespec (bound folded INT:4) | the package parameter's typespec (bound `W-1`) | a clone with the bound folded (pass 826's residue a16) |
| r11u828 A a13 (Earlgrey shape) | the typedef's struct typespec | the package parameter's | walk diverges earlier on both |

So two laws wrote one object with two rules for its actual. The verified
patch states it once, by pass 826 (in the base), whose verifier is
deciding that binding (its residue a16 measured the typedef-copy binding
as moving 30 equal Earlgrey_f49474bc instances). The delivered binding is
kept one switch away.

### The rule in golden's terms (grid G, both views)

Reading site: the package listings (allPackages and topPackages).
`golden copy` = an operation at the read's span in golden where the base
writes `ref_obj`.

| cell | value / reference form | golden copy | base | delivered | verified |
|---|---|---|---|---|---|
| g01 | member-keyed constants | yes | ref_obj | copy, EQUAL | EQUAL |
| g03 | `'{default: 0}` | yes | ref_obj | copy | copy |
| g04 | `'{d: 1+1, ...}` | yes | ref_obj | EQUAL | EQUAL |
| g05 | `'{d: W0, ...}` (a parameter) | yes | ref_obj | copy | copy |
| g06 | packed | yes | ref_obj | EQUAL | EQUAL |
| g07 | 100-bit member, unpacked | yes | ref_obj | EQUAL | EQUAL |
| g10 | two reads in one pattern | yes | ref_obj | EQUAL | EQUAL |
| g12 / g13 | sized / hex literals | yes | ref_obj | EQUAL | EQUAL |
| g14 | typedefs before both parameters | yes | ref_obj | EQUAL | EQUAL |
| g34 | the copy inside a third parameter | yes | ref_obj | copy (outer) | copy (outer) |
| g15 | another package's parameter, wildcard import | yes (names `q`) | ref_obj | ref_obj | EQUAL |
| g16 | another package's, import by name | yes | ref_obj | ref_obj | EQUAL |
| g02 | positional value `'{1, 1'b0}` | yes | ref_obj | ref_obj | ref_obj |
| g09 | positional OUTER pattern `'{H_DEF, 8}` | yes | ref_obj | ref_obj | ref_obj |
| g11 | an array of structs `'{H_DEF, H_DEF}` | yes | ref_obj | ref_obj | ref_obj |
| g08 | qualified `p::H_DEF` | no (members reduced) | ref_obj | ref_obj | ref_obj |
| g17 | qualified, another package | no | ref_obj | ref_obj | ref_obj |
| g25 | a function's default argument | no | ref_obj | ref_obj | ref_obj |

Golden shows ONE rule in the package listings: a BARE read of a struct
parameter, wherever it is declared, inside a parameter's assignment
pattern, is a copy of that parameter's value (any value form, any outer
pattern form); a qualified read is not. Sites where golden shows it: 16;
the base: 0; delivered: 11; verified: 13 (left: g02, g09, g11, and the
implementer's a09 positional, a10 nested).

Module-side sites (the rule of pass 820): g20 module localparam, g22
interface localparam: golden and the base both write an operation (pass
820's road); g21 a port default: golden writes `ref_obj
work@top.H_DEF`, the base an operation (pass 820's residue); g23 a
generate localparam: `ref_obj` on both; g24 an override actual: the copy
in the package listing moves, the actual itself is not copied by golden.
None of them is moved by this pass.

The smallest change that states the rule once: one clone function
(`clone of the read parameter's emitted Rhs, re-anchored at the read,
references named after the reading scope`) called from the package
listing (this pass), the importer copy (pass 826) and the module sites
(pass 820). Not written here: it crosses three landed passes and pass 826
is under verification.

## 3. Law 2's real boundary (item 3)

Grid S (one template: package p with `h_t H_DEF` and `H2_DEF`, an importer
`top` with `import p::*` in its header and a parameter port list; one line
varies). The field: does the importer's definition-listing copy of H_DEF
hold tagged patterns (T) or is it flat (F)? Read by `bin/tags.py`.

| cell | where `H_DEF.d` is written | golden | base | delivered | verified |
|---|---|---|---|---|---|
| s01 | nowhere | T | F | T | T |
| s02 | a localparam of the importer | F | F | F | F |
| s41 | a `parameter` in the body | F | F | F | F |
| s15 / s27 | a localparam reading `.h` | F | F | F | F |
| s34 | the port list `W = H_DEF.d + 1` | F | F | F | F |
| s36 | a localparam after a generate block | F | F | F | F |
| s37 | inside a localparam's pattern | F | F | F | F |
| s44 | a localparam's own range | F | F | F | F |
| s03 | a localparam of package p | F | F | F | F |
| s04 | a function body in package p | F | F | F | F |
| s32 | a typedef's range in package p | F | F | F | F |
| s50 | package q (imported by top, imports p) | F | F | F | F |
| s52 | a function of that q | F | F | F | F |
| s17 | a continuous assignment of the importer | T | F | F | T |
| s19 | a variable's range in the importer | T | F | F | T |
| s20 / s28 | always_comb / initial | T | F | F | T |
| s18 / s22 / s08 | generate if taken, generate for, if (0) | T | F | F | T |
| s12 | a function body of the importer | T | F | F | T |
| s21 / s31 | qualified `p::H_DEF.d` in the body / port list | T | F | F | T |
| s43 | a type parameter `logic [H_DEF.d:0]` | T | F | F | T |
| s25 | an override actual of a child | T | F | F | T |
| s05 / s06 | another module, after / before in the file | T | F | F | T |
| s13 | a child module the importer instantiates | T | F | F | T |
| s24 | another module's port list (its copy F) | T | F | F | T |
| s11 | an interface | T | F | F | T |
| s16 / s26 | package q not imported by top | T | F | F | T |
| s10 | a struct variable named H_DEF elsewhere | T | F | F | T |
| s38 / s48 | an interface importer nobody instantiates | T | F | F | T (EQUAL) |
| s45 / s46 | the same interface, instantiated | F | F | F | F |
| s09 | `H2_DEF.d` (another parameter) | H_DEF T, H2 F | F, F | T, F | T, F |
| s30 | `HP.d`, HP a port of the struct type defaulted to H_DEF | T | F | T | T |
| s54 | qualified `p::H_DEF.d` in package q, no import, after top | F | F | F | F |
| s55 | the same, q before top | F | F | F | F |
| s59 | qualified, in a function of package q | F | F | F | F |
| s56 | q imports p, selects bare, q before top (not on the road) | T | F | F | T |
| s57 / s58 | qualified in a localparam of another module, before / after top | T | F | F | T |
| s39 | a package variable's range | T | F | F | F (base residue) |
| s40 | a package function's default argument | T | F | F | F (base residue) |

Cells s54, s55 and s59 were written after the master's lead (Surelog's
evaluator writes the flattened value back into the param_assign the name
binds): the first verified build kept the tags there (6 objects golden
lacks per cell); `R11V828_QUALPKG_OFF` switches the added clause off.

### Evaluation order, against "anywhere" (the master's lead)

Golden follows the evaluation, not the text. `UHDM::ExprEval::getValue`
flattens the pattern of the param_assign the NAME BINDS in the evaluating
scope and writes it back. So the state is per copy: a package's own value,
a package's import copy of it (q's `H_DEF` after `import p::*`), an
importer's import copy. The copy the importer receives is flat when:
(a) the declaring package's own value was reduced before the importer's
copy was cloned, by a select that binds it: an unqualified select in p, or
a qualified `p::H_DEF.m` in ANY package (s03, s04, s32, s54, s55, s59);
(b) the copy it clones from was reduced (a package on its import road that
selects: s50, s52); or (c) its own copy was reduced by its own value
parameters' evaluation (s02, s34, s44), which runs only for an elaborated
importer (s48 against s45). A select that binds another copy (another
module's: s05, s06, s13; a package off the road: s16, s26, s56) or that
the compile does not reduce (an assignment, a range of a variable, a
function body of the importer, a generate block, a type parameter) leaves
the importer's copy tagged. A qualified select in a MODULE (s21, s57, s58)
binds p's own value, but the importer's copy has already been cloned
(packages are compiled before definitions), so it is tagged. The order the
exporter has to model is therefore only the order between the phases:
packages first, then each definition's parameters; inside one package, the
text order between a copy and a select (y02's BOTH_DEF before BOTH_MIX's
select). The file order of definitions does not matter on the grid (s05
against s06, s57 against s58, s55 against s54).

Law 2 as delivered ("a member select of the name anywhere in the
sources") is right only where "anywhere" and the evaluation coincide:
on 35 of the grid's 64 cells (S and d, read by `bin/tags.py`); on the
other 29 (every cell where a select exists and golden keeps the tags,
s05 to s58) it flattens: the base's bytes. The verified law is right on
61 of 64; the 3 left (s39, s40, s49) are the base's bytes too. The verified law follows the phases above; it does not
model the text order inside one package (no grid cell needs it for law 2:
the importer's copy is cloned after the whole package).

The real boundary is a STATE of Surelog, not a property of the text: the
copy is flat when a member select of the parameter is EVALUATED on the
road the copy takes before the importer gets it: in a package the copy
passes through (the declaring package, or a package in the importer's
import closure) by a parameter value, a typedef or a function body; or in
the importer's own value parameter declarations (port list or body,
outside generate blocks, unqualified), when the importer is elaborated (a
module, or an interface somebody instantiates). The same STATE shows as an
ORDER in package b_pkg of the master's y02: BOTH_DEF (line 27, before the
select `OPT_DEF.w` of BOTH_MIX) holds a TAGGED copy of OPT_DEF in golden,
BOTH_MIX (line 28) a flat one.

"With a parameter port list" is not a boundary of golden (golden keeps the
tags with and without one: d01 to d07); it is the base's: the base's import
flip fires only with a non-empty port list (d02 import in the body and
d07 a `localparam` list flip too; d01 `#()` does not), so the law undoes
the flip exactly where it happens. With no port list and a select (b06)
golden is flat and ours keeps the base's tags: the implementer's named
abstention stands.

Breaks of the delivered law: none on grid S (it was narrower than golden
on 22 cells), but the master's y02 showed one: the copy of `BOTH_MIX` in
`mid` kept its outer tags (golden too) around a TAGGED inner copy of
OPT_DEF where golden's inner copy is flat: 6 objects neither golden nor the
base holds (`tagged_pattern 11:35 / 11:42`, their constants and
`ref_typespec work@mid`). The verifier's law abstains there (a member that
reads a parameter whose copy is reduced: the base's flat copy; s53 is the
minimal cell).

## 4. Objects by place (item 4)

Key: the chain of ancestors in the dump tree (kind, name, line:col) of
every object `uhdm-dump` prints in full outside the `weaklyReferenced`
tail (`bin/placed.py`); "past golden" = an object the binary adds where
golden holds no object of that key at that place.

| cell | delivered past golden | verified past golden |
|---|---|---|
| a03, a05, a07, a13, e01 (implementer's idlist23 1 to 7) | 0 | 0 |
| y01 | 0 | 0 |
| y02 | 6 (mid's BOTH_MIX inner copy) | 0 |
| r05 | 2 (the base's folded range constants of a listed definition; golden an operation at the same place) | 2 |
| the three rp32 rows | 3 each (the same, in the newly listed `tcb_lite_lib_arbiter`: 69:29, 73:37, 74:37) | 3 each |
| pass 824 grid Anever_tdef_uarr | 1 (`ref_obj work@D.lt.W` where golden writes `lt.W`; the base writes the same name for the listed twin `tdef_uval`) | 1 |
| R grid r_apk_mp_foreach | 2 (`bit_var k` where golden writes `int_var k`; the base writes `bit_var` for the listed defaulted twin) | 2 |

Every other cell of every grid: 0. Pass 684's landing cell m01 is not in
this tree's paths (named by the implementer only).

### 4b. Earlgrey_f49474bc

Default mode, through the campaign's one-export runner, one export at a
time; census by definition and instance (defcensus5, as pass 826).

| binary | time | max RSS | golden-only keys | ours-only keys |
|---|---|---|---|---|
| base (pass 826 in) | 13:15 | 7.02 GB | 747703 | 184492 |
| rebased (delivered) | 13:09 | 6.97 GB | 747357 | 184606 |
| second build | 14:01 | 6.94 GB | 747357 | 184606 |

| census, against the base | rebased (delivered) | second build |
|---|---|---|
| definitions EQUAL / STRICT / CMP (base 385 / 106 / 236) | 385 / 125 / 217 | 385 / 106 / 236 |
| instances EQUAL / STRICT / CMP (base 26979 / 2282 / 3730) | 26949 / 2274 / 3768 | 26979 / 2282 / 3730 |
| an EQUAL item made unequal | 30 instances | 0 |
| a STRICT item made CMP | 2 definitions, 8 instances | 0 |
| groups that grow | 16 (definitions), 6 (instances) | 3 definitions, 0 instances |

The delivered pass's 30 instances (prim_fifo_sync's `storage` under the
tlul adapters, `extra-in-ours H[gen_scope_array/gen_scope/logic_var]~ref_typespec`)
and its 2 strict definitions (spi_host, spi_host_window) are the census
that pass 826 measured and withdrew for the same binding (its README,
"Tried and withdrawn": a second holder of the module's own import copy):
law 3's importer clause binds the typedef's typespec on the importer's
copy. With § patCloneTsOnce828v the census reads the base's statuses on
every item; the delivered pass's 21 definitions CMP to STRICT go with it
(they are that binding's gains, which pass 826's verifier is deciding).
The second build's three new groups hold one definition each (tlul_pkg,
rram_ctrl_pkg in both listings): the first divergence moved later past a
copy now written as golden (`param_assign/operation` at 92:15 and 313:14
on the base), onto older causes (a ref_obj folded to a constant at
tlul_pkg.sv:190:42, a constant's size at rram_ctrl_pkg.sv:371:5). The
third build (the verified binary) differs from the second only by
`R11V828_QUALPKG_OFF`; its export is byte-identical to the second's, so
its census is the second's.

## 5. The three rows (item 5)

Reached keys (the implementer's `dkeys.py` / `cmpk.py`, reproduced):

| row | land825 (no 826) | base (826) | rebased | verified |
|---|---|---|---|---|
| degu only golden / only ours | 1455 / 828 | 1451 / 828 | 628 / 602 | 628 / 602 |
| mouse | 1240 / 623 | 1236 / 623 | 509 / 435 | 509 / 435 |
| vfriendly | 1291 / 607 | 1265 / 607 | 978 / 606 | 978 / 606 |

Placed keys (base to verified): degu 1732 to 863 / 1109 to 837, mouse 1505
to 736 / 892 to 662, vfriendly 1487 to 1200 / 829 to 828. Every row exits
0 in 0.2 to 1.1 s and under 240 MB; CMP_NOTEQUAL on every binary. The
verified binary's databases equal rebased's (strict). Groups by (scope,
kind, parent kind): none grows except `constant ^range` in the newly
listed arbiter (3 per row, above).

## 6. Law 1 (item 6)

Pass 824's grid (762 generated cells of `tools/probe/v11u824repro/gen_grid.py`
plus the 68 case directories of passes 824 and v824), 8 runs each (both
views, plain, `--single-unit`, `--top`, both), base and rebased: 6640 runs,
exit status equal on every one (5596 rc 0, 616 rc 3 and 428 rc 4 on both:
slang's rejections); no death. 31 cells move, all a never-instantiated
definition with an interface port and an undefaulted unpacked-array
parameter (the 28 `*_uarr` cells, b05, b12) or a law-3 cell (r01
`pkg_param_in_pattern`); every one toward golden (13 Aif0 cells, b05, b12
become STRICT_EQUAL; the Anever cells halve their golden-only keys).

Law 1's own axes (grid R, 76 legal cells: `int P [2]`, `[1:0]`, `[N]`
after `N`, two dimensions, `bit [3:0]` elements, an array of structs, a type
parameter beside it, a non-array control; ports modport, interface,
interface array, generic interface; body nothing, index, foreach,
`$size`, generate loop): every array cell moves toward golden, the five
non-array controls do not move; residue: the uninstantiated `arb` is a
TOP in golden (an older cause of pass 824), and `r_apk_mp_foreach` above.

## 7. The master's y01 and y02 (item 7)

| cell | view | base | rebased | verified |
|---|---|---|---|---|
| y01 | default | CMP_FAIL, placed 517 / 82 | (same as verified, strict equal) | CMP_FAIL, 355 / 24, 0 past golden |
| y02 | default | CMP_FAIL, 212 / 73 | CMP_FAIL, 112 / 40, 6 past golden | CMP_FAIL, 107 / 47, 0 past golden |
| y01 | elab | 523 / 82 | | 361 / 24, 0 |
| y02 | elab | 215 / 73 | 6 past golden | 110 / 47, 0 |

y02's finding is the one in section 3. Both exit 0 everywhere.

## Residues

1. Law 3 package listing: a positional value, a positional outer pattern,
   an array of structs, a nested value (g02, g09, g11, a09, a10): golden
   copies, the law abstains.
2. Law 2: a select in a package variable's range or a function default
   (s39, s40): ours flat on another road; two copies of one parameter
   (s49); an inner reduced copy (s53, y02's BOTH_MIX): abstention.
3. Law 1: the newly listed definition carries the base's folds (r05:
   range constants, Anever_tdef_uarr: a ref_obj's full name,
   r_apk_mp_foreach: a foreach variable's kind).
4. Pass 826's a16: the importer copy's typespec reference binds the
   package parameter's typespec (golden's has the bound folded).

## Surelog

`localparam int unsigned X = (H_DEF).d;` (a member select of a
parenthesized primary, legal by IEEE 1800-2017 A.8.4 / 11.5.1? not
settled: `primary ::= ( mintypmax_expression )` followed by a select is
not a `primary` production with a member select): Surelog reports
`Syntax error: unexpected '.'`. Not a confirmed bug; the cell was removed.

## Gate

Prediction, written before the run (stages probe, surelog, uhdm2rtlil,
svtests; verified.bin): exit 0, `regressions=0` in every stage, no
conversion of a baseline row. Probe: only-fresh cases, all EQUAL: pass
826's 10 (the base's movers), pass 828's 9, the verifier's 4 (G g15,
g16; S s38, s48). Surelog: Earlgrey_f49474bc stays CMP_NOTEQUAL in both
modes (its content moves: passes 826 and 828). uhdm2rtlil: the three rp32
rows stay CMP_NOTEQUAL in testflags (content moves). sv-tests: no mover.

Result (verified binary, stages probe, surelog, uhdm2rtlil, svtests, one
lock hold): exit 0.

| stage | regressions= line |
|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=23 only-committed=0 |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 (EQUAL 1952 of 2346) |

The 23 only-fresh cases are the predicted ones, all EQUAL. Content scan
against the control sweep of the head without passes 826 and 828: 72603
STRICT_EQUAL and 2 RAW_STRICT_EQUAL pairs (byte changes only); 28 rows
moved: the 23 new probe cases (ONLY_SWEEP), the three rp32 rows in
testflags and Earlgrey_f49474bc in both modes (NOT_EQUAL stage1; passes
826 and 828 both write in all five, read above). Every mover is the
prediction's.

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 826 landed as verified
(the verifier's base held pass 826 as delivered; the merged sources hold
exactly the verifier's change; every other file equal to the verifier's
tree); the tree's build is the landing binary. Base binary: that head's
build.

- The pass's own 205 single-file cells (13 gate cases and 192 evidence
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases: 10 were not equal on the base and read
  STRICT_EQUAL, 3 were equal and stay so. Evidence cells: 8 more reach
  STRICT_EQUAL and 23 become judge-equal with a strict difference, 127
  move and stay not equal, 34 keep the base's bytes. No run of the
  landing binary dies.
- By reached keys, in both views: 168 of the 205 cells are nearer to
  golden than on the base, 37 at the same distance, none further.
- By place (`bin/placed.py`, the key with its chain of ancestors), on all
  205 cells in both views: objects added where golden holds none stand on
  two cells only, the two residues of the verifier's table (`r05`: two
  folded range constants; `r_apk_mp_foreach`: two `bit_var` where golden
  has `int_var`). No object golden holds is removed. The keys the coarse
  listing counts above golden and the base are the newly listed
  definition under a design golden names after it (pass 824's residue: a
  never-instantiated module with an undefaulted parameter is a top in
  golden) and copies that stand at golden's places.
- 192 held-out cells of earlier landings and of this one: 188 keep the
  base's bytes in both views. Four move, all toward golden by reached
  keys: the two cells written for pass 826 (golden's objects ours lacks:
  1426 to 1350 and 1626 to 1610) and the two written for this pass,
  `landing/z01` (unpacked struct parameters built from bare references,
  an interface and a module that select members in range bounds, a
  never-instantiated arbiter: 2060 to 1902) and `landing/z02` (two
  packages with packed and unpacked struct parameters, a mixed pattern
  that also selects: 879 to 747).
- ONE FINDING, landed as a named residue: on pass 826's second held-out
  cell (`tools/probe/v11u826repro/landing/z02`, package `b_pkg`,
  `h: HDR_DEFAULT` at 23:8, a packed struct parameter of ANOTHER package
  reached by a wildcard import) § patCloneOtherPkg828v writes the copy
  tagged, two tagged patterns with their constants and references, where
  golden's copy is flat: six objects by place that golden does not hold,
  in both views. The base wrote a `ref_obj` there, golden an operation
  with two constants; the cell is nearer to golden than before (by place:
  golden-only 172 to 162, ours-only 44 to 48). No cell of the verifier's
  grids shows it. The boundary (the packed type, the other package, the
  typedef members or the flat-or-tagged state) is not measured: it is
  handed to the pass that states this copy as one rule.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary:

    probe       regressions=0 conversions=0 changes=0 only-fresh=13 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Its exit status was 1 by its first line alone: the law index was stale
when the sweep began (the landing cells were added after the index was
written; a slip of the master's order of steps, not of the pass). The
index is no input of a stage. With the index regenerated, the probe stage
(the stage that runs the index check) was run again on the same binary:
exit 0, the same counts, its csv byte-equal to the full run's.

The 13 fresh cases are the pass's own (9 of the implementer, 4 of the
verifier) and read EQUAL. No baseline but the probe one changes.

The content scan against the sweep of the head before the pass: the 13
fresh cases, the three rp32 rows of uhdm2rtlil in the testflags mode and
Earlgrey_f49474bc in both modes. The five rows are open rows and read
CMP_NOTEQUAL as before (the verifier's tables give their keys and the
census). No other row of a suite and no other probe case moved.
