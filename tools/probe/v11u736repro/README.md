# v11u736repro: verifier of pass 736

Adversarial verification of the five laws of pass 736 (`tools/probe/r11u736repro`),
rebased by the master onto b3b6a981f. Model opus, effort medium. An independent
verifier ran (this pass).

## Verdicts

| law | verdict |
|---|---|
| § pkgElabPatCatFold736 | KEEP |
| § pkgElabCatImportCopy736 | KEEP |
| § pkgElabArrMemberParamClone736 | FIXED (§ pkgPatQualReadBare736v) |
| § pkgDefPatReadTsCopy736 | FIXED (§ pkgDefPatReadOwnPkgBound736v, § pkgPatQualReadBare736v) |
| § pkgElabArrElemOwnTypedef736 | KEEP |

## Fixes (switches in the verifier's namespace, `fixOn(736, ...)`)

- § pkgDefPatReadOwnPkgBound736v (`R11V736_DEFREADOWNPKGBOUND_OFF`): the
  definition-listing typespec copy abstains when the read parameter's declared
  type names anything other than its own package's parameters. Break: K/k04
  (`bit [o2::OW:0]`): our copy cloned our folded bound where golden's copy holds
  `ref_obj o2::OW` (fullname `cfg::o2::OW`, no actual); K/k16 (imported `OW`):
  our copy cloned a ref_obj where golden folds. Both cells were idnew 4 (the
  copy carried a wrong object twice); now idnew 0. Narrower than golden on
  K/k18 (`o2::OW+W-4`, where our copy was golden's): a named gap.
- § pkgPatQualReadBare736v (`R11V736_QUALREAD_OFF`): both the clone law and the
  copy law abstain on a package-qualified read (`cfg::SL`, same package).
  Golden writes a parentless constant without a typespec in both listings
  (M/m03), where the unqualified read (M/m01) is cloned and copied. Before the
  fix M/m03 was idnew 6 in both modes; now 0. The implementer's c01/c04 pair
  varied two properties (another package AND qualification); qualification is
  the boundary.

Switch identity (349 cells, both modes, 698 runs): `R11U736_OFF=1
R11V736_OFF=1` and `R11U736_OFF=1` give the head's bytes on every run;
`R11V736_OFF=1` gives the implementer's (rebased) bytes on every run. The
fixes move 8 runs only (K/k04, k16, k18, M/m03, both modes); each fix's own
switch alone gives the rebased bytes on its own cells. Neighbour cells (2370
per mode, passes 114/684/707/723/727/728/729/730/731/732/733/734/735): the
fixes move none against the rebased binary (r37_hugeloop is slang-rejected in
both and not a move).

## Merge (item 1)

All 153 implementer cells read the implementer's verdicts and key distances in
both modes, on the rebased and on the verified binary; 80 STRICT_EQUAL;
idnew 0 everywhere. Each law's switch alone moves only cells where that law
traces (cat 56, imp 14, arr 22, def 108, td 76; cat traces byte-neutral on
L/s5, s6, s7, s19). Neighbours: 111 cells per mode move against the head, all
traced by this pass's laws, none changes verdict, idnew 0.

## Numbers (item 2), key distance golden-missing/our-surplus, head -> verified

| row | default | elaborated |
|---|---|---|
| struct_param_compare_genif | 1101/103 -> 1049/81 | 1152/100 -> 1097/77 |
| StructPatternCompare | 1196/119 -> 1158/97 | 1255/116 -> 1214/93 |
| struct_array_param_pattern | 376/22 -> 344/18 | 377/16 -> 345/12 |
| genvar_param_slice_by_struct_array_member | unchanged | unchanged |
| w01 | 1183/253 -> 914/138 | 1188/247 -> 916/131 |
| w02 | 1076/209 -> 1010/129 | 1116/196 -> 1047/115 |
| w03 | 513/73 -> 455/67 | 515/77 -> 457/71 |
| w04 | unchanged | 1049/57 -> 1046/56 |

The fixes leave all of these at the implementer's numbers.

## Item 3

(a) w02 Sel at 10:70 moves by § pkgElabArrMemberParamClone736 (the E-listing
member goes to Sel's param_assign; golden has one clone per listing). Golden's
operation-parented constant belongs to `parameter pa_t L = Arr[1]` of a module
(u6): pair Q/q1 (`L = '0`) against Q/q2 (`L = Arr[1]`), golden adds it under
the operation of u6's param_assign at 6:44 only in q2; neither base nor
verified writes it. Another cause, not this law.
(b) Confirmed: the falling typespec refs under constants are surplus. Nothing
golden has is lost; every moved place goes from above golden to golden (2->1)
or up toward it (2->3 where golden has 4).

## Item 4: element typedef law on object ids

homecmp on the 53 moved probe rows, both modes: 292 elements; the head binds
another home than golden in 142, verified in 0. X/x1 (two importing modules,
no read): golden's E element binds the struct shared with the last importer;
verified matches, STRICT_EQUAL. X/x2 (two readers), x3 (qualified read, no
import), x12 (generate) match golden's homes; x4, x5, x6 STRICT_EQUAL.
Abstentions and residues: T/t12 alias, X/x7 anonymous struct (another cause:
ours writes logic_typespec), X/x8, x9 (struct of another package: golden binds
that package's E struct from both listings), X/x10 (named array typedef: golden
shares one tbl_t, another cause), X/x11 packed array. strictcmp `--parent 1` on
the 106 probe-row runs: parent counts identical head against verified.

## Item 5: copies per read

Copy law, w03 D listing: golden 1 per read, verified 1. No key exceeds golden
or the head on w01, w02, w03, genif, SPC, sapp in either mode. Golden's other
copies (E listing, per importing module's definition copy, per elaborated
instance, a module's own localparam pattern) are not written by this law: named
abstentions. Gap: a vector-array element (C/v2). Clone law: golden 1 per member
read in the E listing, verified 1. Gaps: enum member read (KSel), untyped sized
literal (M/m04).

## Item 6: import copy

I/i01-i13 (header with and without ports, empty `#()`, type parameter only,
localparam in the list, body import, both imports, qualified without import,
generate, re-export, zero instances, two instances with different W,
literal-only body): every cell removes exactly one parent difference and adds
none; idnew 0. i07 and i10 stay CMP_FAIL for other causes.

## Item 7: H cells

H/h1 STRICT_EQUAL both modes. h2 (genvar loop), h3 (`if (1)` block) and h4
(qualified `p::PW` in a loop) fail on the head and on verified with the same
bytes: in a generate block a localparam `logic [PW-1:0] C` read as a select is
substituted by golden (`C[1:0]` -> constant `01`, `C[0]` -> `1'b0`) and the
range bound stays `ref_obj PW` under the operation; ours keeps the part/bit
select and folds the bound. Minimal pair h1 (module scope) against h3 (one
`if (1)` block). Not this pass.

## Item 8: genif default-mode heads

- tagged_pattern at 12:13: in the definition copy of `cfg` (module_inst'' at
  17:1), golden wraps the member constant of `SeedInfoPageSel` in a
  tagged_pattern under operation 12:5; ours parents the constant at the
  operation. Not reduced below the row.
- unsupported_typespec page_addr_t at 21:16: golden writes a parentless
  `unsupported_typespec page_addr_t` for the generate-block localparam
  `CurAddr`; ours writes none. Not reduced below the row.
- ref_obj IsolatedPageSel at 26:29: golden keeps `ref_obj work@cfg.gen_priv...`
  under the definition's gen_if_else operation; ours substitutes a constant.
  Minimal: tools/probe/v11u736repro/cases/N/n5 (`if (C == ISO)` in a loop):
  golden ref_obj `work@cfg.g.ISO` at 10:14, ours a constant there.

## Prediction (written before the gate)

No verdict moves in any stage: the moved probe rows and suite rows get closer
to golden and stay not equal; the new cases under tests/probe/v11u736repro and
tests/probe/r11u736repro read STRICT_EQUAL; regressions=0 in every stage.

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests): exit 0

- probe: regressions=0 conversions=0 changes=0 only-fresh=50 (the 50 new cases
  of both pass directories, all EQUAL)
- surelog: regressions=0 conversions=0 changes=0 (the one TIMEOUT is a Surelog
  timeout that the baseline also records, not Earlgrey_0_1)
- uhdm2rtlil: regressions=0 conversions=0 changes=0
- svtests: regressions=0 conversions=0 changes=0

As predicted: no verdict moves. uhdm2rtlil databases: 48 runs (24 rows × 2
modes) differ from the control's. On 44 of them uhdm-strictcmp `--parent 1`
reports the same first divergence as on the control. On the other four
(struct_array_param_pattern and struct_param_compare_genif, both modes) the
first divergence moves later: 7:35 -> 32:63 and 2:25 -> 20:23.

## Cases

Equal cases with LAW files: tests/probe/v11u736repro/cases/{X,K,I}. Residues
and attack grids: tools/probe/v11u736repro/cases/{F,I,K,M,N,Q,X}.

## Landing check (master, land-change 1a)

The verified patch on the head two landings later (passes 737 and
738 beneath it; one textual conflict, in src/law/LawState.h, both
sections kept). Four held-out cells of the master (`landing/w01` to
`w04`: package array patterns, seven importing modules, typed
parameter reads in patterns, array element struct forms), the 12
cases of the first pair of every law, and the sources of
struct_param_compare_genif, StructPatternCompare,
struct_array_param_pattern and
genvar_param_slice_by_struct_array_member, in the default mode and
with `-elabuhdm`, control binary of the head against the landing
binary:

- Every run exits 0; every cell is legal for both tools in both
  modes. No key above golden's and the control's count; no new
  object.
- No row converts. Golden's objects ours lacks, control to landing,
  default mode then `-elabuhdm`: struct_param_compare_genif 1101 to
  1049 and 1152 to 1097; StructPatternCompare 1196 to 1158 and 1255
  to 1214; struct_array_param_pattern 376 to 344 and 377 to 345;
  genvar_param_slice_by_struct_array_member keeps the control's
  bytes. The held-out cells: w01 1183 to 914, w02 1076 to 1010, w03
  513 to 455, w04 unchanged in the default mode and 1049 to 1046
  with `-elabuhdm`. The numbers are the verifier's.
- Two counts below the control's, both named in item 3 above: the
  typespec references under constants in w01 and in
  struct_param_compare_genif (every reference that left stood above
  golden's count at its place), and in w02 one constant that moves
  from an operation to a param_assign where golden holds both.
- Pair cells: 5 of 12 convert in the default mode and 3 are equal
  before and after; with `-elabuhdm` 4 and 4.
- The pass's own 238 cases (both directories, tests and tools) on
  the landing binary against the verifier's binary: 237 give the
  same bytes in both modes. The residue F/f1 of the implementer (a
  1024-bit cast of a concatenation) takes golden's value under the
  wide-cast law of pass 737, which landed in between.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. No verdict moves, as predicted; the
50 new probe cases read EQUAL. Content scan against the control
sweep of the head: the 95 pairs of item 4 (53 probe cases,
LocalParamShadowsImport in both modes, 20 uhdm2rtlil rows in both
modes: the element reference bound to the listing's own struct;
every one keeps its verdict in the gate, the equal ones stay
equal) and the three open rows StructPatternCompare,
struct_array_param_pattern and struct_param_compare_genif in both
modes, toward golden by the numbers above; nothing else.
