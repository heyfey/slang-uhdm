# Pass 830, verifier (v11u830repro)

Verdict on § ifacePathSelIdxObj830: **ACCEPT-WITH-FIX**. Five laws of
the verifier, all under `R11V830_OFF` (and each under its own switch):

| law | switch | what |
|---|---|---|
| § ifacePathIdxBitsPath830v | `R11V830_BITSPATH_OFF` | abstention: a member index holding `$bits` of a dotted path (a cell FURTHER from golden than the base on the delivered law) |
| § ifacePathTrailPathIdx830v | `R11V830_TRAILPATH_OFF` | site 2: with a member rebuilt by the law, a path trailing index drops the select (`p.q[1].s`, the law wrote `p.q[1].s[]`), and the select's stored name follows the rebuilt name |
| § ifacePathSynRenderKeep830v | `R11V830_SYNRENDER_OFF` | site 3: the literal re-spelling kept the split's rendering of a trailing path index (the law wrote `p.q[1].s[p.D]`, golden `p.q[1].s`) |
| § ifacePathSynOpIdxName830v | `R11V830_SYNOPIDX_OFF` | site 3: the split's trailing bit select whose index is an operation holding a path is named by prettyPrint (`[ - 1]`); the delivered split named it by text (a cell FURTHER from golden than the base) |
| § ifacePathSynRangeOpAbst830v | `R11V830_SYNRANGE_OFF` | site 3: abstention: the split leaves a trailing range select whose bound is an operation holding a path (a cell FURTHER from golden than the base) |
| § ifacePathSynNestAbst830v | `R11V830_SYNNEST_OFF` | site 3: abstention: the law's own a26 clause (an index holding a select) was not applied at the syntax builder; two neighbour cells (r11u306 VH h15_genfor, v11u255 C vc05) were FURTHER from golden than the base |

Verified binary md5 664ed7f8999fcb1e8faa409095ee27ba.  Switch-off
identity on 224 cells, four modes: `R11U830_OFF=1` gives the base's bytes
on every cell that writes a database; `R11V830_OFF=1` gives the delivered
(rebased) law's bytes on every cell.

Base: the pushed head 544ae154b2 (passes 826 and 828 as verified); the
master moved the implementer's patch onto it (`git apply -3`, clean; the
tree's build = rebased.bin, md5 0e261fbd...).  No merge repair was needed.

## 1. The merge (item 1)

The pass's 25 gate cases, rebased.bin against pristine.bin (the base), in
four modes (default, `--single-unit`, `--elabuhdm`, `--elabuhdm
--single-unit`): 25/25 CMP_FAIL on the base, STRICT_EQUAL on the pass, in
every mode.  Grid A (51 cells): 25 wrong to STRICT_EQUAL, 19 equal on
both, 0 equal to wrong, 7 left (a15 a26 a38 a39 a51 CMP_FAIL, a24 a25
STRICT_NOTEQUAL endcol): the implementer's numbers, in every mode.  With
`R11U830_OFF=1` the pass's bytes are the base's on all 57 cells that write
a database (u01 is rejected by slang without `--top`, exit 3 with all three
binaries).  The gate cases of passes 826 and 828 are in the probe stage
of the gate below.

## 2. Generality (item 2)

Golden never writes a padded name: on every cell of the verifier's grids
(S sites, I index forms, T, T2, T3, both views) golden's names hold no
space inside a bracket, no comment, no `[ ` (apart from prettyPrint's own
`[ - 1]` for an operation holding a path).  ONE rule: a select through a
path is named from its index object.  The law reaches (verified binary):

| site (cell) | golden | base | pass | writer |
|---|---|---|---|---|
| iface port, cont assign RHS (s01) | `p.q[0].n`, bit_select | ref_obj `q[0   ]` | golden's | buildDottedHierPath (site 1) |
| proc RHS, event control, case item, func arg, sys-call arg, binary op, concat, if cond, ternary, port actual (s03 s05-s13) | same | padded | golden's | site 1 |
| gen-for / gen-if, elaborated and definition view (s14 s15) | same | padded | golden's | site 1 / site 3 (TypeEmit emitSyntaxExpr) |
| trailing bit / part / indexed select after a spaced member (s20-s22, t01-t14) | same | padded | golden's (t01-t04 t06 t09 t10 t12 by the verifier's fixes) | site 2 / site 4 |
| an interface INSTANCE `i.q[0   ].n` (r06), a module INSTANCE `u.q[0   ].n` (r01), a generic interface port (r09), a nested struct member (i47), a modport port (t14) | same | padded | golden's | site 1 / 2 |
| a struct variable `s.a[ 1 ].b` (r04) | same | already golden's | unchanged | emitMixedHierPath |
| **an assignment target** `assign p.q[0   ].n = a`, procedural and modport (s02 s04 s24; a39) | `p.q[0].n`, bit_select `work@sub.p.q[0].n.q` spanning to its bracket | padded ref_obj | **the base's** (law abstains) | buildDottedHierPath SEL route (pass 157) |
| **an instance-array base** `u[ 1 ].q` (r02) | `u[1].q` | padded | **the base's** | buildDottedHierPath, base component |
| **a generate-scope base** `g[ 0 ].q` (r03) | `g[0].q` | padded | **the base's** | same |
| **an interface-array port base** `p[ 1 ].q[0].n`, `p[1].q[0   ].n` (r07 r08; the master's y03 `sub[ 0 ].adr`, `sub[i   ].vld`) | `sub[0].adr` | padded | **the base's** | same (the path's base written with a select) |
| **a generate condition** `if (p.A[1   ] == 2)` (s18) | `p.A[1]` | padded | **the base's** | parameter / generate condition |
| **a genvar with a space** in a definition-view gen-for `p.q[g ].n` (i30) | `p.q[g]` | padded | **the base's** (site 3 re-spells digits only) | TypeEmit site 3 |
| a trailing op holding a path after an UNspaced member `p.q[1].s[p.D - 1]` (t04b) | `p.q[1].s[ - 1]` | text | the base's | site 2, law off (pass 518 renders part selects only) |

Coverage on the verifier's held-out grids (default view; cells where the
base writes a padded name or a text index): 42 reached, 10 left (s02 s04
s24 r02 r03 r07 r08 s18 i30, y03).  None of the ten is in the three rp32
rows (no padded name is left in their databases).  The left sites are
gaps of the law, not boundaries of golden: golden's rule is the same
there.  I did not widen to them: the target sites need golden's LHS
select shape (the base is wrong on `assign p.q[0].n = a` with a digit
index too: cases L l01, l02 CMP_FAIL on the base), and the path-base
selects are another arm of the builder; both are a pass of their own.

The seven abstentions:

| clause | honest? | golden's form |
|---|---|---|
| a15 macro in the index | yes (base bytes) | the operation from the expansion |
| a24 a25 two indices on one member | not an abstention: the law fires, the endcol left is the base's | golden's selects |
| a26 an index that is a select path | yes (base bytes) | nested select path |
| a38 path index on a middle member, site 3 | yes at site 3 (base bytes there), the elaborated copy moves to golden | `p.q[].n`, bit_select spanning the member |
| a39 an assignment target | base bytes, but a GAP, not a boundary of golden: golden names a target from its objects like a source (s02 s04 s24) | `p.q[0].n`, bit_select `work@sub.p.q[0].n.q` to the bracket |
| a51 a struct-rooted port path outside a generate block at sites 2 and 4 | base bytes, a GAP: golden's names are unpadded there too | `c.q[0].n` |

The two clauses that read like a test's shape:

- "a path index on a TRAILING select drops the select": golden on
  site 2 (a41, t02, t03, t07, t14: interface port, procedural block,
  modport port, operation member index, comment member index) and site 3
  (a40, t06, t09: generate-if and generate-for) drops it in every cell;
  a literal trailing index keeps it (t05, t11): the boundary is the
  index form, a real one.  The delivered law got it wrong when the member
  before was rebuilt (`p.q[1].s[]`, the select's stored name on the source
  text: t01-t03 t07 t14; site 3: t06 t09 t10): fixed (§
  ifacePathTrailPathIdx830v, § ifacePathSynRenderKeep830v).
- "a path inside a CALL ARGUMENT of a range bound stores no name on its
  leaf; a direct operand keeps its bare name": golden a44 against
  v11u518repro vo/iface_param_bound; the call in an index (k01 `$clog2(p.D
  + 1)`, k03 `$size(p.q)`, m01 `$high`, m02 `$dimensions`, m04 `$left`,
  k02 a user function `f(p.D)`) is golden's after the law in both views.
  `$bits(p.v)` is the exception: golden keeps the call (`$bits() - 7`)
  where the exporter folds it to 8 (also at the base's trailing select,
  j02): § ifacePathIdxBitsPath830v makes the law abstain there.

## 3. The axes of the index (item 3)

Grid I (`p.q[<index>].n`): a padded literal, a comment, `8'h0_1`, `2'd1`,
`2'sd1`, a parameter, a localparam, an interface localparam path, `K - 1`,
`P+1`, a ternary, `$clog2(4)`, `(1)`, a leading pad, a tab, `'d2`, `'b1`,
`'h3`, `-1 + 2`, `int'(1)`, `$bits(p.v) - 7`, a user function; a genvar,
a genvar operation, a loop variable, a padded part select, an indexed
select, two dimensions, a spaced indexed select on a member, a variable
index padded and in an operation, three generate iterations with a padded
and an unsized index, an instance inside a generate loop, a string-keyed
associative index, an enum index, a packed after an unpacked dimension, a
net member, a nested struct.  Grids K and M: calls in the index.  Grids T,
T2, T3: trailing selects after a rebuilt member at sites 2, 3 and 4.

Right on the base and wrong after: **0** (every mode, 204 cells).  Cells
further from golden than the base by reached keys after the fixes: 0.

## 4. The neighbours (item 4)

pristine.bin against the verified binary (v5, before the last fix; the
last fix only adds an abstention at site 3), four modes, byte for byte, on
the 3443 probe cases of passes 17 69 94 154 157 161 178 183 209 244 255
306 308 428 518 526 634 647 667 687 696 752 826 828 (2309 in
tests/probe, 1134 in tools/probe, r and v): 13648 runs identical, 40 no
database with both (exit 3 = 3, 4 = 4: slang rejections), 84 runs (21
cases) differ; exit status equal on every run.

- tests/probe: only v11u518repro vo/iface_param_ips differs (STRICT_EQUAL
  with both binaries, every mode): the implementer's finding.
- tools/probe, 20 cells, read against golden (four modes, by place): 15
  move to STRICT_EQUAL or STRICT_NOTEQUAL from CMP_FAIL (a05_ifc,
  a15_gen_scopes, vc12, d7, e4, c2, fa07, v12, landing c02, m04, ve04,
  ve05, ve06, i08, i11), three closer (landing i04 164/41 to 144/36,
  l01_select_spaces 13/9 to 1/0, s03_arr2d 8/2 to 0/0), and two FURTHER on
  the delivered law: r11u306 VH h15_genfor (4 to 10 ours-only, the
  split naming `s.f[n + m2[g][t.k]]` by text where golden renders
  `m2[g][]`) and v11u255 C vc05 (one text ref_obj): fixed by §
  ifacePathSynNestAbst830v, both now the base's bytes (10/4, 24/21).
- The intermediate regressions the implementer met (passes 518 and 647)
  do not recur: every tests/probe case of those passes is byte-identical
  but iface_param_ips.

## 5. Objects by place (item 5)

`tools/probe/v11u828repro/bin/placed.py` (key with its chain of
ancestors, reached part) on every cell of the verifier (204 cells, four
modes, the implementer's 51 among them) and on the three rows: added past
golden 0 on the rows, 0 on the implementer's 51 cells, and on four cells
of the verifier, each an object golden holds otherwise that the base
writes too:

| cell | count | what |
|---|---|---|
| S s08 `$countones(p.q[0   ].s)` | 5 (default) / 1 (elab) | the elaborated copy of the call argument: golden shares it with the definition, ours (and the base, with the digit index: N n01) copies it; renamed to golden's name |
| I i22 `p.q[f(1)].n` | 1 | the argument constant's ref_typespec, golden `work@sub.p.q[].n`, ours `work@sub` (a func-call argument quirk) |
| T2 t17 `p.q[1   ].s[p.D + 1 : 0]` gen-if | 6 | the base's two text ref_objs of the range, renamed by the re-spelled member (the range abstains) |

## 6. The three rows (item 6)

With the test's flags, from the row's directory, golden from the cache:

| row | exit | uhdm-cmp | strict | only golden base / pass | only ours base / pass | padded names base / pass |
|---|---|---|---|---|---|---|
| degu | 0 | 255 | 1 | 628 / 588 | 602 / 577 | 16 / 0 |
| mouse | 0 | 255 | 1 | 509 / 469 | 435 / 410 | 16 / 0 |
| vfriendly | 0 | 255 | 1 | 978 / 938 | 606 / 581 | 16 / 0 |

The implementer's numbers.  By place (placed.py): degu 863/837 to
791/780, mouse 736/662 to 664/605, vfriendly 1200/828 to 1128/771, added
past golden 0.  No key group grows.  The verified binary writes rebased's
bytes on all three.  First difference left: degu and vfriendly the
`rv64_csr_pkg` enum_const decompile (cause 8), mouse the operation of a
range (35:45, cause 6).

## 7. The master's held-out cells (item 7)

| cell | base | verified | by place (only golden / only ours) | padded names golden / base / verified |
|---|---|---|---|---|
| y01 | CMP_FAIL | CMP_FAIL | 4/4 to 0/0, both views | 0 / 7 / 0 |
| y02 | STRICT_EQUAL | STRICT_EQUAL (bytes the base's) | 0/0 | 0 / 0 / 0 |
| y03 | CMP_FAIL | CMP_FAIL, bytes the base's | 62/53 (elab 65/56) unchanged | 0 / 29 / 29 |

y01 is left at the x-valued parameter (cause 5).  y03 is untouched: its
padded selects are on the BASE of the path (an interface-array port,
`sub[ 0 ].adr`, `sub[i   ].vld`), the gap of section 2.

## 8. Never-instantiated definitions (item 8)

u01, u02, u03 (an uninstantiated definition with an interface port and
spaced, path and `$bits` indices, a target, a generate loop): exit 3 with
all three binaries without `--top` (slang: unconnected interface port, a
diagnostic, no crash), exit 0 with `--top top` in default, elab and
`--single-unit`.  By place with `--top top` (base to verified): u01
73/26 to 40/0, u03 133/29 to 113/14 (elab 176/29 to 156/14), added past
golden 0; the delivered law named one path of u03 `p.q[1].s[]` and wrote 8
objects golden holds otherwise there (fixed by § ifacePathTrailPathIdx830v).

## 9. Earlgrey_f49474bc (item 9)

One export, default mode, through earl/run.sh, on v5 (the verified
binary but the last site-3 abstention):

| binary | time | max RSS | uhdm-cmp first difference | objects ours | golden-only keys | ours-only keys |
|---|---|---|---|---|---|---|
| head (pass 828's verifier, v3, read only) | 15:05 | 6.88 GB | packed_array_typespec `top_racl_pkg::racl_policy_vec_t` decompile | 8619426 | 747357 | 184606 |
| pass 830 (v5) | 16:42 | 7.18 GB | the same | 8619426 | 747357 | 184606 |

The database is byte-identical to the head's (684484645 bytes, `cmp`
equal; key lists identical).  So with the head as the control this pass
does not move Earlgrey_f49474bc at all: no definition or instance changes,
no group grows; what the implementer's scan saw was its older base.  The
last fix (§ ifacePathSynNestAbst830v) only makes the site-3 split
abstain, and the split never fired on the row (its bytes are the
head's), so the verified binary gives the same bytes; the gate's run and
the content scan below show the row against the control in both modes.

## 10. Gate and content scan

Prediction, written before the gate (verified binary, `--corpus "probe
surelog uhdm2rtlil svtests"`): exit 0; `regressions=0` in every stage; no
CONVERSION in the surelog, uhdm2rtlil or svtests stages; the probe stage
adds 41 new cases, all EQUAL: the implementer's 25
(tests/probe/r11u830repro/cases/A) and the verifier's 16
(tests/probe/v11u830repro/cases/T); the three rp32 rows stay CMP_NOTEQUAL
in testflags, Earlgrey_f49474bc stays CMP_NOTEQUAL; no SLANG_CRASH row.
Content scan against control/base828: the three rp32 rows (testflags)
and nothing else (Earlgrey_f49474bc's bytes are the head's).

Gate, measured (verified binary md5 664ed7f8..., `--corpus "probe
surelog uhdm2rtlil svtests"`): exit 0; golden cache 8272 of 8277 runs.

| stage | line |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=41 only-committed=0` (41 new, all EQUAL: the 25 of r11u830repro and the 16 of v11u830repro) |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` (EQUAL=1952 of 2346) |

No SLANG_CRASH row.  The three rp32 rows CMP_NOTEQUAL in testflags
(SLANG_REJECT in default, as on the base), Earlgrey_f49474bc CMP_NOTEQUAL
in both modes.  The movers are the prediction's, exactly.

Content scan against control/base828 (strict comparator of the campaign):
72688 pairs, 72642 STRICT_EQUAL, 2 RAW_STRICT_EQUAL, 41 ONLY_SWEEP (the
pass's 25 and the verifier's 16 new cases), 3 NOT_EQUAL: the three rp32
rows in testflags (read above: closer to golden by place, past golden 0,
padded names 16 to 0).  Earlgrey_f49474bc is not listed in either mode
(its bytes are the control's).  No other row moved; the script's exit
status 1 is its "content moved" signal.

## Residues (ranked)

1. The gaps of section 2 (golden's rule, the law does not reach): an
   assignment target (s02 s04 s24, a39; the base's target select shape is
   wrong with a digit index too, L l01 l02), a select on the path's BASE
   (instance array r02, generate scope r03, interface-array port r07 r08,
   the master's y03), a generate condition (s18), a spaced genvar at site 3
   (i30), a based literal at site 3 (i41: the bit_select shape), a trailing
   operation holding a path after an unspaced member at site 2 (t04b, the
   elaborated copy of t15, t18), site-3 range bounds holding a path (t16
   t17 t19, abstained).
2. `$bits` of a path in an index (i21 k07 k08 m03 m05; abstained): the
   exporter folds `$bits(p.v)` where golden keeps the call, at the base's
   trailing select too (j02).  Not this law's mechanism.
3. A func-call argument's ref_typespec name (i22), the shared constant of a
   system call argument's elaborated copy (s08; N n01 the base's own).
4. The implementer's causes left on the rows (5 an x override, 6, 3, 7, 2,
   8) are unchanged.

No Surelog bug was found.

## Cases

- tests/probe/v11u830repro/cases/T: 16 cases, STRICT_EQUAL in four modes
  on the verified binary (t01-t14, t02b, t09b), a LAW file each.
- tools/probe/v11u830repro/cases: the held-out grids S (sites and roots),
  I (index forms), J (`$bits` twins), K and M (calls in the index), L
  (targets with a digit index), N (system-call twin), T (t04b), T2 (site-3
  operation and range residues), U (never-instantiated definitions).
- tools/probe/v11u830repro/bin: gen_s.py (writes grids S and I), pad.py
  (padded names in a dump), summ.py (a verdict table's classes).  The
  cells were run by the campaign's cell runner with the exit status of
  our binary, of `uhdm-dump` and of both comparators recorded, golden
  under `ulimit -v 5000000; timeout 120`; no cell reached either limit.

## Landing check (master, land-change 1a)

The verified patch applied on the head (the verifier's base was the same
sources; the merged sources hold exactly the verifier's change; every
other file equal to the verifier's tree); the tree's build is the landing
binary. Base binary: the build of the head before the pass.

- The pass's own 206 single-file cells (41 gate cases and 165 evidence
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases: all 41 were not equal on the base and
  read STRICT_EQUAL. Evidence cells: 28 more reach STRICT_EQUAL and 2
  become judge-equal with a strict difference, 29 were equal and stay so
  (3 of them with other bytes), 61 move and stay not equal, 42 keep the
  base's bytes, and 3 (`u01` to `u03`) write no database with either
  binary: slang rejects them without `--top`. No run of the landing
  binary dies.
- By reached keys, on the 203 cells with a database in both views (406
  cell-views): 262 are nearer to golden than on the base, 144 at the same
  distance, none further.
- By place (`tools/probe/v11u828repro/bin/placed.py`, the key with its
  chain of ancestors), on the 20 cell-views where the coarse listing
  counts a key above golden and the base: objects added where golden
  holds none stand on two cells only, the verifier's named residues `s08`
  (the unshared constant copy of a system call's argument: 5 objects in
  the parse view, 1 elaborated; golden's objects ours lacks fall from 5
  and 9 to 0) and `t17` (a range bound that is an operation holding a
  path, where the law abstains: 6 objects in both views, the base's
  objects under the rebuilt name; golden-only 13 to 11). No object
  golden holds is removed. On the other 18 cell-views nothing is added
  past golden: the keys are objects at golden's places.
- 194 held-out cells of earlier landings (192 with a database in the
  elaborated view, as on the base): every one keeps the base's bytes in
  both views.
- The two cells written for this pass before the verifier's report:
  `landing/z01` (an interface port's element selects with a padded
  literal, a parameter and a genvar index, in continuous assignments, a
  generate loop and an instance's connections) stays not equal and is
  nearer to golden (by place golden-only and ours-only 4 and 4 to 0 and
  0 in the parse view; what stands is the x-valued parameter override);
  `landing/z02` (the padded selects on the path's base) keeps the base's
  bytes: the path-base select is a gap the verifier names.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary:

    probe       regressions=0 conversions=0 changes=0 only-fresh=41 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=3
    svtests     regressions=0 conversions=0 changes=0

The downstream stage's three are the three rp32 rows, and the sweep's
exit status was 1 by them alone. The baseline recorded them as
STATUS_DIFF: the plugin could not read our database (it stopped on a
name padded with the spaces of the source). With the law it reads the
database, both lanes end OK and the netlists differ (7968, 4823 and 7968
gates against golden's 718738, 359820 and 718738): DIVERGENT. The rows
were not equivalent and are not, and their databases are nearer to
golden. The stage counted a move between two verdicts that are both not
equivalent as a failure. Its rule is stated in the commit before this
one (STATUS_DIFF to DIVERGENT is printed as CHANGE and recorded by the
landing), and the stage was run again on the same binary: exit 0, the
three CHANGE lines, its csv byte-equal to the full run's.

The 41 fresh cases are the pass's own (25 of the implementer, 16 of the
verifier) and read EQUAL. The probe baseline takes them and the
downstream baseline takes the three verdicts. No other baseline changes.

The content scan against the sweep of the head before the pass: the 41
fresh cases and the three rp32 rows of uhdm2rtlil in the testflags mode,
which are open rows and read CMP_NOTEQUAL as before (the verifier's
table gives their keys). No other row of a suite and no other probe case
moved. Earlgrey_f49474bc is not listed.
